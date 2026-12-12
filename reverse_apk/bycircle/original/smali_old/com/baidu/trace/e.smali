.class final Lcom/baidu/trace/e;
.super Ljava/lang/Object;
.implements Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManagerListener;

.method constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final onAuthResult(ILjava/lang/String;)V
  .registers 3
    if-nez p1, :L0
    invoke-static { p2 }, Lcom/baidu/trace/av;->a(Ljava/lang/String;)V
  :L0
    return-void
.end method
