.class final Lcom/baidu/trace/aw;
.super Ljava/lang/Object;
.implements Landroid/content/ServiceConnection;

.field private synthetic a:Lcom/baidu/trace/LBSTraceClient;

.method constructor <init>(Lcom/baidu/trace/LBSTraceClient;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L6
  .catchall { :L0 .. :L1 } :L5
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L6
  .catchall { :L3 .. :L4 } :L5
  .catchall { :L7 .. :L8 } :L5
  .registers 7
    const-string p1, "register client listener failed, Exception : "
    iget-object v0, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-static { p2 }, Lcom/baidu/trace/IService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/baidu/trace/IService;
    move-result-object p2
    invoke-static { v0, p2 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fputd(Lcom/baidu/trace/LBSTraceClient;Lcom/baidu/trace/IService;)V
    const-string/jumbo p2, "\u6210\u529f"
    const/4 v0, 0
  :L0
    iget-object v1, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-static { v1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgete(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/LBSTraceClient$ClientListener;
    move-result-object v1
  :L1
    if-nez v1, :L3
    iget-object p1, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-static { p1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object p1
    if-eqz p1, :L2
    iget-object p1, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-static { p1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object p1
    invoke-interface { p1, v0, p2 }, Lcom/baidu/trace/model/OnTraceListener;->onBindServiceCallback(ILjava/lang/String;)V
  :L2
    return-void
  :L3
    iget-object v1, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-static { v1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgetd(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/IService;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-static { v2 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgete(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/LBSTraceClient$ClientListener;
    move-result-object v2
    invoke-interface { v1, v2 }, Lcom/baidu/trace/IService;->registerListener(Lcom/baidu/trace/IListener;)V
  :L4
    iget-object p1, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-static { p1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object p1
    if-eqz p1, :L9
    iget-object p1, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-static { p1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object p1
    invoke-interface { p1, v0, p2 }, Lcom/baidu/trace/model/OnTraceListener;->onBindServiceCallback(ILjava/lang/String;)V
    return-void
  :L5
    move-exception p1
    goto :L10
  :L6
    move-exception v1
  :L7
    new-instance v2, Ljava/io/StringWriter;
    invoke-direct { v2 }, Ljava/io/StringWriter;-><init>()V
    new-instance v3, Ljava/io/PrintWriter;
    invoke-direct { v3, v2 }, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    invoke-virtual { v1, v3 }, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V
    const-string v1, "BaiduTraceSDK"
    invoke-virtual { v2 }, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, p1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v1, p1 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;Ljava/lang/String;)V
    const/4 v0, 1
    const-string/jumbo p1, "\u5931\u8d25"
  :L8
    iget-object p2, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-static { p2 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object p2
    if-eqz p2, :L9
    iget-object p2, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-static { p2 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object p2
    invoke-interface { p2, v0, p1 }, Lcom/baidu/trace/model/OnTraceListener;->onBindServiceCallback(ILjava/lang/String;)V
  :L9
    return-void
  :L10
    iget-object v1, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-static { v1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v1
    if-eqz v1, :L11
    iget-object v1, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    invoke-static { v1 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v1
    invoke-interface { v1, v0, p2 }, Lcom/baidu/trace/model/OnTraceListener;->onBindServiceCallback(ILjava/lang/String;)V
  :L11
    throw p1
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
  .registers 3
    iget-object p1, p0, Lcom/baidu/trace/aw;->a:Lcom/baidu/trace/LBSTraceClient;
    const/4 v0, 0
    invoke-static { p1, v0 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fputd(Lcom/baidu/trace/LBSTraceClient;Lcom/baidu/trace/IService;)V
    return-void
.end method
