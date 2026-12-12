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
    move-object/from16 v0, p0
    move-object/from16 v16, p1
    invoke-static/range { v0 .. v16 }, Lcom/baidu/trace/a;->a(Lcom/baidu/trace/model/BaseRequest;Ljava/lang/String;JJJLjava/lang/String;IIIILcom/baidu/trace/api/analysis/ThresholdOption;Lcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/analysis/StayPointRequest;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
  .registers 19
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
    move-object/from16 v0, p0
    move-object/from16 v16, p1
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
  .catch Ljava/lang/Exception; { :L3 .. :L16 } :L18
  .catchall { :L3 .. :L16 } :L17
  .registers 25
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
    if-eq v0, v14, :L2
    const/4 v4, 2
    if-eq v0, v4, :L0
    return-void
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
    return-void
  :L2
    new-instance v0, Lcom/baidu/trace/api/analysis/StayPointResponse;
    invoke-direct { v0, v13, v1, v2 }, Lcom/baidu/trace/api/analysis/StayPointResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L18
  :L3
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1, v2 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-static { v2, v0 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v2
    if-nez v2, :L4
    goto/16 :L18
  :L4
    invoke-virtual { v1, v12 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L5
    invoke-virtual { v1, v12 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/baidu/trace/api/analysis/StayPointResponse;->setStayPointNum(I)V
  :L5
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { v1, v11 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v12
    if-eqz v12, :L15
    invoke-virtual { v1, v11 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v1
    invoke-virtual { v1 }, Lorg/json/JSONArray;->length()I
    move-result v11
    const/4 v12, 0
  :L6
    if-ge v12, v11, :L15
    new-instance v13, Lcom/baidu/trace/api/analysis/StayPoint;
    invoke-direct { v13 }, Lcom/baidu/trace/api/analysis/StayPoint;-><init>()V
    invoke-virtual { v1, v12 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v14
    invoke-virtual { v14, v10 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v15
    if-eqz v15, :L7
    move/from16 p0, v11
    move v15, v12
    invoke-virtual { v14, v10 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v11
    invoke-virtual { v13, v11, v12 }, Lcom/baidu/trace/api/analysis/StayPoint;->setStartTime(J)V
    goto :L8
  :L7
    move/from16 p0, v11
    move v15, v12
  :L8
    invoke-virtual { v14, v9 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v11
    if-eqz v11, :L9
    invoke-virtual { v14, v9 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v11
    invoke-virtual { v13, v11, v12 }, Lcom/baidu/trace/api/analysis/StayPoint;->setEndTime(J)V
  :L9
    invoke-virtual { v14, v8 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v11
    if-eqz v11, :L10
    invoke-virtual { v14, v8 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v11
    invoke-virtual { v13, v11 }, Lcom/baidu/trace/api/analysis/StayPoint;->setDuration(I)V
  :L10
    invoke-virtual { v14, v7 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v11
    if-eqz v11, :L13
    invoke-virtual { v14, v7 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v11
    invoke-virtual { v11, v6 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v12
    if-eqz v12, :L11
    invoke-virtual { v11, v4 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v12
    if-eqz v12, :L11
    new-instance v12, Lcom/baidu/trace/model/LatLng;
    move-object v14, v7
    move-object/from16 v16, v8
    invoke-virtual { v11, v4 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v7
    move-object/from16 v17, v9
    move-object/from16 v18, v10
    invoke-virtual { v11, v6 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v9
    invoke-direct { v12, v7, v8, v9, v10 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    invoke-virtual { v13, v12 }, Lcom/baidu/trace/api/analysis/StayPoint;->setLocation(Lcom/baidu/trace/model/LatLng;)V
    goto :L12
  :L11
    move-object v14, v7
    move-object/from16 v16, v8
    move-object/from16 v17, v9
    move-object/from16 v18, v10
  :L12
    invoke-virtual { v11, v5 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L14
    invoke-virtual { v11, v5 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-static { v7 }, Lcom/baidu/trace/model/CoordType;->valueOf(Ljava/lang/String;)Lcom/baidu/trace/model/CoordType;
    move-result-object v7
    invoke-virtual { v13, v7 }, Lcom/baidu/trace/api/analysis/StayPoint;->setCoordType(Lcom/baidu/trace/model/CoordType;)V
    goto :L14
  :L13
    move-object v14, v7
    move-object/from16 v16, v8
    move-object/from16 v17, v9
    move-object/from16 v18, v10
  :L14
    invoke-interface { v2, v13 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v12, v15, 1
    move/from16 v11, p0
    move-object v7, v14
    move-object/from16 v8, v16
    move-object/from16 v9, v17
    move-object/from16 v10, v18
    goto/16 :L6
  :L15
    invoke-virtual { v0, v2 }, Lcom/baidu/trace/api/analysis/StayPointResponse;->setStayPoints(Ljava/util/List;)V
  :L16
    goto :L18
  :L17
    move-exception v0
    throw v0
  :L18
    invoke-interface { v3, v0 }, Lcom/baidu/trace/api/analysis/OnAnalysisListener;->onStayPointCallback(Lcom/baidu/trace/api/analysis/StayPointResponse;)V
    return-void
.end method

.method private static a(Lcom/baidu/trace/model/BaseRequest;Ljava/lang/String;JJJLjava/lang/String;IIIILcom/baidu/trace/api/analysis/ThresholdOption;Lcom/baidu/trace/model/ProcessOption;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/analysis/OnAnalysisListener;)V
  .registers 22
    move-object/from16 v0, p13
    move-object/from16 v1, p16
    invoke-static { p1 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :L2
    instance-of p1, p0, Lcom/baidu/trace/api/analysis/StayPointRequest;
    const-string p2, "entityName\u53c2\u6570\u9519\u8bef"
    const/4 p3, 2
    if-eqz p1, :L0
    new-instance p1, Lcom/baidu/trace/api/analysis/StayPointResponse;
    invoke-virtual { p0 }, Lcom/baidu/trace/model/BaseRequest;->getTag()I
    move-result p0
    invoke-direct { p1, p0, p3, p2 }, Lcom/baidu/trace/api/analysis/StayPointResponse;-><init>(IILjava/lang/String;)V
    invoke-interface { v1, p1 }, Lcom/baidu/trace/api/analysis/OnAnalysisListener;->onStayPointCallback(Lcom/baidu/trace/api/analysis/StayPointResponse;)V
    return-void
  :L0
    instance-of p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorRequest;
    if-eqz p1, :L1
    new-instance p1, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;
    invoke-virtual { p0 }, Lcom/baidu/trace/model/BaseRequest;->getTag()I
    move-result p0
    invoke-direct { p1, p0, p3, p2 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;-><init>(IILjava/lang/String;)V
    invoke-interface { v1, p1 }, Lcom/baidu/trace/api/analysis/OnAnalysisListener;->onDrivingBehaviorCallback(Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;)V
  :L1
    return-void
  :L2
    new-instance v2, Ljava/util/TreeMap;
    invoke-direct { v2 }, Ljava/util/TreeMap;-><init>()V
    const-string v3, "entity_name"
    invoke-virtual { v2, v3, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const-wide/16 v3, 0
    cmp-long p1, p4, v3
    if-lez p1, :L3
    const-string p1, "start_time"
    invoke-static { p4, p5 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object p4
    invoke-virtual { v2, p1, p4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    cmp-long p1, p6, v3
    if-lez p1, :L4
    const-string p1, "end_time"
    invoke-static { p6, p7 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object p4
    invoke-virtual { v2, p1, p4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    if-lez p10, :L5
    const-string p1, "stay_time"
    invoke-static { p10 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p4
    invoke-virtual { v2, p1, p4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L5
    if-lez p11, :L6
    const-string p1, "stay_radius"
    invoke-static/range { p11 .. p11 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p4
    invoke-virtual { v2, p1, p4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    if-eqz v0, :L7
    invoke-static { v0, v2 }, Lcom/baidu/trace/a;->a(Lcom/baidu/trace/api/analysis/ThresholdOption;Ljava/util/TreeMap;)V
  :L7
    if-lez p12, :L8
    const-string p1, "speeding_threshold"
    invoke-static/range { p12 .. p12 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p4
    invoke-virtual { v2, p1, p4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L8
    move-object/from16 p1, p14
    invoke-static { p1, v2 }, Lcom/baidu/trace/av;->a(Lcom/baidu/trace/model/ProcessOption;Ljava/util/TreeMap;)V
    if-eqz p15, :L9
    const-string p1, "coord_type_output"
    invoke-virtual/range { p15 .. p15 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object p4
    invoke-virtual { v2, p1, p4 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L9
    sget-object p4, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    sget-object p1, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    invoke-static { v2, p2, p3, p1 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object p6
    const/4 p2, 4
    move-object p1, p0
    move-object p3, p8
    move p5, p9
    move-object p7, v1
    invoke-static/range { p1 .. p7 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { v2 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method
