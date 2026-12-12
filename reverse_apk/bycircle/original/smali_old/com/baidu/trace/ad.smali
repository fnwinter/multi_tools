.class public final Lcom/baidu/trace/ad;
.super Ljava/lang/Object;

.field private static a:Ljava/lang/String; = ""

.field private static b:Lcom/baidu/trace/f;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method private static a(Ljava/util/List;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 5
    const-string v0, ","
    new-instance v1, Ljava/lang/StringBuffer;
    invoke-direct { v1 }, Ljava/lang/StringBuffer;-><init>()V
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L4
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  :L1
    const-string v3, "UTF-8"
    invoke-static { v2, v3 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v3
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L2
    goto :L0
  :L3
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L0
  :L4
    invoke-virtual { v1 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L5
    const-string p0, ""
    return-object p0
  :L5
    invoke-virtual { v1 }, Ljava/lang/StringBuffer;->length()I
    move-result p0
    add-int/lit8 p0, p0, -1
    const/4 v0, 0
    invoke-virtual { v1, v0, p0 }, Ljava/lang/StringBuffer;->substring(II)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static a(Ljava/util/Map;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 8
    const-string/jumbo v0, "|"
    const-string v1, ":"
    new-instance v2, Ljava/lang/StringBuffer;
    invoke-direct { v2 }, Ljava/lang/StringBuffer;-><init>()V
    invoke-interface { p0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L4
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map$Entry;
  :L1
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    const-string v6, "UTF-8"
    invoke-static { v5, v6 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L2
    goto :L0
  :L3
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v3
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L0
  :L4
    invoke-virtual { v2 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L5
    const-string p0, ""
    return-object p0
  :L5
    invoke-virtual { v2 }, Ljava/lang/StringBuffer;->length()I
    move-result p0
    add-int/lit8 p0, p0, -1
    const/4 v0, 0
    invoke-virtual { v2, v0, p0 }, Ljava/lang/StringBuffer;->substring(II)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method protected static a(Landroid/content/Context;Lcom/baidu/trace/api/entity/LocRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 8
    sget-object v0, Lcom/baidu/trace/ad;->b:Lcom/baidu/trace/f;
    if-nez v0, :L0
    new-instance v0, Lcom/baidu/trace/f;
    invoke-direct { v0, p0 }, Lcom/baidu/trace/f;-><init>(Landroid/content/Context;)V
    sput-object v0, Lcom/baidu/trace/ad;->b:Lcom/baidu/trace/f;
  :L0
    invoke-static { p0 }, Lcom/baidu/trace/b/g;->d(Landroid/content/Context;)Z
    move-result v0
    invoke-static { p0 }, Lcom/baidu/trace/b/g;->e(Landroid/content/Context;)Z
    move-result v1
    invoke-static { p0 }, Lcom/baidu/trace/b/g;->f(Landroid/content/Context;)Z
    move-result v2
    const-string/jumbo v3, "\u8bf7\u6c42\u5931\u8d25"
    const/16 v4, 14001
    if-eqz v1, :L1
    if-nez v2, :L2
  :L1
    if-nez v0, :L2
    const-string p0, "BaiduTraceSDK"
    const-string v0, "Need ACCESS_WIFI_STATE or ACCESS_FINE_LOCATION permission to get wifi information"
    invoke-static { p0, v0 }, Lcom/baidu/trace/g;->a(Ljava/lang/String;Ljava/lang/String;)V
    new-instance p0, Lcom/baidu/trace/model/TraceLocation;
    invoke-virtual { p1 }, Lcom/baidu/trace/api/entity/LocRequest;->getTag()I
    move-result p1
    invoke-direct { p0, p1, v4, v3 }, Lcom/baidu/trace/model/TraceLocation;-><init>(IILjava/lang/String;)V
    invoke-virtual { p2, p0 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onReceiveLocation(Lcom/baidu/trace/model/TraceLocation;)V
    return-void
  :L2
    invoke-static { p0 }, Lcom/baidu/trace/b/g;->c(Landroid/content/Context;)Z
    move-result p0
    if-eqz p0, :L3
    sget-object p0, Lcom/baidu/trace/ad;->a:Ljava/lang/String;
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L4
  :L3
    sget-object p0, Lcom/baidu/trace/ad;->b:Lcom/baidu/trace/f;
    invoke-virtual { p0 }, Lcom/baidu/trace/f;->a()Ljava/lang/String;
    move-result-object p0
    sput-object p0, Lcom/baidu/trace/ad;->a:Ljava/lang/String;
  :L4
    sget-object p0, Lcom/baidu/trace/ad;->a:Ljava/lang/String;
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    if-eqz p0, :L5
    new-instance p0, Lcom/baidu/trace/model/TraceLocation;
    invoke-virtual { p1 }, Lcom/baidu/trace/api/entity/LocRequest;->getTag()I
    move-result p1
    invoke-direct { p0, p1, v4, v3 }, Lcom/baidu/trace/model/TraceLocation;-><init>(IILjava/lang/String;)V
    invoke-virtual { p2, p0 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onReceiveLocation(Lcom/baidu/trace/model/TraceLocation;)V
    return-void
  :L5
    sget-object p0, Lcom/baidu/trace/ad;->a:Ljava/lang/String;
    invoke-static { p1, p0, p2 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/LocRequest;Ljava/lang/String;Lcom/baidu/trace/api/entity/OnEntityListener;)V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/entity/FilterCondition;Ljava/util/TreeMap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/baidu/trace/api/entity/FilterCondition;",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 10
    if-nez p0, :L0
    return-void
  :L0
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, ""
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/FilterCondition;->getEntityNames()Ljava/util/List;
    move-result-object v2
    if-eqz v2, :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/FilterCondition;->getEntityNames()Ljava/util/List;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-nez v2, :L1
    const-string v2, "entity_names:"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/FilterCondition;->getEntityNames()Ljava/util/List;
    move-result-object v3
    invoke-static { v3 }, Lcom/baidu/trace/ad;->a(Ljava/util/List;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/FilterCondition;->getActiveTime()J
    move-result-wide v2
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-lez v2, :L2
    const-string/jumbo v2, "|active_time:"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/FilterCondition;->getActiveTime()J
    move-result-wide v6
    invoke-virtual { v2, v6, v7 }, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;
  :L2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/FilterCondition;->getInActiveTime()J
    move-result-wide v2
    cmp-long v2, v2, v4
    if-lez v2, :L3
    const-string/jumbo v2, "|inactive_time:"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/FilterCondition;->getInActiveTime()J
    move-result-wide v3
    invoke-virtual { v2, v3, v4 }, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;
  :L3
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/FilterCondition;->getColumns()Ljava/util/Map;
    move-result-object v2
    if-eqz v2, :L4
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/FilterCondition;->getColumns()Ljava/util/Map;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Map;->isEmpty()Z
    move-result v2
    if-nez v2, :L4
    const-string/jumbo v2, "|"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/FilterCondition;->getColumns()Ljava/util/Map;
    move-result-object p0
    invoke-static { p0 }, Lcom/baidu/trace/ad;->a(Ljava/util/Map;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L4
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->length()I
    move-result p0
    if-lez p0, :L5
    const/4 p0, 0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuffer;->charAt(I)C
    move-result v2
    const/16 v3, 124
    if-ne v2, v3, :L5
    const/4 v2, 1
    invoke-virtual { v0, p0, v2, v1 }, Ljava/lang/StringBuffer;->replace(IILjava/lang/String;)Ljava/lang/StringBuffer;
  :L5
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p0
    if-nez p0, :L6
    const-string p0, "filter"
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, p0, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/entity/SortBy;Ljava/util/TreeMap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/baidu/trace/api/entity/SortBy;",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/io/UnsupportedEncodingException; { :L1 .. :L2 } :L3
  .registers 6
    const-string v0, "sortby"
    if-nez p0, :L0
    return-void
  :L0
    new-instance v1, Ljava/lang/StringBuffer;
    invoke-direct { v1 }, Ljava/lang/StringBuffer;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/SortBy;->getFieldName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    const-string v3, ":"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/SortBy;->getSortType()Lcom/baidu/trace/model/SortType;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/baidu/trace/model/SortType;->name()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L1
    invoke-virtual { v1 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    const-string v2, "UTF-8"
    invoke-static { p0, v2 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1, v0, p0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    return-void
  :L3
    invoke-virtual { v1 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p1, v0, p0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public static a(Lcom/baidu/trace/model/BaseRequest;IZILjava/lang/String;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .catch Ljava/lang/Exception; { :L11 .. :L25 } :L27
  .catchall { :L11 .. :L25 } :L26
  .registers 22
    move/from16 v0, p3
    move-object/from16 v1, p4
    move-object/from16 v2, p5
    const-string v3, "bldg"
    const-string v4, "indoor"
    const-string v5, "floor"
    const-string v6, "time"
    const-string v7, "point"
    const-string v8, "content"
    const-string v9, "radius"
    const-string/jumbo v10, "x"
    const-string/jumbo v11, "y"
    const-string v12, "result"
    invoke-virtual/range { p0 .. p0 }, Lcom/baidu/trace/model/BaseRequest;->getTag()I
    move-result v13
    packed-switch p1, :L37
    goto/16 :L36
  :L0
    new-instance v3, Lcom/baidu/trace/api/entity/DistrictSearchResponse;
    invoke-direct { v3, v13, v0, v1 }, Lcom/baidu/trace/api/entity/DistrictSearchResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L1
    move-object/from16 v0, p0
    check-cast v0, Lcom/baidu/trace/api/entity/DistrictSearchRequest;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/entity/DistrictSearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v0
    invoke-static { v1, v0, v3 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/entity/CommonResponse;)V
  :L1
    invoke-virtual { v2, v3 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onDistrictSearchCallback(Lcom/baidu/trace/api/entity/DistrictSearchResponse;)V
    goto/16 :L36
  :L2
    new-instance v3, Lcom/baidu/trace/api/entity/PolygonSearchResponse;
    invoke-direct { v3, v13, v0, v1 }, Lcom/baidu/trace/api/entity/PolygonSearchResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L3
    move-object/from16 v0, p0
    check-cast v0, Lcom/baidu/trace/api/entity/PolygonSearchRequest;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/entity/PolygonSearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v0
    invoke-static { v1, v0, v3 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/entity/CommonResponse;)V
  :L3
    invoke-virtual { v2, v3 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onPolygonSearchCallback(Lcom/baidu/trace/api/entity/PolygonSearchResponse;)V
    return-void
  :L4
    new-instance v3, Lcom/baidu/trace/api/entity/AroundSearchResponse;
    invoke-direct { v3, v13, v0, v1 }, Lcom/baidu/trace/api/entity/AroundSearchResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L5
    move-object/from16 v0, p0
    check-cast v0, Lcom/baidu/trace/api/entity/AroundSearchRequest;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/entity/AroundSearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v0
    invoke-static { v1, v0, v3 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/entity/CommonResponse;)V
  :L5
    invoke-virtual { v2, v3 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onAroundSearchCallback(Lcom/baidu/trace/api/entity/AroundSearchResponse;)V
    return-void
  :L6
    new-instance v3, Lcom/baidu/trace/api/entity/BoundSearchResponse;
    invoke-direct { v3, v13, v0, v1 }, Lcom/baidu/trace/api/entity/BoundSearchResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L7
    move-object/from16 v0, p0
    check-cast v0, Lcom/baidu/trace/api/entity/BoundSearchRequest;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/entity/BoundSearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v0
    invoke-static { v1, v0, v3 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/entity/CommonResponse;)V
  :L7
    invoke-virtual { v2, v3 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onBoundSearchCallback(Lcom/baidu/trace/api/entity/BoundSearchResponse;)V
    return-void
  :L8
    new-instance v3, Lcom/baidu/trace/api/entity/SearchResponse;
    invoke-direct { v3, v13, v0, v1 }, Lcom/baidu/trace/api/entity/SearchResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L9
    move-object/from16 v0, p0
    check-cast v0, Lcom/baidu/trace/api/entity/SearchRequest;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/entity/SearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v0
    invoke-static { v1, v0, v3 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/entity/CommonResponse;)V
  :L9
    invoke-virtual { v2, v3 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onSearchEntityCallback(Lcom/baidu/trace/api/entity/SearchResponse;)V
    return-void
  :L10
    new-instance v14, Lcom/baidu/trace/model/TraceLocation;
    invoke-direct { v14, v13, v0, v1 }, Lcom/baidu/trace/model/TraceLocation;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L27
    sget-object v0, Lcom/baidu/trace/model/LocType;->NET_WORK:Lcom/baidu/trace/model/LocType;
    invoke-virtual { v14, v0 }, Lcom/baidu/trace/model/TraceLocation;->setLocType(Lcom/baidu/trace/model/LocType;)V
  :L11
    invoke-static { v1, v14 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
    move-result v0
    if-nez v0, :L12
    goto/16 :L27
  :L12
    new-instance v0, Lorg/json/JSONObject;
    invoke-direct { v0, v1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v12 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L13
    goto/16 :L27
  :L13
    invoke-virtual { v0, v12 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v0
    invoke-virtual { v0, v8 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L22
    invoke-virtual { v0, v8 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v1
    invoke-virtual { v1, v7 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :L16
    invoke-virtual { v1, v7 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v7
    invoke-virtual { v7, v11 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :L14
    invoke-virtual { v7, v11 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-static { v8 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v8
    if-nez v8, :L14
    invoke-virtual { v7, v11 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    move-object v15, v12
    invoke-static { v8 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v11
    invoke-virtual { v14, v11, v12 }, Lcom/baidu/trace/model/TraceLocation;->setLatitude(D)V
    goto :L15
  :L14
    move-object v15, v12
  :L15
    invoke-virtual { v7, v10 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :L17
    invoke-virtual { v7, v10 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    invoke-static { v8 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v8
    if-nez v8, :L17
    invoke-virtual { v7, v10 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-static { v7 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v7
    invoke-virtual { v14, v7, v8 }, Lcom/baidu/trace/model/TraceLocation;->setLongitude(D)V
    goto :L17
  :L16
    move-object v15, v12
  :L17
    invoke-virtual { v1, v5 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L18
    invoke-virtual { v1, v5 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v14, v5 }, Lcom/baidu/trace/model/TraceLocation;->setFloor(Ljava/lang/String;)V
  :L18
    invoke-virtual { v1, v4 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L19
    invoke-virtual { v1, v4 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v14, v4 }, Lcom/baidu/trace/model/TraceLocation;->setIndoor(Ljava/lang/String;)V
  :L19
    invoke-virtual { v1, v3 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L20
    invoke-virtual { v1, v3 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v14, v3 }, Lcom/baidu/trace/model/TraceLocation;->setBuilding(Ljava/lang/String;)V
  :L20
    invoke-virtual { v1, v9 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L21
    invoke-virtual { v1, v9 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :L21
    invoke-virtual { v1, v9 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v3
    invoke-virtual { v14, v3, v4 }, Lcom/baidu/trace/model/TraceLocation;->setRadius(D)V
  :L21
    move-object v1, v15
    goto :L23
  :L22
    move-object v1, v12
  :L23
    invoke-virtual { v0, v1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L24
    invoke-virtual { v0, v1 }, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v0
    invoke-virtual { v0, v6 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L24
    invoke-virtual { v0, v6 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v14, v0 }, Lcom/baidu/trace/model/TraceLocation;->setTime(Ljava/lang/String;)V
  :L24
    sget-object v0, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v14, v0 }, Lcom/baidu/trace/model/TraceLocation;->setCoordType(Lcom/baidu/trace/model/CoordType;)V
  :L25
    goto :L27
  :L26
    move-exception v0
    throw v0
  :L27
    invoke-virtual { v2, v14 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onReceiveLocation(Lcom/baidu/trace/model/TraceLocation;)V
    return-void
  :L28
    new-instance v3, Lcom/baidu/trace/api/entity/UpdateEntityResponse;
    invoke-direct { v3, v13, v0, v1 }, Lcom/baidu/trace/api/entity/UpdateEntityResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L29
    invoke-static { v1, v3 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
  :L29
    invoke-virtual { v2, v3 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onUpdateEntityCallback(Lcom/baidu/trace/api/entity/UpdateEntityResponse;)V
    return-void
  :L30
    new-instance v3, Lcom/baidu/trace/api/entity/DeleteEntityResponse;
    invoke-direct { v3, v13, v0, v1 }, Lcom/baidu/trace/api/entity/DeleteEntityResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L31
    invoke-static { v1, v3 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
  :L31
    invoke-virtual { v2, v3 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onDeleteEntityCallback(Lcom/baidu/trace/api/entity/DeleteEntityResponse;)V
    return-void
  :L32
    new-instance v3, Lcom/baidu/trace/api/entity/AddEntityResponse;
    invoke-direct { v3, v13, v0, v1 }, Lcom/baidu/trace/api/entity/AddEntityResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L33
    invoke-static { v1, v3 }, Lcom/baidu/trace/bl;->b(Ljava/lang/String;Lcom/baidu/trace/model/BaseResponse;)Z
  :L33
    invoke-virtual { v2, v3 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onAddEntityCallback(Lcom/baidu/trace/api/entity/AddEntityResponse;)V
    return-void
  :L34
    new-instance v3, Lcom/baidu/trace/api/entity/EntityListResponse;
    invoke-direct { v3, v13, v0, v1 }, Lcom/baidu/trace/api/entity/EntityListResponse;-><init>(IILjava/lang/String;)V
    if-eqz p2, :L35
    move-object/from16 v0, p0
    check-cast v0, Lcom/baidu/trace/api/entity/EntityListRequest;
    invoke-virtual { v0 }, Lcom/baidu/trace/api/entity/EntityListRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v0
    invoke-static { v1, v0, v3 }, Lcom/baidu/trace/bl;->a(Ljava/lang/String;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/entity/CommonResponse;)V
  :L35
    invoke-virtual { v2, v3 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onEntityListCallback(Lcom/baidu/trace/api/entity/EntityListResponse;)V
  :L36
    return-void
  :L37
  .packed-switch 1
    :L34
    :L32
    :L30
    :L28
    :L10
    :L8
    :L6
    :L4
    :L2
    :L0
  .end packed-switch
.end method

.method protected static a(Ljava/util/List;Ljava/util/TreeMap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/model/LatLng;",
      ">;",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 7
    if-eqz p0, :L3
    invoke-interface { p0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto :L3
  :L0
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, ""
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/baidu/trace/model/LatLng;
    invoke-virtual { v1 }, Lcom/baidu/trace/model/LatLng;->getLatitude()D
    move-result-wide v2
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    move-result-object v2
    const-string v3, ","
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v2
    invoke-virtual { v1 }, Lcom/baidu/trace/model/LatLng;->getLongitude()D
    move-result-wide v3
    invoke-virtual { v2, v3, v4 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, ";"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    goto :L1
  :L2
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->length()I
    move-result p0
    if-lez p0, :L3
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->length()I
    move-result p0
    add-int/lit8 p0, p0, -1
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuffer;->deleteCharAt(I)Ljava/lang/StringBuffer;
    const-string p0, "vertexes"
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, p0, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    return-void
.end method
