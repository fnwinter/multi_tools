.class Lcom/baidu/trace/LBSTraceService$a;
.super Landroid/os/Handler;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/LBSTraceService;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "a"
.end annotation

.field private a:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/baidu/trace/LBSTraceService;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Lcom/baidu/trace/LBSTraceService;)V
  .registers 3
    invoke-direct { p0 }, Landroid/os/Handler;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService$a;->a:Ljava/lang/ref/WeakReference;
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService$a;->a:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .registers 5
    invoke-super { p0, p1 }, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService$a;->a:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/LBSTraceService;
    if-nez v0, :L0
    return-void
  :L0
    iget v1, p1, Landroid/os/Message;->what:I
    const/4 v2, 1
    if-eq v1, v2, :L15
    const/4 v2, 4
    if-eq v1, v2, :L14
    const/16 v2, 19
    if-eq v1, v2, :L13
    const/16 v2, 141
    if-eq v1, v2, :L12
    const/16 v2, 161
    if-eq v1, v2, :L11
    const/16 v2, 163
    if-eq v1, v2, :L10
    const/16 v2, 23
    if-eq v1, v2, :L9
    const/16 v2, 24
    if-eq v1, v2, :L8
    const/16 v2, 191
    if-eq v1, v2, :L6
    const/16 v2, 192
    if-eq v1, v2, :L6
    packed-switch v1, :L16
    goto :L7
  :L1
    iget p1, p1, Landroid/os/Message;->arg1:I
    invoke-static { v0, p1 }, Lcom/baidu/trace/LBSTraceService;->\u002d$$Nest$mg(Lcom/baidu/trace/LBSTraceService;I)V
    return-void
  :L2
    invoke-static { v0 }, Lcom/baidu/trace/LBSTraceService;->\u002d$$Nest$fgetg(Lcom/baidu/trace/LBSTraceService;)Z
    move-result p1
    if-eqz p1, :L7
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result p1
    const/4 v1, 0
    const/16 v2, 18
    invoke-virtual { v0, v2, p1, v1 }, Lcom/baidu/trace/LBSTraceService;->a(SILcom/baidu/trace/b/h$a;)Z
    return-void
  :L3
    iget p1, p1, Landroid/os/Message;->arg1:I
    invoke-virtual { v0, p1 }, Lcom/baidu/trace/LBSTraceService;->a(I)V
    return-void
  :L4
    invoke-virtual { v0 }, Lcom/baidu/trace/LBSTraceService;->c()V
    return-void
  :L5
    invoke-virtual { v0 }, Lcom/baidu/trace/LBSTraceService;->b()V
    return-void
  :L6
    iget v1, p1, Landroid/os/Message;->arg1:I
    invoke-virtual { p1 }, Landroid/os/Message;->getData()Landroid/os/Bundle;
    move-result-object p1
    invoke-virtual { v0, v1, p1 }, Lcom/baidu/trace/LBSTraceService;->a(ILandroid/os/Bundle;)V
  :L7
    return-void
  :L8
    invoke-virtual { v0 }, Lcom/baidu/trace/LBSTraceService;->i()V
    return-void
  :L9
    invoke-virtual { v0 }, Lcom/baidu/trace/LBSTraceService;->g()V
    return-void
  :L10
    invoke-virtual { v0, p1 }, Lcom/baidu/trace/LBSTraceService;->b(Landroid/os/Message;)V
    return-void
  :L11
    invoke-virtual { v0, p1 }, Lcom/baidu/trace/LBSTraceService;->a(Landroid/os/Message;)V
    return-void
  :L12
    iget p1, p1, Landroid/os/Message;->arg1:I
    invoke-virtual { v0, p1 }, Lcom/baidu/trace/LBSTraceService;->e(I)V
    return-void
  :L13
    invoke-virtual { v0 }, Lcom/baidu/trace/LBSTraceService;->e()V
    return-void
  :L14
    invoke-virtual { v0 }, Lcom/baidu/trace/LBSTraceService;->d()V
    return-void
  :L15
    invoke-virtual { v0 }, Lcom/baidu/trace/LBSTraceService;->a()V
    return-void
  :L16
  .packed-switch 28
    :L5
    :L4
    :L3
    :L2
    :L1
  .end packed-switch
.end method
