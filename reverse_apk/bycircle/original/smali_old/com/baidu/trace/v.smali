.class public Lcom/baidu/trace/v;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/b/i;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final a()V
  .registers 1
    return-void
.end method

.method public final a(Lorg/json/JSONObject;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    const/4 v0, 0
    sput v0, Lcom/baidu/trace/bi;->a:I
    new-instance v1, Lcom/baidu/trace/t;
    invoke-direct { v1 }, Lcom/baidu/trace/t;-><init>()V
  :L0
    const-string v2, "operat_result"
    invoke-virtual { p1, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p1
    int-to-byte p1, p1
    iput-byte p1, v1, Lcom/baidu/trace/t;->a:B
  :L1
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    move-result-object p1
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/bm;->a(Lcom/baidu/trace/t;)V
    return-void
  :L2
    move-exception p1
    goto :L5
  :L3
    iput-byte v0, v1, Lcom/baidu/trace/t;->a:B
  :L4
    goto :L1
  :L5
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    move-result-object v0
    invoke-virtual { v0, v1 }, Lcom/baidu/trace/bm;->a(Lcom/baidu/trace/t;)V
    throw p1
.end method
