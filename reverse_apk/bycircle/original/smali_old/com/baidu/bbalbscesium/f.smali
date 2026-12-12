.class public Lcom/baidu/bbalbscesium/f;
.super Ljava/lang/Object;
.source ""

.field private final static e:Ljava/lang/String; = "CuidV266Info"

.field private final static f:Z = false

.field public final static g:Ljava/lang/String; = "libcuid.so"

.field private final static h:Ljava/lang/String; = "ZGV2aWNlaWQ="

.field private final static i:Ljava/lang/String; = "aW1laQ=="

.field private final static j:Ljava/lang/String; = "dmVy"

.field private final static k:I = 2

.field public final static l:Ljava/lang/String; = "0"

.field public final static m:Ljava/lang/String; = "O"

.field private final static n:I = 14

.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:I

.field private d:I

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 2
    iput v0, p0, Lcom/baidu/bbalbscesium/f;->c:I
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/bbalbscesium/f;->d:I
    return-void
.end method

.method public static a(Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
  .registers 1
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/f;->c(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/f;->b(Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
    move-result-object p0
    return-object p0
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
  .registers 4
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L4
    new-instance v0, Lcom/baidu/bbalbscesium/f;
    invoke-direct { v0 }, Lcom/baidu/bbalbscesium/f;-><init>()V
    iput-object p0, v0, Lcom/baidu/bbalbscesium/f;->a:Ljava/lang/String;
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 0
    goto :L1
  :L0
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p0
  :L1
    iput p0, v0, Lcom/baidu/bbalbscesium/f;->d:I
    const/16 v1, 14
    if-ge p0, v1, :L3
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L2
    const-string p1, "0"
  :L2
    iput-object p1, v0, Lcom/baidu/bbalbscesium/f;->b:Ljava/lang/String;
  :L3
    return-object v0
  :L4
    const/4 p0, 0
    return-object p0
.end method

.method public static a(I)Z
  .registers 2
    const/16 v0, 14
    if-lt p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method private static b(Ljava/lang/String;)Lcom/baidu/bbalbscesium/f;
  .catch Lorg/json/JSONException; { :L0 .. :L1 } :L13
  .catch Lorg/json/JSONException; { :L2 .. :L3 } :L13
  .catch Lorg/json/JSONException; { :L4 .. :L12 } :L13
  .registers 8
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return-object v1
  :L0
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0 }, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object p0
  :L1
    const-string v2, "0"
    move-object v3, v2
  :L2
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
  :L3
    const-string v5, "dmVy"
    const-string v6, "ZGV2aWNlaWQ="
    if-eqz v4, :L6
  :L4
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-static { v6 }, Lcom/baidu/bbalbscesium/f;->e(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v6, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v6
    if-nez v6, :L2
    invoke-static { v5 }, Lcom/baidu/bbalbscesium/f;->e(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v5, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L5
    goto :L2
  :L5
    invoke-virtual { v0, v4, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    goto :L2
  :L6
    invoke-static { v6 }, Lcom/baidu/bbalbscesium/f;->e(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static { v5 }, Lcom/baidu/bbalbscesium/f;->e(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v4 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v0
    invoke-static { v3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v4
    if-eqz v4, :L7
    const/4 v4, 0
    goto :L8
  :L7
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v4
  :L8
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v5
    if-nez v5, :L14
    new-instance v5, Lcom/baidu/bbalbscesium/f;
    invoke-direct { v5 }, Lcom/baidu/bbalbscesium/f;-><init>()V
    iput-object p0, v5, Lcom/baidu/bbalbscesium/f;->a:Ljava/lang/String;
    iput v0, v5, Lcom/baidu/bbalbscesium/f;->c:I
    iput v4, v5, Lcom/baidu/bbalbscesium/f;->d:I
    const/16 p0, 14
    if-ge v4, p0, :L11
    invoke-static { v3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L9
    goto :L10
  :L9
    move-object v2, v3
  :L10
    iput-object v2, v5, Lcom/baidu/bbalbscesium/f;->b:Ljava/lang/String;
  :L11
    invoke-virtual { v5 }, Lcom/baidu/bbalbscesium/f;->a()Z
  :L12
    return-object v5
  :L13
    move-exception p0
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
  :L14
    return-object v1
.end method

.method private static c(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
    invoke-static { }, Lcom/baidu/bbalbscesium/k/a/g;->a()[B
    move-result-object v0
    new-instance v1, Ljava/lang/String;
    invoke-virtual { p0 }, Ljava/lang/String;->getBytes()[B
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/m/b;->a([B)[B
    move-result-object p0
    invoke-static { v0, v0, p0 }, Lcom/baidu/bbalbscesium/k/a/c;->a([B[B[B)[B
    move-result-object p0
    invoke-direct { v1, p0 }, Ljava/lang/String;-><init>([B)V
  :L1
    return-object v1
  :L2
    move-exception p0
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
    const-string p0, ""
    return-object p0
.end method

.method private static d(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L3
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
    invoke-static { }, Lcom/baidu/bbalbscesium/k/a/g;->a()[B
    move-result-object v0
    invoke-virtual { p0 }, Ljava/lang/String;->getBytes()[B
    move-result-object p0
    invoke-static { v0, v0, p0 }, Lcom/baidu/bbalbscesium/k/a/c;->b([B[B[B)[B
    move-result-object p0
    const-string v0, "utf-8"
    invoke-static { p0, v0 }, Lcom/baidu/bbalbscesium/m/b;->a([BLjava/lang/String;)Ljava/lang/String;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
    goto :L4
  :L3
    move-exception p0
  :L4
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
    const-string p0, ""
    return-object p0
.end method

.method private static e(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
    new-instance v0, Ljava/lang/String;
    invoke-virtual { p0 }, Ljava/lang/String;->getBytes()[B
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/bbalbscesium/m/b;->a([B)[B
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/String;-><init>([B)V
    return-object v0
.end method

.method private f()Ljava/lang/String;
  .catch Lorg/json/JSONException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0 }, Lorg/json/JSONObject;-><init>()V
    const-string v1, "ZGV2aWNlaWQ="
    invoke-static { v1 }, Lcom/baidu/bbalbscesium/f;->e(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/bbalbscesium/f;->a:Ljava/lang/String;
    invoke-virtual { v0, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
    const-string v1, "aW1laQ=="
    invoke-static { v1 }, Lcom/baidu/bbalbscesium/f;->e(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/bbalbscesium/f;->b:Ljava/lang/String;
    invoke-virtual { v0, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    move-result-object v0
    const-string v1, "dmVy"
    invoke-static { v1 }, Lcom/baidu/bbalbscesium/f;->e(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iget v2, p0, Lcom/baidu/bbalbscesium/f;->c:I
    invoke-virtual { v0, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    move-result-object v0
    invoke-virtual { v0 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
    move-exception v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/o/c;->a(Ljava/lang/Throwable;)V
    const/4 v0, 0
    return-object v0
.end method

.method public static f(Ljava/lang/String;)Z
  .registers 1
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    return p0
.end method

.method a()Z
  .registers 3
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/f;->c()Z
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L1
    const-string v0, "O"
  :L0
    iput-object v0, p0, Lcom/baidu/bbalbscesium/f;->b:Ljava/lang/String;
    goto :L3
  :L1
    invoke-virtual { p0 }, Lcom/baidu/bbalbscesium/f;->d()Z
    move-result v0
    if-eqz v0, :L2
    const-string v0, "0"
    goto :L0
  :L2
    const/4 v1, 0
  :L3
    return v1
.end method

.method public b()Ljava/lang/String;
  .registers 4
    iget-object v0, p0, Lcom/baidu/bbalbscesium/f;->b:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L0
    const-string v0, "0"
  :L0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v2, p0, Lcom/baidu/bbalbscesium/f;->a:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string/jumbo v2, "|"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method c()Z
  .registers 2
    iget v0, p0, Lcom/baidu/bbalbscesium/f;->d:I
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/f;->a(I)Z
    move-result v0
    return v0
.end method

.method d()Z
  .registers 2
    iget-object v0, p0, Lcom/baidu/bbalbscesium/f;->b:Ljava/lang/String;
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/f;->f(Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public e()Ljava/lang/String;
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/bbalbscesium/f;->f()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/bbalbscesium/f;->d(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
