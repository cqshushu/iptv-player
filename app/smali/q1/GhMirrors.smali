.class public final Lq1/GhMirrors;
.super Ljava/lang/Object;
.source "GhMirrors.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lq1/GhMirrors$Candidate;,
        Lq1/GhMirrors$Result;
    }
.end annotation


# static fields
.field private static final PREFIXES:[Ljava/lang/String;

.field private static final RACE_TIMEOUT_MS:J = 0x2ee0L

.field private static final USER_AGENT:Ljava/lang/String; = "AkiraIPTV/1.0 (Android)"

.field private static volatile fastestPrefix:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 25
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "https://gh-proxy.org/"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "https://gh-proxy.com/"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "https://ghfile.geekery.cn/"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "https://ghfast.top/"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "https://gh.3w.pm/"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "https://cors.isteed.cc/"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "https://ghproxy.net/"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "https://githack.com/"

    aput-object v2, v0, v1

    sput-object v0, Lq1/GhMirrors;->PREFIXES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 22
    invoke-static {p0}, Lq1/GhMirrors;->fetchOne(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    .line 22
    invoke-static {p0, p1}, Lq1/GhMirrors;->validBody(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static candidates(Ljava/lang/String;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lq1/GhMirrors$Candidate;",
            ">;"
        }
    .end annotation

    .line 110
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 111
    invoke-static {p0}, Lq1/GhMirrors;->isGitHub(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_58

    .line 112
    sget-object v1, Lq1/GhMirrors;->fastestPrefix:Ljava/lang/String;

    if-eqz v1, :cond_2c

    new-instance v1, Lq1/GhMirrors$Candidate;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lq1/GhMirrors;->fastestPrefix:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lq1/GhMirrors;->fastestPrefix:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Lq1/GhMirrors$Candidate;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    :cond_2c
    sget-object v1, Lq1/GhMirrors;->PREFIXES:[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_30
    if-ge v3, v2, :cond_58

    aget-object v4, v1, v3

    .line 114
    sget-object v5, Lq1/GhMirrors;->fastestPrefix:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_55

    new-instance v5, Lq1/GhMirrors$Candidate;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6, v4}, Lq1/GhMirrors$Candidate;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    :cond_55
    add-int/lit8 v3, v3, 0x1

    goto :goto_30

    .line 117
    :cond_58
    new-instance v1, Lq1/GhMirrors$Candidate;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lq1/GhMirrors$Candidate;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 118
    return-object v0
.end method

.method public static download(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;LT1/l;)Ljava/io/File;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 89
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 90
    :cond_9
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 91
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ".part"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 92
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2f

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 93
    :cond_2f
    nop

    .line 94
    invoke-static {p2}, Lq1/GhMirrors;->candidates(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    :goto_39
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_77

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq1/GhMirrors$Candidate;

    .line 95
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_4e

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 97
    :cond_4e
    :try_start_4e
    iget-object p1, p1, Lq1/GhMirrors$Candidate;->url:Ljava/lang/String;

    invoke-static {p1, v1, p3}, Lq1/GhMirrors;->downloadOne(Ljava/lang/String;Ljava/io/File;LT1/l;)V

    .line 98
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_5c

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 99
    :cond_5c
    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_63

    .line 100
    return-object v0

    .line 99
    :cond_63
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u65e0\u6cd5\u4fdd\u5b58\u4e0b\u8f7d\u6587\u4ef6"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_6b
    .catch Ljava/io/IOException; {:try_start_4e .. :try_end_6b} :catch_6b

    .line 101
    :catch_6b
    move-exception p1

    .line 102
    nop

    .line 103
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_76

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 105
    :cond_76
    goto :goto_39

    .line 106
    :cond_77
    if-nez p1, :cond_80

    new-instance p1, Ljava/io/IOException;

    const-string p0, "\u4e0b\u8f7d\u5931\u8d25"

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :cond_80
    throw p1
.end method

.method private static downloadOne(Ljava/lang/String;Ljava/io/File;LT1/l;)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 144
    nop

    .line 146
    const/16 v0, 0x2ee0

    const v1, 0xea60

    :try_start_6
    invoke-static {p0, v0, v1}, Lq1/GhMirrors;->open(Ljava/lang/String;II)Ljava/net/HttpURLConnection;

    move-result-object p0
    :try_end_a
    .catchall {:try_start_6 .. :try_end_a} :catchall_9a

    .line 147
    :try_start_a
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 148
    const/16 v1, 0xc8

    if-lt v0, v1, :cond_7f

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_7f

    .line 149
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v0

    .line 150
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    .line 151
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_23
    .catchall {:try_start_a .. :try_end_23} :catchall_98

    .line 153
    const/high16 p1, 0x10000

    :try_start_25
    new-array p1, p1, [B

    .line 154
    const-wide/16 v4, 0x0

    move-wide v6, v4

    .line 156
    :cond_2a
    :goto_2a
    invoke-virtual {v2, p1}, Ljava/io/InputStream;->read([B)I

    move-result v8

    const/4 v9, -0x1

    if-eq v8, v9, :cond_4a

    .line 157
    const/4 v9, 0x0

    invoke-virtual {v3, p1, v9, v8}, Ljava/io/FileOutputStream;->write([BII)V

    .line 158
    int-to-long v8, v8

    add-long/2addr v6, v8

    .line 159
    if-eqz p2, :cond_2a

    cmp-long v8, v0, v4

    if-lez v8, :cond_2a

    .line 160
    const-wide/16 v8, 0x64

    mul-long/2addr v8, v6

    div-long/2addr v8, v0

    long-to-int v8, v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {p2, v8}, LT1/l;->c(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_49
    .catchall {:try_start_25 .. :try_end_49} :catchall_71

    goto :goto_2a

    .line 163
    :cond_4a
    cmp-long p1, v6, v4

    if-eqz p1, :cond_69

    cmp-long p1, v0, v4

    if-lez p1, :cond_56

    cmp-long p1, v6, v0

    if-nez p1, :cond_69

    .line 166
    :cond_56
    :try_start_56
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_59
    .catchall {:try_start_56 .. :try_end_59} :catchall_64

    .line 168
    :try_start_59
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_5c
    .catchall {:try_start_59 .. :try_end_5c} :catchall_98

    .line 169
    nop

    .line 170
    nop

    .line 172
    if-eqz p0, :cond_63

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 174
    :cond_63
    return-void

    .line 168
    :catchall_64
    move-exception p1

    :try_start_65
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 169
    :goto_68
    throw p1
    :try_end_69
    .catchall {:try_start_65 .. :try_end_69} :catchall_98

    .line 163
    :cond_69
    :try_start_69
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u4e0b\u8f7d\u4e0d\u5b8c\u6574"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_71
    .catchall {:try_start_69 .. :try_end_71} :catchall_71

    .line 165
    :catchall_71
    move-exception p1

    .line 166
    :try_start_72
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_75
    .catchall {:try_start_72 .. :try_end_75} :catchall_7a

    .line 168
    :try_start_75
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 169
    nop

    .line 170
    throw p1

    .line 168
    :catchall_7a
    move-exception p1

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    goto :goto_68

    .line 148
    :cond_7f
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4e0b\u8f7d\u5931\u8d25 HTTP "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_98
    .catchall {:try_start_75 .. :try_end_98} :catchall_98

    .line 172
    :catchall_98
    move-exception p1

    goto :goto_9c

    :catchall_9a
    move-exception p1

    const/4 p0, 0x0

    :goto_9c
    if-eqz p0, :cond_a1

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 173
    :cond_a1
    throw p1
.end method

.method private static fetch(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 12

    .line 50
    const/4 v0, 0x0

    if-eqz p0, :cond_a8

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto/16 :goto_a8

    .line 51
    :cond_f
    invoke-static {p0}, Lq1/GhMirrors;->candidates(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    .line 52
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2f

    .line 53
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lq1/GhMirrors$Candidate;

    iget-object p0, p0, Lq1/GhMirrors$Candidate;->url:Ljava/lang/String;

    invoke-static {p0}, Lq1/GhMirrors;->fetchOne(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 54
    invoke-static {p0, p1}, Lq1/GhMirrors;->validBody(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2e

    move-object v0, p0

    :cond_2e
    return-object v0

    .line 56
    :cond_2f
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    .line 58
    :try_start_37
    new-instance v3, Ljava/util/concurrent/ExecutorCompletionService;

    invoke-direct {v3, v1}, Ljava/util/concurrent/ExecutorCompletionService;-><init>(Ljava/util/concurrent/Executor;)V

    .line 59
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_40
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_55

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lq1/GhMirrors$Candidate;

    .line 60
    new-instance v6, Lq1/GhMirrors$1;

    invoke-direct {v6, v5, p1}, Lq1/GhMirrors$1;-><init>(Lq1/GhMirrors$Candidate;Ljava/lang/String;)V

    invoke-interface {v3, v6}, Ljava/util/concurrent/CompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 67
    goto :goto_40

    .line 68
    :cond_55
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v6, 0x2ee0

    invoke-virtual {p1, v6, v7}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v6

    add-long/2addr v4, v6

    .line 69
    nop

    :goto_63
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    if-ge v2, p1, :cond_98

    .line 70
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    sub-long v6, v4, v6

    .line 71
    const-wide/16 v8, 0x0

    cmp-long p1, v6, v8

    if-gtz p1, :cond_76

    goto :goto_98

    .line 72
    :cond_76
    sget-object p1, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v3, v6, v7, p1}, Ljava/util/concurrent/CompletionService;->poll(JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/Future;

    move-result-object p1

    .line 73
    if-nez p1, :cond_7f

    goto :goto_98

    .line 74
    :cond_7f
    invoke-interface {p1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq1/GhMirrors$Result;

    .line 75
    if-eqz p1, :cond_95

    .line 76
    iget-object p0, p1, Lq1/GhMirrors$Result;->prefix:Ljava/lang/String;

    if-eqz p0, :cond_8f

    iget-object p0, p1, Lq1/GhMirrors$Result;->prefix:Ljava/lang/String;

    sput-object p0, Lq1/GhMirrors;->fastestPrefix:Ljava/lang/String;

    .line 77
    :cond_8f
    iget-object p0, p1, Lq1/GhMirrors$Result;->body:Ljava/lang/String;
    :try_end_91
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_91} :catch_a2
    .catchall {:try_start_37 .. :try_end_91} :catchall_9d

    .line 83
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 77
    return-object p0

    .line 69
    :cond_95
    add-int/lit8 v2, v2, 0x1

    goto :goto_63

    .line 83
    :cond_98
    :goto_98
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 84
    nop

    .line 85
    return-object v0

    .line 83
    :catchall_9d
    move-exception p0

    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 84
    throw p0

    .line 80
    :catch_a2
    move-exception p0

    .line 81
    nop

    .line 83
    invoke-interface {v1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 81
    return-object v0

    .line 50
    :cond_a8
    :goto_a8
    return-object v0
.end method

.method public static fetchCommits(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 46
    const-string v0, "commits"

    invoke-static {p0, v0}, Lq1/GhMirrors;->fetch(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static fetchOne(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 129
    nop

    .line 131
    const/16 v0, 0x1770

    const/16 v1, 0x1f40

    const/4 v2, 0x0

    :try_start_6
    invoke-static {p0, v0, v1}, Lq1/GhMirrors;->open(Ljava/lang/String;II)Ljava/net/HttpURLConnection;

    move-result-object p0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_a} :catch_3e
    .catchall {:try_start_6 .. :try_end_a} :catchall_37

    .line 132
    :try_start_a
    const-string v0, "Accept"

    const-string v1, "application/vnd.github+json,application/json,text/plain,*/*"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 133
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 134
    const/16 v1, 0xc8

    if-lt v0, v1, :cond_2c

    const/16 v1, 0x12c

    if-lt v0, v1, :cond_1e

    goto :goto_2c

    .line 135
    :cond_1e
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Lq1/GhMirrors;->readText(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v0
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_26} :catch_35
    .catchall {:try_start_a .. :try_end_26} :catchall_32

    .line 139
    if-eqz p0, :cond_2b

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 135
    :cond_2b
    return-object v0

    .line 139
    :cond_2c
    :goto_2c
    if-eqz p0, :cond_31

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 134
    :cond_31
    return-object v2

    .line 139
    :catchall_32
    move-exception v0

    move-object v2, p0

    goto :goto_38

    .line 136
    :catch_35
    move-exception v0

    goto :goto_40

    .line 139
    :catchall_37
    move-exception v0

    :goto_38
    if-eqz v2, :cond_3d

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 140
    :cond_3d
    throw v0

    .line 136
    :catch_3e
    move-exception p0

    move-object p0, v2

    .line 137
    :goto_40
    nop

    .line 139
    if-eqz p0, :cond_46

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 137
    :cond_46
    return-object v2
.end method

.method public static fetchRelease(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 42
    const-string v0, "release"

    invoke-static {p0, v0}, Lq1/GhMirrors;->fetch(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isGitHub(Ljava/lang/String;)Z
    .registers 2

    .line 122
    const-string v0, "https://github.com/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 123
    const-string v0, "https://api.github.com/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 124
    const-string v0, "https://codeload.github.com/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    .line 125
    const-string v0, "https://raw.githubusercontent.com/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_21

    goto :goto_23

    :cond_21
    const/4 p0, 0x0

    goto :goto_24

    :cond_23
    :goto_23
    const/4 p0, 0x1

    .line 122
    :goto_24
    return p0
.end method

.method private static open(Ljava/lang/String;II)Ljava/net/HttpURLConnection;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 177
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 178
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 179
    invoke-virtual {p0, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 180
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 181
    const-string p1, "User-Agent"

    const-string p2, "AkiraIPTV/1.0 (Android)"

    invoke-virtual {p0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    return-object p0
.end method

.method private static readText(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 187
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 188
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 190
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_15

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    .line 191
    :cond_15
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_20
    .catchall {:try_start_0 .. :try_end_20} :catchall_24

    .line 193
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 191
    return-object v1

    .line 193
    :catchall_24
    move-exception v0

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 194
    throw v0
.end method

.method private static validBody(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 198
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 199
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 200
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_91

    const-string v1, "<"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_91

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const-string v2, "<html"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_24

    goto/16 :goto_91

    .line 201
    :cond_24
    const-string v1, "commits"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_47

    .line 202
    const-string p1, "["

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_46

    const-string p1, "\"sha\""

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_46

    const-string p1, "\"commit\""

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_46

    move v0, v1

    :cond_46
    return v0

    .line 204
    :cond_47
    const-string p1, "{"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_61

    const-string v2, "\"tag_name\""

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_61

    .line 205
    const-string v2, "\"assets\""

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_61

    move v2, v1

    goto :goto_62

    :cond_61
    move v2, v0

    .line 206
    :goto_62
    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8a

    .line 207
    const-string p1, "\"url\""

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_78

    const-string p1, "\"apk\""

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_8a

    .line 208
    :cond_78
    const-string p1, "\"versionName\""

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_88

    const-string p1, "\"version\""

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_8a

    :cond_88
    move p0, v1

    goto :goto_8b

    :cond_8a
    move p0, v0

    .line 209
    :goto_8b
    if-nez v2, :cond_8f

    if-eqz p0, :cond_90

    :cond_8f
    move v0, v1

    :cond_90
    return v0

    .line 200
    :cond_91
    :goto_91
    return v0
.end method
