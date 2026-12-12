.class public Lcom/baidu/trace/b;
.super Ljava/lang/Object;
.implements Lcom/baidu/trace/b/i;

.field protected static a:B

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
  .catchall { :L4 .. :L5 } :L2
  .registers 4
    new-instance v0, Lcom/baidu/trace/a;
    invoke-direct { v0 }, Lcom/baidu/trace/a;-><init>()V
  :L0
    const-string v1, "operat_result"
    invoke-virtual { p1, v1 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p1
    int-to-byte p1, p1
    iput-byte p1, v0, Lcom/baidu/trace/a;->a:B
  :L1
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    move-result-object p1
    invoke-virtual { p1, v0 }, Lcom/baidu/trace/bm;->a(Lcom/baidu/trace/a;)V
    return-void
  :L2
    move-exception p1
    goto :L6
  :L3
    const/4 p1, 0
  :L4
    iput-byte p1, v0, Lcom/baidu/trace/a;->a:B
  :L5
    goto :L1
  :L6
    invoke-static { }, Lcom/baidu/trace/bm;->a()Lcom/baidu/trace/bm;
    move-result-object v1
    invoke-virtual { v1, v0 }, Lcom/baidu/trace/bm;->a(Lcom/baidu/trace/a;)V
    throw p1
.end method
