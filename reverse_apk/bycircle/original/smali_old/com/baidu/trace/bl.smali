.class public Lcom/baidu/trace/bl;
.super Ljava/lang/Object;

.field public a:Ljava/lang/String;

.field public b:I

.field public c:B

.field public d:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/baidu/trace/api/fence/DeleteFenceResponse;)V
  .catch Ljava/lang/Exception; { :L0 .. :L4 } :L6
  .catchall { :L0 .. :L4 } :L5
  .registers 7
    const-string v0, "fence_ids"
  :L0
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-static { p0, p1 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result p0
    if-nez p0, :L1
    return-void
  :L1
    new-instance p0, Ljava/util/ArrayList;
    invoke-direct { p0 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { v1, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L3
    invoke-virtual { v1, v0 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v0
    invoke-virtual { v0 }, Lorg/json/JSONArray;->length()I
    move-result v1
    const/4 v2, 0
  :L2
    if-ge v2, v1, :L3
    invoke-virtual { v0, v2 }, Lorg/json/JSONArray;->getLong(I)J
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v3
    invoke-interface { p0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/api/fence/DeleteFenceResponse;->setFenceIds(Ljava/util/List;)V
  :L4
    return-void
  :L5
    move-exception p0
    throw p0
  :L6
    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;)V
  .catch Lorg/json/JSONException; { :L0 .. :L1 } :L8
  .registers 5
  :L0
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  :L1
    invoke-static { p0, p1 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result p0
    if-nez p0, :L2
    return-void
  :L2
    const-string p0, "total"
    invoke-virtual { v0, p0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L3
    invoke-virtual { v0, p0 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I
    move-result p0
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->setTotalSize(I)V
  :L3
    const-string p0, "size"
    invoke-virtual { v0, p0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L4
    invoke-virtual { v0, p0 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I
    move-result p0
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->setPageSize(I)V
  :L4
    const-string p0, "monitored_person"
    invoke-virtual { v0, p0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L7
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { v0, p0 }, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object p0
    const/4 v0, 0
  :L5
    invoke-virtual { p0 }, Lorg/json/JSONArray;->length()I
    move-result v2
    if-ge v0, v2, :L6
    invoke-virtual { p0, v0 }, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L5
  :L6
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->setMonitoredPerson(Ljava/util/List;)V
  :L7
    return-void
  :L8
    const/16 p0, 14001
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->setStatus(I)V
    const-string/jumbo p0, "\u89e3\u6790\u54cd\u5e94\u5931\u8d25"
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/api/fence/ListMonitoredPersonResponse;->setMessage(Ljava/lang/String;)V
    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/baidu/trace/api/fence/UpdateFenceResponse;)V
  .catch Lorg/json/JSONException; { :L0 .. :L5 } :L7
  .catchall { :L0 .. :L5 } :L6
  .registers 6
    const-string v0, "district_list"
    const-string v1, "district"
  :L0
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-static { p0, p1 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result p0
    if-nez p0, :L1
    return-void
  :L1
    invoke-virtual { v2, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L2
    invoke-virtual { v2, v1 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setDistrict(Ljava/lang/String;)V
  :L2
    invoke-virtual { v2, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L5
    invoke-virtual { v2, v0 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object p0
    invoke-virtual { p0 }, Lorg/json/JSONArray;->length()I
    move-result v0
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    const/4 v2, 0
  :L3
    if-ge v2, v0, :L4
    invoke-virtual { p0, v2 }, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;
    move-result-object v3
    invoke-interface { v1, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v2, v2, 1
    goto :L3
  :L4
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->setDistrictList(Ljava/util/List;)V
  :L5
    return-void
  :L6
    move-exception p0
    throw p0
  :L7
    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/baidu/trace/api/track/AddPointsResponse;)V
  .catch Ljava/lang/Exception; { :L0 .. :L8 } :L10
  .catchall { :L0 .. :L8 } :L9
  .registers 10
    const-string v0, "internal_error"
    const-string v1, "param_error"
    const-string v2, "fail_info"
    const-string v3, "success_num"
  :L0
    invoke-static { p0, p1 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v4
    if-nez v4, :L1
    return-void
  :L1
    new-instance v4, Lorg/json/JSONObject;
    invoke-direct { v4, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v3 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L2
    invoke-virtual { v4, v3 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p0
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/api/track/AddPointsResponse;->setSuccessNum(I)V
  :L2
    new-instance p0, Lcom/baidu/trace/api/track/FailInfo;
    invoke-direct { p0 }, Lcom/baidu/trace/api/track/FailInfo;-><init>()V
    invoke-virtual { v4, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L7
    invoke-virtual { v4, v2 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { v2, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v4
    const/4 v5, 0
    if-eqz v4, :L4
    invoke-virtual { v2, v1 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v1
    move v4, v5
  :L3
    invoke-virtual { v1 }, Lorg/json/JSONArray;->length()I
    move-result v6
    if-ge v4, v6, :L4
    new-instance v6, Lcom/baidu/trace/api/track/FailInfo$ParamError;
    invoke-static { p0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    invoke-direct { v6, p0 }, Lcom/baidu/trace/api/track/FailInfo$ParamError;-><init>(Lcom/baidu/trace/api/track/FailInfo;)V
    invoke-virtual { v1, v4 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v7
    invoke-static { v7, v6 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/api/track/FailInfo$InternalError;)V
    invoke-interface { v3, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v4, v4, 1
    goto :L3
  :L4
    invoke-virtual { p0, v3 }, Lcom/baidu/trace/api/track/FailInfo;->setParamErrors(Ljava/util/List;)V
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { v2, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L6
    invoke-virtual { v2, v0 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v0
  :L5
    invoke-virtual { v0 }, Lorg/json/JSONArray;->length()I
    move-result v2
    if-ge v5, v2, :L6
    new-instance v2, Lcom/baidu/trace/api/track/FailInfo$InternalError;
    invoke-static { p0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    invoke-direct { v2, p0 }, Lcom/baidu/trace/api/track/FailInfo$InternalError;-><init>(Lcom/baidu/trace/api/track/FailInfo;)V
    invoke-virtual { v0, v5 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v3
    invoke-static { v3, v2 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/api/track/FailInfo$InternalError;)V
    invoke-interface { v1, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v5, v5, 1
    goto :L5
  :L6
    invoke-virtual { p0, v1 }, Lcom/baidu/trace/api/track/FailInfo;->setInternalErrors(Ljava/util/List;)V
  :L7
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/api/track/AddPointsResponse;->setFailInfo(Lcom/baidu/trace/api/track/FailInfo;)V
  :L8
    return-void
  :L9
    move-exception p0
    throw p0
  :L10
    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)V
  .catch Ljava/lang/Exception; { :L0 .. :L11 } :L13
  .catchall { :L0 .. :L11 } :L12
  .registers 11
    const-string v0, "monitored_status"
    const-string v1, "fence_id"
    const-string v2, "monitored_statuses"
    const-string v3, "size"
    const-string v4, "total"
  :L0
    new-instance v5, Lorg/json/JSONObject;
    invoke-direct { v5, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-static { p0, p1 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result p0
    if-nez p0, :L1
    return-void
  :L1
    invoke-virtual { v5, v4 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L3
    instance-of p0, p1, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;
    if-eqz p0, :L2
    move-object p0, p1
    check-cast p0, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;
    invoke-virtual { v5, v4 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I
    move-result v4
    invoke-virtual { p0, v4 }, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;->setTotalSize(I)V
    goto :L3
  :L2
    instance-of p0, p1, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;
    if-eqz p0, :L3
    move-object p0, p1
    check-cast p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;
    invoke-virtual { v5, v4 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I
    move-result v4
    invoke-virtual { p0, v4 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;->setTotalSize(I)V
  :L3
    invoke-virtual { v5, v3 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L5
    instance-of p0, p1, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;
    if-eqz p0, :L4
    move-object p0, p1
    check-cast p0, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;
    invoke-virtual { v5, v3 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { p0, v3 }, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;->setSize(I)V
    goto :L5
  :L4
    instance-of p0, p1, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;
    if-eqz p0, :L5
    move-object p0, p1
    check-cast p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;
    invoke-virtual { v5, v3 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v3
    invoke-virtual { p0, v3 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;->setSize(I)V
  :L5
    new-instance p0, Ljava/util/ArrayList;
    invoke-direct { p0 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L9
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v2
    invoke-virtual { v2 }, Lorg/json/JSONArray;->length()I
    move-result v3
    const/4 v4, 0
  :L6
    if-ge v4, v3, :L9
    new-instance v5, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;
    invoke-direct { v5 }, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;-><init>()V
    invoke-virtual { v2, v4 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v6
    invoke-virtual { v6, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L7
    invoke-virtual { v6, v1 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v7
    invoke-virtual { v5, v7, v8 }, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->setFenceId(J)V
  :L7
    invoke-virtual { v6, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L8
    const-class v7, Lcom/baidu/trace/api/fence/MonitoredStatus;
    invoke-virtual { v6, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-static { v7, v6 }, Lcom/baidu/trace/api/fence/MonitoredStatus;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v6
    check-cast v6, Lcom/baidu/trace/api/fence/MonitoredStatus;
    invoke-virtual { v5, v6 }, Lcom/baidu/trace/api/fence/MonitoredStatusInfo;->setMonitoredStatus(Lcom/baidu/trace/api/fence/MonitoredStatus;)V
  :L8
    invoke-interface { p0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v4, v4, 1
    goto :L6
  :L9
    instance-of v0, p1, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;
    if-eqz v0, :L10
    check-cast p1, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/api/fence/MonitoredStatusResponse;->setMonitoredStatusInfos(Ljava/util/List;)V
    return-void
  :L10
    instance-of v0, p1, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;
    if-eqz v0, :L11
    check-cast p1, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationResponse;->setMonitoredStatusInfos(Ljava/util/List;)V
  :L11
    return-void
  :L12
    move-exception p0
    throw p0
  :L13
    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;)V
  .catch Ljava/lang/Exception; { :L1 .. :L31 } :L33
  .catchall { :L1 .. :L31 } :L32
  .registers 30
    move-object/from16 v0, p0
    move-object/from16 v1, p2
    const-string v2, "speeding_points"
    const-string v3, "speeding_distance"
    const-string v4, "harsh_steering"
    const-string v5, "harsh_breaking"
    const-string v6, "harsh_acceleration"
    const-string v7, "speeding"
    const-string v8, "end_point"
    const-string v9, "start_point"
    const-string v10, "harsh_steering_num"
    const-string v11, "harsh_breaking_num"
    const-string v12, "harsh_acceleration_num"
    const-string v13, "speeding_num"
    const-string v14, "max_speed"
    const-string v15, "average_speed"
    move-object/from16 v16, v2
    const-string v2, "duration"
    move-object/from16 v17, v3
    const-string v3, "distance"
    if-eqz p1, :L0
    move-object/from16 v19, v4
    move-object/from16 v18, v5
    move-object/from16 v4, p1
    goto :L1
  :L0
    sget-object v18, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    move-object/from16 v19, v4
    move-object/from16 v4, v18
    move-object/from16 v18, v5
  :L1
    new-instance v5, Lorg/json/JSONObject;
    invoke-direct { v5, v0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v0
    if-nez v0, :L2
    return-void
  :L2
    invoke-virtual { v5, v3 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L3
    move-object v0, v6
    move-object/from16 v20, v7
    invoke-virtual { v5, v3 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v6
    invoke-virtual { v1, v6, v7 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setDistance(D)V
    goto :L4
  :L3
    move-object v0, v6
    move-object/from16 v20, v7
  :L4
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L5
    invoke-virtual { v5, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setDuration(I)V
  :L5
    invoke-virtual { v5, v15 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L6
    invoke-virtual { v5, v15 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setAverageSpeed(D)V
  :L6
    invoke-virtual { v5, v14 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L7
    invoke-virtual { v5, v14 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setMaxSpeed(D)V
  :L7
    invoke-virtual { v5, v13 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L8
    invoke-virtual { v5, v13 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setSpeedingNum(I)V
  :L8
    invoke-virtual { v5, v12 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L9
    invoke-virtual { v5, v12 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setHarshAccelerationNum(I)V
  :L9
    invoke-virtual { v5, v11 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L10
    invoke-virtual { v5, v11 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setHarshBreakingNum(I)V
  :L10
    invoke-virtual { v5, v10 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L11
    invoke-virtual { v5, v10 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setHarshSteeringNum(I)V
  :L11
    invoke-virtual { v5, v9 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    const/4 v3, 0
    if-eqz v2, :L12
    invoke-virtual { v5, v9 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    new-instance v6, Lcom/baidu/trace/api/analysis/StartPoint;
    invoke-direct { v6, v4 }, Lcom/baidu/trace/api/analysis/StartPoint;-><init>(Lcom/baidu/trace/model/CoordType;)V
    invoke-static { v2, v6, v3 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
    invoke-virtual { v1, v6 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setStartPoint(Lcom/baidu/trace/api/analysis/StartPoint;)V
  :L12
    invoke-virtual { v5, v8 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L13
    invoke-virtual { v5, v8 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
    new-instance v6, Lcom/baidu/trace/api/analysis/EndPoint;
    invoke-direct { v6, v4 }, Lcom/baidu/trace/api/analysis/EndPoint;-><init>(Lcom/baidu/trace/model/CoordType;)V
    invoke-static { v2, v6, v3 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
    invoke-virtual { v1, v6 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setEndPoint(Lcom/baidu/trace/api/analysis/EndPoint;)V
  :L13
    const/4 v2, 4
    new-array v6, v2, [Ljava/lang/String;
    const/4 v7, 0
    aput-object v20, v6, v7
    const/4 v8, 1
    aput-object v0, v6, v8
    const/4 v8, 2
    aput-object v18, v6, v8
    const/4 v8, 3
    aput-object v19, v6, v8
    new-instance v8, Ljava/util/ArrayList;
    invoke-direct { v8 }, Ljava/util/ArrayList;-><init>()V
    new-instance v9, Ljava/util/ArrayList;
    invoke-direct { v9 }, Ljava/util/ArrayList;-><init>()V
    new-instance v10, Ljava/util/ArrayList;
    invoke-direct { v10 }, Ljava/util/ArrayList;-><init>()V
    new-instance v11, Ljava/util/ArrayList;
    invoke-direct { v11 }, Ljava/util/ArrayList;-><init>()V
    move v12, v7
  :L14
    if-ge v12, v2, :L30
    aget-object v13, v6, v12
    invoke-virtual { v5, v13 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v13
    if-eqz v13, :L30
    aget-object v13, v6, v12
    invoke-virtual { v5, v13 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v13
    invoke-virtual { v13 }, Lorg/json/JSONArray;->length()I
    move-result v14
    move v15, v7
  :L15
    if-ge v15, v14, :L29
    aget-object v2, v6, v12
    move-object/from16 v7, v20
    invoke-virtual { v7, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L22
    invoke-virtual { v13, v15 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v2
    new-instance v3, Lcom/baidu/trace/api/analysis/SpeedingInfo;
    invoke-direct { v3 }, Lcom/baidu/trace/api/analysis/SpeedingInfo;-><init>()V
    move-object/from16 v21, v5
    move-object/from16 v5, v17
    invoke-virtual { v2, v5 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v17
    if-eqz v17, :L16
    move-object/from16 v17, v10
    move-object/from16 v22, v11
    invoke-virtual { v2, v5 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v10
    invoke-virtual { v3, v10, v11 }, Lcom/baidu/trace/api/analysis/SpeedingInfo;->setDistance(D)V
    goto :L17
  :L16
    move-object/from16 v17, v10
    move-object/from16 v22, v11
  :L17
    move-object/from16 v10, v16
    invoke-virtual { v2, v10 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v11
    if-eqz v11, :L20
    invoke-virtual { v2, v10 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v2
    new-instance v11, Ljava/util/ArrayList;
    invoke-direct { v11 }, Ljava/util/ArrayList;-><init>()V
    move-object/from16 v16, v5
    invoke-virtual { v2 }, Lorg/json/JSONArray;->length()I
    move-result v5
    move-object/from16 v23, v7
    const/4 v7, 0
  :L18
    if-ge v7, v5, :L19
    move/from16 v24, v5
    new-instance v5, Lcom/baidu/trace/api/analysis/SpeedingPoint;
    invoke-direct { v5, v4 }, Lcom/baidu/trace/api/analysis/SpeedingPoint;-><init>(Lcom/baidu/trace/model/CoordType;)V
    move-object/from16 v25, v10
    invoke-virtual { v2, v7 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v10
    move-object/from16 v26, v2
    const/4 v2, 0
    invoke-static { v10, v5, v2 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
    invoke-static { v10, v5 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;)V
    invoke-interface { v11, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v7, v7, 1
    move/from16 v5, v24
    move-object/from16 v10, v25
    move-object/from16 v2, v26
    goto :L18
  :L19
    move-object/from16 v25, v10
    invoke-virtual { v3, v11 }, Lcom/baidu/trace/api/analysis/SpeedingInfo;->setPoints(Ljava/util/List;)V
    goto :L21
  :L20
    move-object/from16 v16, v5
    move-object/from16 v23, v7
    move-object/from16 v25, v10
  :L21
    invoke-interface { v8, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L23
  :L22
    move-object/from16 v21, v5
    move-object/from16 v23, v7
    move-object/from16 v22, v11
    move-object/from16 v25, v16
    move-object/from16 v16, v17
    move-object/from16 v17, v10
    aget-object v2, v6, v12
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L26
    new-instance v2, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;
    invoke-direct { v2, v4 }, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;-><init>(Lcom/baidu/trace/model/CoordType;)V
    invoke-virtual { v13, v15 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v3
    const/4 v5, 0
    invoke-static { v3, v2, v5 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
    invoke-static { v3, v2 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;)V
    invoke-interface { v9, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L23
    move-object/from16 v5, v17
    move-object/from16 v3, v18
  :L24
    move-object/from16 v7, v19
  :L25
    move-object/from16 v10, v22
    const/4 v11, 0
    goto :L28
  :L26
    aget-object v2, v6, v12
    move-object/from16 v3, v18
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L27
    new-instance v2, Lcom/baidu/trace/api/analysis/HarshBreakingPoint;
    invoke-direct { v2, v4 }, Lcom/baidu/trace/api/analysis/HarshBreakingPoint;-><init>(Lcom/baidu/trace/model/CoordType;)V
    invoke-virtual { v13, v15 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v5
    const/4 v7, 0
    invoke-static { v5, v2, v7 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
    invoke-static { v5, v2 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;)V
    move-object/from16 v5, v17
    invoke-interface { v5, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L24
  :L27
    move-object/from16 v5, v17
    aget-object v2, v6, v12
    move-object/from16 v7, v19
    invoke-virtual { v7, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L25
    new-instance v2, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;
    invoke-direct { v2, v4 }, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;-><init>(Lcom/baidu/trace/model/CoordType;)V
    invoke-virtual { v13, v15 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v10
    const/4 v11, 0
    invoke-static { v10, v2, v11 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
    invoke-static { v10, v2 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;)V
    move-object/from16 v10, v22
    invoke-interface { v10, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L28
    add-int/lit8 v15, v15, 1
    move-object/from16 v18, v3
    move-object/from16 v19, v7
    move-object v3, v11
    move-object/from16 v17, v16
    move-object/from16 v20, v23
    move-object/from16 v16, v25
    const/4 v2, 4
    const/4 v7, 0
    move-object v11, v10
    move-object v10, v5
    move-object/from16 v5, v21
    goto/16 :L15
  :L29
    move-object/from16 v21, v5
    move-object v5, v10
    move-object v10, v11
    move-object/from16 v25, v16
    move-object/from16 v16, v17
    move-object/from16 v7, v19
    move-object/from16 v23, v20
    move-object v11, v3
    move-object/from16 v3, v18
    add-int/lit8 v12, v12, 1
    move-object v3, v11
    move-object/from16 v16, v25
    const/4 v2, 4
    const/4 v7, 0
    move-object v11, v10
    move-object v10, v5
    move-object/from16 v5, v21
    goto/16 :L14
  :L30
    move-object v5, v10
    move-object v10, v11
    invoke-virtual { v1, v8 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setSpeedings(Ljava/util/List;)V
    invoke-virtual { v1, v9 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setHarshAccelerationPoints(Ljava/util/List;)V
    invoke-virtual { v1, v5 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setHarshBreakingPoints(Ljava/util/List;)V
    invoke-virtual { v1, v10 }, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->setHarshSteeringPoints(Ljava/util/List;)V
  :L31
    return-void
  :L32
    move-exception v0
    throw v0
  :L33
    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/entity/CommonResponse;)V
  .catch Ljava/lang/Exception; { :L1 .. :L22 } :L24
  .catchall { :L1 .. :L22 } :L23
  .registers 23
    move-object/from16 v0, p0
    move-object/from16 v1, p2
    const-string v2, "district_list"
    const-string v3, "entities"
    const-string v4, "size"
    const-string v5, "total"
    const-string v6, "latest_location"
    const-string v7, "modify_time"
    const-string v8, "create_time"
    const-string v9, "entity_desc"
    const-string v10, "entity_name"
    if-eqz p1, :L0
    move-object/from16 v11, p1
    goto :L1
  :L0
    sget-object v11, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
  :L1
    invoke-static { v0, v1 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v12
    if-nez v12, :L2
    return-void
  :L2
    new-instance v12, Lorg/json/JSONObject;
    invoke-direct { v12, v0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v12, v5 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L3
    invoke-virtual { v12, v5 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/baidu/trace/api/entity/CommonResponse;->setTotal(I)V
  :L3
    invoke-virtual { v12, v4 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L4
    invoke-virtual { v12, v4 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/baidu/trace/api/entity/CommonResponse;->setSize(I)V
  :L4
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { v12, v3 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L18
    invoke-virtual { v12, v3 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v3
    invoke-virtual { v3 }, Lorg/json/JSONArray;->length()I
    move-result v4
    const/4 v13, 0
  :L5
    if-ge v13, v4, :L18
    new-instance v14, Lcom/baidu/trace/api/entity/EntityInfo;
    invoke-direct { v14 }, Lcom/baidu/trace/api/entity/EntityInfo;-><init>()V
    invoke-virtual { v3, v13 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v15
    invoke-virtual { v15 }, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v16
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct { v5 }, Ljava/util/ArrayList;-><init>()V
  :L6
    invoke-interface/range { v16 .. v16 }, Ljava/util/Iterator;->hasNext()Z
    move-result v17
    if-eqz v17, :L7
    invoke-interface/range { v16 .. v16 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v17
    move-object/from16 p1, v3
    move-object/from16 v3, v17
    check-cast v3, Ljava/lang/String;
    invoke-interface { v5, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    move-object/from16 v3, p1
    goto :L6
  :L7
    move-object/from16 p1, v3
    invoke-virtual { v15, v10 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L8
    invoke-virtual { v15, v10 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v14, v3 }, Lcom/baidu/trace/api/entity/EntityInfo;->setEntityName(Ljava/lang/String;)V
    invoke-interface { v5, v10 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L8
    invoke-virtual { v15, v9 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L9
    invoke-virtual { v15, v9 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v14, v3 }, Lcom/baidu/trace/api/entity/EntityInfo;->setEntityDesc(Ljava/lang/String;)V
    invoke-interface { v5, v9 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L9
    invoke-virtual { v15, v8 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L10
    invoke-virtual { v15, v8 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v14, v3 }, Lcom/baidu/trace/api/entity/EntityInfo;->setCreateTime(Ljava/lang/String;)V
    invoke-interface { v5, v8 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L10
    invoke-virtual { v15, v7 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L11
    invoke-virtual { v15, v7 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v14, v3 }, Lcom/baidu/trace/api/entity/EntityInfo;->setModifyTime(Ljava/lang/String;)V
    invoke-interface { v5, v7 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L11
    invoke-virtual { v15, v6 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L14
    invoke-virtual { v15, v6 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v3
    invoke-interface { v5, v6 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    invoke-virtual { v3 }, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v16
    move/from16 v17, v4
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
  :L12
    invoke-interface/range { v16 .. v16 }, Ljava/util/Iterator;->hasNext()Z
    move-result v18
    if-eqz v18, :L13
    invoke-interface/range { v16 .. v16 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v18
    move-object/from16 v19, v6
    move-object/from16 v6, v18
    check-cast v6, Ljava/lang/String;
    invoke-interface { v4, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    move-object/from16 v6, v19
    goto :L12
  :L13
    move-object/from16 v19, v6
    new-instance v6, Lcom/baidu/trace/api/entity/LatestLocation;
    invoke-direct { v6, v11 }, Lcom/baidu/trace/api/entity/LatestLocation;-><init>(Lcom/baidu/trace/model/CoordType;)V
    invoke-static { v3, v6, v4 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
    invoke-virtual { v14, v6 }, Lcom/baidu/trace/api/entity/EntityInfo;->setLatestLocation(Lcom/baidu/trace/api/entity/LatestLocation;)V
    goto :L15
  :L14
    move/from16 v17, v4
    move-object/from16 v19, v6
  :L15
    new-instance v3, Ljava/util/HashMap;
    invoke-direct { v3 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v5 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L16
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L17
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    invoke-virtual { v15, v5 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    invoke-interface { v3, v5, v6 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L16
  :L17
    invoke-virtual { v14, v3 }, Lcom/baidu/trace/api/entity/EntityInfo;->setColumns(Ljava/util/Map;)V
    invoke-interface { v0, v14 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v13, v13, 1
    move-object/from16 v3, p1
    move/from16 v4, v17
    move-object/from16 v6, v19
    goto/16 :L5
  :L18
    instance-of v3, v1, Lcom/baidu/trace/api/entity/DistrictSearchResponse;
    if-eqz v3, :L21
    invoke-virtual { v12, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L21
    invoke-virtual { v12, v2 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v2
    invoke-virtual { v2 }, Lorg/json/JSONArray;->length()I
    move-result v3
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4 }, Ljava/util/ArrayList;-><init>()V
    const/4 v5, 0
  :L19
    if-ge v5, v3, :L20
    invoke-virtual { v2, v5 }, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;
    move-result-object v6
    invoke-interface { v4, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v5, v5, 1
    goto :L19
  :L20
    move-object v2, v1
    check-cast v2, Lcom/baidu/trace/api/entity/DistrictSearchResponse;
    invoke-virtual { v2, v4 }, Lcom/baidu/trace/api/entity/DistrictSearchResponse;->setDistrictList(Ljava/util/List;)V
  :L21
    invoke-virtual { v1, v0 }, Lcom/baidu/trace/api/entity/CommonResponse;->setEntities(Ljava/util/List;)V
  :L22
    return-void
  :L23
    move-exception v0
    throw v0
  :L24
    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/FenceListResponse;)V
  .catch Ljava/lang/Exception; { :L0 .. :L12 } :L45
  .catchall { :L0 .. :L12 } :L44
  .catch Ljava/lang/Exception; { :L13 .. :L18 } :L45
  .catchall { :L13 .. :L18 } :L44
  .catch Ljava/lang/Exception; { :L19 .. :L43 } :L45
  .catchall { :L19 .. :L43 } :L44
  .registers 43
    move-object/from16 v0, p0
    move-object/from16 v1, p2
    const-string v2, "district"
    const-string v3, "denoise"
    const-string v4, "offset"
    const-string v5, "coord_type"
    const-string v6, "vertexes"
    const-string v7, "radius"
    const-string v8, "monitored_person"
    const-string v9, "fence_name"
    const-string v10, "shape"
    const-string v11, "modify_time"
    const-string v12, "create_time"
    const-string v13, "fence_id"
    const-string v14, "fences"
    const-string v15, "size"
    move-object/from16 v16, v2
    const-string v2, "total"
    move-object/from16 v17, v3
    const-string v3, "longitude"
    move-object/from16 v18, v4
  :L0
    new-instance v4, Lorg/json/JSONObject;
    invoke-direct { v4, v0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v0
    if-nez v0, :L1
    return-void
  :L1
    invoke-virtual { v4, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L2
    invoke-virtual { v4, v2 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/baidu/trace/api/fence/FenceListResponse;->setTotalSize(I)V
  :L2
    invoke-virtual { v4, v15 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L3
    invoke-virtual { v4, v15 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/baidu/trace/api/fence/FenceListResponse;->setSize(I)V
  :L3
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { v4, v14 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L42
    invoke-virtual { v4, v14 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v2
    invoke-virtual { v2 }, Lorg/json/JSONArray;->length()I
    move-result v4
    const/4 v15, 0
  :L4
    if-ge v15, v4, :L42
    new-instance v14, Lcom/baidu/trace/api/fence/FenceInfo;
    invoke-direct { v14 }, Lcom/baidu/trace/api/fence/FenceInfo;-><init>()V
    move/from16 v19, v4
    invoke-virtual { v2, v15 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v4
    invoke-virtual { v4, v13 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v20
    if-eqz v20, :L5
    invoke-virtual { v4, v13 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v20
    goto :L6
  :L5
    const-wide/16 v20, 0
  :L6
    move-wide/from16 v22, v20
    invoke-virtual { v4, v12 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v20
    if-eqz v20, :L7
    move-object/from16 v20, v2
    invoke-virtual { v4, v12 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v14, v2 }, Lcom/baidu/trace/api/fence/FenceInfo;->setCreateTime(Ljava/lang/String;)V
    goto :L8
  :L7
    move-object/from16 v20, v2
  :L8
    invoke-virtual { v4, v11 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L9
    invoke-virtual { v4, v11 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v14, v2 }, Lcom/baidu/trace/api/fence/FenceInfo;->setModifyTime(Ljava/lang/String;)V
  :L9
    invoke-virtual { v4, v10 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L10
    const-class v2, Lcom/baidu/trace/api/fence/FenceShape;
    move-object/from16 v21, v11
    invoke-virtual { v4, v10 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    invoke-static { v2, v11 }, Lcom/baidu/trace/api/fence/FenceShape;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v2
    check-cast v2, Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v14, v2 }, Lcom/baidu/trace/api/fence/FenceInfo;->setFenceShape(Lcom/baidu/trace/api/fence/FenceShape;)V
    goto :L11
  :L10
    move-object/from16 v21, v11
  :L11
    invoke-virtual { v4, v9 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
  :L12
    const-string v11, ""
    if-eqz v2, :L14
  :L13
    invoke-virtual { v4, v9 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    move-object/from16 v24, v2
    goto :L15
  :L14
    move-object/from16 v24, v11
  :L15
    invoke-virtual { v4, v8 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L16
    invoke-virtual { v4, v8 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    move-object/from16 v25, v2
    goto :L17
  :L16
    move-object/from16 v25, v11
  :L17
    invoke-virtual { v4, v3 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
  :L18
    const/16 v26, 0
    move-object/from16 v31, v8
    const-string v8, "latitude"
    if-eqz v2, :L20
  :L19
    invoke-virtual { v4, v8 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L20
    new-instance v2, Lcom/baidu/trace/model/LatLng;
    move-object/from16 v32, v9
    move-object/from16 v33, v10
    invoke-virtual { v4, v8 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v9
    move-object/from16 v27, v11
    move-object/from16 v34, v12
    invoke-virtual { v4, v3 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v11
    invoke-direct { v2, v9, v10, v11, v12 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    goto :L21
  :L20
    move-object/from16 v32, v9
    move-object/from16 v33, v10
    move-object/from16 v27, v11
    move-object/from16 v34, v12
    move-object/from16 v2, v26
  :L21
    invoke-virtual { v4, v7 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v9
    if-eqz v9, :L22
    invoke-virtual { v4, v7 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v9
    goto :L23
  :L22
    const-wide/16 v9, 0
  :L23
    invoke-virtual { v4, v6 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v11
    if-eqz v11, :L26
    new-instance v11, Ljava/util/ArrayList;
    invoke-direct { v11 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { v4, v6 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v12
    move-object/from16 v35, v6
    invoke-virtual { v12 }, Lorg/json/JSONArray;->length()I
    move-result v6
    move-object/from16 v36, v7
    const/4 v7, 0
  :L24
    if-ge v7, v6, :L25
    move/from16 v26, v6
    invoke-virtual { v12, v7 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v6
    move-object/from16 v28, v12
    new-instance v12, Lcom/baidu/trace/model/LatLng;
    move-object/from16 v37, v0
    invoke-virtual { v6, v8 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v0
    move-object/from16 v29, v8
    move-wide/from16 v38, v9
    invoke-virtual { v6, v3 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v8
    invoke-direct { v12, v0, v1, v8, v9 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    invoke-interface { v11, v12 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v7, v7, 1
    move-object/from16 v1, p2
    move/from16 v6, v26
    move-object/from16 v12, v28
    move-object/from16 v8, v29
    move-object/from16 v0, v37
    move-wide/from16 v9, v38
    goto :L24
  :L25
    move-object/from16 v37, v0
    move-wide/from16 v38, v9
    move-object/from16 v26, v11
    goto :L27
  :L26
    move-object/from16 v37, v0
    move-object/from16 v35, v6
    move-object/from16 v36, v7
    move-wide/from16 v38, v9
  :L27
    if-eqz p1, :L28
    move-object/from16 v0, p1
    goto :L29
  :L28
    sget-object v0, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
  :L29
    invoke-virtual { v4, v5 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L30
    invoke-virtual { v4, v5 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidu/trace/model/CoordType;->valueOf(Ljava/lang/String;)Lcom/baidu/trace/model/CoordType;
    move-result-object v0
  :L30
    move-object/from16 v1, v18
    invoke-virtual { v4, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :L31
    invoke-virtual { v4, v1 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v6
    move-object/from16 v7, v17
    goto :L32
  :L31
    move-object/from16 v7, v17
    const/4 v6, 0
  :L32
    invoke-virtual { v4, v7 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :L33
    invoke-virtual { v4, v7 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v8
    move-object/from16 v9, v16
    goto :L34
  :L33
    move-object/from16 v9, v16
    const/4 v8, 0
  :L34
    invoke-virtual { v4, v9 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v10
    if-eqz v10, :L35
    invoke-virtual { v4, v9 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v11
    goto :L36
  :L35
    move-object/from16 v11, v27
  :L36
    invoke-virtual { v14 }, Lcom/baidu/trace/api/fence/FenceInfo;->getFenceShape()Lcom/baidu/trace/api/fence/FenceShape;
    move-result-object v4
    sget-object v10, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    if-ne v4, v10, :L38
    move-object/from16 v26, v2
    move-wide/from16 v27, v38
    move/from16 v29, v8
    move-object/from16 v30, v0
    invoke-static/range { v22 .. v30 }, Lcom/baidu/trace/api/fence/CircleFence;->buildServerFence(JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/CircleFence;
    move-result-object v0
    invoke-virtual { v14, v0 }, Lcom/baidu/trace/api/fence/FenceInfo;->setCircleFence(Lcom/baidu/trace/api/fence/CircleFence;)V
  :L37
    move-object/from16 v0, v37
    goto :L41
  :L38
    invoke-virtual { v14 }, Lcom/baidu/trace/api/fence/FenceInfo;->getFenceShape()Lcom/baidu/trace/api/fence/FenceShape;
    move-result-object v2
    sget-object v4, Lcom/baidu/trace/api/fence/FenceShape;->polygon:Lcom/baidu/trace/api/fence/FenceShape;
    if-ne v2, v4, :L39
    move/from16 v27, v8
    move-object/from16 v28, v0
    invoke-static/range { v22 .. v28 }, Lcom/baidu/trace/api/fence/PolygonFence;->buildServerFence(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/PolygonFence;
    move-result-object v0
    invoke-virtual { v14, v0 }, Lcom/baidu/trace/api/fence/FenceInfo;->setPolygonFence(Lcom/baidu/trace/api/fence/PolygonFence;)V
    goto :L37
  :L39
    invoke-virtual { v14 }, Lcom/baidu/trace/api/fence/FenceInfo;->getFenceShape()Lcom/baidu/trace/api/fence/FenceShape;
    move-result-object v2
    sget-object v4, Lcom/baidu/trace/api/fence/FenceShape;->polyline:Lcom/baidu/trace/api/fence/FenceShape;
    if-ne v2, v4, :L40
    move/from16 v27, v6
    move/from16 v28, v8
    move-object/from16 v29, v0
    invoke-static/range { v22 .. v29 }, Lcom/baidu/trace/api/fence/PolylineFence;->buildServerFence(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;IILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/PolylineFence;
    move-result-object v0
    invoke-virtual { v14, v0 }, Lcom/baidu/trace/api/fence/FenceInfo;->setPolylineFence(Lcom/baidu/trace/api/fence/PolylineFence;)V
    goto :L37
  :L40
    invoke-virtual { v14 }, Lcom/baidu/trace/api/fence/FenceInfo;->getFenceShape()Lcom/baidu/trace/api/fence/FenceShape;
    move-result-object v0
    sget-object v2, Lcom/baidu/trace/api/fence/FenceShape;->district:Lcom/baidu/trace/api/fence/FenceShape;
    if-ne v0, v2, :L37
    const/16 v27, 0
    move/from16 v26, v8
    invoke-static/range { v22 .. v27 }, Lcom/baidu/trace/api/fence/DistrictFence;->buildServerFence(JLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lcom/baidu/trace/api/fence/DistrictFence;
    move-result-object v0
    invoke-virtual { v0, v11 }, Lcom/baidu/trace/api/fence/DistrictFence;->setDistrict(Ljava/lang/String;)V
    invoke-virtual { v14, v0 }, Lcom/baidu/trace/api/fence/FenceInfo;->setDistrictFence(Lcom/baidu/trace/api/fence/DistrictFence;)V
    goto :L37
  :L41
    invoke-interface { v0, v14 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v15, v15, 1
    move-object/from16 v18, v1
    move-object/from16 v17, v7
    move-object/from16 v16, v9
    move/from16 v4, v19
    move-object/from16 v2, v20
    move-object/from16 v11, v21
    move-object/from16 v8, v31
    move-object/from16 v9, v32
    move-object/from16 v10, v33
    move-object/from16 v12, v34
    move-object/from16 v6, v35
    move-object/from16 v7, v36
    move-object/from16 v1, p2
    goto/16 :L4
  :L42
    move-object/from16 v1, p2
    invoke-virtual { v1, v0 }, Lcom/baidu/trace/api/fence/FenceListResponse;->setFenceInfos(Ljava/util/List;)V
  :L43
    return-void
  :L44
    move-exception v0
    throw v0
  :L45
    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/HistoryAlarmResponse;)V
  .catch Ljava/lang/Exception; { :L1 .. :L14 } :L16
  .catchall { :L1 .. :L14 } :L15
  .registers 20
    move-object/from16 v0, p0
    move-object/from16 v1, p2
    const-string v2, "pre_point"
    const-string v3, "alarm_point"
    const-string v4, "action"
    const-string v5, "monitored_person"
    const-string v6, "fence_name"
    const-string v7, "fence_id"
    const-string v8, "alarms"
    const-string v9, "total"
    const-string v10, "size"
    if-eqz p1, :L0
    move-object/from16 v11, p1
    goto :L1
  :L0
    sget-object v11, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
  :L1
    new-instance v12, Lorg/json/JSONObject;
    invoke-direct { v12, v0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v0
    if-nez v0, :L2
    return-void
  :L2
    invoke-virtual { v12, v10 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L3
    invoke-virtual { v12, v10 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/baidu/trace/api/fence/HistoryAlarmResponse;->setSize(I)V
  :L3
    invoke-virtual { v12, v9 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L4
    invoke-virtual { v12, v9 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/baidu/trace/api/fence/HistoryAlarmResponse;->setTotal(I)V
  :L4
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { v12, v8 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v9
    if-eqz v9, :L13
    invoke-virtual { v12, v8 }, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;
    move-result-object v8
    invoke-virtual { v8 }, Lorg/json/JSONArray;->length()I
    move-result v9
    const/4 v10, 0
  :L5
    if-ge v10, v9, :L13
    new-instance v12, Lcom/baidu/trace/api/fence/FenceAlarmInfo;
    invoke-direct { v12 }, Lcom/baidu/trace/api/fence/FenceAlarmInfo;-><init>()V
    invoke-virtual { v8, v10 }, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;
    move-result-object v13
    invoke-virtual { v13, v7 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v14
    if-eqz v14, :L6
    invoke-virtual { v13, v7 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v14
    invoke-virtual { v12, v14, v15 }, Lcom/baidu/trace/api/fence/FenceAlarmInfo;->setFenceId(J)V
  :L6
    invoke-virtual { v13, v6 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v14
    if-eqz v14, :L7
    invoke-virtual { v13, v6 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v14
    invoke-virtual { v12, v14 }, Lcom/baidu/trace/api/fence/FenceAlarmInfo;->setFenceName(Ljava/lang/String;)V
  :L7
    invoke-virtual { v13, v5 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v14
    if-eqz v14, :L8
    invoke-virtual { v13, v5 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v14
    invoke-virtual { v12, v14 }, Lcom/baidu/trace/api/fence/FenceAlarmInfo;->setMonitoredPerson(Ljava/lang/String;)V
  :L8
    invoke-virtual { v13, v4 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v14
    if-eqz v14, :L9
    const-class v14, Lcom/baidu/trace/api/fence/MonitoredAction;
    invoke-virtual { v13, v4 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v15
    invoke-static { v14, v15 }, Lcom/baidu/trace/api/fence/MonitoredAction;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v14
    check-cast v14, Lcom/baidu/trace/api/fence/MonitoredAction;
    invoke-virtual { v12, v14 }, Lcom/baidu/trace/api/fence/FenceAlarmInfo;->setMonitoredAction(Lcom/baidu/trace/api/fence/MonitoredAction;)V
  :L9
    invoke-virtual { v13, v3 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v14
    if-eqz v14, :L10
    new-instance v14, Lcom/baidu/trace/api/fence/AlarmPoint;
    invoke-direct { v14 }, Lcom/baidu/trace/api/fence/AlarmPoint;-><init>()V
    invoke-virtual { v13, v3 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v15
    move-object/from16 v16, v3
    const-class v3, Ljava/lang/String;
    invoke-static { v15, v11, v14, v3 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/AlarmPoint;Ljava/lang/Class;)V
    invoke-virtual { v12, v14 }, Lcom/baidu/trace/api/fence/FenceAlarmInfo;->setCurrentPoint(Lcom/baidu/trace/api/fence/AlarmPoint;)V
    goto :L11
  :L10
    move-object/from16 v16, v3
  :L11
    invoke-virtual { v13, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L12
    new-instance v3, Lcom/baidu/trace/api/fence/AlarmPoint;
    invoke-direct { v3 }, Lcom/baidu/trace/api/fence/AlarmPoint;-><init>()V
    invoke-virtual { v13, v2 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v13
    const-class v14, Ljava/lang/String;
    invoke-static { v13, v11, v3, v14 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/AlarmPoint;Ljava/lang/Class;)V
    invoke-virtual { v12, v3 }, Lcom/baidu/trace/api/fence/FenceAlarmInfo;->setPrePoint(Lcom/baidu/trace/api/fence/AlarmPoint;)V
  :L12
    invoke-interface { v0, v12 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v10, v10, 1
    move-object/from16 v3, v16
    goto/16 :L5
  :L13
    invoke-virtual { v1, v0 }, Lcom/baidu/trace/api/fence/HistoryAlarmResponse;->setFenceAlarmInfos(Ljava/util/List;)V
  :L14
    return-void
  :L15
    move-exception v0
    throw v0
  :L16
    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/track/LatestPointResponse;)V
  .catch Ljava/lang/Exception; { :L1 .. :L6 } :L8
  .catchall { :L1 .. :L6 } :L7
  .registers 8
    const-string v0, "limit_speed"
    const-string v1, "latest_point"
    if-eqz p1, :L0
    goto :L1
  :L0
    sget-object p1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
  :L1
    invoke-static { p0, p2 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v2
    if-nez v2, :L2
    return-void
  :L2
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    new-instance p0, Lcom/baidu/trace/api/track/LatestPoint;
    const/4 v3, 0
    invoke-direct { p0, v3, p1 }, Lcom/baidu/trace/api/track/LatestPoint;-><init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;)V
    invoke-virtual { v2, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L5
    invoke-virtual { v2, v1 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object p1
    invoke-virtual { p1 }, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v1
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
  :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-interface { v3, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L3
  :L4
    invoke-static { p1, p0, v3 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
    invoke-virtual { p2, p0 }, Lcom/baidu/trace/api/track/LatestPointResponse;->setLatestPoint(Lcom/baidu/trace/api/track/LatestPoint;)V
  :L5
    invoke-virtual { v2, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L6
    invoke-virtual { v2, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide p0
    invoke-virtual { p2, p0, p1 }, Lcom/baidu/trace/api/track/LatestPointResponse;->setLimitSpeed(D)V
  :L6
    return-void
  :L7
    move-exception p0
    throw p0
  :L8
    return-void
.end method

.method private static a(Lorg/json/JSONObject;Lcom/baidu/trace/api/track/FailInfo$InternalError;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 6
    if-nez p0, :L0
    return-void
  :L0
    invoke-virtual { p0 }, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;
    move-result-object v0
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-interface { v1, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
    const-string v0, "entity_name"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L3
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v2 }, Lcom/baidu/trace/api/track/FailInfo$InternalError;->setEntityName(Ljava/lang/String;)V
    invoke-interface { v1, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L3
    const-string v0, "error"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L5
    instance-of v2, p1, Lcom/baidu/trace/api/track/FailInfo$ParamError;
    if-eqz v2, :L4
    move-object v2, p1
    check-cast v2, Lcom/baidu/trace/api/track/FailInfo$ParamError;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Lcom/baidu/trace/api/track/FailInfo$ParamError;->setError(Ljava/lang/String;)V
  :L4
    invoke-interface { v1, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L5
    new-instance v0, Lcom/baidu/trace/api/track/TrackPoint;
    invoke-direct { v0 }, Lcom/baidu/trace/api/track/TrackPoint;-><init>()V
    invoke-static { p0, v0, v1 }, Lcom/baidu/trace/bl;->a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
    invoke-virtual { p1, v0 }, Lcom/baidu/trace/api/track/FailInfo$InternalError;->setTrackPoint(Lcom/baidu/trace/api/track/TrackPoint;)V
    return-void
.end method

.method public static a(Lorg/json/JSONObject;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/AlarmPoint;Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 9
    const-string v0, "loc_time"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L1
  :L0
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v0
    invoke-virtual { p2, v0, v1 }, Lcom/baidu/trace/api/fence/AlarmPoint;->setLocTime(J)V
    goto :L2
  :L1
    const-string v0, "time"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L2
    goto :L0
  :L2
    const-string v0, "create_time"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L3
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J
    move-result-wide v0
    invoke-virtual { p2, v0, v1 }, Lcom/baidu/trace/api/fence/AlarmPoint;->setCreateTime(J)V
  :L3
    const-string v0, "longitude"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L4
    const-string v1, "latitude"
    invoke-virtual { p0, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L4
    new-instance v2, Lcom/baidu/trace/model/LatLng;
    invoke-virtual { p0, v1 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v3
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v0
    invoke-direct { v2, v3, v4, v0, v1 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    invoke-virtual { p2, v2 }, Lcom/baidu/trace/api/fence/AlarmPoint;->setLocation(Lcom/baidu/trace/model/LatLng;)V
  :L4
    const-string v0, "radius"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L5
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v0
    invoke-virtual { p2, v0, v1 }, Lcom/baidu/trace/api/fence/AlarmPoint;->setRadius(D)V
  :L5
    if-eqz p1, :L6
    goto :L7
  :L6
    sget-object p1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
  :L7
    const-string v0, "coord_type"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L11
    const-class v1, Ljava/lang/String;
    invoke-virtual { v1, p3 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v1
    if-eqz v1, :L8
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/trace/model/CoordType;->valueOf(Ljava/lang/String;)Lcom/baidu/trace/model/CoordType;
    move-result-object p1
    goto :L11
  :L8
    const-class v1, Ljava/lang/Integer;
    invoke-virtual { v1, p3 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result p3
    if-eqz p3, :L11
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p0
    const/4 p1, 1
    if-eq p0, p1, :L10
    const/4 p1, 2
    if-eq p0, p1, :L9
    const/4 p1, 3
    sget-object p1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    goto :L11
  :L9
    sget-object p1, Lcom/baidu/trace/model/CoordType;->gcj02:Lcom/baidu/trace/model/CoordType;
    goto :L11
  :L10
    sget-object p1, Lcom/baidu/trace/model/CoordType;->wgs84:Lcom/baidu/trace/model/CoordType;
  :L11
    invoke-virtual { p2, p1 }, Lcom/baidu/trace/api/fence/AlarmPoint;->setCoordType(Lcom/baidu/trace/model/CoordType;)V
    return-void
.end method

.method private static a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .registers 6
    const-string v0, "actual_speed"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
    instance-of v1, p1, Lcom/baidu/trace/api/analysis/SpeedingPoint;
    if-eqz v1, :L0
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/analysis/SpeedingPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidu/trace/api/analysis/SpeedingPoint;->setActualSpeed(D)V
  :L0
    const-string v0, "limit_speed"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L1
    instance-of v1, p1, Lcom/baidu/trace/api/analysis/SpeedingPoint;
    if-eqz v1, :L1
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/analysis/SpeedingPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidu/trace/api/analysis/SpeedingPoint;->setLimitSpeed(D)V
  :L1
    const-string v0, "acceleration"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L3
    instance-of v1, p1, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;
    if-eqz v1, :L2
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->setAcceleration(D)V
    goto :L3
  :L2
    instance-of v1, p1, Lcom/baidu/trace/api/analysis/HarshBreakingPoint;
    if-eqz v1, :L3
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/analysis/HarshBreakingPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidu/trace/api/analysis/HarshBreakingPoint;->setAcceleration(D)V
  :L3
    const-string v0, "initial_speed"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L5
    instance-of v1, p1, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;
    if-eqz v1, :L4
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->setInitialSpeed(D)V
    goto :L5
  :L4
    instance-of v1, p1, Lcom/baidu/trace/api/analysis/HarshBreakingPoint;
    if-eqz v1, :L5
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/analysis/HarshBreakingPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidu/trace/api/analysis/HarshBreakingPoint;->setInitialSpeed(D)V
  :L5
    const-string v0, "end_speed"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L7
    instance-of v1, p1, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;
    if-eqz v1, :L6
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;->setEndSpeed(D)V
    goto :L7
  :L6
    instance-of v1, p1, Lcom/baidu/trace/api/analysis/HarshBreakingPoint;
    if-eqz v1, :L7
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/analysis/HarshBreakingPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidu/trace/api/analysis/HarshBreakingPoint;->setEndSpeed(D)V
  :L7
    const-string v0, "centripetal_acceleration"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L8
    instance-of v1, p1, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;
    if-eqz v1, :L8
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->setCentripetalAcceleration(D)V
  :L8
    const-string v0, "turn_type"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L9
    instance-of v1, p1, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;
    if-eqz v1, :L9
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;
    const-class v2, Lcom/baidu/trace/api/analysis/TurnType;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v2, v0 }, Lcom/baidu/trace/api/analysis/TurnType;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/api/analysis/TurnType;
    invoke-virtual { v1, v0 }, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->setTurnType(Lcom/baidu/trace/api/analysis/TurnType;)V
  :L9
    const-string v0, "speed"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L10
    instance-of v1, p1, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;
    if-eqz v1, :L10
    check-cast p1, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v0
    invoke-virtual { p1, v0, v1 }, Lcom/baidu/trace/api/analysis/HarshSteeringPoint;->setTurnSpeed(D)V
  :L10
    return-void
.end method

.method public static a(Lorg/json/JSONObject;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lorg/json/JSONObject;",
      "Lcom/baidu/trace/model/Point;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/json/JSONException;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L10 .. :L11 } :L11
  .registers 10
    const-string v0, "longitude"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    const-string v2, "latitude"
    if-eqz v1, :L0
    invoke-virtual { p0, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
    new-instance v1, Lcom/baidu/trace/model/LatLng;
    invoke-virtual { p0, v2 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v3
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v5
    invoke-direct { v1, v3, v4, v5, v6 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/model/Point;->setLocation(Lcom/baidu/trace/model/LatLng;)V
  :L0
    if-eqz p2, :L1
    invoke-interface { p2, v0 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L1
    if-eqz p2, :L2
    invoke-interface { p2, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p2, v2 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L2
    const-string v0, "coord_type"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L4
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/baidu/trace/model/CoordType;->valueOf(Ljava/lang/String;)Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/model/Point;->setCoordType(Lcom/baidu/trace/model/CoordType;)V
    if-eqz p2, :L5
  :L3
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    goto :L5
  :L4
    const-string v0, "coord_type_input"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L5
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/baidu/trace/model/CoordType;->valueOf(Ljava/lang/String;)Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/model/Point;->setCoordType(Lcom/baidu/trace/model/CoordType;)V
    if-eqz p2, :L5
    goto :L3
  :L5
    const-string v0, "address"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L8
    instance-of v1, p1, Lcom/baidu/trace/api/analysis/StartPoint;
    if-eqz v1, :L6
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/analysis/StartPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/analysis/StartPoint;->setAddress(Ljava/lang/String;)V
    goto :L7
  :L6
    instance-of v1, p1, Lcom/baidu/trace/api/analysis/EndPoint;
    if-eqz v1, :L7
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/analysis/EndPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/analysis/EndPoint;->setAddress(Ljava/lang/String;)V
  :L7
    if-eqz p2, :L8
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L8
    const-string v0, "radius"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L9
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v1
    invoke-virtual { p1, v1, v2 }, Lcom/baidu/trace/model/Point;->setRadius(D)V
    if-eqz p2, :L9
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L9
    const-string v0, "loc_time"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L12
  :L10
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v1
    invoke-virtual { p1, v1, v2 }, Lcom/baidu/trace/model/Point;->setLocTime(J)V
  :L11
    if-eqz p2, :L12
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L12
    const-string v0, "create_time"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L13
    instance-of v1, p1, Lcom/baidu/trace/api/track/TrackPoint;
    if-eqz v1, :L13
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/TrackPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/track/TrackPoint;->setCreateTime(Ljava/lang/String;)V
    if-eqz p2, :L13
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L13
    const-string v0, "direction"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L14
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { p1, v1 }, Lcom/baidu/trace/model/Point;->setDirection(I)V
    if-eqz p2, :L14
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L14
    const-string v0, "speed"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L15
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v1
    invoke-virtual { p1, v1, v2 }, Lcom/baidu/trace/model/Point;->setSpeed(D)V
    if-eqz p2, :L15
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L15
    const-string v0, "height"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L16
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v1
    invoke-virtual { p1, v1, v2 }, Lcom/baidu/trace/model/Point;->setHeight(D)V
    if-eqz p2, :L16
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L16
    const-string v0, "distance"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L17
    instance-of v1, p1, Lcom/baidu/trace/api/entity/LatestLocation;
    if-eqz v1, :L17
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/entity/LatestLocation;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidu/trace/api/entity/LatestLocation;->setDistance(D)V
    if-eqz p2, :L17
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L17
    const-string v0, "floor"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L21
    instance-of v1, p1, Lcom/baidu/trace/api/entity/LatestLocation;
    if-eqz v1, :L18
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/entity/LatestLocation;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/entity/LatestLocation;->setFloor(Ljava/lang/String;)V
    goto :L20
  :L18
    instance-of v1, p1, Lcom/baidu/trace/api/track/LatestPoint;
    if-eqz v1, :L19
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/LatestPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/track/LatestPoint;->setFloor(Ljava/lang/String;)V
    goto :L20
  :L19
    instance-of v1, p1, Lcom/baidu/trace/api/track/TrackPoint;
    if-eqz v1, :L20
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/TrackPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/track/TrackPoint;->setFloor(Ljava/lang/String;)V
  :L20
    if-eqz p2, :L21
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L21
    const-string v0, "object_name"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L25
    instance-of v1, p1, Lcom/baidu/trace/api/entity/LatestLocation;
    if-eqz v1, :L22
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/entity/LatestLocation;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/entity/LatestLocation;->setObjectName(Ljava/lang/String;)V
    goto :L24
  :L22
    instance-of v1, p1, Lcom/baidu/trace/api/track/TrackPoint;
    if-eqz v1, :L23
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/TrackPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/track/TrackPoint;->setObjectName(Ljava/lang/String;)V
    goto :L24
  :L23
    instance-of v1, p1, Lcom/baidu/trace/api/track/LatestPoint;
    if-eqz v1, :L24
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/LatestPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/track/LatestPoint;->setObjectName(Ljava/lang/String;)V
  :L24
    if-eqz p2, :L25
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L25
    const-string v0, "road_grade"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L28
    instance-of v1, p1, Lcom/baidu/trace/api/track/LatestPoint;
    if-eqz v1, :L26
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/LatestPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/track/LatestPoint;->setRoadGrade(Ljava/lang/String;)V
    goto :L27
  :L26
    instance-of v1, p1, Lcom/baidu/trace/api/track/TrackPoint;
    if-eqz v1, :L27
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/TrackPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/track/TrackPoint;->setRoadGrade(Ljava/lang/String;)V
  :L27
    if-eqz p2, :L28
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L28
    const-string v0, "road_name"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L30
    instance-of v1, p1, Lcom/baidu/trace/api/track/TrackPoint;
    if-eqz v1, :L29
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/TrackPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/track/TrackPoint;->setRoadName(Ljava/lang/String;)V
  :L29
    if-eqz p2, :L30
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L30
    const-string v0, "locate_mode"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L33
    instance-of v1, p1, Lcom/baidu/trace/api/track/LatestPoint;
    if-eqz v1, :L31
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/LatestPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/track/LatestPoint;->setLocateMode(Ljava/lang/String;)V
    goto :L32
  :L31
    instance-of v1, p1, Lcom/baidu/trace/api/track/TrackPoint;
    if-eqz v1, :L32
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/TrackPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/track/TrackPoint;->setLocateMode(Ljava/lang/String;)V
  :L32
    if-eqz p2, :L33
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L33
    const-string v0, "transport_mode"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L36
    instance-of v1, p1, Lcom/baidu/trace/api/track/LatestPoint;
    if-eqz v1, :L34
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/LatestPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/track/LatestPoint;->setTransportMode(Ljava/lang/String;)V
    goto :L35
  :L34
    instance-of v1, p1, Lcom/baidu/trace/api/track/TrackPoint;
    if-eqz v1, :L35
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/TrackPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidu/trace/api/track/TrackPoint;->setTransportMode(Ljava/lang/String;)V
  :L35
    if-eqz p2, :L36
    invoke-interface { p2, v0 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L36
    const-string v0, "_supplement"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L37
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/TrackPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { v1, v0 }, Lcom/baidu/trace/api/track/TrackPoint;->setSupplement(I)V
  :L37
    const-string v0, "car_limit_speed"
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L38
    move-object v1, p1
    check-cast v1, Lcom/baidu/trace/api/track/TrackPoint;
    invoke-virtual { p0, v0 }, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;)D
    move-result-wide v2
    invoke-virtual { v1, v2, v3 }, Lcom/baidu/trace/api/track/TrackPoint;->setCarLimitSpeed(D)V
  :L38
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    if-eqz p2, :L40
    invoke-interface { p2 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-nez v1, :L40
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L39
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L40
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual { p0, v1 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L39
  :L40
    instance-of p0, p1, Lcom/baidu/trace/api/entity/LatestLocation;
    if-eqz p0, :L41
    check-cast p1, Lcom/baidu/trace/api/entity/LatestLocation;
    invoke-virtual { p1, v0 }, Lcom/baidu/trace/api/entity/LatestLocation;->setColumns(Ljava/util/Map;)V
    return-void
  :L41
    instance-of p0, p1, Lcom/baidu/trace/api/track/TrackPoint;
    if-eqz p0, :L42
    check-cast p1, Lcom/baidu/trace/api/track/TrackPoint;
    invoke-virtual { p1, v0 }, Lcom/baidu/trace/api/track/TrackPoint;->setColumns(Ljava/util/Map;)V
    return-void
  :L42
    instance-of p0, p1, Lcom/baidu/trace/api/track/LatestPoint;
    if-eqz p0, :L43
    check-cast p1, Lcom/baidu/trace/api/track/LatestPoint;
    invoke-virtual { p1, v0 }, Lcom/baidu/trace/api/track/LatestPoint;->setColumns(Ljava/util/Map;)V
  :L43
    return-void
.end method

.method public static b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L15
  .catch Ljava/lang/Exception; { :L2 .. :L13 } :L15
  .registers 9
    const-string v0, "message"
    const-string v1, "status_sp"
    const-string v2, "status"
    const/4 v3, 0
  :L0
    new-instance v4, Lorg/json/JSONObject;
    invoke-direct { v4, p0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
  :L1
    const-string/jumbo v5, "\u670d\u52a1\u5185\u90e8\u9519\u8bef"
    const/4 v6, 1
    if-eqz p0, :L8
  :L2
    invoke-virtual { v4, v1 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p0
    if-eq p0, v6, :L6
    packed-switch p0, :L16
    const/16 p0, 14001
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/model/BaseResponse;->setStatus(I)V
    const-string/jumbo p0, "\u8bf7\u6c42\u5931\u8d25"
  :L3
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/model/BaseResponse;->setMessage(Ljava/lang/String;)V
    goto :L7
  :L4
    invoke-static { }, Lcom/baidu/trace/d;->a()V
    const/16 p0, 14004
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/model/BaseResponse;->setStatus(I)V
    const-string/jumbo p0, "\u9274\u6743\u5931\u8d25"
    goto :L3
  :L5
    invoke-static { }, Lcom/baidu/trace/d;->a()V
    const/16 p0, 14003
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/model/BaseResponse;->setStatus(I)V
    const-string/jumbo p0, "\u9274\u6743\u672a\u5b8c\u6210"
    goto :L3
  :L6
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/model/BaseResponse;->setStatus(I)V
    invoke-virtual { p1, v5 }, Lcom/baidu/trace/model/BaseResponse;->setMessage(Ljava/lang/String;)V
  :L7
    return v3
  :L8
    invoke-virtual { v4, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L9
    invoke-virtual { v4, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p0
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/model/BaseResponse;->setStatus(I)V
  :L9
    invoke-virtual { v4, v0 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L11
    invoke-virtual { v4, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  :L10
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/model/BaseResponse;->setMessage(Ljava/lang/String;)V
    goto :L14
  :L11
    invoke-virtual { v4, v2 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result p0
    if-eqz p0, :L14
    invoke-virtual { v4, v2 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p0
    if-eqz p0, :L12
    invoke-virtual { p1, v5 }, Lcom/baidu/trace/model/BaseResponse;->setMessage(Ljava/lang/String;)V
    goto :L14
  :L12
    const-string/jumbo p0, "\u6210\u529f"
  :L13
    goto :L10
  :L14
    return v6
  :L15
    const/16 p0, 14000
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/model/BaseResponse;->setStatus(I)V
    const-string/jumbo p0, "\u54cd\u5e94\u89e3\u6790\u5931\u8d25"
    invoke-virtual { p1, p0 }, Lcom/baidu/trace/model/BaseResponse;->setMessage(Ljava/lang/String;)V
    return v3
  :L16
  .packed-switch 104
    :L5
    :L4
    :L5
    :L5
    :L4
  .end packed-switch
.end method
