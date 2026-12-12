.class Lcom/baidu/trace/LBSTraceService$ServiceBinder;
.super Lcom/baidu/trace/IService$Stub;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/LBSTraceService;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ServiceBinder"
.end annotation

.field private service:Ljava/lang/ref/WeakReference;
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
    invoke-direct { p0 }, Lcom/baidu/trace/IService$Stub;-><init>()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method public getTraceStatus()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { v0 }, Lcom/baidu/trace/LBSTraceService;->h()I
    move-result v0
    return v0
.end method

.method public handleExtendedOperate(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 5
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceService;
    invoke-static { p1 }, Lcom/baidu/trace/LBSTraceService;->\u002d$$Nest$fgetg(Lcom/baidu/trace/LBSTraceService;)Z
    move-result p1
    if-eqz p1, :L0
    invoke-static { }, Lcom/baidu/trace/h;->b()V
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceService;
    invoke-static { }, Lcom/baidu/trace/b/g;->a()I
    move-result v0
    const/4 v1, 0
    const/16 v2, 18
    invoke-virtual { p1, v2, v0, v1 }, Lcom/baidu/trace/LBSTraceService;->a(SILcom/baidu/trace/b/h$a;)Z
  :L0
    return-void
.end method

.method public handleLocalFence(IJLjava/lang/String;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L2 .. :L4 } :L7
  .catch Lorg/json/JSONException; { :L5 .. :L7 } :L7
  .registers 20
    move/from16 v0, p1
    move-wide/from16 v9, p2
    move-object v11, p0
    move-object/from16 v1, p4
    iget-object v2, v11, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { v2 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/baidu/trace/LBSTraceService;
    invoke-static { v2 }, Lcom/baidu/trace/LBSTraceService;->\u002d$$Nest$fgete(Lcom/baidu/trace/LBSTraceService;)Landroid/content/Context;
    move-result-object v2
    const-string v3, "com.baidu.trace_fence_status"
    const/4 v12, 0
    invoke-virtual { v2, v3, v12 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v2
    invoke-interface { v2 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v13
    if-eqz v0, :L6
    const/4 v2, 1
    if-eq v0, v2, :L5
    const/4 v2, 2
    if-eq v0, v2, :L1
    const/4 v1, 3
    if-eq v0, v1, :L0
    goto/16 :L7
  :L0
    sget-object v0, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    if-eqz v0, :L7
    sget-object v0, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    invoke-virtual { v0 }, Lcom/baidu/trace/ao;->c()V
    invoke-interface { v13 }, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;
    invoke-interface { v13 }, Landroid/content/SharedPreferences$Editor;->apply()V
    goto :L7
  :L1
    sget-object v0, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    if-eqz v0, :L7
    const-string v0, ","
    invoke-virtual { v1, v0 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
  :L2
    array-length v1, v0
    move v2, v12
  :L3
    if-ge v2, v1, :L7
    aget-object v3, v0, v2
    sget-object v4, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    invoke-static { v3 }, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/Long;->longValue()J
    move-result-wide v5
    invoke-virtual { v4, v5, v6 }, Lcom/baidu/trace/ao;->a(J)V
    invoke-interface { v13, v3 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface { v13 }, Landroid/content/SharedPreferences$Editor;->apply()V
  :L4
    add-int/lit8 v2, v2, 1
    goto :L3
  :L5
    new-instance v14, Lorg/json/JSONObject;
    invoke-direct { v14, v1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    sget-object v8, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const-wide/16 v5, 0
    const/4 v7, 0
    move-wide/from16 v0, p2
    invoke-static/range { v0 .. v8 }, Lcom/baidu/trace/api/fence/CircleFence;->buildLocalFence(JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/CircleFence;
    move-result-object v0
    invoke-static { v14, v0 }, Lcom/baidu/trace/am;->a(Lorg/json/JSONObject;Lcom/baidu/trace/api/fence/CircleFence;)V
    sget-object v1, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    if-eqz v1, :L7
    sget-object v1, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    invoke-virtual { v1, v9, v10, v0 }, Lcom/baidu/trace/ao;->a(JLcom/baidu/trace/api/fence/Fence;)V
    invoke-static/range { p2 .. p3 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v0
    invoke-interface { v13, v0 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface { v13 }, Landroid/content/SharedPreferences$Editor;->apply()V
    goto :L7
  :L6
    new-instance v13, Lorg/json/JSONObject;
    invoke-direct { v13, v1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    sget-object v8, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    const-wide/16 v5, 0
    const/4 v7, 0
    move-wide/from16 v0, p2
    invoke-static/range { v0 .. v8 }, Lcom/baidu/trace/api/fence/CircleFence;->buildLocalFence(JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/CircleFence;
    move-result-object v0
    invoke-static { v13, v0 }, Lcom/baidu/trace/am;->a(Lorg/json/JSONObject;Lcom/baidu/trace/api/fence/CircleFence;)V
    sget-object v1, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    if-eqz v1, :L7
    sget-object v1, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    invoke-virtual { v1, v9, v10, v0 }, Lcom/baidu/trace/ao;->a(JLcom/baidu/trace/api/fence/Fence;)V
  :L7
    return v12
.end method

.method public queryRealTimeLoc(Lcom/baidu/trace/model/TraceLocation;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public registerListener(Lcom/baidu/trace/IListener;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { v0, p1 }, Lcom/baidu/trace/LBSTraceService;->setClientListener(Lcom/baidu/trace/IListener;)V
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/LBSTraceService;
    invoke-static { v0 }, Lcom/baidu/trace/LBSTraceService;->\u002d$$Nest$fgeti(Lcom/baidu/trace/LBSTraceService;)Z
    move-result v0
    if-eqz v0, :L0
    const/16 v0, 19
    invoke-interface { p1, v0 }, Lcom/baidu/trace/IListener;->startTraceCallback(I)V
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceService;
    const/4 v0, 0
    invoke-static { p1, v0 }, Lcom/baidu/trace/LBSTraceService;->\u002d$$Nest$fputi(Lcom/baidu/trace/LBSTraceService;Z)V
  :L0
    return-void
.end method

.method public setCacheSize(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { v0, p1 }, Lcom/baidu/trace/LBSTraceService;->b(I)Z
    move-result p1
    return p1
.end method

.method public setInterval(II)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 4
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { v0, p1, p2 }, Lcom/baidu/trace/LBSTraceService;->a(II)V
    const/4 p1, 1
    return p1
.end method

.method public setLocTimeOffset(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { v0, p1 }, Lcom/baidu/trace/LBSTraceService;->c(I)Z
    move-result p1
    return p1
.end method

.method public setLocationMode(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { v0, p1 }, Lcom/baidu/trace/LBSTraceService;->d(I)Z
    move-result p1
    return p1
.end method

.method public setProtocolType(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    if-nez p1, :L0
    sget-object p1, Lcom/baidu/trace/model/ProtocolType;->HTTP:Lcom/baidu/trace/model/ProtocolType;
    goto :L1
  :L0
    sget-object p1, Lcom/baidu/trace/model/ProtocolType;->HTTPS:Lcom/baidu/trace/model/ProtocolType;
  :L1
    sput-object p1, Lcom/baidu/trace/b/a;->b:Lcom/baidu/trace/model/ProtocolType;
    const/4 p1, 1
    return p1
.end method

.method public startGather()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/LBSTraceService;
    invoke-static { v0 }, Lcom/baidu/trace/LBSTraceService;->\u002d$$Nest$mk(Lcom/baidu/trace/LBSTraceService;)I
    move-result v0
    return v0
.end method

.method public stopGather()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/LBSTraceService;
    invoke-static { v0 }, Lcom/baidu/trace/LBSTraceService;->\u002d$$Nest$ml(Lcom/baidu/trace/LBSTraceService;)I
    move-result v0
    return v0
.end method

.method public stopTrace(JLjava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .catch Landroid/os/RemoteException; { :L0 .. :L1 } :L1
  .registers 4
  :L0
    iget-object p1, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/LBSTraceService;
    invoke-virtual { p1 }, Lcom/baidu/trace/LBSTraceService;->f()V
  :L1
    return-void
.end method

.method public unregisterListener()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/os/RemoteException;
    }
  .end annotation
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/LBSTraceService$ServiceBinder;->service:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/LBSTraceService;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/baidu/trace/LBSTraceService;->setClientListener(Lcom/baidu/trace/IListener;)V
    return-void
.end method
