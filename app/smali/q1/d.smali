.class public final Lq1/d;
.super LO1/i;
.source "d.java"

# interfaces
.implements LT1/p;


# instance fields
.field public final l:Landroid/content/Context;

.field public final m:Ljava/lang/String;

.field public final n:LT1/l;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;LT1/l;LM1/d;)V
    .registers 5

    .line 12
    invoke-direct {p0, p4}, LO1/i;-><init>(LM1/d;)V

    .line 13
    iput-object p1, p0, Lq1/d;->l:Landroid/content/Context;

    .line 14
    iput-object p2, p0, Lq1/d;->m:Ljava/lang/String;

    .line 15
    iput-object p3, p0, Lq1/d;->n:LT1/l;

    .line 16
    return-void
.end method


# virtual methods
.method public final f(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 20
    check-cast p2, LM1/d;

    invoke-virtual {p0, p2, p1}, Lq1/d;->l(LM1/d;Ljava/lang/Object;)LM1/d;

    move-result-object p1

    check-cast p1, Lq1/d;

    sget-object p2, LJ1/g;->c:LJ1/g;

    invoke-virtual {p1, p2}, Lq1/d;->n(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final l(LM1/d;Ljava/lang/Object;)LM1/d;
    .registers 6

    .line 25
    new-instance p2, Lq1/d;

    iget-object v0, p0, Lq1/d;->l:Landroid/content/Context;

    iget-object v1, p0, Lq1/d;->m:Ljava/lang/String;

    iget-object v2, p0, Lq1/d;->n:LT1/l;

    invoke-direct {p2, v0, v1, v2, p1}, Lq1/d;-><init>(Landroid/content/Context;Ljava/lang/String;LT1/l;LM1/d;)V

    return-object p2
.end method

.method public final n(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 30
    invoke-static {p1}, Lp2/d;->P(Ljava/lang/Object;)V

    .line 31
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "https://codeload.github.com/akiralereal/iptv/zip/refs/heads/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lq1/d;->m:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 32
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lq1/d;->l:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "server-update"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v1, "source.zip"

    iget-object v2, p0, Lq1/d;->n:LT1/l;

    invoke-static {v0, v1, p1, v2}, Lq1/GhMirrors;->download(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;LT1/l;)Ljava/io/File;

    move-result-object p1

    return-object p1
.end method
