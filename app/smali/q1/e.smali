.class public final Lq1/e;
.super LO1/i;
.source "e.java"

# interfaces
.implements LT1/p;


# instance fields
.field public l:Ljava/lang/Object;

.field public final m:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;LM1/d;)V
    .registers 3

    .line 11
    invoke-direct {p0, p2}, LO1/i;-><init>(LM1/d;)V

    .line 12
    iput-object p1, p0, Lq1/e;->m:Ljava/lang/String;

    .line 13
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

    .line 17
    check-cast p2, LM1/d;

    invoke-virtual {p0, p2, p1}, Lq1/e;->l(LM1/d;Ljava/lang/Object;)LM1/d;

    move-result-object p1

    check-cast p1, Lq1/e;

    sget-object p2, LJ1/g;->c:LJ1/g;

    invoke-virtual {p1, p2}, Lq1/e;->n(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final l(LM1/d;Ljava/lang/Object;)LM1/d;
    .registers 5

    .line 22
    new-instance v0, Lq1/e;

    iget-object v1, p0, Lq1/e;->m:Ljava/lang/String;

    invoke-direct {v0, v1, p1}, Lq1/e;-><init>(Ljava/lang/String;LM1/d;)V

    .line 23
    iput-object p2, v0, Lq1/e;->l:Ljava/lang/Object;

    .line 24
    return-object v0
.end method

.method public final n(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 29
    invoke-static {p1}, Lp2/d;->P(Ljava/lang/Object;)V

    .line 31
    const/4 p1, 0x0

    :try_start_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://api.github.com/repos/akiralereal/iptv/commits?per_page=1&sha="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lq1/e;->m:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 32
    invoke-static {v0}, Lq1/GhMirrors;->fetchCommits(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 33
    if-nez v0, :cond_20

    return-object p1

    .line 34
    :cond_20
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 35
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_2c

    return-object p1

    .line 36
    :cond_2c
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 37
    const-string v2, "commit"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_37
    .catchall {:try_start_4 .. :try_end_37} :catchall_8d

    .line 38
    const-string v3, ""

    if-nez v2, :cond_3d

    move-object v4, v3

    goto :goto_47

    :cond_3d
    :try_start_3d
    const-string v4, "message"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 39
    :goto_47
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_56

    const-string v5, "\\r?\\n"

    const/4 v6, 0x2

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    aget-object v4, v4, v0

    .line 40
    :cond_56
    if-nez v2, :cond_5a

    move-object v2, p1

    goto :goto_60

    :cond_5a
    const-string v5, "committer"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 41
    :goto_60
    if-nez v2, :cond_63

    goto :goto_69

    :cond_63
    const-string v3, "date"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 42
    :goto_69
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v5, 0x78

    if-le v2, v5, :cond_75

    invoke-virtual {v4, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 43
    :cond_75
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v5, 0xa

    if-le v2, v5, :cond_81

    invoke-virtual {v3, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 44
    :cond_81
    new-instance v0, Lq1/C0511a;

    const-string v2, "sha"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v4, v3}, Lq1/C0511a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8c
    .catchall {:try_start_3d .. :try_end_8c} :catchall_8d

    return-object v0

    .line 45
    :catchall_8d
    move-exception v0

    .line 46
    return-object p1
.end method
