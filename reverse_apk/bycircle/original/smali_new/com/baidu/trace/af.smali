.class final Lcom/baidu/trace/af;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private synthetic a:Landroid/content/Context;

.field private synthetic b:Landroid/os/Handler;

.field private synthetic c:Lcom/baidu/trace/api/fence/CreateFenceRequest;

.field private synthetic d:Lcom/baidu/trace/api/fence/OnFenceListener;

.field private synthetic e:Lcom/baidu/trace/IService;

.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/CreateFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;Lcom/baidu/trace/IService;)V
  .registers 6
    iput-object p1, p0, Lcom/baidu/trace/af;->a:Landroid/content/Context;
    iput-object p2, p0, Lcom/baidu/trace/af;->b:Landroid/os/Handler;
    iput-object p3, p0, Lcom/baidu/trace/af;->c:Lcom/baidu/trace/api/fence/CreateFenceRequest;
    iput-object p4, p0, Lcom/baidu/trace/af;->d:Lcom/baidu/trace/api/fence/OnFenceListener;
    iput-object p5, p0, Lcom/baidu/trace/af;->e:Lcom/baidu/trace/IService;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 6
    iget-object v0, p0, Lcom/baidu/trace/af;->a:Landroid/content/Context;
    iget-object v1, p0, Lcom/baidu/trace/af;->b:Landroid/os/Handler;
    iget-object v2, p0, Lcom/baidu/trace/af;->c:Lcom/baidu/trace/api/fence/CreateFenceRequest;
    invoke-virtual { v2 }, Lcom/baidu/trace/api/fence/CreateFenceRequest;->getTag()I
    move-result v2
    iget-object v3, p0, Lcom/baidu/trace/af;->c:Lcom/baidu/trace/api/fence/CreateFenceRequest;
    invoke-virtual { v3 }, Lcom/baidu/trace/api/fence/CreateFenceRequest;->getFence()Lcom/baidu/trace/api/fence/Fence;
    move-result-object v3
    iget-object v4, p0, Lcom/baidu/trace/af;->d:Lcom/baidu/trace/api/fence/OnFenceListener;
    invoke-static { v0, v1, v2, v3, v4 }, Lcom/baidu/trace/ae;->\u002d$$Nest$sma(Landroid/content/Context;Landroid/os/Handler;ILcom/baidu/trace/api/fence/Fence;Lcom/baidu/trace/api/fence/OnFenceListener;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L1
    iget-object v1, p0, Lcom/baidu/trace/af;->e:Lcom/baidu/trace/IService;
    if-nez v1, :L0
    goto :L1
  :L0
    iget-object v2, p0, Lcom/baidu/trace/af;->c:Lcom/baidu/trace/api/fence/CreateFenceRequest;
    invoke-virtual { v2 }, Lcom/baidu/trace/api/fence/CreateFenceRequest;->getFence()Lcom/baidu/trace/api/fence/Fence;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/baidu/trace/api/fence/Fence;->getFenceId()J
    move-result-wide v2
    const/4 v4, 0
    invoke-interface { v1, v4, v2, v3, v0 }, Lcom/baidu/trace/IService;->handleLocalFence(IJLjava/lang/String;)Z
  :L1
    return-void
.end method
