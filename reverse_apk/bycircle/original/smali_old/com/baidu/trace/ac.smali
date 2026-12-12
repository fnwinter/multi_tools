.class public Lcom/baidu/trace/ac;
.super Ljava/lang/Object;

.field public a:[B

.field public b:[B

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/entity/AddEntityRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 17
    new-instance v7, Ljava/util/TreeMap;
    invoke-direct { v7 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/AddEntityRequest;->getTag()I
    move-result v1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/AddEntityRequest;->getEntityName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/AddEntityRequest;->getEntityDesc()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/AddEntityRequest;->getColumns()Ljava/util/Map;
    move-result-object v4
    const/4 v0, 0
    move-object v5, v7
    move-object/from16 v6, p1
    invoke-static/range { v0 .. v6 }, Lcom/baidu/trace/ac;->a(IILjava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/TreeMap;Lcom/baidu/trace/api/entity/OnEntityListener;)Z
    move-result v0
    if-eqz v0, :L0
    sget-object v11, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/AddEntityRequest;->getServiceId()J
    move-result-wide v0
    sget-object v2, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-static { v7, v0, v1, v2 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v13
    const/4 v9, 1
    const-string v10, "entity/add"
    const/4 v12, 2
    move-object v8, p0
    move-object/from16 v14, p1
    invoke-static/range { v8 .. v14 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
  :L0
    invoke-virtual { v7 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/entity/AroundSearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 8
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/AroundSearchRequest;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/AroundSearchRequest;->getCenter()Lcom/baidu/trace/model/LatLng;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuffer;
    invoke-direct { v2 }, Ljava/lang/StringBuffer;-><init>()V
    iget-wide v3, v1, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-virtual { v2, v3, v4 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    move-result-object v3
    const-string v4, ","
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v3
    iget-wide v4, v1, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-virtual { v3, v4, v5 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    const-string v1, "center"
    invoke-virtual { v2 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/AroundSearchRequest;->getRadius()D
    move-result-wide v1
    const-wide/16 v3, 0
    cmpl-double v1, v1, v3
    if-lez v1, :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/AroundSearchRequest;->getRadius()D
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/String;->valueOf(D)Ljava/lang/String;
    move-result-object v1
    const-string v2, "radius"
    invoke-virtual { v0, v2, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/AroundSearchRequest;->getCoordTypeInput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    if-eqz v1, :L2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/AroundSearchRequest;->getCoordTypeInput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v1
    const-string v2, "coord_type_input"
    invoke-virtual { v0, v2, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/AroundSearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    if-eqz v1, :L3
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/AroundSearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v1
    const-string v2, "coord_type_output"
    invoke-virtual { v0, v2, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    const-string v1, "entity/aroundsearch"
    const/16 v2, 8
    invoke-static { p0, v0, v1, v2, p1 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/CommonRequest;Ljava/util/TreeMap;Ljava/lang/String;ILcom/baidu/trace/api/entity/OnEntityListener;)V
    invoke-virtual { v0 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/entity/BoundSearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 10
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/BoundSearchRequest;->getCoordTypeInput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/BoundSearchRequest;->getCoordTypeInput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v1
    const-string v2, "coord_type_input"
    invoke-virtual { v0, v2, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/BoundSearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    if-eqz v1, :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/BoundSearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v1
    const-string v2, "coord_type_output"
    invoke-virtual { v0, v2, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/BoundSearchRequest;->getLowerLeft()Lcom/baidu/trace/model/LatLng;
    move-result-object v1
    if-eqz v1, :L2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/BoundSearchRequest;->getUpperRight()Lcom/baidu/trace/model/LatLng;
    move-result-object v1
    if-eqz v1, :L2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/BoundSearchRequest;->getLowerLeft()Lcom/baidu/trace/model/LatLng;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/BoundSearchRequest;->getUpperRight()Lcom/baidu/trace/model/LatLng;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuffer;
    invoke-direct { v3 }, Ljava/lang/StringBuffer;-><init>()V
    iget-wide v4, v1, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-virtual { v3, v4, v5 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    move-result-object v4
    const-string v5, ","
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v4
    iget-wide v6, v1, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-virtual { v4, v6, v7 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v4, ";"
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-wide v6, v2, Lcom/baidu/trace/model/LatLng;->latitude:D
    invoke-virtual { v3, v6, v7 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-wide v4, v2, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-virtual { v1, v4, v5 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    const-string v1, "bounds"
    invoke-virtual { v3 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    const-string v1, "entity/boundsearch"
    const/4 v2, 7
    invoke-static { p0, v0, v1, v2, p1 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/CommonRequest;Ljava/util/TreeMap;Ljava/lang/String;ILcom/baidu/trace/api/entity/OnEntityListener;)V
    invoke-virtual { v0 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method private static a(Lcom/baidu/trace/api/entity/CommonRequest;Ljava/util/TreeMap;Ljava/lang/String;ILcom/baidu/trace/api/entity/OnEntityListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/baidu/trace/api/entity/CommonRequest;",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;",
      "Ljava/lang/String;",
      "I",
      "Lcom/baidu/trace/api/entity/OnEntityListener;",
      ")V"
    }
  .end annotation
  .registers 14
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/CommonRequest;->getFilterCondition()Lcom/baidu/trace/api/entity/FilterCondition;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/baidu/trace/ad;->a(Lcom/baidu/trace/api/entity/FilterCondition;Ljava/util/TreeMap;)V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/CommonRequest;->getSortBy()Lcom/baidu/trace/api/entity/SortBy;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/baidu/trace/ad;->a(Lcom/baidu/trace/api/entity/SortBy;Ljava/util/TreeMap;)V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/CommonRequest;->getPageIndex()I
    move-result v0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/CommonRequest;->getPageSize()I
    move-result v1
    invoke-static { v0, v1, p1 }, Lcom/baidu/trace/b/g;->a(IILjava/util/TreeMap;)V
    sget-object v5, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/CommonRequest;->getServiceId()J
    move-result-wide v0
    sget-object v2, Lcom/baidu/trace/b/a$c;->a:Lcom/baidu/trace/b/a$c;
    invoke-static { p1, v0, v1, v2 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v7
    const/4 v3, 1
    move-object v2, p0
    move-object v4, p2
    move v6, p3
    move-object v8, p4
    invoke-static/range { v2 .. v8 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/entity/DeleteEntityRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 17
    new-instance v7, Ljava/util/TreeMap;
    invoke-direct { v7 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/DeleteEntityRequest;->getTag()I
    move-result v1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/DeleteEntityRequest;->getEntityName()Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0
    const/4 v4, 0
    const/4 v0, 2
    move-object v5, v7
    move-object/from16 v6, p1
    invoke-static/range { v0 .. v6 }, Lcom/baidu/trace/ac;->a(IILjava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/TreeMap;Lcom/baidu/trace/api/entity/OnEntityListener;)Z
    move-result v0
    if-eqz v0, :L0
    sget-object v11, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/DeleteEntityRequest;->getServiceId()J
    move-result-wide v0
    sget-object v2, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-static { v7, v0, v1, v2 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v13
    const/4 v9, 1
    const-string v10, "entity/delete"
    const/4 v12, 3
    move-object v8, p0
    move-object/from16 v14, p1
    invoke-static/range { v8 .. v14 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
  :L0
    invoke-virtual { v7 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/entity/DistrictSearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
    const-string v0, "keyword"
    new-instance v1, Ljava/util/TreeMap;
    invoke-direct { v1 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/DistrictSearchRequest;->getKeyword()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L3
  :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/DistrictSearchRequest;->getKeyword()Ljava/lang/String;
    move-result-object v2
    const-string v3, "UTF-8"
    invoke-static { v2, v3 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    goto :L3
  :L2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/DistrictSearchRequest;->getKeyword()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/DistrictSearchRequest;->getReturnType()Lcom/baidu/trace/api/entity/ReturnType;
    move-result-object v0
    if-eqz v0, :L4
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/DistrictSearchRequest;->getReturnType()Lcom/baidu/trace/api/entity/ReturnType;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidu/trace/api/entity/ReturnType;->name()Ljava/lang/String;
    move-result-object v0
    const-string v2, "return_type"
    invoke-virtual { v1, v2, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/DistrictSearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v0
    if-eqz v0, :L5
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/DistrictSearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v0
    const-string v2, "coord_type_output"
    invoke-virtual { v1, v2, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L5
    const-string v0, "entity/districtsearch"
    const/16 v2, 10
    invoke-static { p0, v1, v0, v2, p1 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/CommonRequest;Ljava/util/TreeMap;Ljava/lang/String;ILcom/baidu/trace/api/entity/OnEntityListener;)V
    invoke-virtual { v1 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/entity/EntityListRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 5
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/EntityListRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/EntityListRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v1
    const-string v2, "coord_type_output"
    invoke-virtual { v0, v2, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    const-string v1, "entity/list"
    const/4 v2, 1
    invoke-static { p0, v0, v1, v2, p1 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/CommonRequest;Ljava/util/TreeMap;Ljava/lang/String;ILcom/baidu/trace/api/entity/OnEntityListener;)V
    invoke-virtual { v0 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/entity/LocRequest;Ljava/lang/String;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 12
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    const-string v1, "apinfo"
    invoke-virtual { v0, v1, p1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    sget-object v5, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/LocRequest;->getServiceId()J
    move-result-wide v1
    sget-object p1, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-static { v0, v1, v2, p1 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v7
    const/4 v3, 1
    const-string v4, "internal/androidlocate"
    const/4 v6, 5
    move-object v2, p0
    move-object v8, p2
    invoke-static/range { v2 .. v8 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
    invoke-virtual { v0 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/entity/PolygonSearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 5
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/PolygonSearchRequest;->getVertexes()Ljava/util/List;
    move-result-object v1
    if-eqz v1, :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/PolygonSearchRequest;->getVertexes()Ljava/util/List;
    move-result-object v1
    invoke-static { v1, v0 }, Lcom/baidu/trace/ad;->a(Ljava/util/List;Ljava/util/TreeMap;)V
  :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/PolygonSearchRequest;->getCoordTypeInput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    if-eqz v1, :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/PolygonSearchRequest;->getCoordTypeInput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v1
    const-string v2, "coord_type_input"
    invoke-virtual { v0, v2, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/PolygonSearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    if-eqz v1, :L2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/PolygonSearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v1
    const-string v2, "coord_type_output"
    invoke-virtual { v0, v2, v1 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    const-string v1, "entity/polygonsearch"
    const/16 v2, 9
    invoke-static { p0, v0, v1, v2, p1 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/CommonRequest;Ljava/util/TreeMap;Ljava/lang/String;ILcom/baidu/trace/api/entity/OnEntityListener;)V
    invoke-virtual { v0 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/entity/SearchRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .registers 6
    const-string v0, "query"
    new-instance v1, Ljava/util/TreeMap;
    invoke-direct { v1 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/SearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v2
    if-eqz v2, :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/SearchRequest;->getCoordTypeOutput()Lcom/baidu/trace/model/CoordType;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/baidu/trace/model/CoordType;->name()Ljava/lang/String;
    move-result-object v2
    const-string v3, "coord_type_output"
    invoke-virtual { v1, v3, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/SearchRequest;->getKeyword()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L4
  :L1
    const-string v3, "UTF-8"
    invoke-static { v2, v3 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v0, v3 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L2
    goto :L4
  :L3
    invoke-virtual { v1, v0, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    const-string v0, "entity/search"
    const/4 v2, 6
    invoke-static { p0, v1, v0, v2, p1 }, Lcom/baidu/trace/ac;->a(Lcom/baidu/trace/api/entity/CommonRequest;Ljava/util/TreeMap;Ljava/lang/String;ILcom/baidu/trace/api/entity/OnEntityListener;)V
    invoke-virtual { v1 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method protected static a(Lcom/baidu/trace/api/entity/UpdateEntityRequest;Lcom/baidu/trace/api/entity/OnEntityListener;)V
  .registers 17
    new-instance v7, Ljava/util/TreeMap;
    invoke-direct { v7 }, Ljava/util/TreeMap;-><init>()V
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->getTag()I
    move-result v1
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->getEntityName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->getEntityDesc()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->getColumns()Ljava/util/Map;
    move-result-object v4
    const/4 v0, 1
    move-object v5, v7
    move-object/from16 v6, p1
    invoke-static/range { v0 .. v6 }, Lcom/baidu/trace/ac;->a(IILjava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/TreeMap;Lcom/baidu/trace/api/entity/OnEntityListener;)Z
    move-result v0
    if-eqz v0, :L0
    sget-object v11, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-virtual { p0 }, Lcom/baidu/trace/api/entity/UpdateEntityRequest;->getServiceId()J
    move-result-wide v0
    sget-object v2, Lcom/baidu/trace/b/a$c;->b:Lcom/baidu/trace/b/a$c;
    invoke-static { v7, v0, v1, v2 }, Lcom/baidu/trace/av;->a(Ljava/util/TreeMap;JLcom/baidu/trace/b/a$c;)Ljava/lang/String;
    move-result-object v13
    const/4 v9, 1
    const-string v10, "entity/update"
    const/4 v12, 4
    move-object v8, p0
    move-object/from16 v14, p1
    invoke-static/range { v8 .. v14 }, Lcom/baidu/trace/b/a;->a(Lcom/baidu/trace/model/BaseRequest;ILjava/lang/String;Lcom/baidu/trace/b/a$c;ILjava/lang/String;Ljava/lang/Object;)V
  :L0
    invoke-virtual { v7 }, Ljava/util/TreeMap;->clear()V
    return-void
.end method

.method private static a(IILjava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/TreeMap;Lcom/baidu/trace/api/entity/OnEntityListener;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;",
      "Ljava/util/TreeMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;",
      "Lcom/baidu/trace/api/entity/OnEntityListener;",
      ")Z"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L4 .. :L5 } :L6
  .catch Ljava/lang/Exception; { :L13 .. :L14 } :L15
  .registers 12
    const-string v0, "entity_desc"
    invoke-static { p2 }, Lcom/baidu/trace/b/g;->a(Ljava/lang/String;)Z
    move-result v1
    const/4 v2, 0
    const/4 v3, 1
    const/4 v4, 2
    if-nez v1, :L3
    const-string p2, "entityName\u53c2\u6570\u9519\u8bef"
    if-nez p0, :L0
    new-instance p0, Lcom/baidu/trace/api/entity/AddEntityResponse;
    invoke-direct { p0, p1, v4, p2 }, Lcom/baidu/trace/api/entity/AddEntityResponse;-><init>(IILjava/lang/String;)V
    invoke-virtual { p6, p0 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onAddEntityCallback(Lcom/baidu/trace/api/entity/AddEntityResponse;)V
    goto :L2
  :L0
    if-ne v3, p0, :L1
    new-instance p0, Lcom/baidu/trace/api/entity/UpdateEntityResponse;
    invoke-direct { p0, p1, v4, p2 }, Lcom/baidu/trace/api/entity/UpdateEntityResponse;-><init>(IILjava/lang/String;)V
    invoke-virtual { p6, p0 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onUpdateEntityCallback(Lcom/baidu/trace/api/entity/UpdateEntityResponse;)V
    goto :L2
  :L1
    if-ne v4, p0, :L2
    new-instance p0, Lcom/baidu/trace/api/entity/DeleteEntityResponse;
    invoke-direct { p0, p1, v4, p2 }, Lcom/baidu/trace/api/entity/DeleteEntityResponse;-><init>(IILjava/lang/String;)V
    invoke-virtual { p6, p0 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onDeleteEntityCallback(Lcom/baidu/trace/api/entity/DeleteEntityResponse;)V
  :L2
    return v2
  :L3
    const-string v1, "entity_name"
    invoke-virtual { p5, v1, p2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-static { p3 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p2
    const-string v1, "UTF-8"
    if-nez p2, :L7
  :L4
    invoke-static { p3, v1 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p5, v0, p2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L5
    goto :L7
  :L6
    invoke-virtual { p5, v0, p3 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L7
    if-eqz p4, :L16
    invoke-interface { p4 }, Ljava/util/Map;->isEmpty()Z
    move-result p2
    if-eqz p2, :L8
    goto :L16
  :L8
    invoke-interface { p4 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p2
    invoke-interface { p2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L9
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result p3
    if-eqz p3, :L16
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Ljava/util/Map$Entry;
    invoke-interface { p3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Ljava/lang/String;
    invoke-static { p4 }, Lcom/baidu/trace/b/g;->b(Ljava/lang/String;)Z
    move-result p4
    if-nez p4, :L12
    const-string p2, "column_key\u53c2\u6570\u9519\u8bef"
    if-nez p0, :L10
    new-instance p0, Lcom/baidu/trace/api/entity/AddEntityResponse;
    invoke-direct { p0, p1, v4, p2 }, Lcom/baidu/trace/api/entity/AddEntityResponse;-><init>(IILjava/lang/String;)V
    invoke-virtual { p6, p0 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onAddEntityCallback(Lcom/baidu/trace/api/entity/AddEntityResponse;)V
    goto :L11
  :L10
    if-ne v3, p0, :L11
    new-instance p0, Lcom/baidu/trace/api/entity/UpdateEntityResponse;
    invoke-direct { p0, p1, v4, p2 }, Lcom/baidu/trace/api/entity/UpdateEntityResponse;-><init>(IILjava/lang/String;)V
    invoke-virtual { p6, p0 }, Lcom/baidu/trace/api/entity/OnEntityListener;->onUpdateEntityCallback(Lcom/baidu/trace/api/entity/UpdateEntityResponse;)V
  :L11
    return v2
  :L12
    invoke-interface { p3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Ljava/lang/CharSequence;
    invoke-static { p4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p4
    if-nez p4, :L9
  :L13
    invoke-interface { p3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Ljava/lang/String;
    invoke-interface { p3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-static { v0, v1 }, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p5, p4, v0 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L14
    goto :L9
  :L15
    invoke-interface { p3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Ljava/lang/String;
    invoke-interface { p3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Ljava/lang/String;
    invoke-virtual { p5, p4, p3 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L9
  :L16
    return v3
.end method
