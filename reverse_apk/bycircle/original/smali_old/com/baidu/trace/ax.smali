.class final Lcom/baidu/trace/ax;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.method constructor <init>(Lcom/baidu/trace/LBSTraceService;)V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .registers 2
    const/4 v0, 0
    invoke-static { v0 }, Lcom/baidu/trace/as;->a(Z)V
    return-void
.end method
