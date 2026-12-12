.class public final Lcom/baidu/trace/h;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/b/i;

.field protected static a:Ljava/lang/String;

.field protected static b:J

.field protected static c:Ljava/lang/String;

.field protected static d:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method protected static b()V
  .registers 1
    const/4 v0, 0
    sput-object v0, Lcom/baidu/trace/h;->a:Ljava/lang/String;
    sput-object v0, Lcom/baidu/trace/h;->c:Ljava/lang/String;
    sput-object v0, Lcom/baidu/trace/h;->d:Ljava/lang/String;
    return-void
.end method

.method public final a()V
  .registers 1
    return-void
.end method

.method public final a(Lorg/json/JSONObject;)V
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L4
  .registers 8
    const-string/jumbo v0, "token"
    const-string v1, "secret_key"
    const-string v2, "expire_time"
    const-string v3, "access_key"
    const/4 v4, 1
  :L0
    invoke-virtual { p1, v3 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L2
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L2
    invoke-virtual { p1, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L2
    invoke-virtual { p1, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v5
    if-nez v5, :L1
    goto :L2
  :L1
    invoke-virtual { p1, v3 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    sput-object v3, Lcom/baidu/trace/h;->a:Ljava/lang/String;
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v2
    sput-wide v2, Lcom/baidu/trace/h;->b:J
    invoke-virtual { p1, v1 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    sput-object v1, Lcom/baidu/trace/h;->c:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    sput-object p1, Lcom/baidu/trace/h;->d:Ljava/lang/String;
    invoke-static { }, Lcom/baidu/trace/j;->a()V
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    move-result-object p1
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/baidu/trace/bm;->a(I)V
    return-void
  :L2
    invoke-static { }, Lcom/baidu/trace/h;->b()V
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    move-result-object p1
    invoke-virtual { p1, v4 }, Lcom/baidu/trace/bm;->a(I)V
  :L3
    return-void
  :L4
    invoke-static { }, Lcom/baidu/trace/h;->b()V
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    move-result-object p1
    invoke-virtual { p1, v4 }, Lcom/baidu/trace/bm;->a(I)V
    return-void
.end method
