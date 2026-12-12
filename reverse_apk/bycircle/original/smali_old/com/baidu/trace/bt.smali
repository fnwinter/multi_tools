.class public final Lcom/baidu/trace/bt;
.super Ljava/lang/Object;

.method public static a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/track/OnTrackListener;)V
  .catch Ljava/lang/Exception; { :L12 .. :L15 } :L17
  .catchall { :L12 .. :L15 } :L16
  .catch Ljava/lang/Exception; { :L20 .. :L33 } :L35
  .catchall { :L20 .. :L33 } :L34
  .registers 22
    move-object/from16 v0, p0
    move/from16 v1, p1
    move/from16 v2, p3
    move-object/from16 v3, p4
    move-object/from16 v4, p5
    const-string v5, "points"
    const-string v6, "end_point"
    const-string v7, "start_point"
    const-string v8, "toll_distance"
    const-string v9, "size"
    const-string v10, "total"
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/model/BaseRequest;->getTag()I
    move-result v11
    instance-of v12, v0, Lcom/baidu/trace/api/track/DistanceRequest;
    if-eqz v12, :L0
    move-object v12, v0
    check-cast v12, Lcom/baidu/trace/api/track/DistanceRequest;
    invoke-virtual { v12 }, Lcom/baidu/trace/api/track/DistanceRequest;->getEntityName()Ljava/lang/String;
    move-result-object v12
    goto :L3
  :L0
    instance-of v12, v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;
    if-eqz v12, :L1
    move-object v12, v0
    check-cast v12, Lcom/baidu/trace/api/track/HistoryTrackRequest;
    invoke-virtual { v12 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getEntityName()Ljava/lang/String;
    move-result-object v12
    goto :L3
  :L1
    instance-of v12, v0, Lcom/baidu/trace/api/track/LatestPointRequest;
    if-eqz v12, :L2
    move-object v12, v0
    check-cast v12, Lcom/baidu/trace/api/track/LatestPointRequest;
    invoke-virtual { v12 }, Lcom/baidu/trace/api/track/LatestPointRequest;->getEntityName()Ljava/lang/String;
    move-result-object v12
    goto :L3
  :L2
    const-string v12, ""
  :L3
    const/4 v13, 1
    const-string v14, "low_speed_distance"
    const-string v15, "distance"
    if-eq v1, v13, :L18
    const/4 v5, 2
    if-eq v1, v5, :L11
    const/4 v5, 3
    if-eq v1, v5, :L9
    const/4 v0, 4
    if-eq v1, v0, :L7
    const/4 v0, 5
    if-eq v1, v0, :L4
    goto :L6
  :L4
    new-instance v0, Lcom/baidu/trace/api/track/AddPointsResponse;
    invoke-direct { v0, v11, v2, v3 }, Lcom/baidu/trace/api/track/AddPointsResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L5
    invoke-static { v3, v0 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/api/track/AddPointsResponse;)V
  :L5
    invoke-virtual { v4, v0 }, Lcom/baidu/trace/api/track/OnTrackListener;->onAddPointsCallback(Lcom/baidu/trace/api/track/AddPointsResponse;)V
  :L6
    return-void
  :L7
    new-instance v0, Lcom/baidu/trace/api/track/AddPointResponse;
    invoke-direct { v0, v11, v2, v3 }, Lcom/baidu/trace/api/track/AddPointResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L8
    invoke-static { v3, v0 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
  :L8
    invoke-virtual { v4, v0 }, Lcom/baidu/trace/api/track/OnTrackListener;->onAddPointCallback(Lcom/baidu/trace/api/track/AddPointResponse;)V
    return-void
  :L9
    new-instance v1, Lcom/baidu/trace/api/track/LatestPointResponse;
    invoke-direct { v1, v11, v2, v3 }, Lcom/baidu/trace/api/track/LatestPointResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L10
    check-cast v0, Lcom/baidu/trace/api/track/LatestPointRequest;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/track/LatestPointRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v0
    invoke-static { v3, v0, v1 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/track/LatestPointResponse;)V
  :L10
    invoke-virtual { v1, v12 }, Lcom/baidu/trace/api/track/LatestPointResponse;->setEntityName(Ljava/lang/String;)V
    invoke-virtual { v4, v1 }, Lcom/baidu/trace/api/track/OnTrackListener;->onLatestPointCallback(Lcom/baidu/trace/api/track/LatestPointResponse;)V
    return-void
  :L11
    new-instance v0, Lcom/baidu/trace/api/track/DistanceResponse;
    invoke-direct { v0, v11, v2, v3 }, Lcom/baidu/trace/api/track/DistanceResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L17
  :L12
    invoke-static { v3, v0 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v1
    if-nez v1, :L13
    goto :L17
  :L13
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1, v3 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v15 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L14
    invoke-virtual { v1, v15 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Lcom/baidu/trace/api/track/DistanceResponse;->setDistance(D)V
  :L14
    invoke-virtual { v1, v14 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L17
    invoke-virtual { v1, v14 }, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D
    move-result-wide v1
    invoke-virtual { v0, v1, v2 }, Lcom/baidu/trace/api/track/DistanceResponse;->setLowSpeedDistance(D)V
  :L15
    goto :L17
  :L16
    move-exception v0
    throw v0
  :L17
    invoke-virtual { v0, v12 }, Lcom/baidu/trace/api/track/DistanceResponse;->setEntityName(Ljava/lang/String;)V
    invoke-virtual { v4, v0 }, Lcom/baidu/trace/api/track/OnTrackListener;->onDistanceCallback(Lcom/baidu/trace/api/track/DistanceResponse;)V
    return-void
  :L18
    new-instance v1, Lcom/baidu/trace/api/track/HistoryTrackResponse;
    invoke-direct { v1, v11, v2, v3 }, Lcom/baidu/trace/api/track/HistoryTrackResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L35
    check-cast v0, Lcom/baidu/trace/api/track/HistoryTrackRequest;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/track/HistoryTrackRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v0
    if-eqz v0, :L19
    goto :L20
  :L19
    sget-object v0, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
  :L20
    invoke-static { v3, v1 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v2
    if-nez v2, :L21
    goto/16 :L35
  :L21
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2, v3 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v10 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L22
    invoke-virtual { v2, v10 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v1, v3 }, Lcom/baidu/trace/api/track/HistoryTrackResponse;->setTotal(I)V
  :L22
    invoke-virtual { v2, v9 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L23
    invoke-virtual { v2, v9 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { v1, v3 }, Lcom/baidu/trace/api/track/HistoryTrackResponse;->setSize(I)V
  :L23
    invoke-virtual { v2, v15 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L24
    invoke-virtual { v2, v15 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v9
    invoke-virtual { v1, v9, v10 }, Lcom/baidu/trace/api/track/HistoryTrackResponse;->setDistance(D)V
  :L24
    invoke-virtual { v2, v8 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L25
    invoke-virtual { v2, v8 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v8
    invoke-virtual { v1, v8, v9 }, Lcom/baidu/trace/api/track/HistoryTrackResponse;->setTollDistance(D)V
  :L25
    invoke-virtual { v2, v7 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    const/4 v8, 0
    if-eqz v3, :L26
    invoke-virtual { v2, v7 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v3
    new-instance v7, Lcom/baidu/trace/model/Point;
    invoke-direct { v7, v8, v0 }, Lcom/baidu/trace/model/Point;-><init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;)V
    invoke-static { v3, v7, v8 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
    invoke-virtual { v1, v7 }, Lcom/baidu/trace/api/track/HistoryTrackResponse;->setStartPoint(Lcom/baidu/trace/model/Point;)V
  :L26
    invoke-virtual { v2, v6 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L27
    invoke-virtual { v2, v6 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v3
    new-instance v6, Lcom/baidu/trace/model/Point;
    invoke-direct { v6, v8, v0 }, Lcom/baidu/trace/model/Point;-><init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;)V
    invoke-static { v3, v6, v8 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
    invoke-virtual { v1, v6 }, Lcom/baidu/trace/api/track/HistoryTrackResponse;->setEndPoint(Lcom/baidu/trace/model/Point;)V
  :L27
    invoke-virtual { v2, v14 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L28
    invoke-virtual { v2, v14 }, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D
    move-result-wide v6
    invoke-virtual { v1, v6, v7 }, Lcom/baidu/trace/api/track/HistoryTrackResponse;->setLowSpeedDistance(D)V
  :L28
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { v2, v5 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :L32
    invoke-virtual { v2, v5 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v2
    invoke-virtual { v2 }, Lorg/json/JSONArray;->length()I
    move-result v5
    const/4 v6, 0
  :L29
    if-ge v6, v5, :L32
    invoke-virtual { v2, v6 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v7
    invoke-virtual { v7 }, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v8
    new-instance v9, Ljava/util/ArrayList;
    invoke-direct { v9 }, Ljava/util/ArrayList;-><init>()V
  :L30
    invoke-interface { v8 }, Ljava/util/Iterator;->hasNext()Z
    move-result v10
    if-eqz v10, :L31
    invoke-interface { v8 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Ljava/lang/String;
    invoke-interface { v9, v10 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L30
  :L31
    new-instance v8, Lcom/baidu/trace/api/track/TrackPoint;
    invoke-direct { v8, v0 }, Lcom/baidu/trace/api/track/TrackPoint;-><init>(Lcom/baidu/trace/model/CoordType;)V
    invoke-static { v7, v8, v9 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
    invoke-interface { v3, v8 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v6, v6, 1
    goto :L29
  :L32
    invoke-virtual { v1, v3 }, Lcom/baidu/trace/api/track/HistoryTrackResponse;->setTrackPoints(Ljava/util/List;)V
  :L33
    goto :L35
  :L34
    move-exception v0
    throw v0
  :L35
    invoke-virtual { v1, v12 }, Lcom/baidu/trace/api/track/HistoryTrackResponse;->setEntityName(Ljava/lang/String;)V
    invoke-virtual { v4, v1 }, Lcom/baidu/trace/api/track/OnTrackListener;->onHistoryTrackCallback(Lcom/baidu/trace/api/track/HistoryTrackResponse;)V
    return-void
.end method

.method protected static a(Ljava/util/Map;Ljava/lang/StringBuffer;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/TrackPoint;",
      ">;>;",
      "Ljava/lang/StringBuffer;",
      ")Z"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L8 } :L10
  .registers 12
    const/4 v0, 0
    if-eqz p0, :L10
    new-instance v1, Lorg/json/JSONArray;
    invoke-direct { v1 }, Lorg/json/JSONArray;-><init>()V
  :L0
    invoke-interface { p0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L9
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Map$Entry;
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/List;
    if-nez v2, :L2
    goto :L1
  :L2
    invoke-interface { v2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L3
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/baidu/trace/api/track/TrackPoint;
    if-nez v4, :L4
    goto :L3
  :L4
    new-instance v5, Lorg/json/JSONObject;
    invoke-direct { v5 }, Lorg/json/JSONObject;-><init>()V
    const-string v6, "entity_name"
    invoke-virtual { v5, v6, v3 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    const-string v6, "loc_time"
    invoke-virtual { v4 }, Lcom/baidu/trace/api/track/TrackPoint;->getLocTime()J
    move-result-wide v7
    invoke-virtual { v5, v6, v7, v8 }, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    invoke-virtual { v4 }, Lcom/baidu/trace/api/track/TrackPoint;->getLocation()Lcom/baidu/trace/model/LatLng;
    move-result-object v6
    if-eqz v6, :L5
    const-string v7, "latitude"
    invoke-virtual { v6 }, Lcom/baidu/trace/model/LatLng;->getLatitude()D
    move-result-wide v8
    invoke-virtual { v5, v7, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    const-string v7, "longitude"
    invoke-virtual { v6 }, Lcom/baidu/trace/model/LatLng;->getLongitude()D
    move-result-wide v8
    invoke-virtual { v5, v7, v8, v9 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
  :L5
    invoke-virtual { v4 }, Lcom/baidu/trace/api/track/TrackPoint;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v6
    if-eqz v6, :L6
    const-string v6, "coord_type_input"
    invoke-virtual { v4 }, Lcom/baidu/trace/api/track/TrackPoint;->getCoordType()Lcom/baidu/trace/model/CoordType;
    move-result-object v7
    invoke-virtual { v7 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  :L6
    const-string v6, "speed"
    invoke-virtual { v4 }, Lcom/baidu/trace/api/track/TrackPoint;->getSpeed()D
    move-result-wide v7
    invoke-virtual { v5, v6, v7, v8 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    const-string v6, "direction"
    invoke-virtual { v4 }, Lcom/baidu/trace/api/track/TrackPoint;->getDirection()I
    move-result v7
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    const-string v6, "height"
    invoke-virtual { v4 }, Lcom/baidu/trace/api/track/TrackPoint;->getHeight()D
    move-result-wide v7
    invoke-virtual { v5, v6, v7, v8 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    const-string v6, "radius"
    invoke-virtual { v4 }, Lcom/baidu/trace/api/track/TrackPoint;->getRadius()D
    move-result-wide v7
    invoke-virtual { v5, v6, v7, v8 }, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;
    const-string v6, "object_name"
    invoke-virtual { v4 }, Lcom/baidu/trace/api/track/TrackPoint;->getObjectName()Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v5, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    invoke-virtual { v4 }, Lcom/baidu/trace/api/track/TrackPoint;->getColumns()Ljava/util/Map;
    move-result-object v4
    if-eqz v4, :L7
    const/4 v6, 0
    invoke-static { v4, v6, v5 }, Lcom/baidu/trace/bt;->a(Ljava/util/Map;Ljava/util/TreeMap;Lorg/json/JSONObject;)Z
    move-result v4
    if-nez v4, :L7
    return v0
  :L7
    invoke-virtual { v1, v5 }, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
  :L8
    goto/16 :L3
  :L9
    invoke-virtual { v1 }, Lorg/json/JSONArray;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    const/4 p0, 1
    return p0
  :L10
    return v0
.end method

.method protected static a(Ljava/util/Map;Ljava/util/TreeMap;Lorg/json/JSONObject;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;",
      "Lorg/json/JSONObject;",
      ")Z"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L2 .. :L4 } :L5
  .registers 7
    invoke-interface { p0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L6
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-static { v1 }, Lcom/baidu/trace/b/g;->b(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L1
    const/4 p0, 0
    return p0
  :L1
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L0
    if-eqz p1, :L3
  :L2
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    const-string v3, "UTF-8"
    invoke-static { v2, v3 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L0
  :L3
    if-eqz p2, :L0
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { p2, v1, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  :L4
    goto :L0
  :L5
    if-eqz p1, :L0
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-virtual { p1, v1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L0
  :L6
    const/4 p0, 1
    return p0
.end method
