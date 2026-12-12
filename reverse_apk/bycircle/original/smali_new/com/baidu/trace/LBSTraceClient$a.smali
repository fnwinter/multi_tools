.class final Lcom/baidu/trace/LBSTraceClient$a;
.super Landroid/os/Handler;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/LBSTraceClient;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "a"
.end annotation

.field private a:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/baidu/trace/LBSTraceClient;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Lcom/baidu/trace/LBSTraceClient;)V
  .registers 3
    invoke-direct { p0 }, Landroid/os/Handler;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceClient$a;->a:Ljava/lang/ref/WeakReference;
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceClient$a;->a:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)V
  .catch Ljava/lang/Exception; { :L15 .. :L18 } :L20
  .catchall { :L15 .. :L18 } :L19
  .catchall { :L21 .. :L22 } :L19
  .catch Ljava/lang/Exception; { :L27 .. :L50 } :L50
  .registers 19
    move-object/from16 v0, p1
    const-string v1, "longitude"
    const-string v2, "coord_type"
    const-string v3, "latitude"
    const-string v4, "create_time"
    const-string v5, "monitored_person"
    const-string v6, "fence"
    const-string v7, "fence_id"
    const-string v8, "action"
    const-string/jumbo v9, "unbind and stop LBSTraceService failed, Exception : "
    invoke-super/range { p0 .. p1 }, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V
    move-object/from16 v10, p0
    iget-object v11, v10, Lcom/baidu/trace/LBSTraceClient$a;->a:Ljava/lang/ref/WeakReference;
    invoke-virtual { v11 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v11
    check-cast v11, Lcom/baidu/trace/LBSTraceClient;
    if-nez v11, :L0
    const-string v0, "LBSTraceClient instance is null"
    invoke-static { v0 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;)V
    return-void
  :L0
    iget v12, v0, Landroid/os/Message;->what:I
    const/16 v13, 18
    if-eq v12, v13, :L57
    const/16 v13, 19
    if-eq v12, v13, :L56
    const/16 v13, 22
    if-eq v12, v13, :L55
    const/16 v13, 25
    if-eq v12, v13, :L54
    const/16 v13, 27
    if-eq v12, v13, :L53
    const/16 v13, 124
    const-string/jumbo v14, "\u6210\u529f"
    if-eq v12, v13, :L52
    const/16 v13, 152
    const-string/jumbo v15, "\u670d\u52a1\u505c\u6b62\u5931\u8d25"
    if-eq v12, v13, :L51
    const/16 v13, 162
    const-string/jumbo v10, "time"
    move-object/from16 v16, v2
    const/4 v2, 1
    if-eq v12, v13, :L25
    const/16 v1, 10000
    if-eq v12, v1, :L24
    const/16 v1, 142
    if-eq v12, v1, :L15
    const/16 v3, 143
    if-eq v12, v3, :L15
    const/16 v1, 171
    if-eq v12, v1, :L14
    const/16 v1, 172
    const-string/jumbo v3, "\u5931\u8d25"
    if-eq v12, v1, :L13
    const/16 v1, 181
    const-string/jumbo v4, "\u670d\u52a1\u6b63\u5728\u505c\u6b62"
    if-eq v12, v1, :L12
    const/16 v1, 182
    if-eq v12, v1, :L11
    const/16 v1, 191
    if-eq v12, v1, :L10
    const/16 v0, 192
    if-eq v12, v0, :L9
    const/16 v0, 1241
    const/16 v1, 10001
    if-eq v12, v0, :L8
    const/16 v0, 1242
    if-eq v12, v0, :L7
    packed-switch v12, :L59
    goto/16 :L58
  :L1
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/4 v1, 0
    invoke-interface { v0, v1, v14 }, Lcom/baidu/trace/model/OnTraceListener;->onStopGatherCallback(ILjava/lang/String;)V
    return-void
  :L2
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/16 v1, 13001
    const-string/jumbo v2, "\u91c7\u96c6\u505c\u6b62\u5931\u8d25"
    invoke-interface { v0, v1, v2 }, Lcom/baidu/trace/model/OnTraceListener;->onStopGatherCallback(ILjava/lang/String;)V
    return-void
  :L3
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/16 v1, 13003
    const-string/jumbo v2, "\u91c7\u96c6\u5df2\u505c\u6b62"
    invoke-interface { v0, v1, v2 }, Lcom/baidu/trace/model/OnTraceListener;->onStopGatherCallback(ILjava/lang/String;)V
    return-void
  :L4
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/16 v1, 12003
    const-string/jumbo v2, "\u91c7\u96c6\u5df2\u5f00\u542f"
    invoke-interface { v0, v1, v2 }, Lcom/baidu/trace/model/OnTraceListener;->onStartGatherCallback(ILjava/lang/String;)V
    return-void
  :L5
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/16 v1, 12001
    const-string/jumbo v2, "\u91c7\u96c6\u5f00\u542f\u5931\u8d25"
    invoke-interface { v0, v1, v2 }, Lcom/baidu/trace/model/OnTraceListener;->onStartGatherCallback(ILjava/lang/String;)V
    return-void
  :L6
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/4 v1, 0
    invoke-interface { v0, v1, v14 }, Lcom/baidu/trace/model/OnTraceListener;->onStartGatherCallback(ILjava/lang/String;)V
    return-void
  :L7
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const-string/jumbo v2, "\u670d\u52a1\u5f00\u542f\u5931\u8d25\uff0centity\u6570\u91cf\u8d85\u9650"
    invoke-interface { v0, v1, v2 }, Lcom/baidu/trace/model/OnTraceListener;->onStartTraceCallback(ILjava/lang/String;)V
    return-void
  :L8
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const-string/jumbo v2, "\u670d\u52a1\u5f00\u542f\u5931\u8d25"
    invoke-interface { v0, v1, v2 }, Lcom/baidu/trace/model/OnTraceListener;->onStartTraceCallback(ILjava/lang/String;)V
    return-void
  :L9
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/4 v1, 0
    invoke-interface { v0, v2, v3, v1, v1 }, Lcom/baidu/trace/model/OnTraceListener;->onTraceDataUploadCallBack(ILjava/lang/String;II)V
    return-void
  :L10
    const/4 v1, 0
    invoke-virtual { v0 }, Landroid/os/Message;->getData()Landroid/os/Bundle;
    move-result-object v0
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v2
    if-eqz v2, :L58
    if-eqz v0, :L58
    const-string v2, "length"
    invoke-virtual { v0, v2 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v10 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v0
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v3
    invoke-interface { v3, v1, v14, v2, v0 }, Lcom/baidu/trace/model/OnTraceListener;->onTraceDataUploadCallBack(ILjava/lang/String;II)V
    return-void
  :L11
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/16 v1, 11003
    invoke-interface { v0, v1, v4 }, Lcom/baidu/trace/model/OnTraceListener;->onStopTraceCallback(ILjava/lang/String;)V
    return-void
  :L12
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/16 v1, 10007
    invoke-interface { v0, v1, v4 }, Lcom/baidu/trace/model/OnTraceListener;->onStartTraceCallback(ILjava/lang/String;)V
    return-void
  :L13
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    invoke-interface { v0, v2, v3 }, Lcom/baidu/trace/model/OnTraceListener;->onInitBOSCallback(ILjava/lang/String;)V
    return-void
  :L14
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/4 v1, 0
    invoke-interface { v0, v1, v14 }, Lcom/baidu/trace/model/OnTraceListener;->onInitBOSCallback(ILjava/lang/String;)V
    return-void
  :L15
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgetd(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/IService;
    move-result-object v2
    invoke-interface { v2 }, Lcom/baidu/trace/IService;->unregisterListener()V
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgetb(Lcom/baidu/trace/LBSTraceClient;)Landroid/content/Context;
    move-result-object v2
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgetn(Lcom/baidu/trace/LBSTraceClient;)Landroid/content/ServiceConnection;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgetb(Lcom/baidu/trace/LBSTraceClient;)Landroid/content/Context;
    move-result-object v2
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgetc(Lcom/baidu/trace/LBSTraceClient;)Landroid/content/Intent;
    move-result-object v3
    invoke-virtual { v2, v3 }, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v2
    if-eqz v2, :L17
    iget v0, v0, Landroid/os/Message;->what:I
    if-ne v1, v0, :L16
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/4 v1, 0
    invoke-interface { v0, v1, v14 }, Lcom/baidu/trace/model/OnTraceListener;->onStopTraceCallback(ILjava/lang/String;)V
    goto :L17
  :L16
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const-string/jumbo v1, "\u670d\u52a1\u505c\u6b62\u6210\u529f\uff0c\u8fd8\u6709\u672a\u4e0a\u4f20\u7684\u7f13\u5b58\u8f68\u8ff9"
    const/16 v2, 11004
    invoke-interface { v0, v2, v1 }, Lcom/baidu/trace/model/OnTraceListener;->onStopTraceCallback(ILjava/lang/String;)V
  :L17
    const/4 v0, 0
    invoke-static { v11, v0 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fputd(Lcom/baidu/trace/LBSTraceClient;Lcom/baidu/trace/IService;)V
  :L18
    invoke-static { }, Lcom/baidu/trace/b/j;->a()V
    return-void
  :L19
    move-exception v0
    goto :L23
  :L20
    move-exception v0
  :L21
    new-instance v1, Ljava/io/StringWriter;
    invoke-direct { v1 }, Ljava/io/StringWriter;-><init>()V
    new-instance v2, Ljava/io/PrintWriter;
    invoke-direct { v2, v1 }, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    invoke-virtual { v0, v2 }, Ljava/lang/Exception;->printStackTrace(Ljava/io/PrintWriter;)V
    invoke-virtual { v1 }, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v9 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;)V
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L22
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/16 v1, 11001
    invoke-interface { v0, v1, v15 }, Lcom/baidu/trace/model/OnTraceListener;->onStopTraceCallback(ILjava/lang/String;)V
  :L22
    invoke-static { }, Lcom/baidu/trace/b/j;->a()V
    goto/16 :L58
  :L23
    invoke-static { }, Lcom/baidu/trace/b/j;->a()V
    throw v0
  :L24
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const-string/jumbo v2, "\u8bf7\u6c42\u53d1\u9001\u5931\u8d25"
    invoke-interface { v0, v1, v2 }, Lcom/baidu/trace/model/OnTraceListener;->onStartTraceCallback(ILjava/lang/String;)V
    return-void
  :L25
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v9
    if-nez v9, :L26
    goto/16 :L58
  :L26
    iget v9, v0, Landroid/os/Message;->arg1:I
    int-to-byte v9, v9
    iget-object v0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;
    check-cast v0, Ljava/lang/String;
    new-instance v12, Lcom/baidu/trace/model/PushMessage;
    invoke-direct { v12 }, Lcom/baidu/trace/model/PushMessage;-><init>()V
    new-instance v13, Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;
    invoke-direct { v13 }, Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;-><init>()V
  :L27
    new-instance v14, Lorg/json/JSONObject;
    invoke-direct { v14, v0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v14, v7 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L28
    move-object v0, v3
    invoke-virtual { v14, v7 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v2
    invoke-virtual { v13, v2, v3 }, Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;->setFenceId(J)V
    goto :L29
  :L28
    move-object v0, v3
  :L29
    invoke-virtual { v14, v6 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L30
    invoke-virtual { v14, v6 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v13, v2 }, Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;->setFenceName(Ljava/lang/String;)V
  :L30
    invoke-virtual { v14, v5 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L31
    invoke-virtual { v14, v5 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v13, v2 }, Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;->setMonitoredPerson(Ljava/lang/String;)V
  :L31
    invoke-virtual { v14, v8 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    const/4 v3, 2
    const/4 v5, 4
    const/4 v6, 3
    if-eqz v2, :L36
    if-ne v6, v9, :L35
    invoke-virtual { v14, v8 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    const/4 v7, 1
    if-eq v2, v7, :L34
    if-eq v2, v3, :L32
    goto :L36
  :L32
    sget-object v2, Lcom/baidu/trace/api/fence/MonitoredAction;->exit:Lcom/baidu/trace/api/fence/MonitoredAction;
  :L33
    invoke-virtual { v13, v2 }, Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;->setMonitoredAction(Lcom/baidu/trace/api/fence/MonitoredAction;)V
    goto :L36
  :L34
    sget-object v2, Lcom/baidu/trace/api/fence/MonitoredAction;->enter:Lcom/baidu/trace/api/fence/MonitoredAction;
    goto :L33
  :L35
    if-ne v5, v9, :L36
    invoke-virtual { v14, v8 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lcom/baidu/trace/api/fence/MonitoredAction;->valueOf(Ljava/lang/String;)Lcom/baidu/trace/api/fence/MonitoredAction;
    move-result-object v2
    goto :L33
  :L36
    new-instance v2, Lcom/baidu/trace/api/fence/AlarmPoint;
    invoke-direct { v2 }, Lcom/baidu/trace/api/fence/AlarmPoint;-><init>()V
    new-instance v7, Lcom/baidu/trace/api/fence/AlarmPoint;
    invoke-direct { v7 }, Lcom/baidu/trace/api/fence/AlarmPoint;-><init>()V
    invoke-virtual { v14, v10 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :L37
    invoke-virtual { v14, v10 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v5
    invoke-virtual { v2, v5, v6 }, Lcom/baidu/trace/api/fence/AlarmPoint;->setLocTime(J)V
  :L37
    invoke-virtual { v14, v4 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L38
    invoke-virtual { v14, v4 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v4
    invoke-virtual { v2, v4, v5 }, Lcom/baidu/trace/api/fence/AlarmPoint;->setCreateTime(J)V
  :L38
    invoke-virtual { v14, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L39
    invoke-virtual { v14, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L39
    new-instance v4, Lcom/baidu/trace/model/LatLng;
    invoke-virtual { v14, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v5
    invoke-virtual { v14, v1 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v0
    invoke-direct { v4, v5, v6, v0, v1 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    invoke-virtual { v2, v4 }, Lcom/baidu/trace/api/fence/AlarmPoint;->setLocation(Lcom/baidu/trace/model/LatLng;)V
  :L39
    move-object/from16 v0, v16
    invoke-virtual { v14, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L44
    sget-object v1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v14, v0 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v0
    const/4 v4, 1
    if-eq v0, v4, :L42
    if-eq v0, v3, :L41
    const/4 v8, 3
    if-eq v0, v8, :L40
    goto :L43
  :L40
    sget-object v1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    goto :L43
  :L41
    sget-object v1, Lcom/baidu/trace/model/CoordType;->gcj02:Lcom/baidu/trace/model/CoordType;
    goto :L43
  :L42
    sget-object v1, Lcom/baidu/trace/model/CoordType;->wgs84:Lcom/baidu/trace/model/CoordType;
  :L43
    invoke-virtual { v2, v1 }, Lcom/baidu/trace/api/fence/AlarmPoint;->setCoordType(Lcom/baidu/trace/model/CoordType;)V
  :L44
    const-string v0, "radius"
    invoke-virtual { v14, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L45
    const-string v0, "radius"
    invoke-virtual { v14, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v0
    invoke-virtual { v2, v0, v1 }, Lcom/baidu/trace/api/fence/AlarmPoint;->setRadius(D)V
  :L45
    const-string v0, "cur_point"
    invoke-virtual { v14, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L46
    const-string v0, "cur_point"
    invoke-virtual { v14, v0 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v0
    sget-object v1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    const-class v3, Ljava/lang/String;
    invoke-static { v0, v1, v2, v3 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/AlarmPoint;Ljava/lang/Class;)V
  :L46
    invoke-virtual { v13, v2 }, Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;->setCurrentPoint(Lcom/baidu/trace/api/fence/AlarmPoint;)V
    const-string v0, "pre_point"
    invoke-virtual { v14, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L50
    const-string v0, "pre_point"
    invoke-virtual { v14, v0 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v0
    const/4 v8, 3
    if-ne v8, v9, :L48
    sget-object v1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    const-class v2, Ljava/lang/Integer;
  :L47
    invoke-static { v0, v1, v7, v2 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/AlarmPoint;Ljava/lang/Class;)V
    goto :L49
  :L48
    const/4 v1, 4
    if-ne v1, v9, :L49
    sget-object v1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    const-class v2, Ljava/lang/String;
    goto :L47
  :L49
    invoke-virtual { v13, v7 }, Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;->setPrePoint(Lcom/baidu/trace/api/fence/AlarmPoint;)V
  :L50
    invoke-virtual { v12, v13 }, Lcom/baidu/trace/model/PushMessage;->setFenceAlarmPushInfo(Lcom/baidu/trace/api/fence/FenceAlarmPushInfo;)V
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    invoke-interface { v0, v9, v12 }, Lcom/baidu/trace/model/OnTraceListener;->onPushCallback(BLcom/baidu/trace/model/PushMessage;)V
    return-void
  :L51
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/16 v1, 11001
    invoke-interface { v0, v1, v15 }, Lcom/baidu/trace/model/OnTraceListener;->onStopTraceCallback(ILjava/lang/String;)V
    return-void
  :L52
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/4 v1, 0
    invoke-interface { v0, v1, v14 }, Lcom/baidu/trace/model/OnTraceListener;->onStartTraceCallback(ILjava/lang/String;)V
    return-void
  :L53
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/16 v1, 11002
    const-string/jumbo v2, "\u670d\u52a1\u672a\u5f00\u542f"
    invoke-interface { v0, v1, v2 }, Lcom/baidu/trace/model/OnTraceListener;->onStopTraceCallback(ILjava/lang/String;)V
    return-void
  :L54
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/16 v1, 10006
    const-string/jumbo v2, "\u670d\u52a1\u5df2\u5f00\u542f"
    invoke-interface { v0, v1, v2 }, Lcom/baidu/trace/model/OnTraceListener;->onStartTraceCallback(ILjava/lang/String;)V
    return-void
  :L55
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/16 v1, 10005
    const-string/jumbo v2, "\u670d\u52a1\u6b63\u5728\u5f00\u542f"
    invoke-interface { v0, v1, v2 }, Lcom/baidu/trace/model/OnTraceListener;->onStartTraceCallback(ILjava/lang/String;)V
    return-void
  :L56
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/16 v1, 10004
    const-string/jumbo v2, "\u7f51\u7edc\u672a\u5f00\u542f"
    invoke-interface { v0, v1, v2 }, Lcom/baidu/trace/model/OnTraceListener;->onStartTraceCallback(ILjava/lang/String;)V
    return-void
  :L57
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    if-eqz v0, :L58
    invoke-static { v11 }, Lcom/baidu/trace/LBSTraceClient;->\u002d$$Nest$fgeth(Lcom/baidu/trace/LBSTraceClient;)Lcom/baidu/trace/model/OnTraceListener;
    move-result-object v0
    const/16 v1, 10003
    const-string/jumbo v2, "\u7f51\u7edc\u8fde\u63a5\u5931\u8d25"
    invoke-interface { v0, v1, v2 }, Lcom/baidu/trace/model/OnTraceListener;->onStartTraceCallback(ILjava/lang/String;)V
  :L58
    return-void
  :L59
  .packed-switch 52
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
  .end packed-switch
.end method
