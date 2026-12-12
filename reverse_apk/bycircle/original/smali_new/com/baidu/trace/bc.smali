.class final Lcom/baidu/trace/bc;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private synthetic a:Landroid/content/Context;

.field private synthetic b:Lcom/baidu/trace/az;

.method constructor <init>(Lcom/baidu/trace/az;Landroid/content/Context;)V
  .registers 3
    iput-object p1, p0, Lcom/baidu/trace/bc;->b:Lcom/baidu/trace/az;
    iput-object p2, p0, Lcom/baidu/trace/bc;->a:Landroid/content/Context;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final run()V
  .registers 4
    iget-object v0, p0, Lcom/baidu/trace/bc;->b:Lcom/baidu/trace/az;
    invoke-static { v0 }, Lcom/baidu/trace/az;->\u002d$$Nest$fgetj(Lcom/baidu/trace/az;)Lcom/baidu/trace/ap;
    move-result-object v0
    if-nez v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/bc;->b:Lcom/baidu/trace/az;
    new-instance v1, Lcom/baidu/trace/ap;
    iget-object v2, p0, Lcom/baidu/trace/bc;->a:Landroid/content/Context;
    invoke-direct { v1, v2 }, Lcom/baidu/trace/ap;-><init>(Landroid/content/Context;)V
    invoke-static { v0, v1 }, Lcom/baidu/trace/az;->\u002d$$Nest$fputj(Lcom/baidu/trace/az;Lcom/baidu/trace/ap;)V
  :L0
    iget-object v0, p0, Lcom/baidu/trace/bc;->a:Landroid/content/Context;
    invoke-static { v0 }, Lcom/baidu/trace/b/g;->d(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/baidu/trace/bc;->b:Lcom/baidu/trace/az;
    invoke-static { v0 }, Lcom/baidu/trace/az;->\u002d$$Nest$fgetj(Lcom/baidu/trace/az;)Lcom/baidu/trace/ap;
    move-result-object v0
    const/16 v1, 2000
    invoke-virtual { v0, v1 }, Lcom/baidu/trace/ap;->a(I)Z
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/baidu/trace/bc;->b:Lcom/baidu/trace/az;
    invoke-virtual { v0 }, Lcom/baidu/trace/az;->e()V
    return-void
  :L1
    const-string v0, "BaiduTraceSDK"
    const-string v1, "Need ACCESS_FINE_LOCATION permission to get gps information"
    invoke-static { v0, v1 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;Ljava/lang/String;)V
    iget-object v0, p0, Lcom/baidu/trace/bc;->b:Lcom/baidu/trace/az;
    invoke-virtual { v0 }, Lcom/baidu/trace/az;->d()V
    sget v0, Lcom/baidu/trace/ap;->a:I
    const/4 v1, 3
    if-eq v1, v0, :L2
    iget-object v0, p0, Lcom/baidu/trace/bc;->b:Lcom/baidu/trace/az;
    invoke-static { v0 }, Lcom/baidu/trace/az;->\u002d$$Nest$fgetj(Lcom/baidu/trace/az;)Lcom/baidu/trace/ap;
    move-result-object v0
    const-string/jumbo v2, "\u672a\u6388\u4e88GPS\u5b9a\u4f4d\u6240\u9700\u6743\u9650"
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/ap;->a(ILjava/lang/String;)V
  :L2
    return-void
.end method
