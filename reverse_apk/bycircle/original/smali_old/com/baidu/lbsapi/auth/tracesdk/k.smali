.class Lcom/baidu/lbsapi/auth/tracesdk/k;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field final synthetic a:I

.field final synthetic b:Z

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Ljava/util/Hashtable;

.field final synthetic f:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;

.method constructor <init>(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;IZLjava/lang/String;Ljava/lang/String;Ljava/util/Hashtable;)V
  .registers 7
    iput-object p1, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->f:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    iput p2, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->a:I
    iput-boolean p3, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->b:Z
    iput-object p4, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->c:Ljava/lang/String;
    iput-object p5, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->d:Ljava/lang/String;
    iput-object p6, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->e:Ljava/util/Hashtable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 8
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "status = "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->a:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "; forced = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->b:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "checkAK = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->f:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    iget-object v2, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->c:Ljava/lang/String;
    invoke-static { v1, v2 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;Ljava/lang/String;)Z
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    iget v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->a:I
    const/16 v1, 601
    if-eq v0, v1, :L3
    iget-boolean v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->b:Z
    if-nez v1, :L3
    const/4 v1, -1
    if-eq v0, v1, :L3
    iget-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->f:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    iget-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->c:Ljava/lang/String;
    invoke-static { v0, v1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L3
  :L0
    const/16 v0, 602
    iget v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->a:I
    const/4 v2, 0
    if-ne v0, v1, :L2
    const-string v0, "authenticate wait "
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    invoke-static { }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d()Lcom/baidu/lbsapi/auth/tracesdk/n;
    move-result-object v0
    if-eqz v0, :L1
    invoke-static { }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->d()Lcom/baidu/lbsapi/auth/tracesdk/n;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/n;->b()V
  :L1
    iget-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->f:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    iget-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->c:Ljava/lang/String;
    invoke-static { v0, v2, v1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L2
    const-string v0, "authenticate else"
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->f:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    iget-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->c:Ljava/lang/String;
    invoke-static { v0, v2, v1 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;Ljava/lang/String;Ljava/lang/String;)V
    goto :L6
  :L3
    const-string v0, "authenticate sendAuthRequest"
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    invoke-static { }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->b()[Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L4
    invoke-static { }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->b()[Ljava/lang/String;
    move-result-object v0
    goto :L5
  :L4
    invoke-static { }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->c()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/c;->b(Landroid/content/Context;)[Ljava/lang/String;
    move-result-object v0
  :L5
    move-object v5, v0
    if-eqz v5, :L7
    array-length v0, v5
    const/4 v1, 1
    if-le v0, v1, :L7
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "authStrings.length:"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    array-length v1, v5
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    const-string v0, "more sha1 auth"
    invoke-static { v0 }, Lcom/baidu/lbsapi/auth/tracesdk/a;->a(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->f:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    iget-boolean v2, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->b:Z
    iget-object v3, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->d:Ljava/lang/String;
    iget-object v4, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->e:Ljava/util/Hashtable;
    iget-object v6, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->c:Ljava/lang/String;
    invoke-static/range { v1 .. v6 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;ZLjava/lang/String;Ljava/util/Hashtable;[Ljava/lang/String;Ljava/lang/String;)V
  :L6
    return-void
  :L7
    iget-object v0, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->f:Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;
    iget-boolean v1, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->b:Z
    iget-object v2, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->d:Ljava/lang/String;
    iget-object v3, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->e:Ljava/util/Hashtable;
    iget-object v4, p0, Lcom/baidu/lbsapi/auth/tracesdk/k;->c:Ljava/lang/String;
    invoke-static { v0, v1, v2, v3, v4 }, Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;->a(Lcom/baidu/lbsapi/auth/tracesdk/LBSAuthManager;ZLjava/lang/String;Ljava/util/Hashtable;Ljava/lang/String;)V
    return-void
.end method
