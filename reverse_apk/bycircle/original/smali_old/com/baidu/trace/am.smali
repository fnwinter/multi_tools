.class public Lcom/baidu/trace/am;
.super Ljava/lang/Object;

.field public a:Z

.field public b:J

.field public c:B

.field public d:S

.field public e:B

.field public f:S

.field public g:S

.field public h:I

.field public i:I

.method public constructor <init>()V
  .registers 4
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/am;->a:Z
    const-wide/16 v1, 0
    iput-wide v1, p0, Lcom/baidu/trace/am;->b:J
    iput-byte v0, p0, Lcom/baidu/trace/am;->c:B
    iput-short v0, p0, Lcom/baidu/trace/am;->d:S
    iput-byte v0, p0, Lcom/baidu/trace/am;->e:B
    iput-short v0, p0, Lcom/baidu/trace/am;->f:S
    iput-short v0, p0, Lcom/baidu/trace/am;->g:S
    iput v0, p0, Lcom/baidu/trace/am;->h:I
    iput v0, p0, Lcom/baidu/trace/am;->i:I
    return-void
.end method

.method protected static a(Ljava/util/List;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 4
    new-instance v0, Ljava/lang/StringBuffer;
    invoke-direct { v0 }, Ljava/lang/StringBuffer;-><init>()V
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Long;
    if-eqz v1, :L0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, ","
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L0
  :L1
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L2
    const-string p0, ""
    return-object p0
  :L2
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->length()I
    move-result p0
    add-int/lit8 p0, p0, -1
    const/4 v1, 0
    invoke-virtual { v0, v1, p0 }, Ljava/lang/StringBuffer;->substring(II)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method protected static a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 5
    new-instance v0, Lcom/baidu/trace/an;
    invoke-direct { v0, p0, p3, p2 }, Lcom/baidu/trace/an;-><init>(ILcom/baidu/trace/api/fence/OnFenceListener;Lcom/baidu/trace/model/BaseResponse;)V
    invoke-virtual { p1, v0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/fence/CircleFence;Ljava/lang/StringBuffer;Ljava/lang/StringBuffer;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 10
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0 }, Lorg/json/JSONObject;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v1
    iget-wide v1, v1, Lcom/baidu/trace/model/LatLng;->latitude:D
    const-string v3, "latitude"
    invoke-virtual { v0, v3, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v1
    iget-wide v1, v1, Lcom/baidu/trace/model/LatLng;->longitude:D
    const-string v3, "longitude"
    invoke-virtual { v0, v3, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1 }, Lorg/json/JSONObject;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/CircleFence;->getRadius()D
    move-result-wide v2
    const-string v4, "radius"
    invoke-virtual { v1, v4, v2, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    const-string v2, "center"
    invoke-virtual { v1, v2, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    invoke-virtual { v1 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p2, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    if-eqz p1, :L0
    new-instance p2, Lorg/json/JSONObject;
    invoke-direct { p2 }, Lorg/json/JSONObject;-><init>()V
    const-string v1, "fenceName"
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceName()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { p2, v1, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "monitoredPerson"
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/CircleFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { p2, v1, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "coordType"
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/CircleFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v3
    invoke-virtual { p2, v1, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v1, "denoise"
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/CircleFence;->getDenoise()I
    move-result v3
    invoke-virtual { p2, v1, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    const-class v1, Lcom/baidu/trace/api/fence/CircleFence;
    const-string v1, "CircleFence"
    const-string v3, "fenceShape"
    invoke-virtual { p2, v3, v1 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/CircleFence;->getRadius()D
    move-result-wide v5
    invoke-virtual { p2, v4, v5, v6 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    invoke-virtual { p2, v2, v0 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    invoke-virtual { p2 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L0
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/fence/Fence;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/baidu/trace/api/fence/Fence;",
      "Ljava/lang/String;",
      "Lcom/baidu/trace/model/LatLng;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/fence/MonitoredStatusInfo;",
      ">;)V"
    }
  .end annotation
  .registers 9
    instance-of v0, p0, Lcom/baidu/trace/api/fence/CircleFence;
    if-eqz v0, :L2
    move-object v0, p0
    check-cast v0, Lcom/baidu/trace/api/fence/CircleFence;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/Fence;->getFenceId()J
    move-result-wide v1
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L2
    new-instance p0, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;
    invoke-direct { p0 }, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;-><init>()V
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object p1
    invoke-static { p1, p2 }, Lcom/baidu/trace/b/g;->a(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/LatLng;)D
    move-result-wide p1
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getRadius()D
    move-result-wide v3
    cmpl-double p1, v3, p1
    if-lez p1, :L0
    sget-object p1, Lcom/baidu/trace/api/fence/MonitoredStatus;->in:Lcom/baidu/trace/api/fence/MonitoredStatus;
    goto :L1
  :L0
    sget-object p1, Lcom/baidu/trace/api/fence/MonitoredStatus;->out:Lcom/baidu/trace/api/fence/MonitoredStatus;
  :L1
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->setMonitoredStatus(Lcom/baidu/trace/api/fence/MonitoredStatus;)V
    invoke-virtual { p0, v1, v2 }, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->setFenceId(J)V
    invoke-interface { p3, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    return-void
.end method

.method public static a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .catch Ljava/lang/Exception; { :L27 .. :L35 } :L37
  .catchall { :L27 .. :L35 } :L36
  .registers 22
    move/from16 v0, p3
    move-object/from16 v9, p4
    move-object/from16 v10, p5
    const-string v8, "district_list"
    const-string v11, "district"
    const-string v12, "shape"
    const-string v13, "fence_name"
    const-string v14, "fence_id"
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/model/BaseRequest;->getTag()I
    move-result v2
    sget-object v1, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    packed-switch p1, :L39
    goto/16 :L38
  :L0
    new-instance v1, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-direct { v1, v2, v0, v9, v3 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    if-eqz p2, :L1
    invoke-static { v9, v1 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;)V
  :L1
    invoke-interface { v10, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onListMonitoredPersonCallback(Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;)V
    goto/16 :L38
  :L2
    new-instance v1, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-direct { v1, v2, v0, v9, v3 }, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    if-eqz p2, :L3
    invoke-static { v9, v1 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
  :L3
    invoke-interface { v10, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onDeleteMonitoredPersonCallback(Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;)V
    return-void
  :L4
    new-instance v1, Lcom/baidu/trace/api/fence/AddMonitoredPersonResponse;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-direct { v1, v2, v0, v9, v3 }, Lcom/baidu/trace/api/fence/AddMonitoredPersonResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    if-eqz p2, :L5
    invoke-static { v9, v1 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
  :L5
    invoke-interface { v10, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onAddMonitoredPersonCallback(Lcom/baidu/trace/api/fence/AddMonitoredPersonResponse;)V
    return-void
  :L6
    new-instance v1, Lcom/baidu/trace/api/fence/HistoryAlarmResponse;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-direct { v1, v2, v0, v9, v3 }, Lcom/baidu/trace/api/fence/HistoryAlarmResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    if-eqz p2, :L7
    move-object/from16 v0, p0
    check-cast v0, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v0
    invoke-static { v9, v0, v1 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/HistoryAlarmResponse;)V
  :L7
    invoke-interface { v10, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onHistoryAlarmCallback(Lcom/baidu/trace/api/fence/HistoryAlarmResponse;)V
    return-void
  :L8
    new-instance v1, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-direct { v1, v2, v0, v9, v3 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    if-eqz p2, :L9
    invoke-static { v9, v1 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)V
  :L9
    invoke-interface { v10, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onMonitoredStatusByLocationCallback(Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;)V
    return-void
  :L10
    new-instance v1, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-direct { v1, v2, v0, v9, v3 }, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    if-eqz p2, :L11
    invoke-static { v9, v1 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)V
  :L11
    invoke-interface { v10, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onMonitoredStatusCallback(Lcom/baidu/trace/api/fence/MonitoredStatusResponse;)V
    return-void
  :L12
    new-instance v1, Lcom/baidu/trace/api/fence/FenceListResponse;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-direct { v1, v2, v0, v9, v3 }, Lcom/baidu/trace/api/fence/FenceListResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    if-eqz p2, :L13
    move-object/from16 v0, p0
    check-cast v0, Lcom/baidu/trace/api/fence/FenceListRequest;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v0
    invoke-static { v9, v0, v1 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/FenceListResponse;)V
  :L13
    invoke-interface { v10, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onFenceListCallback(Lcom/baidu/trace/api/fence/FenceListResponse;)V
    return-void
  :L14
    new-instance v1, Lcom/baidu/trace/api/fence/DeleteFenceResponse;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-direct { v1, v2, v0, v9, v3 }, Lcom/baidu/trace/api/fence/DeleteFenceResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    if-eqz p2, :L15
    invoke-static { v9, v1 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/api/fence/DeleteFenceResponse;)V
  :L15
    invoke-interface { v10, v1 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onDeleteFenceCallback(Lcom/baidu/trace/api/fence/DeleteFenceResponse;)V
    return-void
  :L16
    move-object/from16 v1, p0
    check-cast v1, Lcom/baidu/trace/api/fence/UpdateFenceRequest;
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->getFence()Lcom/baidu/trace/api/fence/Fence;
    move-result-object v11
    invoke-virtual { v11 }, Lcom/baidu/trace/api/fence/Fence;->getFenceName()Ljava/lang/String;
    move-result-object v7
    new-instance v12, Lcom/baidu/trace/api/fence/UpdateFenceResponse;
    invoke-virtual { v11 }, Lcom/baidu/trace/api/fence/Fence;->getFenceId()J
    move-result-wide v5
    sget-object v8, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    move-object v1, v12
    move/from16 v3, p3
    move-object/from16 v4, p4
    invoke-direct/range { v1 .. v8 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;-><init>(IILjava/lang/String;JLjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    sget-object v0, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    instance-of v1, v11, Lcom/baidu/trace/api/fence/CircleFence;
    if-eqz v1, :L17
    sget-object v0, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    goto :L20
  :L17
    instance-of v1, v11, Lcom/baidu/trace/api/fence/PolygonFence;
    if-eqz v1, :L18
    sget-object v0, Lcom/baidu/trace/api/fence/FenceShape;->polygon:Lcom/baidu/trace/api/fence/FenceShape;
    goto :L20
  :L18
    instance-of v1, v11, Lcom/baidu/trace/api/fence/PolylineFence;
    if-eqz v1, :L19
    sget-object v0, Lcom/baidu/trace/api/fence/FenceShape;->polyline:Lcom/baidu/trace/api/fence/FenceShape;
    goto :L20
  :L19
    instance-of v1, v11, Lcom/baidu/trace/api/fence/DistrictFence;
    if-eqz v1, :L20
    sget-object v0, Lcom/baidu/trace/api/fence/FenceShape;->district:Lcom/baidu/trace/api/fence/FenceShape;
  :L20
    invoke-virtual { v12, v0 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setFenceShape(Lcom/baidu/trace/api/fence/FenceShape;)V
    if-eqz p2, :L21
    invoke-static { v9, v12 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/api/fence/UpdateFenceResponse;)V
  :L21
    invoke-interface { v10, v12 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onUpdateFenceCallback(Lcom/baidu/trace/api/fence/UpdateFenceResponse;)V
    return-void
  :L22
    move-object/from16 v3, p0
    check-cast v3, Lcom/baidu/trace/api/fence/CreateFenceRequest;
    invoke-virtual { v3 }, Lcom/baidu/trace/api/fence/CreateFenceRequest;->getFence()Lcom/baidu/trace/api/fence/Fence;
    move-result-object v3
    instance-of v4, v3, Lcom/baidu/trace/api/fence/PolygonFence;
    if-eqz v4, :L24
    sget-object v1, Lcom/baidu/trace/api/fence/FenceShape;->polygon:Lcom/baidu/trace/api/fence/FenceShape;
  :L23
    move-object v6, v1
    goto :L26
  :L24
    instance-of v4, v3, Lcom/baidu/trace/api/fence/PolylineFence;
    if-eqz v4, :L25
    sget-object v1, Lcom/baidu/trace/api/fence/FenceShape;->polyline:Lcom/baidu/trace/api/fence/FenceShape;
    goto :L23
  :L25
    instance-of v4, v3, Lcom/baidu/trace/api/fence/DistrictFence;
    if-eqz v4, :L23
    sget-object v1, Lcom/baidu/trace/api/fence/FenceShape;->district:Lcom/baidu/trace/api/fence/FenceShape;
    goto :L23
  :L26
    invoke-virtual { v3 }, Lcom/baidu/trace/api/fence/Fence;->getFenceName()Ljava/lang/String;
    move-result-object v5
    new-instance v15, Lcom/baidu/trace/api/fence/CreateFenceResponse;
    sget-object v7, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    move-object v1, v15
    move/from16 v3, p3
    move-object/from16 v4, p4
    invoke-direct/range { v1 .. v7 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;-><init>(IILjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/api/fence/FenceShape;Lcom/baidu/trace/api/fence/FenceType;)V
    if-eqz p2, :L37
  :L27
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0, v9 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-static { v9, v15 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v1
    if-nez v1, :L28
    goto :L37
  :L28
    invoke-virtual { v0, v14 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L29
    invoke-virtual { v0, v14 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v1
    invoke-virtual { v15, v1, v2 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;->setFenceId(J)V
  :L29
    invoke-virtual { v0, v13 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L30
    invoke-virtual { v0, v13 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v15, v1 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;->setFenceName(Ljava/lang/String;)V
  :L30
    invoke-virtual { v0, v12 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L31
    const-class v1, Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v0, v12 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static { v1, v2 }, Lcom/baidu/trace/api/fence/FenceShape;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v1
    check-cast v1, Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v15, v1 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;->setFenceShape(Lcom/baidu/trace/api/fence/FenceShape;)V
  :L31
    invoke-virtual { v0, v11 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L32
    invoke-virtual { v0, v11 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v15, v1 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;->setDistrict(Ljava/lang/String;)V
  :L32
    invoke-virtual { v0, v8 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L37
    invoke-virtual { v0, v8 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v0
    invoke-virtual { v0 }, Lorg/json/JSONArray;->length()I
    move-result v1
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    const/4 v3, 0
  :L33
    if-ge v3, v1, :L34
    invoke-virtual { v0, v3 }, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;
    move-result-object v4
    invoke-interface { v2, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v3, v3, 1
    goto :L33
  :L34
    invoke-virtual { v15, v2 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;->setDistrictList(Ljava/util/List;)V
  :L35
    goto :L37
  :L36
    move-exception v0
    throw v0
  :L37
    invoke-interface { v10, v15 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onCreateFenceCallback(Lcom/baidu/trace/api/fence/CreateFenceResponse;)V
  :L38
    return-void
  :L39
  .packed-switch 1
    :L22
    :L16
    :L14
    :L12
    :L10
    :L8
    :L6
    :L4
    :L2
    :L0
  .end packed-switch
.end method

.method protected static a(Lorg/json/JSONObject;Lcom/baidu/trace/api/fence/CircleFence;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 5
    const-string v0, "fenceName"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/baidu/trace/api/fence/CircleFence;->setFenceName(Ljava/lang/String;)V
  :L0
    const-string v0, "monitoredPerson"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L1
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/baidu/trace/api/fence/CircleFence;->setMonitoredPerson(Ljava/lang/String;)V
  :L1
    const-string v0, "denoise"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L2
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/baidu/trace/api/fence/CircleFence;->setDenoise(I)V
  :L2
    const-string v0, "radius"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L3
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v0
    invoke-virtual { p1, v0, v1 }, Lcom/baidu/trace/api/fence/CircleFence;->setRadius(D)V
  :L3
    const-string v0, "center"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L5
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object p0
    new-instance v0, Lcom/baidu/trace/model/LatLng;
    invoke-direct { v0 }, Lcom/baidu/trace/model/LatLng;-><init>()V
    const-string v1, "latitude"
    invoke-virtual { p0, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L4
    invoke-virtual { p0, v1 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v1
    iput-wide v1, v0, Lcom/baidu/trace/model/LatLng;->latitude:D
    const-string v1, "longitude"
    invoke-virtual { p0, v1 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v1
    iput-wide v1, v0, Lcom/baidu/trace/model/LatLng;->longitude:D
  :L4
    invoke-virtual { p1, v0 }, Lcom/baidu/trace/api/fence/CircleFence;->setCenter(Lcom/baidu/trace/model/LatLng;)V
  :L5
    return-void
.end method

.method protected static a(DLjava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
  .registers 6
    const-wide/16 v0, 0
    cmpg-double p0, p0, v0
    if-gez p0, :L0
    const/4 p0, 2
    invoke-virtual { p3, p0 }, Lcom/baidu/trace/model/BaseResponse;->setStatus(I)V
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string/jumbo p1, "\u53c2\u6570\u9519\u8bef"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p3, p0 }, Lcom/baidu/trace/model/BaseResponse;->setMessage(Ljava/lang/String;)V
    const/4 p0, 0
    return p0
  :L0
    const/4 p0, 1
    return p0
.end method

.method protected static a(Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
  .registers 3
    invoke-static { p0 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 2
    invoke-virtual { p2, p0 }, Lcom/baidu/trace/model/BaseResponse;->setStatus(I)V
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string/jumbo p1, "\u53c2\u6570\u9519\u8bef"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p2, p0 }, Lcom/baidu/trace/model/BaseResponse;->setMessage(Ljava/lang/String;)V
    const/4 p0, 0
    return p0
.end method

.method protected static b(Ljava/util/List;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/model/LatLng;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 6
    new-instance v0, Ljava/lang/StringBuffer;
    invoke-direct { v0 }, Ljava/lang/StringBuffer;-><init>()V
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/baidu/trace/model/LatLng;
    iget-wide v2, v1, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    move-result-object v2
    const-string v3, ","
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    iget-wide v3, v1, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-virtual { v2, v3, v4 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, ";"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L0
  :L1
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L2
    const-string p0, ""
    return-object p0
  :L2
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->length()I
    move-result p0
    add-int/lit8 p0, p0, -1
    const/4 v1, 0
    invoke-virtual { v0, v1, p0 }, Ljava/lang/StringBuffer;->substring(II)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method
