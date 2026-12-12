.class public Lcom/baidu/trace/bo;
.super Ljava/lang/Object;

.field public a:[B

.field public b:B

.field public c:[B

.field public d:B

.field public e:B

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/track/AddPointRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .registers 11
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/track/AddPointRequest;->getEntityName()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "entity_name"
    invoke-virtual { p0 }, Lcom/baidu/trace/api/track/AddPointRequest;->getEntityName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    new-instance v1, Lcom/baidu/trace/api/track/AddPointResponse;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/track/AddPointRequest;->getTag()I
    move-result v2
    invoke-direct { v1, v2 }, Lcom/baidu/trace/api/track/AddPointResponse;-><init>(I)V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/track/AddPointRequest;->getPoint()Lcom/baidu/trace/model/Point;
    move-result-object v2
    const/4 v3, 2
    if-nez v2, :L1
    invoke-virtual { v1, v3 }, Lcom/baidu/trace/api/track/AddPointResponse;->setStatus(I)V
    const-string p0, "point\u53c2\u6570\u9519\u8bef"
    invoke-virtual { v1, p0 }, Lcom/baidu/trace/api/track/AddPointResponse;->setMessage(Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/api/track/OnTrackListener;->onAddPointCallback(Lcom/baidu/trace/api/track/AddPointResponse;)V
    return-void
  :L1
    invoke-virtual { v2 }, Lcom/baidu/trace/model/Point;->getLocation()Lcom/baidu/trace/model/LatLng;
    move-result-object v4
    invoke-static { v4 }, Lcom/baidu/trace/b/g;->a(Lcom/baidu/trace/model/LatLng;)Z
    move-result v5
    if-eqz v5, :L6
    invoke-virtual { v4 }, Lcom/baidu/trace/model/LatLng;->getLatitude()D
    move-result-wide v5
    invoke-static { v5, v6 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v5
    const-string v6, "latitude"
    invoke-virtual { v0, v6, v5 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { v4 }, Lcom/baidu/trace/model/LatLng;->getLongitude()D
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v4
    const-string v5, "longitude"
    invoke-virtual { v0, v5, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { v2 }, Lcom/baidu/trace/model/Point;->getLocTime()J
    move-result-wide v4
    const-wide/16 v6, 0
    cmp-long v4, v4, v6
    if-lez v4, :L5
    invoke-virtual { v2 }, Lcom/baidu/trace/model/Point;->getLocTime()J
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v4
    const-string v5, "loc_time"
    invoke-virtual { v0, v5, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { v2 }, Lcom/baidu/trace/model/Point;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v4
    if-eqz v4, :L2
    invoke-virtual { v2 }, Lcom/baidu/trace/model/Point;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v4
    const-string v5, "coord_type_input"
    invoke-virtual { v0, v5, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    invoke-virtual { v2 }, Lcom/baidu/trace/model/Point;->getSpeed()D
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v4
    const-string v5, "speed"
    invoke-virtual { v0, v5, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { v2 }, Lcom/baidu/trace/model/Point;->getDirection()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v4
    const-string v5, "direction"
    invoke-virtual { v0, v5, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { v2 }, Lcom/baidu/trace/model/Point;->getHeight()D
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v4
    const-string v5, "height"
    invoke-virtual { v0, v5, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { v2 }, Lcom/baidu/trace/model/Point;->getRadius()D
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v2
    const-string v4, "radius"
    invoke-virtual { v0, v4, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/track/AddPointRequest;->getObjectName()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L3
    const-string v2, "object_name"
    invoke-virtual { p0 }, Lcom/baidu/trace/api/track/AddPointRequest;->getObjectName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v2, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    invoke-virtual { p0 }, Lcom/baidu/trace/api/track/AddPointRequest;->getColumns()Ljava/util/Map;
    move-result-object v2
    if-eqz v2, :L4
    const/4 v4, 0
    invoke-static { v2, v0, v4 }, Lcom/baidu/trace/bt;->a(Ljava/util/Map;Ljava/util/TreeMap;Lorg/json/JSONObject;)Z
    move-result v2
    if-nez v2, :L4
    invoke-virtual { v1, v3 }, Lcom/baidu/trace/api/track/AddPointResponse;->setStatus(I)V
    const-string p0, "column_key\u53c2\u6570\u9519\u8bef"
    invoke-virtual { v1, p0 }, Lcom/baidu/trace/api/track/AddPointResponse;->setMessage(Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/api/track/OnTrackListener;->onAddPointCallback(Lcom/baidu/trace/api/track/AddPointResponse;)V
    return-void
  :L4
    sget-object v5, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/track/AddPointRequest;->getServiceId()J
    move-result-wide v1
    sget-object v3, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-static { v0, v1, v2, v3 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v7
    const/4 v3, 2
    const-string v4, "track/addpoint"
    const/4 v6, 4
    move-object v2, p0
    move-object v8, p1
    invoke-static/range { v2 .. v8 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { v0 }, Ljava/util/TreeMap;->clear()V
    return-void
  :L5
    invoke-virtual { v1, v3 }, Lcom/baidu/trace/api/track/AddPointResponse;->setStatus(I)V
    const-string p0, "locTime\u53c2\u6570\u9519\u8bef"
    invoke-virtual { v1, p0 }, Lcom/baidu/trace/api/track/AddPointResponse;->setMessage(Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/api/track/OnTrackListener;->onAddPointCallback(Lcom/baidu/trace/api/track/AddPointResponse;)V
    return-void
  :L6
    invoke-virtual { v1, v3 }, Lcom/baidu/trace/api/track/AddPointResponse;->setStatus(I)V
    const-string p0, "location\u53c2\u6570\u9519\u8bef"
    invoke-virtual { v1, p0 }, Lcom/baidu/trace/api/track/AddPointResponse;->setMessage(Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/api/track/OnTrackListener;->onAddPointCallback(Lcom/baidu/trace/api/track/AddPointResponse;)V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/track/AddPointsRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .registers 12
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    new-instance v1, Lcom/baidu/trace/api/track/AddPointsResponse;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/track/AddPointsRequest;->getTag()I
    move-result v2
    invoke-direct { v1, v2 }, Lcom/baidu/trace/api/track/AddPointsResponse;-><init>(I)V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/track/AddPointsRequest;->getPoints()Ljava/util/Map;
    move-result-object v2
    const-string v3, "pointList\u53c2\u6570\u9519\u8bef"
    const/4 v4, 2
    if-nez v2, :L0
    invoke-virtual { v1, v4 }, Lcom/baidu/trace/api/track/AddPointsResponse;->setStatus(I)V
    invoke-virtual { v1, v3 }, Lcom/baidu/trace/api/track/AddPointsResponse;->setMessage(Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/api/track/OnTrackListener;->onAddPointsCallback(Lcom/baidu/trace/api/track/AddPointsResponse;)V
    return-void
  :L0
    new-instance v5, Ljava/lang/StringBuffer;
    invoke-direct { v5 }, Ljava/lang/StringBuffer;-><init>()V
    invoke-static { v2, v5 }, Lcom/baidu/trace/bt;->a(Ljava/util/Map;Ljava/lang/StringBuffer;)Z
    move-result v2
    if-eqz v2, :L2
    invoke-static { v5 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L1
    const-string v1, "point_list"
    invoke-virtual { v5 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    sget-object v6, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/track/AddPointsRequest;->getServiceId()J
    move-result-wide v1
    sget-object v3, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-static { v0, v1, v2, v3 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v8
    const/4 v4, 2
    const-string v5, "track/addpoints"
    const/4 v7, 5
    move-object v3, p0
    move-object v9, p1
    invoke-static/range { v3 .. v9 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { v0 }, Ljava/util/TreeMap;->clear()V
    return-void
  :L2
    invoke-virtual { v1, v4 }, Lcom/baidu/trace/api/track/AddPointsResponse;->setStatus(I)V
    invoke-virtual { v1, v3 }, Lcom/baidu/trace/api/track/AddPointsResponse;->setMessage(Ljava/lang/String;)V
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/api/track/OnTrackListener;->onAddPointsCallback(Lcom/baidu/trace/api/track/AddPointsResponse;)V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/track/DistanceRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .registers 26
    move-object/from16 v0, p0
    move-object/from16 v22, p1
    new-instance v23, Ljava/util/TreeMap;
    move-object/from16 v21, v23
    invoke-direct/range { v23 .. v23 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/DistanceRequest;->getServiceId()J
    move-result-wide v3
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/DistanceRequest;->getEntityName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/DistanceRequest;->getStartTime()J
    move-result-wide v6
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/DistanceRequest;->getEndTime()J
    move-result-wide v8
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/DistanceRequest;->isProcessed()Z
    move-result v10
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/DistanceRequest;->getProcessOption()Lcom/baidu/trace/model/ProcessOption;
    move-result-object v11
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/DistanceRequest;->getSupplementMode()Lcom/baidu/trace/api/track/SupplementMode;
    move-result-object v12
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/DistanceRequest;->getLowSpeedThreshold()D
    move-result-wide v17
    const/16 v19, 0
    const/16 v20, 0
    const-string v1, "track/getdistance"
    const/4 v2, 2
    const/4 v13, 0
    const/4 v14, 0
    const/4 v15, 0
    const/16 v16, 0
    invoke-static/range { v0 .. v22 }, Lcom/baidu/trace/bo;->a(Lcom/baidu/trace/model/BaseRequest;Ljava/lang/String;IJLjava/lang/String;JJZLcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/api/track/SupplementMode;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/model/SortType;IIDLcom/baidu/trace/api/track/SupplementContent;Lcom/baidu/trace/api/track/Extensions;Ljava/util/TreeMap;Lcom/baidu/trace/api/track/OnTrackListener;)V
    invoke-virtual/range { v23 .. v23 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/track/HistoryTrackRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .registers 26
    move-object/from16 v0, p0
    move-object/from16 v22, p1
    new-instance v23, Ljava/util/TreeMap;
    move-object/from16 v21, v23
    invoke-direct/range { v23 .. v23 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getServiceId()J
    move-result-wide v3
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getEntityName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getStartTime()J
    move-result-wide v6
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getEndTime()J
    move-result-wide v8
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->isProcessed()Z
    move-result v10
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getProcessOption()Lcom/baidu/trace/model/ProcessOption;
    move-result-object v11
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getSupplementMode()Lcom/baidu/trace/api/track/SupplementMode;
    move-result-object v12
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v13
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getSortType()Lcom/baidu/trace/model/SortType;
    move-result-object v14
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getPageSize()I
    move-result v15
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getPageIndex()I
    move-result v16
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getLowSpeedThreshold()D
    move-result-wide v17
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getSupplementContent()Lcom/baidu/trace/api/track/SupplementContent;
    move-result-object v19
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getExtensions()Lcom/baidu/trace/api/track/Extensions;
    move-result-object v20
    const-string v1, "track/gettrack"
    const/4 v2, 1
    invoke-static/range { v0 .. v22 }, Lcom/baidu/trace/bo;->a(Lcom/baidu/trace/model/BaseRequest;Ljava/lang/String;IJLjava/lang/String;JJZLcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/api/track/SupplementMode;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/model/SortType;IIDLcom/baidu/trace/api/track/SupplementContent;Lcom/baidu/trace/api/track/Extensions;Ljava/util/TreeMap;Lcom/baidu/trace/api/track/OnTrackListener;)V
    invoke-virtual/range { v23 .. v23 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/track/LatestPointRequest;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .registers 26
    move-object/from16 v0, p0
    move-object/from16 v22, p1
    new-instance v23, Ljava/util/TreeMap;
    move-object/from16 v21, v23
    invoke-direct/range { v23 .. v23 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/LatestPointRequest;->getServiceId()J
    move-result-wide v3
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/LatestPointRequest;->getEntityName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/LatestPointRequest;->getProcessOption()Lcom/baidu/trace/model/ProcessOption;
    move-result-object v11
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/track/LatestPointRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v13
    const/16 v19, 0
    const/16 v20, 0
    const-string v1, "track/getlatestpoint"
    const/4 v2, 3
    const-wide/16 v6, 0
    const-wide/16 v8, 0
    const/4 v10, 0
    const/4 v12, 0
    const/4 v14, 0
    const/4 v15, 0
    const/16 v16, 0
    const-wide/16 v17, 0
    invoke-static/range { v0 .. v22 }, Lcom/baidu/trace/bo;->a(Lcom/baidu/trace/model/BaseRequest;Ljava/lang/String;IJLjava/lang/String;JJZLcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/api/track/SupplementMode;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/model/SortType;IIDLcom/baidu/trace/api/track/SupplementContent;Lcom/baidu/trace/api/track/Extensions;Ljava/util/TreeMap;Lcom/baidu/trace/api/track/OnTrackListener;)V
    invoke-virtual/range { v23 .. v23 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method private static a(Lcom/baidu/trace/model/BaseRequest;Ljava/lang/String;IJLjava/lang/String;JJZLcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/api/track/SupplementMode;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/model/SortType;IIDLcom/baidu/trace/api/track/SupplementContent;Lcom/baidu/trace/api/track/Extensions;Ljava/util/TreeMap;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/baidu/trace/model/BaseRequest;",
      "Ljava/lang/String;",
      "IJ",
      "Ljava/lang/String;",
      "JJZ",
      "Lcom/baidu/trace/model/ProcessOption;",
      "Lcom/baidu/trace/api/track/SupplementMode;",
      "Lcom/baidu/trace/model/CoordType;",
      "Lcom/baidu/trace/model/SortType;",
      "IID",
      "Lcom/baidu/trace/api/track/SupplementContent;",
      "Lcom/baidu/trace/api/track/Extensions;",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;",
      "Lcom/baidu/trace/api/track/OnTrackListener;",
      ")V"
    }
  .end annotation
  .registers 28
    move-object/from16 v0, p21
    invoke-static { p5 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L0
    const-string v1, "entity_name"
    move-object v2, p5
    invoke-virtual { v0, v1, p5 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    const-wide/16 v1, 0
    cmp-long v3, p6, v1
    if-lez v3, :L1
    const-string v3, "start_time"
    invoke-static { p6, p7 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v0, v3, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    cmp-long v1, p8, v1
    if-lez v1, :L2
    const-string v1, "end_time"
    invoke-static { p8, p9 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    if-eqz p10, :L3
    const-string v1, "1"
    goto :L4
  :L3
    const-string v1, "0"
  :L4
    const-string v2, "is_processed"
    invoke-virtual { v0, v2, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    if-eqz p12, :L5
    const-string v1, "supplement_mode"
    invoke-virtual/range { p12 .. p12 }, Lcom/baidu/trace/api/track/SupplementMode;->name()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L5
    move-object/from16 v1, p11
    invoke-static { v1, v0 }, Lcom/baidu/trace/av;->a(Lcom/baidu/trace/model/ProcessOption;Ljava/util/TreeMap;)V
    if-eqz p13, :L6
    const-string v1, "coord_type_output"
    invoke-virtual/range { p13 .. p13 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    if-eqz p14, :L7
    const-string v1, "sort_type"
    invoke-virtual/range { p14 .. p14 }, Lcom/baidu/trace/model/SortType;->name()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L7
    if-lez p15, :L8
    const-string v1, "page_size"
    invoke-static/range { p15 .. p15 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L8
    if-lez p16, :L9
    const-string v1, "page_index"
    invoke-static/range { p16 .. p16 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L9
    const-wide/16 v1, 0
    cmpl-double v1, p17, v1
    if-lez v1, :L10
    const-string v1, "low_speed_threshold"
    invoke-static/range { p17 .. p18 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L10
    if-eqz p19, :L11
    const-string v1, "supplement_content"
    invoke-virtual/range { p19 .. p19 }, Lcom/baidu/trace/api/track/SupplementContent;->name()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L11
    if-eqz p20, :L12
    const-string v1, "extensions"
    invoke-virtual/range { p20 .. p20 }, Lcom/baidu/trace/api/track/Extensions;->name()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L12
    sget-object v1, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    sget-object v2, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    move-wide v3, p3
    invoke-static { v0, p3, p4, v2 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v0
    const/4 v2, 2
    move-object p3, p0
    move p4, v2
    move-object p5, p1
    move-object p6, v1
    move p7, p2
    move-object p8, v0
    move-object/from16 p9, p22
    invoke-static/range { p3 .. p9 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    return-void
.end method
