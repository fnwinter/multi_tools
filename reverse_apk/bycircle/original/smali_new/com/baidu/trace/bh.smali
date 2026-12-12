.class public Lcom/baidu/trace/bh;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/b/i;

.field protected static a:B

.field protected static b:I

.field protected static c:[B

.field protected static d:B

.field protected static e:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 32
    new-array v0, v0, [B
    sput-object v0, Lcom/baidu/trace/bh;->c:[B
    return-void
.end method

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final a()V
  .registers 4
    invoke-static { }, Lcom/baidu/trace/TraceJniInterface;->a()Lcom/baidu/trace/TraceJniInterface;
    move-result-object v0
    sget v1, Lcom/baidu/trace/bh;->b:I
    sget-byte v2, Lcom/baidu/trace/bh;->a:B
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/TraceJniInterface;->setPushResult(IB)V
    return-void
.end method

.method public final a(Lorg/json/JSONObject;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .registers 6
    new-instance v0, Lcom/baidu/trace/bl;
    invoke-direct { v0 }, Lcom/baidu/trace/bl;-><init>()V
  :L0
    const-string v1, "ak"
    invoke-virtual { p1, v1 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lcom/baidu/trace/bl;->a:Ljava/lang/String;
    const-string v1, "msg_flag"
    invoke-virtual { p1, v1 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v1
    iput v1, v0, Lcom/baidu/trace/bl;->b:I
    const-string v1, "info_type"
    invoke-virtual { p1, v1 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v1
    int-to-byte v1, v1
    iput-byte v1, v0, Lcom/baidu/trace/bl;->c:B
    const-string v1, "info_content"
    invoke-virtual { p1, v1 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    iput-object v1, v0, Lcom/baidu/trace/bl;->d:Ljava/lang/String;
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    move-result-object v1
    const-string/jumbo v2, "time_flag"
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v2
    invoke-virtual { v1, v0, v2, v3 }, Lcom/baidu/trace/bm;->a(Lcom/baidu/trace/bl;J)V
  :L1
    return-void
  :L2
    move-exception p1
    throw p1
  :L3
    return-void
.end method
