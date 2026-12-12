.class public Lcom/baidu/trace/ae;
.super Ljava/lang/Object;

.field public a:B

.field public b:B

.field public c:B

.field public d:B

.field public e:B

.field public f:B

.field public g:B

.field public h:B

.field public i:B

.field public j:B

.field public k:B

.method static bridge synthetic \u002d$$Nest$sma(Landroid/content/Context;Landroid/os/Handler;ILcom/baidu/trace/api/fence/Fence;Lcom/baidu/trace/api/fence/OnFenceListener;)Ljava/lang/String;
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/baidu/trace/ae;->a(Landroid/content/Context;Landroid/os/Handler;ILcom/baidu/trace/api/fence/Fence;Lcom/baidu/trace/api/fence/OnFenceListener;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$sma(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/UpdateFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)Ljava/lang/String;
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/baidu/trace/ae;->a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/UpdateFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static bridge synthetic \u002d$$Nest$sma(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/DeleteFenceRequest;Ljava/lang/StringBuffer;Lcom/baidu/trace/api/fence/OnFenceListener;)Z
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/baidu/trace/ae;->a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/DeleteFenceRequest;Ljava/lang/StringBuffer;Lcom/baidu/trace/api/fence/OnFenceListener;)Z
    move-result p0
    return p0
.end method

.method static bridge synthetic \u002d$$Nest$smb(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/FenceListRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/baidu/trace/ae;->b(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/FenceListRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$smb(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/HistoryAlarmRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/baidu/trace/ae;->b(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/HistoryAlarmRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$smb(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/baidu/trace/ae;->b(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
.end method

.method static bridge synthetic \u002d$$Nest$smb(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/MonitoredStatusRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 4
    invoke-static { p0, p1, p2, p3 }, Lcom/baidu/trace/ae;->b(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/MonitoredStatusRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static a(Landroid/content/Context;Landroid/os/Handler;ILcom/baidu/trace/api/fence/Fence;Lcom/baidu/trace/api/fence/OnFenceListener;)Ljava/lang/String;
  .catch Lorg/json/JSONException; { :L10 .. :L11 } :L12
  .registers 22
    move-object/from16 v0, p1
    move-object/from16 v1, p4
    const-string/jumbo v2, "\u521b\u5efa\u672c\u5730\u56f4\u680f\u5931\u8d25"
    new-instance v3, Lcom/baidu/trace/api/fence/CreateFenceResponse;
    const-string/jumbo v4, "\u6210\u529f"
    sget-object v5, Lcom/baidu/trace/api/fence/FenceType;->local:Lcom/baidu/trace/api/fence/FenceType;
    const/4 v6, 0
    move/from16 v7, p2
    invoke-direct { v3, v7, v6, v4, v5 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    const/4 v4, 2
    const/4 v5, 0
    const/4 v7, 1
    if-nez p3, :L2
    invoke-virtual { v3, v4 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;->setStatus(I)V
    const-string v2, "fence\u53c2\u6570\u9519\u8bef"
  :L0
    invoke-virtual { v3, v2 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;->setMessage(Ljava/lang/String;)V
  :L1
    invoke-static { v7, v0, v3, v1 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-object v5
  :L2
    move-object/from16 v8, p3
    check-cast v8, Lcom/baidu/trace/api/fence/CircleFence;
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceName()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v3, v9 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;->setFenceName(Ljava/lang/String;)V
    sget-object v9, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v3, v9 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;->setFenceShape(Lcom/baidu/trace/api/fence/FenceShape;)V
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v9
    invoke-static { v9 }, Lcom/baidu/trace/b/g;->a(Lcom/baidu/trace/model/LatLng;)Z
    move-result v9
    const-string v10, "center\u53c2\u6570\u9519\u8bef"
    if-eqz v9, :L6
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v9
    if-eqz v9, :L8
    sget-object v9, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v11
    if-eq v9, v11, :L8
    sget-object v9, Lcom/baidu/trace/model/CoordType;->wgs84:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v11
    if-ne v9, v11, :L3
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v9
    iget-wide v11, v9, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v9
    iget-wide v13, v9, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-static { v11, v12, v13, v14 }, Lcom/baidu/trace/TraceJniInterface;->wgsToBaidu(DD)[D
    move-result-object v9
    goto :L5
  :L3
    sget-object v9, Lcom/baidu/trace/model/CoordType;->gcj02:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v11
    if-ne v9, v11, :L4
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v9
    iget-wide v11, v9, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v9
    iget-wide v13, v9, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-static { v11, v12, v13, v14 }, Lcom/baidu/trace/TraceJniInterface;->gcjToBaidu(DD)[D
    move-result-object v9
    goto :L5
  :L4
    move-object v9, v5
  :L5
    if-nez v9, :L7
  :L6
    invoke-virtual { v3, v4 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;->setStatus(I)V
    invoke-virtual { v3, v10 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;->setMessage(Ljava/lang/String;)V
    goto :L1
  :L7
    new-instance v4, Lcom/baidu/trace/model/LatLng;
    aget-wide v10, v9, v6
    aget-wide v12, v9, v7
    invoke-direct { v4, v10, v11, v12, v13 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    invoke-virtual { v8, v4 }, Lcom/baidu/trace/api/fence/CircleFence;->setCenter(Lcom/baidu/trace/model/LatLng;)V
  :L8
    sget-object v4, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v8, v4 }, Lcom/baidu/trace/api/fence/CircleFence;->setCoordType(Lcom/baidu/trace/model/CoordType;)V
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceName()Ljava/lang/String;
    move-result-object v4
    const-string v6, "fenceName"
    invoke-static { v4, v6, v3 }, Lcom/baidu/trace/am;->a(Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v4
    if-eqz v4, :L13
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v4
    const-string v6, "monitoredPerson"
    invoke-static { v4, v6, v3 }, Lcom/baidu/trace/am;->a(Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v4
    if-eqz v4, :L13
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getDenoise()I
    move-result v4
    int-to-double v9, v4
    const-string v4, "denoise"
    invoke-static { v9, v10, v4, v3 }, Lcom/baidu/trace/am;->a(DLjava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v4
    if-eqz v4, :L13
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getRadius()D
    move-result-wide v9
    const-string v4, "radius"
    invoke-static { v9, v10, v4, v3 }, Lcom/baidu/trace/am;->a(DLjava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v4
    if-nez v4, :L9
    goto :L13
  :L9
    new-instance v4, Ljava/lang/StringBuffer;
    invoke-direct { v4 }, Ljava/lang/StringBuffer;-><init>()V
    new-instance v6, Ljava/lang/StringBuffer;
    invoke-direct { v6 }, Ljava/lang/StringBuffer;-><init>()V
    const/16 v9, 15001
  :L10
    invoke-static { v8, v6, v4 }, Lcom/baidu/trace/am;->a(Lcom/baidu/trace/api/fence/CircleFence;Ljava/lang/StringBuffer;Ljava/lang/StringBuffer;)V
  :L11
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceName()Ljava/lang/String;
    move-result-object v11
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v12
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v13
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getDenoise()I
    move-result v14
    sget-object v15, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v4 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v16
    move-object/from16 v10, p0
    invoke-static/range { v10 .. v16 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/CoordType;ILcom/baidu/trace/api/fence/FenceShape;Ljava/lang/String;)J
    move-result-wide v10
    const-wide/16 v12, -1
    cmp-long v4, v12, v10
    if-eqz v4, :L12
    invoke-virtual { v8, v10, v11 }, Lcom/baidu/trace/api/fence/CircleFence;->setFenceId(J)V
    invoke-virtual { v3, v10, v11 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;->setFenceId(J)V
    invoke-static { v7, v0, v3, v1 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    invoke-virtual { v6 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L12
    invoke-virtual { v3, v9 }, Lcom/baidu/trace/api/fence/CreateFenceResponse;->setStatus(I)V
    goto/16 :L0
  :L13
    invoke-static { v7, v0, v3, v1 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-object v5
.end method

.method private static a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/UpdateFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)Ljava/lang/String;
  .catch Lorg/json/JSONException; { :L18 .. :L19 } :L21
  .registers 25
    move-object/from16 v0, p1
    move-object/from16 v1, p3
    const-string/jumbo v2, "\u66f4\u65b0\u672c\u5730\u56f4\u680f\u5931\u8d25"
    new-instance v3, Lcom/baidu/trace/api/fence/UpdateFenceResponse;
    invoke-virtual/range { p2 .. p2 }, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->getTag()I
    move-result v4
    const-string/jumbo v5, "\u6210\u529f"
    sget-object v6, Lcom/baidu/trace/api/fence/FenceType;->local:Lcom/baidu/trace/api/fence/FenceType;
    const/4 v7, 0
    invoke-direct { v3, v4, v7, v5, v6 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    invoke-virtual/range { p2 .. p2 }, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->getFence()Lcom/baidu/trace/api/fence/Fence;
    move-result-object v4
    const/4 v5, 0
    const/4 v6, 2
    if-nez v4, :L1
    invoke-virtual { v3, v6 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setStatus(I)V
    const-string v2, "fence\u53c2\u6570\u9519\u8bef"
  :L0
    invoke-virtual { v3, v2 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setMessage(Ljava/lang/String;)V
    invoke-static { v6, v0, v3, v1 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-object v5
  :L1
    invoke-virtual/range { p2 .. p2 }, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->getFence()Lcom/baidu/trace/api/fence/Fence;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/baidu/trace/api/fence/Fence;->getFenceId()J
    move-result-wide v14
    move-object/from16 v4, p0
    invoke-static { v4, v14, v15 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;J)Lcom/baidu/trace/api/fence/CircleFence;
    move-result-object v13
    if-nez v13, :L2
    const/16 v2, 15000
    invoke-virtual { v3, v2 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setStatus(I)V
    const-string/jumbo v2, "\u6307\u5b9afenceId\u4e0d\u5b58\u5728"
    goto :L0
  :L2
    invoke-virtual/range { p2 .. p2 }, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->getFence()Lcom/baidu/trace/api/fence/Fence;
    move-result-object v8
    check-cast v8, Lcom/baidu/trace/api/fence/CircleFence;
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceName()Ljava/lang/String;
    move-result-object v9
    invoke-static { v9 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v9
    if-nez v9, :L4
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceName()Ljava/lang/String;
    move-result-object v9
    const-string v10, "fenceName"
    invoke-static { v9, v10, v3 }, Lcom/baidu/trace/am;->a(Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v9
    if-eqz v9, :L3
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceName()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v13, v9 }, Lcom/baidu/trace/api/fence/CircleFence;->setFenceName(Ljava/lang/String;)V
    goto :L4
  :L3
    invoke-static { v6, v0, v3, v1 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-object v5
  :L4
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v9
    invoke-static { v9 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v9
    if-nez v9, :L6
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v9
    const-string v10, "monitoredPerson"
    invoke-static { v9, v10, v3 }, Lcom/baidu/trace/am;->a(Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v9
    if-eqz v9, :L5
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v13, v9 }, Lcom/baidu/trace/api/fence/CircleFence;->setMonitoredPerson(Ljava/lang/String;)V
    goto :L6
  :L5
    invoke-static { v6, v0, v3, v1 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-object v5
  :L6
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v9
    invoke-static { v9 }, Lcom/baidu/trace/b/g;->a(Lcom/baidu/trace/model/LatLng;)Z
    move-result v9
    if-eqz v9, :L14
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v9
    if-eqz v9, :L12
    sget-object v9, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v10
    if-ne v9, v10, :L7
    goto :L12
  :L7
    sget-object v9, Lcom/baidu/trace/model/CoordType;->wgs84:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v10
    if-ne v9, v10, :L8
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v9
    iget-wide v9, v9, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v11
    iget-wide v11, v11, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-static { v9, v10, v11, v12 }, Lcom/baidu/trace/TraceJniInterface;->wgsToBaidu(DD)[D
    move-result-object v9
    goto :L10
  :L8
    sget-object v9, Lcom/baidu/trace/model/CoordType;->gcj02:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v10
    if-ne v9, v10, :L9
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v9
    iget-wide v9, v9, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v11
    iget-wide v11, v11, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-static { v9, v10, v11, v12 }, Lcom/baidu/trace/TraceJniInterface;->gcjToBaidu(DD)[D
    move-result-object v9
    goto :L10
  :L9
    move-object v9, v5
  :L10
    if-nez v9, :L11
    invoke-virtual { v3, v6 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setStatus(I)V
    const-string v2, "center\u53c2\u6570\u9519\u8bef"
    goto/16 :L0
  :L11
    new-instance v10, Lcom/baidu/trace/model/LatLng;
    aget-wide v11, v9, v7
    const/4 v7, 1
    aget-wide v5, v9, v7
    invoke-direct { v10, v11, v12, v5, v6 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    invoke-virtual { v13, v10 }, Lcom/baidu/trace/api/fence/CircleFence;->setCenter(Lcom/baidu/trace/model/LatLng;)V
    goto :L13
  :L12
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v5
    invoke-virtual { v13, v5 }, Lcom/baidu/trace/api/fence/CircleFence;->setCenter(Lcom/baidu/trace/model/LatLng;)V
  :L13
    sget-object v5, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v13, v5 }, Lcom/baidu/trace/api/fence/CircleFence;->setCoordType(Lcom/baidu/trace/model/CoordType;)V
  :L14
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getDenoise()I
    move-result v5
    int-to-double v5, v5
    const-string v7, "denoise"
    invoke-static { v5, v6, v7, v3 }, Lcom/baidu/trace/am;->a(DLjava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v5
    if-eqz v5, :L22
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getRadius()D
    move-result-wide v5
    const-string v7, "radius"
    invoke-static { v5, v6, v7, v3 }, Lcom/baidu/trace/am;->a(DLjava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v5
    if-nez v5, :L15
    goto/16 :L22
  :L15
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getDenoise()I
    move-result v5
    if-lez v5, :L16
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getDenoise()I
    move-result v5
    invoke-virtual { v13, v5 }, Lcom/baidu/trace/api/fence/CircleFence;->setDenoise(I)V
  :L16
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getRadius()D
    move-result-wide v5
    const-wide/16 v9, 0
    cmpl-double v5, v5, v9
    if-lez v5, :L17
    invoke-virtual { v8 }, Lcom/baidu/trace/api/fence/CircleFence;->getRadius()D
    move-result-wide v5
    invoke-virtual { v13, v5, v6 }, Lcom/baidu/trace/api/fence/CircleFence;->setRadius(D)V
  :L17
    new-instance v5, Ljava/lang/StringBuffer;
    invoke-direct { v5 }, Ljava/lang/StringBuffer;-><init>()V
    new-instance v6, Ljava/lang/StringBuffer;
    invoke-direct { v6 }, Ljava/lang/StringBuffer;-><init>()V
    const/16 v7, 15002
  :L18
    invoke-static { v13, v6, v5 }, Lcom/baidu/trace/am;->a(Lcom/baidu/trace/api/fence/CircleFence;Ljava/lang/StringBuffer;Ljava/lang/StringBuffer;)V
  :L19
    invoke-virtual { v13 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceName()Ljava/lang/String;
    move-result-object v11
    invoke-virtual { v13 }, Lcom/baidu/trace/api/fence/CircleFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v12
    invoke-virtual { v13 }, Lcom/baidu/trace/api/fence/CircleFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v16
    invoke-virtual { v13 }, Lcom/baidu/trace/api/fence/CircleFence;->getDenoise()I
    move-result v17
    sget-object v18, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v5 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v5
    move-object/from16 v8, p0
    move-wide v9, v14
    move-object v4, v13
    move-object/from16 v13, v16
    move-wide/from16 v19, v14
    move/from16 v14, v17
    move-object/from16 v15, v18
    move-object/from16 v16, v5
    invoke-static/range { v8 .. v16 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/CoordType;ILcom/baidu/trace/api/fence/FenceShape;Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L20
    invoke-virtual { v4 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v3, v2 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setFenceName(Ljava/lang/String;)V
    move-wide/from16 v4, v19
    invoke-virtual { v3, v4, v5 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setFenceId(J)V
    const/4 v8, 2
    invoke-static { v8, v0, v3, v1 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    invoke-virtual { v6 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L20
    const/4 v8, 2
    invoke-virtual { v3, v7 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setStatus(I)V
    invoke-virtual { v3, v2 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setMessage(Ljava/lang/String;)V
    invoke-static { v8, v0, v3, v1 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    const/4 v6, 0
    return-object v6
  :L21
    move-wide v4, v14
    const/4 v6, 0
    const/4 v8, 2
    invoke-virtual { v3, v7 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setStatus(I)V
    invoke-virtual { v3, v2 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setMessage(Ljava/lang/String;)V
    invoke-virtual { v3, v4, v5 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setFenceId(J)V
    invoke-static { v8, v0, v3, v1 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-object v6
  :L22
    const/4 v6, 0
    const/4 v8, 2
    invoke-static { v8, v0, v3, v1 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-object v6
.end method

.method private static a(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DLjava/util/List;ILcom/baidu/trace/model/CoordType;ILjava/util/TreeMap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Lcom/baidu/trace/model/LatLng;",
      "D",
      "Ljava/util/List<",
      "Lcom/baidu/trace/model/LatLng;",
      ">;I",
      "Lcom/baidu/trace/model/CoordType;",
      "I",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L7
  .catch Ljava/lang/Exception; { :L15 .. :L16 } :L17
  .registers 23
    move-object v0, p2
    move-object v1, p3
    move-object v2, p4
    move-object v3, p5
    move-object/from16 v4, p12
    const-string v5, "keyword"
    const-string v6, "monitored_person"
    const-string v7, "fence_name"
    const-wide/16 v8, 0
    cmp-long v8, p0, v8
    if-lez v8, :L0
    const-string v8, "fence_id"
    invoke-static { p0, p1 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v4, v8, v9 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    invoke-static { p2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v8
    const-string v9, "UTF-8"
    if-nez v8, :L4
  :L1
    invoke-static { p2, v9 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v4, v7, v8 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    goto :L4
  :L3
    invoke-virtual { v4, v7, p2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    invoke-static { p3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L8
  :L5
    invoke-static { p3, v9 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v4, v6, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    goto :L8
  :L7
    invoke-virtual { v4, v6, p3 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L8
    if-eqz v3, :L9
    iget-wide v0, v3, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v0
    const-string v1, "longitude"
    invoke-virtual { v4, v1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    iget-wide v0, v3, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v0
    const-string v1, "latitude"
    invoke-virtual { v4, v1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L9
    const-wide/16 v0, 0
    cmpl-double v0, p6, v0
    if-lez v0, :L10
    const-string v0, "radius"
    invoke-static/range { p6 .. p7 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v4, v0, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L10
    if-eqz p8, :L11
    invoke-static/range { p8 .. p8 }, Lcom/baidu/trace/am;->b(Ljava/util/List;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    const-string v1, "vertexes"
    invoke-virtual { v4, v1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L11
    if-lez p9, :L12
    const-string v0, "offset"
    invoke-static/range { p9 .. p9 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v4, v0, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L12
    if-eqz p10, :L13
    const-string v0, "coord_type"
    invoke-virtual/range { p10 .. p10 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v4, v0, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L13
    if-ltz p11, :L14
    const-string v0, "denoise"
    invoke-static/range { p11 .. p11 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v4, v0, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L14
    invoke-static { p4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L18
  :L15
    invoke-static { p4, v9 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v4, v5, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L16
    return-void
  :L17
    invoke-virtual { v4, v5, p4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L18
    return-void
.end method

.method protected static a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/FenceListRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 12
    const-string v0, "monitored_person"
    sget-object v1, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getFenceType()Lcom/baidu/trace/api/fence/FenceType;
    move-result-object v2
    if-ne v1, v2, :L8
    new-instance p0, Ljava/util/TreeMap;
    invoke-direct { p0 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L3
  :L0
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    const-string v1, "UTF-8"
    invoke-static { p1, v1 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    goto :L3
  :L2
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    if-eqz p1, :L4
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-nez p1, :L4
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidu/trace/am;->a(Ljava/util/List;)Ljava/lang/String;
    move-result-object p1
    const-string v0, "fence_ids"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object p1
    if-eqz p1, :L5
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object p1
    const-string v0, "coord_type_output"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L5
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getPageIndex()I
    move-result p1
    if-lez p1, :L6
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getPageIndex()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    const-string v0, "page_index"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getPageSize()I
    move-result p1
    if-lez p1, :L7
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getPageSize()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    const-string v0, "page_size"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L7
    sget-object v4, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getServiceId()J
    move-result-wide v0
    sget-object p1, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    invoke-static { p0, v0, v1, p1 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v6
    const/4 v2, 0
    const-string v3, "fence/list"
    const/4 v5, 4
    move-object v1, p2
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { p0 }, Ljava/util/TreeMap;->clear()V
    return-void
  :L8
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez v0, :L9
    return-void
  :L9
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    new-instance v1, Lcom/baidu/trace/ai;
    invoke-direct { v1, p0, p1, p2, p3 }, Lcom/baidu/trace/ai;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/FenceListRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    invoke-interface { v0, v1 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method protected static a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/HistoryAlarmRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 12
    const-string v0, "monitored_person"
    sget-object v1, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getFenceType()Lcom/baidu/trace/api/fence/FenceType;
    move-result-object v2
    if-ne v1, v2, :L8
    new-instance p0, Ljava/util/TreeMap;
    invoke-direct { p0 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L3
  :L0
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    const-string v1, "UTF-8"
    invoke-static { p1, v1 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    goto :L3
  :L2
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getStartTime()J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long p1, v0, v2
    if-lez p1, :L4
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getStartTime()J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object p1
    const-string v0, "start_time"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getEndTime()J
    move-result-wide v0
    cmp-long p1, v0, v2
    if-lez p1, :L5
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getEndTime()J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object p1
    const-string v0, "end_time"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L5
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    if-eqz p1, :L6
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-nez p1, :L6
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidu/trace/am;->a(Ljava/util/List;)Ljava/lang/String;
    move-result-object p1
    const-string v0, "fence_ids"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object p1
    if-eqz p1, :L7
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object p1
    const-string v0, "coord_type_output"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L7
    sget-object v4, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getServiceId()J
    move-result-wide v0
    sget-object p1, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    invoke-static { p0, v0, v1, p1 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v6
    const/4 v2, 0
    const-string v3, "fence/historyalarm"
    const/4 v5, 7
    move-object v1, p2
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { p0 }, Ljava/util/TreeMap;->clear()V
    return-void
  :L8
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez v0, :L9
    return-void
  :L9
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    new-instance v1, Lcom/baidu/trace/al;
    invoke-direct { v1, p0, p1, p2, p3 }, Lcom/baidu/trace/al;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/HistoryAlarmRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    invoke-interface { v0, v1 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method protected static a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 12
    const-string v0, "monitored_person"
    sget-object v1, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getFenceType()Lcom/baidu/trace/api/fence/FenceType;
    move-result-object v2
    if-ne v1, v2, :L9
    new-instance p0, Ljava/util/TreeMap;
    invoke-direct { p0 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L3
  :L0
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    const-string v1, "UTF-8"
    invoke-static { p1, v1 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    goto :L3
  :L2
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    if-eqz p1, :L4
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-nez p1, :L4
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidu/trace/am;->a(Ljava/util/List;)Ljava/lang/String;
    move-result-object p1
    const-string v0, "fence_ids"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getLatLng()Lcom/baidu/trace/model/LatLng;
    move-result-object p1
    if-eqz p1, :L5
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getLatLng()Lcom/baidu/trace/model/LatLng;
    move-result-object p1
    iget-wide v0, p1, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object p1
    const-string v0, "longitude"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getLatLng()Lcom/baidu/trace/model/LatLng;
    move-result-object p1
    iget-wide v0, p1, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object p1
    const-string v0, "latitude"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L5
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object p1
    if-eqz p1, :L6
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    const-string v0, "coord_type"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getPageIndex()I
    move-result p1
    if-lez p1, :L7
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getPageIndex()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    const-string v0, "page_index"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L7
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getPageSize()I
    move-result p1
    if-lez p1, :L8
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getPageSize()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    const-string v0, "page_size"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L8
    sget-object v4, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getServiceId()J
    move-result-wide v0
    sget-object p1, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    invoke-static { p0, v0, v1, p1 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v6
    const/4 v2, 0
    const-string v3, "fence/querystatusbylocation"
    const/4 v5, 6
    move-object v1, p2
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { p0 }, Ljava/util/TreeMap;->clear()V
    return-void
  :L9
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez v0, :L10
    return-void
  :L10
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    new-instance v1, Lcom/baidu/trace/ak;
    invoke-direct { v1, p0, p1, p2, p3 }, Lcom/baidu/trace/ak;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    invoke-interface { v0, v1 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method protected static a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/MonitoredStatusRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 12
    const-string v0, "monitored_person"
    sget-object v1, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getFenceType()Lcom/baidu/trace/api/fence/FenceType;
    move-result-object v2
    if-ne v1, v2, :L7
    new-instance p0, Ljava/util/TreeMap;
    invoke-direct { p0 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L3
  :L0
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    const-string v1, "UTF-8"
    invoke-static { p1, v1 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    goto :L3
  :L2
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    if-eqz p1, :L4
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-nez p1, :L4
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidu/trace/am;->a(Ljava/util/List;)Ljava/lang/String;
    move-result-object p1
    const-string v0, "fence_ids"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getPageIndex()I
    move-result p1
    if-lez p1, :L5
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getPageIndex()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    const-string v0, "page_index"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L5
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getPageSize()I
    move-result p1
    if-lez p1, :L6
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getPageSize()I
    move-result p1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    const-string v0, "page_size"
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    sget-object v4, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getServiceId()J
    move-result-wide v0
    sget-object p1, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    invoke-static { p0, v0, v1, p1 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v6
    const/4 v2, 0
    const-string v3, "fence/querystatus"
    const/4 v5, 5
    move-object v1, p2
    move-object v7, p3
    invoke-static/range { v1 .. v7 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { p0 }, Ljava/util/TreeMap;->clear()V
    return-void
  :L7
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez v0, :L8
    return-void
  :L8
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    new-instance v1, Lcom/baidu/trace/aj;
    invoke-direct { v1, p0, p1, p2, p3 }, Lcom/baidu/trace/aj;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/MonitoredStatusRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    invoke-interface { v0, v1 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method protected static a(Landroid/content/Context;Lcom/baidu/trace/IService;Landroid/os/Handler;Lcom/baidu/trace/api/fence/CreateFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 22
    sget-object v0, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-virtual/range { p3 .. p3 }, Lcom/baidu/trace/api/fence/CreateFenceRequest;->getFence()Lcom/baidu/trace/api/fence/Fence;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/Fence;->getFenceType()Lcom/baidu/trace/api/fence/FenceType;
    move-result-object v1
    if-ne v0, v1, :L4
    invoke-virtual/range { p3 .. p3 }, Lcom/baidu/trace/api/fence/CreateFenceRequest;->getFence()Lcom/baidu/trace/api/fence/Fence;
    move-result-object v0
    instance-of v1, v0, Lcom/baidu/trace/api/fence/CircleFence;
    if-eqz v1, :L0
    check-cast v0, Lcom/baidu/trace/api/fence/CircleFence;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v9
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getRadius()D
    move-result-wide v10
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v14
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getDenoise()I
    move-result v15
    const/4 v2, 1
    const-wide/16 v4, 0
    const/4 v8, 0
    const/4 v12, 0
    const/4 v13, 0
    move-object/from16 v1, p3
    move-object/from16 v16, p4
    invoke-static/range { v1 .. v16 }, Lcom/baidu/trace/ae;->a(Lcom/baidu/trace/model/BaseRequest;ILcom/baidu/trace/api/fence/FenceShape;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DLjava/util/List;ILcom/baidu/trace/model/CoordType;ILcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
  :L0
    instance-of v1, v0, Lcom/baidu/trace/api/fence/PolygonFence;
    if-eqz v1, :L1
    check-cast v0, Lcom/baidu/trace/api/fence/PolygonFence;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceShape;->polygon:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolygonFence;->getFenceName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolygonFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolygonFence;->getVertexes()Ljava/util/List;
    move-result-object v12
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolygonFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v14
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolygonFence;->getDenoise()I
    move-result v15
    const/4 v2, 1
    const-wide/16 v4, 0
    const/4 v8, 0
    const/4 v9, 0
    const-wide/16 v10, 0
    const/4 v13, 0
    move-object/from16 v1, p3
    move-object/from16 v16, p4
    invoke-static/range { v1 .. v16 }, Lcom/baidu/trace/ae;->a(Lcom/baidu/trace/model/BaseRequest;ILcom/baidu/trace/api/fence/FenceShape;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DLjava/util/List;ILcom/baidu/trace/model/CoordType;ILcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
  :L1
    instance-of v1, v0, Lcom/baidu/trace/api/fence/PolylineFence;
    if-eqz v1, :L2
    check-cast v0, Lcom/baidu/trace/api/fence/PolylineFence;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceShape;->polyline:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolylineFence;->getFenceName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolylineFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolylineFence;->getVertexes()Ljava/util/List;
    move-result-object v12
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolylineFence;->getOffset()I
    move-result v13
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolylineFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v14
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolylineFence;->getDenoise()I
    move-result v15
    const/4 v2, 1
    const-wide/16 v4, 0
    const/4 v8, 0
    const/4 v9, 0
    const-wide/16 v10, 0
    move-object/from16 v1, p3
    move-object/from16 v16, p4
    invoke-static/range { v1 .. v16 }, Lcom/baidu/trace/ae;->a(Lcom/baidu/trace/model/BaseRequest;ILcom/baidu/trace/api/fence/FenceShape;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DLjava/util/List;ILcom/baidu/trace/model/CoordType;ILcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
  :L2
    instance-of v1, v0, Lcom/baidu/trace/api/fence/DistrictFence;
    if-eqz v1, :L3
    check-cast v0, Lcom/baidu/trace/api/fence/DistrictFence;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceShape;->district:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/DistrictFence;->getFenceName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/DistrictFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/DistrictFence;->getKeyword()Ljava/lang/String;
    move-result-object v8
    const/4 v14, 0
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/DistrictFence;->getDenoise()I
    move-result v15
    const/4 v2, 1
    const-wide/16 v4, 0
    const/4 v9, 0
    const-wide/16 v10, 0
    const/4 v12, 0
    const/4 v13, 0
    move-object/from16 v1, p3
    move-object/from16 v16, p4
    invoke-static/range { v1 .. v16 }, Lcom/baidu/trace/ae;->a(Lcom/baidu/trace/model/BaseRequest;ILcom/baidu/trace/api/fence/FenceShape;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DLjava/util/List;ILcom/baidu/trace/model/CoordType;ILcom/baidu/trace/api/fence/OnFenceListener;)V
  :L3
    return-void
  :L4
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez v0, :L5
    return-void
  :L5
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    new-instance v7, Lcom/baidu/trace/af;
    move-object v1, v7
    move-object/from16 v2, p0
    move-object/from16 v3, p2
    move-object/from16 v4, p3
    move-object/from16 v5, p4
    move-object/from16 v6, p1
    invoke-direct/range { v1 .. v6 }, Lcom/baidu/trace/af;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/CreateFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;Lcom/baidu/trace/IService;)V
    invoke-interface { v0, v7 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method protected static a(Landroid/content/Context;Lcom/baidu/trace/IService;Landroid/os/Handler;Lcom/baidu/trace/api/fence/DeleteFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 13
    const-string v0, "monitored_person"
    sget-object v1, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-virtual { p3 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getFenceType()Lcom/baidu/trace/api/fence/FenceType;
    move-result-object v2
    if-ne v1, v2, :L5
    new-instance p0, Ljava/util/TreeMap;
    invoke-direct { p0 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p3 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    if-eqz p1, :L0
    invoke-virtual { p3 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-nez p1, :L0
    invoke-virtual { p3 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getFenceIds()Ljava/util/List;
    move-result-object p1
    invoke-static { p1 }, Lcom/baidu/trace/am;->a(Ljava/util/List;)Ljava/lang/String;
    move-result-object p1
    const-string p2, "fence_ids"
    invoke-virtual { p0, p2, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    invoke-virtual { p3 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p1
    if-nez p1, :L4
  :L1
    invoke-virtual { p3 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    const-string p2, "UTF-8"
    invoke-static { p1, p2 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    goto :L4
  :L3
    invoke-virtual { p3 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, v0, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    sget-object v4, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p3 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getServiceId()J
    move-result-wide p1
    sget-object v0, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-static { p0, p1, p2, v0 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v6
    const/4 v2, 0
    const-string v3, "fence/delete"
    const/4 v5, 3
    move-object v1, p3
    move-object v7, p4
    invoke-static/range { v1 .. v7 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { p0 }, Ljava/util/TreeMap;->clear()V
    return-void
  :L5
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez v0, :L6
    return-void
  :L6
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    new-instance v7, Lcom/baidu/trace/ah;
    move-object v1, v7
    move-object v2, p0
    move-object v3, p2
    move-object v4, p3
    move-object v5, p4
    move-object v6, p1
    invoke-direct/range { v1 .. v6 }, Lcom/baidu/trace/ah;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/DeleteFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;Lcom/baidu/trace/IService;)V
    invoke-interface { v0, v7 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method protected static a(Landroid/content/Context;Lcom/baidu/trace/IService;Landroid/os/Handler;Lcom/baidu/trace/api/fence/UpdateFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 24
    sget-object v0, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-virtual/range { p3 .. p3 }, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->getFence()Lcom/baidu/trace/api/fence/Fence;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/Fence;->getFenceType()Lcom/baidu/trace/api/fence/FenceType;
    move-result-object v1
    if-ne v0, v1, :L5
    invoke-virtual/range { p3 .. p3 }, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->getFence()Lcom/baidu/trace/api/fence/Fence;
    move-result-object v0
    instance-of v1, v0, Lcom/baidu/trace/api/fence/CircleFence;
    if-eqz v1, :L1
    check-cast v0, Lcom/baidu/trace/api/fence/CircleFence;
    sget-object v1, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceType()Lcom/baidu/trace/api/fence/FenceType;
    move-result-object v2
    if-ne v1, v2, :L0
    sget-object v5, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceId()J
    move-result-wide v6
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getFenceName()Ljava/lang/String;
    move-result-object v8
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v11
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getRadius()D
    move-result-wide v12
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v16
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/CircleFence;->getDenoise()I
    move-result v17
    const/4 v4, 2
    const/4 v10, 0
    const/4 v14, 0
    const/4 v15, 0
    move-object/from16 v3, p3
    move-object/from16 v18, p4
    invoke-static/range { v3 .. v18 }, Lcom/baidu/trace/ae;->a(Lcom/baidu/trace/model/BaseRequest;ILcom/baidu/trace/api/fence/FenceShape;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DLjava/util/List;ILcom/baidu/trace/model/CoordType;ILcom/baidu/trace/api/fence/OnFenceListener;)V
  :L0
    return-void
  :L1
    instance-of v1, v0, Lcom/baidu/trace/api/fence/PolygonFence;
    if-eqz v1, :L2
    check-cast v0, Lcom/baidu/trace/api/fence/PolygonFence;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceShape;->polygon:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolygonFence;->getFenceId()J
    move-result-wide v4
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolygonFence;->getFenceName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolygonFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolygonFence;->getVertexes()Ljava/util/List;
    move-result-object v12
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolygonFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v14
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolygonFence;->getDenoise()I
    move-result v15
    const/4 v2, 2
    const/4 v8, 0
    const/4 v9, 0
    const-wide/16 v10, 0
    const/4 v13, 0
    move-object/from16 v1, p3
    move-object/from16 v16, p4
    invoke-static/range { v1 .. v16 }, Lcom/baidu/trace/ae;->a(Lcom/baidu/trace/model/BaseRequest;ILcom/baidu/trace/api/fence/FenceShape;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DLjava/util/List;ILcom/baidu/trace/model/CoordType;ILcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
  :L2
    instance-of v1, v0, Lcom/baidu/trace/api/fence/PolylineFence;
    if-eqz v1, :L3
    check-cast v0, Lcom/baidu/trace/api/fence/PolylineFence;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceShape;->polyline:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolylineFence;->getFenceId()J
    move-result-wide v4
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolylineFence;->getFenceName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolylineFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolylineFence;->getVertexes()Ljava/util/List;
    move-result-object v12
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolylineFence;->getOffset()I
    move-result v13
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolylineFence;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v14
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/PolylineFence;->getDenoise()I
    move-result v15
    const/4 v2, 2
    const/4 v8, 0
    const/4 v9, 0
    const-wide/16 v10, 0
    move-object/from16 v1, p3
    move-object/from16 v16, p4
    invoke-static/range { v1 .. v16 }, Lcom/baidu/trace/ae;->a(Lcom/baidu/trace/model/BaseRequest;ILcom/baidu/trace/api/fence/FenceShape;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DLjava/util/List;ILcom/baidu/trace/model/CoordType;ILcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
  :L3
    instance-of v1, v0, Lcom/baidu/trace/api/fence/DistrictFence;
    if-eqz v1, :L4
    check-cast v0, Lcom/baidu/trace/api/fence/DistrictFence;
    sget-object v3, Lcom/baidu/trace/api/fence/FenceShape;->district:Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/DistrictFence;->getFenceId()J
    move-result-wide v4
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/DistrictFence;->getFenceName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/DistrictFence;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/DistrictFence;->getKeyword()Ljava/lang/String;
    move-result-object v8
    const/4 v14, 0
    invoke-virtual { v0 }, Lcom/baidu/trace/api/fence/DistrictFence;->getDenoise()I
    move-result v15
    const/4 v2, 2
    const/4 v9, 0
    const-wide/16 v10, 0
    const/4 v12, 0
    const/4 v13, 0
    move-object/from16 v1, p3
    move-object/from16 v16, p4
    invoke-static/range { v1 .. v16 }, Lcom/baidu/trace/ae;->a(Lcom/baidu/trace/model/BaseRequest;ILcom/baidu/trace/api/fence/FenceShape;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DLjava/util/List;ILcom/baidu/trace/model/CoordType;ILcom/baidu/trace/api/fence/OnFenceListener;)V
  :L4
    return-void
  :L5
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    if-nez v0, :L6
    return-void
  :L6
    sget-object v0, Lcom/baidu/trace/b/a;->a:Ljava/util/concurrent/ExecutorService;
    new-instance v7, Lcom/baidu/trace/ag;
    move-object v1, v7
    move-object/from16 v2, p0
    move-object/from16 v3, p2
    move-object/from16 v4, p3
    move-object/from16 v5, p4
    move-object/from16 v6, p1
    invoke-direct/range { v1 .. v6 }, Lcom/baidu/trace/ag;-><init>(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/UpdateFenceRequest;Lcom/baidu/trace/api/fence/OnFenceListener;Lcom/baidu/trace/IService;)V
    invoke-interface { v0, v7 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 12
    const-string v0, "monitored_person"
    sget-object v1, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->getFenceType()Lcom/baidu/trace/api/fence/FenceType;
    move-result-object v2
    const/4 v3, 2
    if-eq v1, v2, :L0
    new-instance v0, Lcom/baidu/trace/api/fence/AddMonitoredPersonResponse;
    iget p0, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->tag:I
    const-string/jumbo v1, "\u53ea\u652f\u6301\u670d\u52a1\u7aef\u56f4\u680f"
    sget-object v2, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-direct { v0, p0, v3, v1, v2 }, Lcom/baidu/trace/api/fence/AddMonitoredPersonResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    invoke-interface { p1, v0 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onAddMonitoredPersonCallback(Lcom/baidu/trace/api/fence/AddMonitoredPersonResponse;)V
    return-void
  :L0
    new-instance v1, Ljava/util/TreeMap;
    invoke-direct { v1 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->getFenceId()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v4, "fence_id"
    invoke-virtual { v1, v4, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L1
    new-instance v0, Lcom/baidu/trace/api/fence/AddMonitoredPersonResponse;
    iget p0, p0, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->tag:I
    const-string v1, "monitoredPerson\u53c2\u6570\u4e3anull"
    sget-object v2, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-direct { v0, p0, v3, v1, v2 }, Lcom/baidu/trace/api/fence/AddMonitoredPersonResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    invoke-interface { p1, v0 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onAddMonitoredPersonCallback(Lcom/baidu/trace/api/fence/AddMonitoredPersonResponse;)V
    return-void
  :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v2
    const-string v3, "UTF-8"
    invoke-static { v2, v3 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    goto :L4
  :L3
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    sget-object v6, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/AddMonitoredPersonRequest;->getServiceId()J
    move-result-wide v2
    sget-object v0, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-static { v1, v2, v3, v0 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v8
    const/4 v4, 0
    const-string v5, "fence/addmonitoredperson"
    const/16 v7, 8
    move-object v3, p0
    move-object v9, p1
    invoke-static/range { v3 .. v9 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { v1 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/fence/DeleteMonitoredPersonRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 12
    const-string v0, "monitored_person"
    sget-object v1, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonRequest;->getFenceType()Lcom/baidu/trace/api/fence/FenceType;
    move-result-object v2
    const/4 v3, 2
    if-eq v1, v2, :L0
    new-instance v0, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;
    iget p0, p0, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonRequest;->tag:I
    const-string/jumbo v1, "\u53ea\u652f\u6301\u670d\u52a1\u7aef\u56f4\u680f"
    sget-object v2, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-direct { v0, p0, v3, v1, v2 }, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    invoke-interface { p1, v0 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onDeleteMonitoredPersonCallback(Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;)V
    return-void
  :L0
    new-instance v1, Ljava/util/TreeMap;
    invoke-direct { v1 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonRequest;->getFenceId()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v4, "fence_id"
    invoke-virtual { v1, v4, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L1
    new-instance v0, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;
    iget p0, p0, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonRequest;->tag:I
    const-string v1, "monitoredPerson\u53c2\u6570\u4e3anull"
    sget-object v2, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-direct { v0, p0, v3, v1, v2 }, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    invoke-interface { p1, v0 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onDeleteMonitoredPersonCallback(Lcom/baidu/trace/api/fence/DeleteMonitoredPersonResponse;)V
    return-void
  :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v2
    const-string v3, "UTF-8"
    invoke-static { v2, v3 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    goto :L4
  :L3
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    sget-object v6, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/DeleteMonitoredPersonRequest;->getServiceId()J
    move-result-wide v2
    sget-object v0, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-static { v1, v2, v3, v0 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v8
    const/4 v4, 0
    const-string v5, "fence/deletemonitoredperson"
    const/16 v7, 9
    move-object v3, p0
    move-object v9, p1
    invoke-static/range { v3 .. v9 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { v1 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 12
    sget-object v0, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->getFenceType()Lcom/baidu/trace/api/fence/FenceType;
    move-result-object v1
    if-eq v0, v1, :L0
    new-instance v0, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;
    iget v3, p0, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->tag:I
    const/4 v8, 0
    sget-object v9, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    const/4 v4, 2
    const-string/jumbo v5, "\u53ea\u652f\u6301\u670d\u52a1\u7aef\u56f4\u680f"
    const/4 v6, 0
    const/4 v7, 0
    move-object v2, v0
    invoke-direct/range { v2 .. v9 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;-><init>(IILjava/lang/String;IILjava/util/List;Lcom/baidu/trace/api/fence/FenceType;)V
    invoke-interface { p1, v0 }, Lcom/baidu/trace/api/fence/OnFenceListener;->onListMonitoredPersonCallback(Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;)V
    return-void
  :L0
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->getFenceId()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "fence_id"
    invoke-virtual { v0, v2, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->getPageIndex()I
    move-result v1
    if-lez v1, :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->getPageIndex()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "page_index"
    invoke-virtual { v0, v2, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->getPageSize()I
    move-result v1
    if-lez v1, :L2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->getPageSize()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "page_size"
    invoke-virtual { v0, v2, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    sget-object v6, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonRequest;->getServiceId()J
    move-result-wide v1
    sget-object v3, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    invoke-static { v0, v1, v2, v3 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v8
    const/4 v4, 0
    const-string v5, "fence/listmonitoredperson"
    const/16 v7, 10
    move-object v3, p0
    move-object v9, p1
    invoke-static/range { v3 .. v9 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { v0 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method private static a(Lcom/baidu/trace/model/BaseRequest;ILcom/baidu/trace/api/fence/FenceShape;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DLjava/util/List;ILcom/baidu/trace/model/CoordType;ILcom/baidu/trace/api/fence/OnFenceListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/baidu/trace/model/BaseRequest;",
      "I",
      "Lcom/baidu/trace/api/fence/FenceShape;",
      "J",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Lcom/baidu/trace/model/LatLng;",
      "D",
      "Ljava/util/List<",
      "Lcom/baidu/trace/model/LatLng;",
      ">;I",
      "Lcom/baidu/trace/model/CoordType;",
      "I",
      "Lcom/baidu/trace/api/fence/OnFenceListener;",
      ")V"
    }
  .end annotation
  .registers 32
    move/from16 v0, p1
    move-object/from16 v1, p2
    new-instance v15, Ljava/util/TreeMap;
    invoke-direct { v15 }, Ljava/util/TreeMap;-><init>()V
    move-wide/from16 v2, p3
    move-object/from16 v4, p5
    move-object/from16 v5, p6
    move-object/from16 v6, p7
    move-object/from16 v7, p8
    move-wide/from16 v8, p9
    move-object/from16 v10, p11
    move/from16 v11, p12
    move-object/from16 v12, p13
    move/from16 v13, p14
    move-object v14, v15
    invoke-static/range { v2 .. v14 }, Lcom/baidu/trace/ae;->a(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DLjava/util/List;ILcom/baidu/trace/model/CoordType;ILjava/util/TreeMap;)V
    const/4 v2, 1
    if-ne v2, v0, :L3
    sget-object v2, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    if-ne v2, v1, :L0
    const-string v1, "createcirclefence"
    goto :L8
  :L0
    sget-object v2, Lcom/baidu/trace/api/fence/FenceShape;->polygon:Lcom/baidu/trace/api/fence/FenceShape;
    if-ne v2, v1, :L1
    const-string v1, "createpolygonfence"
    goto :L8
  :L1
    sget-object v2, Lcom/baidu/trace/api/fence/FenceShape;->polyline:Lcom/baidu/trace/api/fence/FenceShape;
    if-ne v2, v1, :L2
    const-string v1, "createpolylinefence"
    goto :L8
  :L2
    sget-object v2, Lcom/baidu/trace/api/fence/FenceShape;->district:Lcom/baidu/trace/api/fence/FenceShape;
    if-ne v2, v1, :L7
    const-string v1, "createdistrictfence"
    goto :L8
  :L3
    const/4 v2, 2
    if-ne v2, v0, :L7
    sget-object v2, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    if-ne v2, v1, :L4
    const-string v1, "updatecirclefence"
    goto :L8
  :L4
    sget-object v2, Lcom/baidu/trace/api/fence/FenceShape;->polygon:Lcom/baidu/trace/api/fence/FenceShape;
    if-ne v2, v1, :L5
    const-string v1, "updatepolygonfence"
    goto :L8
  :L5
    sget-object v2, Lcom/baidu/trace/api/fence/FenceShape;->polyline:Lcom/baidu/trace/api/fence/FenceShape;
    if-ne v2, v1, :L6
    const-string v1, "updatepolylinefence"
    goto :L8
  :L6
    sget-object v2, Lcom/baidu/trace/api/fence/FenceShape;->district:Lcom/baidu/trace/api/fence/FenceShape;
    if-ne v2, v1, :L7
    const-string v1, "updatedistrictfence"
    goto :L8
  :L7
    const-string v1, ""
  :L8
    invoke-virtual { v15 }, Ljava/util/TreeMap;->isEmpty()Z
    move-result v2
    if-nez v2, :L9
    const-string v2, "fence/"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/model/BaseRequest;->getServiceId()J
    move-result-wide v3
    sget-object v5, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-static { v15, v3, v4, v5 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0
    move-object/from16 p2, p0
    move/from16 p3, v4
    move-object/from16 p4, v1
    move-object/from16 p5, v2
    move/from16 p6, p1
    move-object/from16 p7, v3
    move-object/from16 p8, p15
    invoke-static/range { p2 .. p8 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
  :L9
    invoke-virtual { v15 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method private static a(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/DeleteFenceRequest;Ljava/lang/StringBuffer;Lcom/baidu/trace/api/fence/OnFenceListener;)Z
  .registers 14
    new-instance v6, Lcom/baidu/trace/api/fence/DeleteFenceResponse;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getTag()I
    move-result v1
    const/4 v4, 0
    sget-object v5, Lcom/baidu/trace/api/fence/FenceType;->local:Lcom/baidu/trace/api/fence/FenceType;
    const/4 v2, 0
    const-string/jumbo v3, "\u6210\u529f"
    move-object v0, v6
    invoke-direct/range { v0 .. v5 }, Lcom/baidu/trace/api/fence/DeleteFenceResponse;-><init>(IILjava/lang/String;Ljava/util/List;Lcom/baidu/trace/api/fence/FenceType;)V
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getFenceIds()Ljava/util/List;
    move-result-object v2
    const/4 v3, 3
    if-eqz v2, :L2
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/DeleteFenceRequest;->getFenceIds()Ljava/util/List;
    move-result-object p2
    invoke-interface { v2, p2 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L0
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L1
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/Long;
    if-eqz v4, :L0
    invoke-virtual { v4 }, Ljava/lang/Long;->longValue()J
    move-result-wide v7
    invoke-static { p0, v7, v8, v1 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;JLjava/lang/String;)Z
    move-result v5
    if-eqz v5, :L0
    invoke-interface { v0, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    invoke-static { v4 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { p3, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    const-string v5, ","
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L0
  :L1
    invoke-interface { v2 }, Ljava/util/List;->clear()V
    goto :L3
  :L2
    invoke-static { p0, v1 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;Ljava/lang/String;)Z
    move-result p0
    if-nez p0, :L3
    const/16 p0, 15003
    invoke-virtual { v6, p0 }, Lcom/baidu/trace/api/fence/DeleteFenceResponse;->setStatus(I)V
    const-string/jumbo p0, "\u5220\u9664\u672c\u5730\u56f4\u680f\u5931\u8d25"
    invoke-virtual { v6, p0 }, Lcom/baidu/trace/api/fence/DeleteFenceResponse;->setMessage(Ljava/lang/String;)V
    invoke-virtual { v6, v0 }, Lcom/baidu/trace/api/fence/DeleteFenceResponse;->setFenceIds(Ljava/util/List;)V
    invoke-static { v3, p1, v6, p4 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    const/4 p0, 0
    return p0
  :L3
    invoke-virtual { v6, v0 }, Lcom/baidu/trace/api/fence/DeleteFenceResponse;->setFenceIds(Ljava/util/List;)V
    invoke-static { v3, p1, v6, p4 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    const/4 p0, 1
    return p0
.end method

.method private static b(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/FenceListRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 13
    new-instance v8, Lcom/baidu/trace/api/fence/FenceListResponse;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getTag()I
    move-result v1
    sget-object v5, Lcom/baidu/trace/api/fence/FenceType;->local:Lcom/baidu/trace/api/fence/FenceType;
    const/4 v6, 0
    const/4 v7, 0
    const/4 v2, 0
    const-string/jumbo v3, "\u6210\u529f"
    const/4 v4, 0
    move-object v0, v8
    invoke-direct/range { v0 .. v7 }, Lcom/baidu/trace/api/fence/FenceListResponse;-><init>(IILjava/lang/String;ILcom/baidu/trace/api/fence/FenceType;Ljava/util/List;I)V
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/FenceListRequest;->getFenceIds()Ljava/util/List;
    move-result-object p2
    invoke-static { p0, v1, p2, v0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result p0
    invoke-virtual { v8, p0 }, Lcom/baidu/trace/api/fence/FenceListResponse;->setSize(I)V
    invoke-virtual { v8, v0 }, Lcom/baidu/trace/api/fence/FenceListResponse;->setFenceInfos(Ljava/util/List;)V
    const/4 p0, 4
    invoke-static { p0, p1, v8, p3 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
.end method

.method private static b(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/HistoryAlarmRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 13
    new-instance v8, Lcom/baidu/trace/api/fence/HistoryAlarmResponse;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/HistoryAlarmRequest;->getTag()I
    move-result v1
    sget-object v6, Lcom/baidu/trace/api/fence/FenceType;->local:Lcom/baidu/trace/api/fence/FenceType;
    const/4 v7, 0
    const/4 v2, 0
    const-string/jumbo v3, "\u6210\u529f"
    const/4 v4, 0
    const/4 v5, 0
    move-object v0, v8
    invoke-direct/range { v0 .. v7 }, Lcom/baidu/trace/api/fence/HistoryAlarmResponse;-><init>(IILjava/lang/String;IILcom/baidu/trace/api/fence/FenceType;Ljava/util/List;)V
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    invoke-static { p0, p2, v0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;Lcom/baidu/trace/api/fence/HistoryAlarmRequest;Ljava/util/List;)V
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result p0
    invoke-virtual { v8, p0 }, Lcom/baidu/trace/api/fence/HistoryAlarmResponse;->setTotal(I)V
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result p0
    invoke-virtual { v8, p0 }, Lcom/baidu/trace/api/fence/HistoryAlarmResponse;->setSize(I)V
    invoke-virtual { v8, v0 }, Lcom/baidu/trace/api/fence/HistoryAlarmResponse;->setFenceAlarmInfos(Ljava/util/List;)V
    const/4 p0, 7
    invoke-static { p0, p1, v8, p3 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
.end method

.method private static b(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 20
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p3
    invoke-virtual/range { p2 .. p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getTag()I
    move-result v3
    invoke-virtual/range { p2 .. p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v4
    invoke-virtual/range { p2 .. p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getLatLng()Lcom/baidu/trace/model/LatLng;
    move-result-object v5
    invoke-virtual/range { p2 .. p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v6
    new-instance v7, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;
    const-string/jumbo v8, "\u6210\u529f"
    sget-object v9, Lcom/baidu/trace/api/fence/FenceType;->local:Lcom/baidu/trace/api/fence/FenceType;
    const/4 v10, 0
    invoke-direct { v7, v3, v10, v8, v9 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    invoke-static { v4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    const/4 v8, 2
    const/4 v9, 6
    if-eqz v3, :L1
    invoke-virtual { v7, v8 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;->setStatus(I)V
    const-string v0, "monitored_person\u53c2\u6570\u9519\u8bef"
    invoke-virtual { v7, v0 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;->setMessage(Ljava/lang/String;)V
  :L0
    invoke-static { v9, v1, v7, v2 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
  :L1
    invoke-static { v5 }, Lcom/baidu/trace/b/g;->a(Lcom/baidu/trace/model/LatLng;)Z
    move-result v3
    const-string v11, "location\u53c2\u6570\u9519\u8bef"
    if-nez v3, :L3
  :L2
    invoke-virtual { v7, v8 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;->setStatus(I)V
    invoke-virtual { v7, v11 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;->setMessage(Ljava/lang/String;)V
    goto :L0
  :L3
    const/4 v3, 0
    if-eqz v6, :L8
    sget-object v12, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    if-eq v12, v6, :L8
    sget-object v12, Lcom/baidu/trace/model/CoordType;->wgs84:Lcom/baidu/trace/model/CoordType;
    if-ne v12, v6, :L4
    iget-wide v12, v5, Lcom/baidu/trace/model/LatLng;->latitude:D
    iget-wide v14, v5, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-static { v12, v13, v14, v15 }, Lcom/baidu/trace/TraceJniInterface;->wgsToBaidu(DD)[D
    move-result-object v6
    goto :L6
  :L4
    sget-object v12, Lcom/baidu/trace/model/CoordType;->gcj02:Lcom/baidu/trace/model/CoordType;
    if-ne v12, v6, :L5
    iget-wide v12, v5, Lcom/baidu/trace/model/LatLng;->latitude:D
    iget-wide v14, v5, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-static { v12, v13, v14, v15 }, Lcom/baidu/trace/TraceJniInterface;->gcjToBaidu(DD)[D
    move-result-object v6
    goto :L6
  :L5
    move-object v6, v3
  :L6
    if-nez v6, :L7
    goto :L2
  :L7
    aget-wide v10, v6, v10
    iput-wide v10, v5, Lcom/baidu/trace/model/LatLng;->latitude:D
    const/4 v8, 1
    aget-wide v10, v6, v8
    iput-wide v10, v5, Lcom/baidu/trace/model/LatLng;->longitude:D
  :L8
    sget-object v6, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    if-nez v6, :L9
    new-instance v6, Lcom/baidu/trace/ao;
    invoke-direct { v6, v0 }, Lcom/baidu/trace/ao;-><init>(Landroid/content/Context;)V
    sput-object v6, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
  :L9
    invoke-static { v0, v3, v3 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)V
    sget-object v0, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    invoke-virtual { v0 }, Lcom/baidu/trace/ao;->a()Z
    move-result v0
    if-eqz v0, :L10
    invoke-static { v9, v1, v7, v2 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
  :L10
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual/range { p2 .. p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getFenceIds()Ljava/util/List;
    move-result-object v3
    if-eqz v3, :L13
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual/range { p2 .. p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->getFenceIds()Ljava/util/List;
    move-result-object v6
    invoke-interface { v3, v6 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    invoke-interface { v3 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v6
  :L11
    invoke-interface { v6 }, Ljava/util/Iterator;->hasNext()Z
    move-result v8
    if-eqz v8, :L12
    invoke-interface { v6 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/Long;
    if-eqz v8, :L11
    sget-object v10, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    invoke-virtual { v8 }, Ljava/lang/Long;->longValue()J
    move-result-wide v11
    invoke-virtual { v10, v11, v12 }, Lcom/baidu/trace/ao;->b(J)Lcom/baidu/trace/api/fence/Fence;
    move-result-object v8
    if-eqz v8, :L11
    invoke-static { v8, v4, v5, v0 }, Lcom/baidu/trace/am;->a(Lcom/baidu/trace/api/fence/Fence;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;Ljava/util/List;)V
    goto :L11
  :L12
    invoke-interface { v3 }, Ljava/util/List;->clear()V
    goto :L14
  :L13
    sget-object v3, Lcom/baidu/trace/az;->a:Lcom/baidu/trace/ao;
    invoke-virtual { v3, v4, v5, v0 }, Lcom/baidu/trace/ao;->a(Ljava/lang/String;Lcom/baidu/trace/model/LatLng;Ljava/util/List;)V
  :L14
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v3
    invoke-virtual { v7, v3 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;->setSize(I)V
    invoke-virtual { v7, v0 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;->setMonitoredStatusInfos(Ljava/util/List;)V
    goto/16 :L0
.end method

.method private static b(Landroid/content/Context;Landroid/os/Handler;Lcom/baidu/trace/api/fence/MonitoredStatusRequest;Lcom/baidu/trace/api/fence/OnFenceListener;)V
  .registers 12
    new-instance v7, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getTag()I
    move-result v1
    sget-object v5, Lcom/baidu/trace/api/fence/FenceType;->local:Lcom/baidu/trace/api/fence/FenceType;
    const/4 v6, 0
    const/4 v2, 0
    const-string/jumbo v3, "\u6210\u529f"
    const/4 v4, 0
    move-object v0, v7
    invoke-direct/range { v0 .. v6 }, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;-><init>(IILjava/lang/String;ILcom/baidu/trace/api/fence/FenceType;Ljava/util/List;)V
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getFenceIds()Ljava/util/List;
    move-result-object v1
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getMonitoredPerson()Ljava/lang/String;
    move-result-object v2
    invoke-static { p0, v1, v2, v0 }, Lcom/baidu/trace/as;->a(Landroid/content/Context;Ljava/util/List;Ljava/lang/String;Ljava/util/List;)V
  :L0
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getFenceIds()Ljava/util/List;
    move-result-object p0
    if-eqz p0, :L3
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result p0
    if-eqz p0, :L3
    new-instance p0, Ljava/util/ArrayList;
    invoke-direct { p0 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { p2 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->getFenceIds()Ljava/util/List;
    move-result-object p2
    invoke-interface { p0, p2 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L1
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Long;
    if-eqz v1, :L1
    new-instance v2, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;
    invoke-direct { v2 }, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;-><init>()V
    invoke-virtual { v1 }, Ljava/lang/Long;->longValue()J
    move-result-wide v3
    invoke-virtual { v2, v3, v4 }, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->setFenceId(J)V
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
    invoke-interface { p0 }, Ljava/util/List;->clear()V
  :L3
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result p0
    invoke-virtual { v7, p0 }, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;->setSize(I)V
    invoke-virtual { v7, v0 }, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;->setMonitoredStatusInfos(Ljava/util/List;)V
    const/4 p0, 5
    invoke-static { p0, p1, v7, p3 }, Lcom/baidu/trace/am;->a(ILandroid/os/Handler;Lcom/baidu/trace/model/BaseResponse;Lcom/baidu/trace/api/fence/OnFenceListener;)V
    return-void
.end method
