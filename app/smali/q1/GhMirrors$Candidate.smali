.class final Lq1/GhMirrors$Candidate;
.super Ljava/lang/Object;
.source "GhMirrors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lq1/GhMirrors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Candidate"
.end annotation


# instance fields
.field final prefix:Ljava/lang/String;

.field final url:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 216
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 217
    iput-object p1, p0, Lq1/GhMirrors$Candidate;->url:Ljava/lang/String;

    .line 218
    iput-object p2, p0, Lq1/GhMirrors$Candidate;->prefix:Ljava/lang/String;

    .line 219
    return-void
.end method
