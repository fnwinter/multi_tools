.class public Lcom/baidu/trace/t;
.super Ljava/lang/Object;

.field public a:B

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static a(Ljava/lang/String;)V
  .catch Lorg/json/JSONException; { :L0 .. :L9 } :L11
  .catchall { :L0 .. :L9 } :L10
  .registers 9
  :L0
    new-instance v0, Lorg/json/JSONArray;
    invoke-direct { v0, p0 }, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    const/4 p0, 5
    const/16 v1, 15
    const/16 v2, 30
    const/4 v3, 0
    move v4, p0
  :L1
    invoke-virtual { v0 }, Lorg/json/JSONArray;->length()I
    move-result v5
    if-ge v3, v5, :L8
    invoke-virtual { v0, v3 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v5
    const-string v6, "id"
    invoke-virtual { v5, v6 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v6
    const-string/jumbo v7, "value"
    invoke-virtual { v5, v7 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v5
    int-to-byte v5, v5
    const/4 v7, 1
    if-eq v6, v7, :L6
    const/4 v7, 2
    if-eq v6, v7, :L5
    const/4 v7, 3
    if-eq v6, v7, :L4
    const/4 v7, 4
    if-eq v6, v7, :L3
    const/16 v7, 12
    if-eq v6, v7, :L2
    goto :L7
  :L2
    sget v6, Lcom/baidu/trace/az;->c:I
    if-lt v5, v6, :L7
    move v4, v5
    goto :L7
  :L3
    sput-byte v5, Lcom/baidu/trace/ab;->s:B
    goto :L7
  :L4
    if-lt v5, p0, :L7
    const/16 v6, 128
    if-gt v5, v6, :L7
    sput-byte v5, Lcom/baidu/trace/ab;->r:B
    goto :L7
  :L5
    if-lt v5, v7, :L7
    move v2, v5
    goto :L7
  :L6
    if-lt v5, p0, :L7
    move v1, v5
  :L7
    add-int/lit8 v3, v3, 1
    goto :L1
  :L8
    sput-byte v1, Lcom/baidu/trace/ab;->p:B
    if-eqz v4, :L11
    if-eqz v2, :L11
    rem-int p0, v2, v4
    if-nez p0, :L11
    mul-int/lit16 p0, v4, 1000
    sput p0, Lcom/baidu/trace/az;->b:I
    sput-byte v4, Lcom/baidu/trace/ab;->w:B
    mul-int/lit16 p0, v2, 1000
    sput p0, Lcom/baidu/trace/bn;->i:I
    sput-byte v2, Lcom/baidu/trace/ab;->q:B
    invoke-static { }, Lcom/baidu/trace/bn;->d()V
  :L9
    return-void
  :L10
    move-exception p0
    throw p0
  :L11
    return-void
.end method
