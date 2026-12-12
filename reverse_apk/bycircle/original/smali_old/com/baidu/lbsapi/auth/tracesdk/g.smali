.class Lcom/baidu/lbsapi/auth/tracesdk/g;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field final synthetic a:Lcom/baidu/lbsapi/auth/tracesdk/f;

.method constructor <init>(Lcom/baidu/lbsapi/auth/tracesdk/f;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/g;->a:Lcom/baidu/lbsapi/auth/tracesdk/f;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
    iget-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/g;->a:Lcom/baidu/lbsapi/auth/tracesdk/f;
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/f;->a(Lcom/baidu/lbsapi/auth/tracesdk/f;)Ljava/util/List;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/baidu/lbsapi/auth/tracesdk/f;->a(Lcom/baidu/lbsapi/auth/tracesdk/f;Ljava/util/List;)V
    return-void
.end method
