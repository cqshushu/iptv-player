.class final Lq1/GhMirrors$Result;
.super Ljava/lang/Object;
.source "GhMirrors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lq1/GhMirrors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Result"
.end annotation


# instance fields
.field final body:Ljava/lang/String;

.field final prefix:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 227
    iput-object p1, p0, Lq1/GhMirrors$Result;->body:Ljava/lang/String;

    .line 228
    iput-object p2, p0, Lq1/GhMirrors$Result;->prefix:Ljava/lang/String;

    .line 229
    return-void
.end method
