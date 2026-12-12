.class Lcom/baidu/lbsapi/auth/tracesdk/e;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field final synthetic a:Lcom/baidu/lbsapi/auth/tracesdk/d;

.method constructor <init>(Lcom/baidu/lbsapi/auth/tracesdk/d;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/e;->a:Lcom/baidu/lbsapi/auth/tracesdk/d;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "postWithHttps start Thread id = "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Thread;->getId()J
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    new-instance v0, Lcom/baidu/lbsapi/auth/tracesdk/h;
    iget-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/e;->a:Lcom/baidu/lbsapi/auth/tracesdk/d;
    invoke-static { v1 }, Lcom/baidu/lbsapi/auth/tracesdk/d;->a(Lcom/baidu/lbsapi/auth/tracesdk/d;)Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/baidu/lbsapi/auth/tracesdk/h;-><init>(Landroid/content/Context;)V
    iget-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/e;->a:Lcom/baidu/lbsapi/auth/tracesdk/d;
    invoke-static { v1 }, Lcom/baidu/lbsapi/auth/tracesdk/d;->b(Lcom/baidu/lbsapi/auth/tracesdk/d;)Ljava/util/HashMap;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidu/lbsapi/auth/tracesdk/h;->a(Ljava/util/HashMap;)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/e;->a:Lcom/baidu/lbsapi/auth/tracesdk/d;
    invoke-static { v1, v0 }, Lcom/baidu/lbsapi/auth/tracesdk/d;->a(Lcom/baidu/lbsapi/auth/tracesdk/d;Ljava/lang/String;)V
    return-void
.end method
