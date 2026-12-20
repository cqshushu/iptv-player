.class Lq1/GhMirrors$1;
.super Ljava/lang/Object;
.source "GhMirrors.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lq1/GhMirrors;->fetch(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lq1/GhMirrors$Result;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$candidate:Lq1/GhMirrors$Candidate;

.field final synthetic val$kind:Ljava/lang/String;


# direct methods
.method constructor <init>(Lq1/GhMirrors$Candidate;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 60
    iput-object p1, p0, Lq1/GhMirrors$1;->val$candidate:Lq1/GhMirrors$Candidate;

    iput-object p2, p0, Lq1/GhMirrors$1;->val$kind:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic call()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Lq1/GhMirrors$1;->call()Lq1/GhMirrors$Result;

    move-result-object v0

    return-object v0
.end method

.method public call()Lq1/GhMirrors$Result;
    .registers 4

    .line 63
    iget-object v0, p0, Lq1/GhMirrors$1;->val$candidate:Lq1/GhMirrors$Candidate;

    iget-object v0, v0, Lq1/GhMirrors$Candidate;->url:Ljava/lang/String;

    # invokes: Lq1/GhMirrors;->fetchOne(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0}, Lq1/GhMirrors;->access$000(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 64
    iget-object v1, p0, Lq1/GhMirrors$1;->val$kind:Ljava/lang/String;

    # invokes: Lq1/GhMirrors;->validBody(Ljava/lang/String;Ljava/lang/String;)Z
    invoke-static {v0, v1}, Lq1/GhMirrors;->access$100(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    new-instance v1, Lq1/GhMirrors$Result;

    iget-object v2, p0, Lq1/GhMirrors$1;->val$candidate:Lq1/GhMirrors$Candidate;

    iget-object v2, v2, Lq1/GhMirrors$Candidate;->prefix:Ljava/lang/String;

    invoke-direct {v1, v0, v2}, Lq1/GhMirrors$Result;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    return-object v1
.end method
