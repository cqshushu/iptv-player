.class public final Lq1/h;
.super LO1/i;
.source "h.java"

# interfaces
.implements LT1/p;


# instance fields
.field public final l:Ljava/lang/String;

.field public final m:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;ZLM1/d;)V
    .registers 4

    .line 13
    invoke-direct {p0, p3}, LO1/i;-><init>(LM1/d;)V

    .line 14
    iput-object p1, p0, Lq1/h;->l:Ljava/lang/String;

    .line 15
    iput-boolean p2, p0, Lq1/h;->m:Z

    .line 16
    return-void
.end method

.method private static find(Ljava/util/ArrayList;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lorg/json/JSONObject;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Lorg/json/JSONObject;"
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 65
    const-string v1, "name"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_23

    return-object v0

    .line 66
    :cond_23
    goto :goto_4

    .line 67
    :cond_24
    const/4 p0, 0x0

    return-object p0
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

    invoke-virtual {p0, p2, p1}, Lq1/h;->l(LM1/d;Ljava/lang/Object;)LM1/d;

    move-result-object p1

    check-cast p1, Lq1/h;

    sget-object p2, LJ1/g;->c:LJ1/g;

    invoke-virtual {p1, p2}, Lq1/h;->n(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final l(LM1/d;Ljava/lang/Object;)LM1/d;
    .registers 5

    .line 25
    new-instance p2, Lq1/h;

    iget-object v0, p0, Lq1/h;->l:Ljava/lang/String;

    iget-boolean v1, p0, Lq1/h;->m:Z

    invoke-direct {p2, v0, v1, p1}, Lq1/h;-><init>(Ljava/lang/String;ZLM1/d;)V

    return-object p2
.end method

.method public final n(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 30
    invoke-static {p1}, Lp2/d;->P(Ljava/lang/Object;)V

    .line 31
    iget-object p1, p0, Lq1/h;->l:Ljava/lang/String;

    const/4 v0, 0x0

    if-eqz p1, :cond_113

    iget-object p1, p0, Lq1/h;->l:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_16

    goto/16 :goto_113

    .line 32
    :cond_16
    iget-object p1, p0, Lq1/h;->l:Ljava/lang/String;

    invoke-static {p1}, Lq1/GhMirrors;->fetchRelease(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 33
    if-eqz p1, :cond_112

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2a

    goto/16 :goto_112

    .line 34
    :cond_2a
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 35
    const-string p1, "tag_name"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_85

    .line 36
    const-string p1, "url"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 37
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4d

    const-string p1, "apk"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 38
    :cond_4d
    const-string v2, "versionName"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 39
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_63

    const-string v2, "version"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 40
    :cond_63
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_84

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_78

    goto :goto_84

    .line 41
    :cond_78
    new-instance v0, Lq1/g;

    const-string v3, "notes"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, p1, v1}, Lq1/g;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 40
    :cond_84
    :goto_84
    return-object v0

    .line 44
    :cond_85
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "v"

    const-string v3, ""

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v2, "V"

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 45
    const-string v2, "assets"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 46
    if-nez v2, :cond_a0

    return-object v0

    .line 47
    :cond_a0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 48
    const/4 v4, 0x0

    move v5, v4

    :goto_a7
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_cd

    .line 49
    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 50
    if-eqz v6, :cond_ca

    const-string v7, "name"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v8, ".apk"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_ca

    .line 51
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    :cond_ca
    add-int/lit8 v5, v5, 0x1

    goto :goto_a7

    .line 54
    :cond_cd
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_d4

    return-object v0

    .line 56
    :cond_d4
    const-string v0, "armv8-mobile"

    invoke-static {v3, v0}, Lq1/h;->find(Ljava/util/ArrayList;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 57
    if-nez v0, :cond_e9

    iget-boolean v0, p0, Lq1/h;->m:Z

    if-eqz v0, :cond_e3

    const-string v0, "-tv"

    goto :goto_e5

    :cond_e3
    const-string v0, "-mobile"

    :goto_e5
    invoke-static {v3, v0}, Lq1/h;->find(Ljava/util/ArrayList;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 58
    :cond_e9
    if-nez v0, :cond_f8

    iget-boolean v0, p0, Lq1/h;->m:Z

    if-eqz v0, :cond_f2

    const-string v0, "tv"

    goto :goto_f4

    :cond_f2
    const-string v0, "mobile"

    :goto_f4
    invoke-static {v3, v0}, Lq1/h;->find(Ljava/util/ArrayList;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 59
    :cond_f8
    if-nez v0, :cond_100

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 60
    :cond_100
    new-instance v2, Lq1/g;

    const-string v3, "browser_download_url"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "body"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, p1, v0, v1}, Lq1/g;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v2

    .line 33
    :cond_112
    :goto_112
    return-object v0

    .line 31
    :cond_113
    :goto_113
    return-object v0
.end method
