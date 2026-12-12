.class public Lcom/baidu/trace/a;
.super Ljava/lang/Object;

.field public a:B

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
  .registers 19
    move-object/from16 v0, p0
    move-object/from16 v16, p1
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;->getEntityName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;->getServiceId()J
    move-result-wide v2
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;->getStartTime()J
    move-result-wide v4
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;->getEndTime()J
    move-result-wide v6
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;->getSpeedingThreshold()I
    move-result v12
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;->getThresholdOption()Lcom/baidu/trace/api/analysis/ThresholdOption;
    move-result-object v13
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;->getProcessOption()Lcom/baidu/trace/model/ProcessOption;
    move-result-object v14
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v15
    const-string v8, "analysis/drivingbehavior"
    const/4 v9, 2
    const/4 v10, 0
    const/4 v11, 0
    invoke-static/range { v0 .. v16 }, Lcom/baidu/trace/a;->a(Lcom/baidu/trace/model/BaseRequest;Ljava/lang/String;JJJLjava/lang/String;IIIILcom/baidu/trace/api/analysis/ThresholdOption;Lcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/analysis/StayPointRequest;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
  .registers 19
    move-object/from16 v0, p0
    move-object/from16 v16, p1
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/StayPointRequest;->getEntityName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/StayPointRequest;->getServiceId()J
    move-result-wide v2
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/StayPointRequest;->getStartTime()J
    move-result-wide v4
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/StayPointRequest;->getEndTime()J
    move-result-wide v6
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/StayPointRequest;->getStayTime()I
    move-result v10
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/StayPointRequest;->getStayRadius()I
    move-result v11
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/StayPointRequest;->getProcessOption()Lcom/baidu/trace/model/ProcessOption;
    move-result-object v14
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/api/analysis/StayPointRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v15
    const-string v8, "analysis/staypoint"
    const/4 v9, 1
    const/4 v12, 0
    const/4 v13, 0
    invoke-static/range { v0 .. v16 }, Lcom/baidu/trace/a;->a(Lcom/baidu/trace/model/BaseRequest;Ljava/lang/String;JJJLjava/lang/String;IIIILcom/baidu/trace/api/analysis/ThresholdOption;Lcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
    return-void
.end method

.method private static a(Lcom/baidu/trace/api/analysis/ThresholdOption;Ljava/util/TreeMap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/baidu/trace/api/analysis/ThresholdOption;",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 6
    invoke-virtual { p0 }, Lcom/baidu/trace/api/analysis/ThresholdOption;->getSpeedingThreshold()D
    move-result-wide v0
    const-wide/16 v2, 0
    cmpl-double v0, v0, v2
    if-lez v0, :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/analysis/ThresholdOption;->getSpeedingThreshold()D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v0
    const-string v1, "speeding_threshold"
    invoke-virtual { p1, v1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/analysis/ThresholdOption;->getHarshAccelerationThreshold()D
    move-result-wide v0
    cmpl-double v0, v0, v2
    if-lez v0, :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/analysis/ThresholdOption;->getHarshAccelerationThreshold()D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v0
    const-string v1, "harsh_acceleration_threshold"
    invoke-virtual { p1, v1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/analysis/ThresholdOption;->getHarshBreakingThreshold()D
    move-result-wide v0
    cmpg-double v0, v0, v2
    if-gez v0, :L2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/analysis/ThresholdOption;->getHarshBreakingThreshold()D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v0
    const-string v1, "harsh_breaking_threshold"
    invoke-virtual { p1, v1, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/analysis/ThresholdOption;->getHarshSteeringThreshold()D
    move-result-wide v0
    cmpl-double v0, v0, v2
    if-lez v0, :L3
    invoke-virtual { p0 }, Lcom/baidu/trace/api/analysis/ThresholdOption;->getHarshSteeringThreshold()D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object p0
    const-string v0, "harsh_steering_threshold"
    invoke-virtual { p1, v0, p0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    return-void
.end method

.method public static a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
  .catch Ljava/lang/Exception; { :L4 .. :L8 } :L23
  .catchall { :L4 .. :L8 } :L22
  .catch Ljava/lang/Exception; { :L9 .. :L18 } :L19
  .catchall { :L9 .. :L18 } :L22
  .catch Ljava/lang/Exception; { :L20 .. :L21 } :L23
  .catchall { :L20 .. :L21 } :L22
  .registers 24
    move/from16 v0, p1
    move/from16 v1, p3
    move-object/from16 v2, p4
    move-object/from16 v3, p5
    const-string v4, "latitude"
    const-string v5, "coord_type"
    const-string v6, "longitude"
    const-string v7, "stay_point"
    const-string v8, "duration"
    const-string v9, "end_time"
    const-string v10, "start_time"
    const-string v11, "stay_points"
    const-string v12, "staypoint_num"
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/model/BaseRequest;->getTag()I
    move-result v13
    const/4 v14, 1
    if-eq v0, v14, :L3
    const/4 v4, 2
    if-eq v0, v4, :L0
    goto :L2
  :L0
    new-instance v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;
    invoke-direct { v0, v13, v1, v2 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L1
    move-object/from16 v1, p0
    check-cast v1, Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;
    invoke-virtual { v1 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    invoke-static { v2, v1, v0 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;)V
  :L1
    invoke-interface { v3, v0 }, Lcom/baidu/trace/api/analysis/OnAnalysisListener;->onDrivingBehaviorCallback(Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;)V
  :L2
    return-void
  :L3
    new-instance v0, Lcom/baidu/trace/api/analysis/StayPointResponse;
    invoke-direct { v0, v13, v1, v2 }, Lcom/baidu/trace/api/analysis/StayPointResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L23
  :L4
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1, v2 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-static { v2, v0 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v2
    if-nez v2, :L5
    goto/16 :L23
  :L5
    invoke-virtual { v1, v12 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L6
    invoke-virtual { v1, v12 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/baidu/trace/api/analysis/StayPointResponse;->setStayPointNum(I)V
  :L6
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { v1, v11 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v12
    if-eqz v12, :L20
    invoke-virtual { v1, v11 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v1
    invoke-virtual { v1 }, Lorg/json/JSONArray;->length()I
    move-result v11
    const/4 v12, 0
  :L7
    if-ge v12, v11, :L20
    new-instance v13, Lcom/baidu/trace/api/analysis/StayPoint;
    invoke-direct { v13 }, Lcom/baidu/trace/api/analysis/StayPoint;-><init>()V
    invoke-virtual { v1, v12 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v14
    invoke-virtual { v14, v10 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v15
  :L8
    if-eqz v15, :L10
    move-object/from16 p0, v0
    move-object/from16 p1, v1
  :L9
    invoke-virtual { v14, v10 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v0
    invoke-virtual { v13, v0, v1 }, Lcom/baidu/trace/api/analysis/StayPoint;->setStartTime(J)V
    goto :L11
  :L10
    move-object/from16 p0, v0
    move-object/from16 p1, v1
  :L11
    invoke-virtual { v14, v9 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L12
    invoke-virtual { v14, v9 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v0
    invoke-virtual { v13, v0, v1 }, Lcom/baidu/trace/api/analysis/StayPoint;->setEndTime(J)V
  :L12
    invoke-virtual { v14, v8 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L13
    invoke-virtual { v14, v8 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v13, v0 }, Lcom/baidu/trace/api/analysis/StayPoint;->setDuration(I)V
  :L13
    invoke-virtual { v14, v7 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L16
    invoke-virtual { v14, v7 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v0
    invoke-virtual { v0, v6 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L14
    invoke-virtual { v0, v4 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L14
    new-instance v1, Lcom/baidu/trace/model/LatLng;
    invoke-virtual { v0, v4 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v14
    move-object/from16 v16, v7
    move-object/from16 v17, v8
    invoke-virtual { v0, v6 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v7
    invoke-direct { v1, v14, v15, v7, v8 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    invoke-virtual { v13, v1 }, Lcom/baidu/trace/api/analysis/StayPoint;->setLocation(Lcom/baidu/trace/model/LatLng;)V
    goto :L15
  :L14
    move-object/from16 v16, v7
    move-object/from16 v17, v8
  :L15
    invoke-virtual { v0, v5 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L17
    invoke-virtual { v0, v5 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/trace/model/CoordType;->valueOf(Ljava/lang/String;)Lcom/baidu/trace/model/CoordType;
    move-result-object v0
    invoke-virtual { v13, v0 }, Lcom/baidu/trace/api/analysis/StayPoint;->setCoordType(Lcom/baidu/trace/model/CoordType;)V
    goto :L17
  :L16
    move-object/from16 v16, v7
    move-object/from16 v17, v8
  :L17
    invoke-interface { v2, v13 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L18
    add-int/lit8 v12, v12, 1
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v7, v16
    move-object/from16 v8, v17
    goto/16 :L7
  :L19
    move-object/from16 v0, p0
    goto :L23
  :L20
    invoke-virtual { v0, v2 }, Lcom/baidu/trace/api/analysis/StayPointResponse;->setStayPoints(Ljava/util/List;)V
  :L21
    goto :L23
  :L22
    move-exception v0
    throw v0
  :L23
    invoke-interface { v3, v0 }, Lcom/baidu/trace/api/analysis/OnAnalysisListener;->onStayPointCallback(Lcom/baidu/trace/api/analysis/StayPointResponse;)V
    return-void
.end method

.method private static a(Lcom/baidu/trace/model/BaseRequest;Ljava/lang/String;JJJLjava/lang/String;IIIILcom/baidu/trace/api/analysis/ThresholdOption;Lcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
  .registers 25
    move-object v0, p0
    move-object/from16 v1, p13
    move-object/from16 v2, p16
    invoke-static { p1 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :L2
    instance-of v1, v0, Lcom/baidu/trace/api/analysis/StayPointRequest;
    const-string v3, "entityName\u53c2\u6570\u9519\u8bef"
    const/4 v4, 2
    if-eqz v1, :L0
    new-instance v1, Lcom/baidu/trace/api/analysis/StayPointResponse;
    invoke-virtual { p0 }, Lcom/baidu/trace/model/BaseRequest;->getTag()I
    move-result v0
    invoke-direct { v1, v0, v4, v3 }, Lcom/baidu/trace/api/analysis/StayPointResponse;-><init>(IILjava/lang/String;)V
    invoke-interface { v2, v1 }, Lcom/baidu/trace/api/analysis/OnAnalysisListener;->onStayPointCallback(Lcom/baidu/trace/api/analysis/StayPointResponse;)V
    return-void
  :L0
    instance-of v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;
    if-eqz v1, :L1
    new-instance v1, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;
    invoke-virtual { p0 }, Lcom/baidu/trace/model/BaseRequest;->getTag()I
    move-result v0
    invoke-direct { v1, v0, v4, v3 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;-><init>(IILjava/lang/String;)V
    invoke-interface { v2, v1 }, Lcom/baidu/trace/api/analysis/OnAnalysisListener;->onDrivingBehaviorCallback(Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;)V
  :L1
    return-void
  :L2
    new-instance v3, Ljava/util/TreeMap;
    invoke-direct { v3 }, Ljava/util/TreeMap;-><init>()V
    const-string v4, "entity_name"
    move-object v5, p1
    invoke-virtual { v3, v4, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-wide/16 v4, 0
    cmp-long v6, p4, v4
    if-lez v6, :L3
    const-string v6, "start_time"
    invoke-static { p4, p5 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v3, v6, v7 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    cmp-long v4, p6, v4
    if-lez v4, :L4
    const-string v4, "end_time"
    invoke-static { p6, p7 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v3, v4, v5 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    if-lez p10, :L5
    const-string v4, "stay_time"
    invoke-static/range { p10 .. p10 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v3, v4, v5 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L5
    if-lez p11, :L6
    const-string v4, "stay_radius"
    invoke-static/range { p11 .. p11 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v3, v4, v5 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    if-eqz v1, :L7
    invoke-static { v1, v3 }, Lcom/baidu/trace/a;->a(Lcom/baidu/trace/api/analysis/ThresholdOption;Ljava/util/TreeMap;)V
  :L7
    if-lez p12, :L8
    const-string v1, "speeding_threshold"
    invoke-static/range { p12 .. p12 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v1, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L8
    move-object/from16 v1, p14
    invoke-static { v1, v3 }, Lcom/baidu/trace/av;->a(Lcom/baidu/trace/model/ProcessOption;Ljava/util/TreeMap;)V
    if-eqz p15, :L9
    const-string v1, "coord_type_output"
    invoke-virtual/range { p15 .. p15 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v3, v1, v4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L9
    sget-object v1, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    sget-object v4, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    move-wide v5, p2
    invoke-static { v3, p2, p3, v4 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v4
    const/4 v5, 4
    move p1, v5
    move-object/from16 p2, p8
    move-object p3, v1
    move/from16 p4, p9
    move-object p5, v4
    move-object/from16 p6, p16
    invoke-static/range { p0 .. p6 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { v3 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method
