#include <jni.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <fcntl.h>
#include <errno.h>
#include <pthread.h>
#include <android/log.h>

#define TAG "NodeRunner"
#define LOGE(...) __android_log_print(ANDROID_LOG_ERROR, TAG, __VA_ARGS__)

/* node::Start(int, char**) - C++ symbol exported by libnode.so */
extern int _ZN4node5StartEiPPc(int argc, char *argv[]);

typedef struct {
    char **argv;
    int argc;
    char *project_dir;
    char *log_file;
} start_ctx;

static char *jstrdup(JNIEnv *env, jstring s) {
    if (!s) return NULL;
    const char *c = (*env)->GetStringUTFChars(env, s, NULL);
    if (!c) return NULL;
    char *r = strdup(c);
    (*env)->ReleaseStringUTFChars(env, s, c);
    return r;
}

static void ctx_free(start_ctx *ctx) {
    if (!ctx) return;
    if (ctx->argv) {
        for (int i = 0; i < ctx->argc; i++) free(ctx->argv[i]);
        free(ctx->argv);
    }
    free(ctx->project_dir);
    free(ctx->log_file);
    free(ctx);
}

static void *node_thread(void *arg) {
    start_ctx *ctx = (start_ctx *)arg;
    if (ctx->project_dir && ctx->project_dir[0] && chdir(ctx->project_dir) != 0)
        LOGE("chdir(%s) failed: %d", ctx->project_dir, errno);
    if (ctx->log_file && ctx->log_file[0]) {
        int fd = open(ctx->log_file, O_WRONLY | O_CREAT | O_APPEND, 0644);
        if (fd >= 0) {
            dup2(fd, 1);
            dup2(fd, 2);
            if (fd > 2) close(fd);
        } else {
            LOGE("open(%s) failed: %d", ctx->log_file, errno);
        }
    }
    _ZN4node5StartEiPPc(ctx->argc, ctx->argv);
    ctx_free(ctx);
    return NULL;
}

JNIEXPORT jint JNICALL
Java_com_akira_iptv_node_NodeRunner_nativeStart(JNIEnv *env, jobject thiz,
        jobjectArray jargv, jstring jproject_dir, jstring jlog_file, jobjectArray jenv) {
    (void)thiz;
    start_ctx *ctx = calloc(1, sizeof(start_ctx));
    if (!ctx) return -1;
    ctx->project_dir = jstrdup(env, jproject_dir);
    ctx->log_file = jstrdup(env, jlog_file);
    jsize argc = jargv ? (*env)->GetArrayLength(env, jargv) : 0;
    if (argc < 1) {
        ctx->argv = malloc(sizeof(char *));
        if (ctx->argv) { ctx->argv[0] = strdup("node"); ctx->argc = 1; }
    } else {
        ctx->argv = malloc(sizeof(char *) * argc);
        if (ctx->argv) {
            for (jsize i = 0; i < argc; i++) {
                jstring s = (jstring)(*env)->GetObjectArrayElement(env, jargv, i);
                ctx->argv[i] = jstrdup(env, s);
                if (!ctx->argv[i]) ctx->argv[i] = strdup("");
                if (s) (*env)->DeleteLocalRef(env, s);
            }
            ctx->argc = argc;
        }
    }
    jsize nenv = jenv ? (*env)->GetArrayLength(env, jenv) : 0;
    for (jsize i = 0; i < nenv; i++) {
        jstring s = (jstring)(*env)->GetObjectArrayElement(env, jenv, i);
        char *e = jstrdup(env, s);
        if (s) (*env)->DeleteLocalRef(env, s);
        if (!e) continue;
        char *eq = strchr(e, '=');
        if (eq) {
            *eq = '\0';
            setenv(e, eq + 1, 1);
        }
        free(e);
    }
    pthread_attr_t attr;
    pthread_attr_init(&attr);
    pthread_attr_setdetachstate(&attr, PTHREAD_CREATE_DETACHED);
    pthread_attr_setstacksize(&attr, 8 * 1024 * 1024);
    pthread_t tid;
    int rc = pthread_create(&tid, &attr, node_thread, ctx);
    pthread_attr_destroy(&attr);
    if (rc != 0) {
        LOGE("pthread_create failed: %d", rc);
        ctx_free(ctx);
        return -1;
    }
    return 0;
}
