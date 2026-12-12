.class Lcom/baidu/lbsapi/auth/tracesdk/m;
.super Ljava/lang/Object;
.implements Lcom/baidu/lbsapi/auth/tracesdk/f$a;

.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;

.method constructor <init>(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;Ljava/lang/String;)V
  .registers 3
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/m;->b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    iput-object p2, p0, Lcom/baidu/lbsapi/auth/tracesdk/m;->a:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;)V
  .registers 2
    check-cast p1, Ljava/lang/String;
    invoke-virtual { p0, p1 }, Lcom/baidu/lbsapi/auth/tracesdk/m;->a(Ljava/lang/String;)V
    return-void
.end method

.method public a(Ljava/lang/String;)V
  .registers 4
    iget-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/m;->b:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    iget-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/m;->a:Ljava/lang/String;
    invoke-static { v0, p1, v1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method
