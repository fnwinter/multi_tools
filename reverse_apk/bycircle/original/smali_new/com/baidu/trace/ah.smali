.class final Lcom/baidu/trace/ah;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private synthetic a:Landroid/content/Context;

.field private synthetic b:Landroid/os/Handler;

.field private synthetic c:Lcom/baidu/trace/api/fence/DeleteFenceRequest;

.field private synthetic d:Lcom/baidu/trace/api/fence/OnFenceListener;

.field private synthetic e:Lcom/baidu/trace/IService;

.method constructor <init>(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/DeleteFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;Lcom/baidu/trace/IService;)V
  .registers 6
    iput-object p1, p0, Lcom/baidu/trace/ah;->a:Landroid/content/Context;
    iput-object p2, p0, Lcom/baidu/trace/ah;->b:Landroid/os/Handler;
    iput-object p3, p0, Lcom/baidu/trace/ah;->c:Lcom/baidu/trace/api/fence/DeleteFenceRequest;
    iput-object p4, p0, Lcom/baidu/trace/ah;->d:Lcom/baidu/trace/api/fence/OnFenceListener;
    iput-object p5, p0, Lcom/baidu/trace/ah;->e:Lcom/baidu/trace/IService;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L2
  .registers 7
    new-instance v0, Ljava/lang/StringBuffer;
    invoke-direct { v0 }, Ljava/lang/StringBuffer;-><init>()V
    iget-object v1, p0, Lcom/baidu/trace/ah;->a:Landroid/content/Context;
    iget-object v2, p0, Lcom/baidu/trace/ah;->b:Landroid/os/Handler;
    iget-object v3, p0, Lcom/baidu/trace/ah;->c:Lcom/baidu/trace/api/fence/DeleteFenceRequest;
    iget-object v4, p0, Lcom/baidu/trace/ah;->d:Lcom/baidu/trace/api/fence/OnFenceListener;
    invoke-static { v1, v2, v3, v0, v4 }, Lcom/baidu/trace/ae;->\u002d$$Nest$sma(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/DeleteFenceRequest;Ljava/lang/StringBuffer;Lcom/baidu/trace/api/fence/OnFenceListener;)Z
    move-result v1
    iget-object v2, p0, Lcom/baidu/trace/ah;->e:Lcom/baidu/trace/IService;
    if-eqz v2, :L2
    iget-object v2, p0, Lcom/baidu/trace/ah;->c:Lcom/baidu/trace/api/fence/DeleteFenceRequest;
    invoke-virtual { v2 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getFenceIds()Ljava/util/List;
    move-result-object v2
    if-eqz v2, :L0
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L0
    goto :L2
  :L0
    iget-object v2, p0, Lcom/baidu/trace/ah;->c:Lcom/baidu/trace/api/fence/DeleteFenceRequest;
    invoke-virtual { v2 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getFenceIds()Ljava/util/List;
    move-result-object v2
    const-wide/16 v3, 0
    if-eqz v2, :L1
    iget-object v1, p0, Lcom/baidu/trace/ah;->e:Lcom/baidu/trace/IService;
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->length()I
    move-result v2
    add-int/lit8 v2, v2, -1
    const/4 v5, 0
    invoke-virtual { v0, v5, v2 }, Ljava/lang/StringBuffer;->substring(II)Ljava/lang/String;
    move-result-object v0
    const/4 v2, 2
    invoke-interface { v1, v2, v3, v4, v0 }, Lcom/baidu/trace/IService;->handleLocalFence(IJLjava/lang/String;)Z
    return-void
  :L1
    if-eqz v1, :L2
    iget-object v0, p0, Lcom/baidu/trace/ah;->e:Lcom/baidu/trace/IService;
    const/4 v1, 3
    const/4 v2, 0
    invoke-interface { v0, v1, v3, v4, v2 }, Lcom/baidu/trace/IService;->handleLocalFence(IJLjava/lang/String;)Z
  :L2
    return-void
.end method
