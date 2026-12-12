.class public final Lcom/baidu/trace/ao;
.super Ljava/lang/Object;

.field private a:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Long;",
      "Lcom/baidu/trace/api/fence/Fence;",
      ">;"
    }
  .end annotation
.end field

.field private b:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Long;",
      "Lcom/baidu/trace/api/fence/MonitoredStatus;",
      ">;"
    }
  .end annotation
.end field

.field private c:Lcom/baidu/trace/bu$a;

.method public constructor <init>(Landroid/content/Context;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 5
    const-string v0, "/data/data/"
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v1 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object v1, p0, Lcom/baidu/trace/ao;->a:Ljava/util/Map;
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v1 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object v1, p0, Lcom/baidu/trace/ao;->b:Ljava/util/Map;
  :L0
    new-instance v1, Ljava/io/File;
    invoke-static { p1 }, Lcom/baidu/trace/b/g;->b(Landroid/content/Context;)Ljava/lang/String;
    move-result-object p1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "/shared_prefs"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string v0, "fenceStatus.xml"
    invoke-direct { v1, p1, v0 }, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v1 }, Ljava/io/File;->exists()Z
    move-result p1
    if-eqz p1, :L1
    invoke-virtual { v1 }, Ljava/io/File;->delete()Z
  :L1
    return-void
.end method

.method private a(Lcom/baidu/trace/api/fence/CircleFence;Lcom/baidu/trace/bu$a;Lcom/baidu/trace/api/fence/MonitoredAction;Landroid/os/Handler;)V
  .catch Lorg/json/JSONException; { :L0 .. :L2 } :L3
  .registers 16
    const-string v0, "coord_type"
    const-string v1, "radius"
    const-string v2, "longitude"
    const-string v3, "latitude"
    const-string/jumbo v4, "time"
    new-instance v5, Lorg/json/JSONObject;
    invoke-direct { v5 }, Lorg/json/JSONObject;-><init>()V
    new-instance v6, Lorg/json/JSONObject;
    invoke-direct { v6 }, Lorg/json/JSONObject;-><init>()V
    new-instance v7, Lorg/json/JSONObject;
    invoke-direct { v7 }, Lorg/json/JSONObject;-><init>()V
  :L0
    const-string v8, "fence_id"
    invoke-virtual { p1 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceId()J
    move-result-wide v9
    invoke-virtual { v5, v8, v9, v10 }, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    const-string v8, "fence"
    invoke-virtual { p1 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceName()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v5, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v8, "monitored_person"
    invoke-virtual { p1 }, Lcom/baidu/trace/api/fence/CircleFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v5, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v8, "action"
    invoke-virtual { p3 }, Lcom/baidu/trace/api/fence/MonitoredAction;->name()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v5, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    invoke-static { }, Lcom/baidu/trace/b/g;->b()J
    move-result-wide v8
    invoke-virtual { v6, v4, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    invoke-virtual { p2 }, Lcom/baidu/trace/bu$a;->getLocation()Lcom/baidu/trace/model/LatLng;
    move-result-object v8
    iget-wide v8, v8, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-virtual { v6, v3, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    invoke-virtual { p2 }, Lcom/baidu/trace/bu$a;->getLocation()Lcom/baidu/trace/model/LatLng;
    move-result-object v8
    iget-wide v8, v8, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-virtual { v6, v2, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    invoke-virtual { p2 }, Lcom/baidu/trace/bu$a;->getRadius()D
    move-result-wide v8
    invoke-virtual { v6, v1, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    sget-object v8, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v8 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v6, v0, v8 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v8, "cur_point"
    invoke-virtual { v5, v8, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    iget-object v8, p0, Lcom/baidu/trace/ao;->c:Lcom/baidu/trace/bu$a;
    if-nez v8, :L1
    iput-object p2, p0, Lcom/baidu/trace/ao;->c:Lcom/baidu/trace/bu$a;
  :L1
    iget-object p2, p0, Lcom/baidu/trace/ao;->c:Lcom/baidu/trace/bu$a;
    invoke-virtual { p2 }, Lcom/baidu/trace/bu$a;->getLocTime()J
    move-result-wide v8
    invoke-virtual { v7, v4, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    iget-object p2, p0, Lcom/baidu/trace/ao;->c:Lcom/baidu/trace/bu$a;
    invoke-virtual { p2 }, Lcom/baidu/trace/bu$a;->getLocation()Lcom/baidu/trace/model/LatLng;
    move-result-object p2
    iget-wide v8, p2, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-virtual { v7, v3, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    iget-object p2, p0, Lcom/baidu/trace/ao;->c:Lcom/baidu/trace/bu$a;
    invoke-virtual { p2 }, Lcom/baidu/trace/bu$a;->getLocation()Lcom/baidu/trace/model/LatLng;
    move-result-object p2
    iget-wide v3, p2, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-virtual { v7, v2, v3, v4 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    iget-object p2, p0, Lcom/baidu/trace/ao;->c:Lcom/baidu/trace/bu$a;
    invoke-virtual { p2 }, Lcom/baidu/trace/bu$a;->getRadius()D
    move-result-wide v2
    invoke-virtual { v7, v1, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    sget-object p2, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { p2 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v7, v0, p2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string p2, "pre_point"
    invoke-virtual { v5, p2, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  :L2
    invoke-virtual { v6 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v7 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p1, p3, p2, v0 }, Lcom/baidu/trace/as;->a(Lcom/baidu/trace/api/fence/CircleFence;Lcom/baidu/trace/api/fence/MonitoredAction;Ljava/lang/String;Ljava/lang/String;)V
    const/16 p1, 163
    invoke-virtual { p4, p1 }, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;
    move-result-object p1
    invoke-virtual { v5 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object p2
    iput-object p2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;
    invoke-virtual { p4, p1 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
  :L3
    return-void
.end method

.method private b(JLcom/baidu/trace/api/fence/MonitoredStatus;)V
  .registers 6
    iget-object v0, p0, Lcom/baidu/trace/ao;->b:Ljava/util/Map;
    invoke-static { p1, p2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v1
    invoke-interface { v0, v1, p3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-static { p1, p2, p3 }, Lcom/baidu/trace/as;->a(JLcom/baidu/trace/api/fence/MonitoredStatus;)V
    return-void
.end method

.method protected final declared-synchronized a(J)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
  :L0
    iget-object v0, p0, Lcom/baidu/trace/ao;->a:Ljava/util/Map;
    invoke-static { p1, p2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method protected final declared-synchronized a(JLcom/baidu/trace/api/fence/Fence;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    monitor-enter p0
  :L0
    iget-object v0, p0, Lcom/baidu/trace/ao;->a:Ljava/util/Map;
    invoke-static { p1, p2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-interface { v0, p1, p3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method protected final declared-synchronized a(JLcom/baidu/trace/api/fence/MonitoredStatus;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    monitor-enter p0
  :L0
    iget-object v0, p0, Lcom/baidu/trace/ao;->b:Ljava/util/Map;
    invoke-static { p1, p2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-interface { v0, p1, p3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method protected final declared-synchronized a(Lcom/baidu/trace/bu$a;Landroid/os/Handler;)V
  .catchall { :L0 .. :L9 } :L10
  .catchall { :L11 .. :L12 } :L10
  .registers 11
    monitor-enter p0
  :L0
    iget-object v0, p0, Lcom/baidu/trace/ao;->a:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->values()Ljava/util/Collection;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L8
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/baidu/trace/api/fence/Fence;
    instance-of v2, v1, Lcom/baidu/trace/api/fence/CircleFence;
    if-eqz v2, :L1
    check-cast v1, Lcom/baidu/trace/api/fence/CircleFence;
    sget-object v2, Lcom/baidu/trace/ab;->c:Ljava/lang/String;
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/CircleFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/CircleFence;->getDenoise()I
    move-result v2
    if-lez v2, :L2
    invoke-virtual { p1 }, Lcom/baidu/trace/bu$a;->getRadius()D
    move-result-wide v2
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/CircleFence;->getDenoise()I
    move-result v4
    int-to-double v4, v4
    cmpl-double v2, v2, v4
    if-gtz v2, :L1
  :L2
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v2
    sget-object v3, Lcom/baidu/trace/api/fence/MonitoredStatus;->unknown:Lcom/baidu/trace/api/fence/MonitoredStatus;
    iget-object v4, p0, Lcom/baidu/trace/ao;->b:Ljava/util/Map;
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceId()J
    move-result-wide v5
    invoke-static { v5, v6 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v5
    invoke-interface { v4, v5 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L3
    iget-object v3, p0, Lcom/baidu/trace/ao;->b:Ljava/util/Map;
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceId()J
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v4
    invoke-interface { v3, v4 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/baidu/trace/api/fence/MonitoredStatus;
  :L3
    invoke-virtual { p1 }, Lcom/baidu/trace/bu$a;->getLocation()Lcom/baidu/trace/model/LatLng;
    move-result-object v4
    invoke-static { v2, v4 }, Lcom/baidu/trace/b/g;->a(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/LatLng;)D
    move-result-wide v4
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/CircleFence;->getRadius()D
    move-result-wide v6
    cmpl-double v2, v6, v4
    if-lez v2, :L6
    sget-object v2, Lcom/baidu/trace/api/fence/MonitoredStatus;->unknown:Lcom/baidu/trace/api/fence/MonitoredStatus;
    if-eq v2, v3, :L4
    sget-object v2, Lcom/baidu/trace/api/fence/MonitoredStatus;->out:Lcom/baidu/trace/api/fence/MonitoredStatus;
    if-ne v2, v3, :L1
  :L4
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceId()J
    move-result-wide v4
    sget-object v2, Lcom/baidu/trace/api/fence/MonitoredStatus;->in:Lcom/baidu/trace/api/fence/MonitoredStatus;
    invoke-direct { p0, v4, v5, v2 }, Lcom/baidu/trace/ao;->b(JLcom/baidu/trace/api/fence/MonitoredStatus;)V
    sget-object v2, Lcom/baidu/trace/api/fence/MonitoredStatus;->out:Lcom/baidu/trace/api/fence/MonitoredStatus;
    if-ne v2, v3, :L1
    sget-object v2, Lcom/baidu/trace/api/fence/MonitoredAction;->enter:Lcom/baidu/trace/api/fence/MonitoredAction;
  :L5
    invoke-direct { p0, v1, p1, v2, p2 }, Lcom/baidu/trace/ao;->a(Lcom/baidu/trace/api/fence/CircleFence;Lcom/baidu/trace/bu$a;Lcom/baidu/trace/api/fence/MonitoredAction;Landroid/os/Handler;)V
    goto/16 :L1
  :L6
    sget-object v2, Lcom/baidu/trace/api/fence/MonitoredStatus;->in:Lcom/baidu/trace/api/fence/MonitoredStatus;
    if-ne v2, v3, :L7
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceId()J
    move-result-wide v2
    sget-object v4, Lcom/baidu/trace/api/fence/MonitoredStatus;->out:Lcom/baidu/trace/api/fence/MonitoredStatus;
    invoke-direct { p0, v2, v3, v4 }, Lcom/baidu/trace/ao;->b(JLcom/baidu/trace/api/fence/MonitoredStatus;)V
    sget-object v2, Lcom/baidu/trace/api/fence/MonitoredAction;->exit:Lcom/baidu/trace/api/fence/MonitoredAction;
    goto :L5
  :L7
    sget-object v2, Lcom/baidu/trace/api/fence/MonitoredStatus;->unknown:Lcom/baidu/trace/api/fence/MonitoredStatus;
    if-ne v2, v3, :L1
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceId()J
    move-result-wide v1
    sget-object v3, Lcom/baidu/trace/api/fence/MonitoredStatus;->out:Lcom/baidu/trace/api/fence/MonitoredStatus;
    invoke-direct { p0, v1, v2, v3 }, Lcom/baidu/trace/ao;->b(JLcom/baidu/trace/api/fence/MonitoredStatus;)V
    goto/16 :L1
  :L8
    iput-object p1, p0, Lcom/baidu/trace/ao;->c:Lcom/baidu/trace/bu$a;
  :L9
    monitor-exit p0
    return-void
  :L10
    move-exception p1
  :L11
    monitor-exit p0
  :L12
    throw p1
.end method

.method protected final declared-synchronized a(Ljava/lang/String;Lcom/baidu/trace/model/LatLng;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Lcom/baidu/trace/model/LatLng;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/fence/MonitoredStatusInfo;",
      ">;)V"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 6
    monitor-enter p0
  :L0
    iget-object v0, p0, Lcom/baidu/trace/ao;->a:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->values()Ljava/util/Collection;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/baidu/trace/api/fence/Fence;
    invoke-static { v1, p1, p2, p3 }, Lcom/baidu/trace/am;->a(Lcom/baidu/trace/api/fence/Fence;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;Ljava/util/List;)V
  :L2
    goto :L1
  :L3
    monitor-exit p0
    return-void
  :L4
    move-exception p1
  :L5
    monitor-exit p0
  :L6
    throw p1
.end method

.method protected final declared-synchronized a()Z
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 2
    monitor-enter p0
  :L0
    iget-object v0, p0, Lcom/baidu/trace/ao;->a:Ljava/util/Map;
    if-eqz v0, :L3
    invoke-interface { v0 }, Ljava/util/Map;->isEmpty()Z
    move-result v0
  :L1
    if-eqz v0, :L2
    goto :L3
  :L2
    monitor-exit p0
    const/4 v0, 0
    return v0
  :L3
    monitor-exit p0
    const/4 v0, 1
    return v0
  :L4
    move-exception v0
  :L5
    monitor-exit p0
  :L6
    throw v0
.end method

.method protected final declared-synchronized b(J)Lcom/baidu/trace/api/fence/Fence;
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 4
    monitor-enter p0
  :L0
    iget-object v0, p0, Lcom/baidu/trace/ao;->a:Ljava/util/Map;
  :L1
    if-nez v0, :L2
    monitor-exit p0
    const/4 p1, 0
    return-object p1
  :L2
    invoke-static { p1, p2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/baidu/trace/api/fence/Fence;
  :L3
    monitor-exit p0
    return-object p1
  :L4
    move-exception p1
  :L5
    monitor-exit p0
  :L6
    throw p1
.end method

.method protected final declared-synchronized b()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/ao;->c()V
    const/4 v0, 0
    iput-object v0, p0, Lcom/baidu/trace/ao;->a:Ljava/util/Map;
    iput-object v0, p0, Lcom/baidu/trace/ao;->b:Ljava/util/Map;
  :L1
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method protected final declared-synchronized c()V
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 2
    monitor-enter p0
  :L0
    iget-object v0, p0, Lcom/baidu/trace/ao;->a:Ljava/util/Map;
    if-eqz v0, :L1
    invoke-interface { v0 }, Ljava/util/Map;->clear()V
  :L1
    iget-object v0, p0, Lcom/baidu/trace/ao;->b:Ljava/util/Map;
    if-eqz v0, :L2
    invoke-interface { v0 }, Ljava/util/Map;->clear()V
  :L2
    monitor-exit p0
    return-void
  :L3
    move-exception v0
  :L4
    monitor-exit p0
  :L5
    throw v0
.end method
