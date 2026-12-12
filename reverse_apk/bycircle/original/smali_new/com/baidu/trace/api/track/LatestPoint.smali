.class public Lcom/baidu/trace/api/track/LatestPoint;
.super Lcom/baidu/trace/model/Point;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private k:Ljava/lang/String;

.field private l:Ljava/lang/String;

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;)V
  .registers 3
    invoke-direct { p0, p1, p2 }, Lcom/baidu/trace/model/Point;-><init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;)V
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/baidu/trace/model/LatLng;",
      "Lcom/baidu/trace/model/CoordType;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 6
    invoke-direct { p0, p1, p2 }, Lcom/baidu/trace/model/Point;-><init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;)V
    iput-object p3, p0, Lcom/baidu/trace/api/track/LatestPoint;->h:Ljava/lang/String;
    iput-object p4, p0, Lcom/baidu/trace/api/track/LatestPoint;->i:Ljava/lang/String;
    iput-object p5, p0, Lcom/baidu/trace/api/track/LatestPoint;->j:Ljava/util/Map;
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/baidu/trace/model/LatLng;",
      "Lcom/baidu/trace/model/CoordType;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 10
    invoke-direct { p0, p1, p2 }, Lcom/baidu/trace/model/Point;-><init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;)V
    iput-object p3, p0, Lcom/baidu/trace/api/track/LatestPoint;->h:Ljava/lang/String;
    iput-object p4, p0, Lcom/baidu/trace/api/track/LatestPoint;->i:Ljava/lang/String;
    iput-object p5, p0, Lcom/baidu/trace/api/track/LatestPoint;->j:Ljava/util/Map;
    iput-object p6, p0, Lcom/baidu/trace/api/track/LatestPoint;->k:Ljava/lang/String;
    iput-object p7, p0, Lcom/baidu/trace/api/track/LatestPoint;->l:Ljava/lang/String;
    iput-object p8, p0, Lcom/baidu/trace/api/track/LatestPoint;->m:Ljava/lang/String;
    iput-object p9, p0, Lcom/baidu/trace/api/track/LatestPoint;->n:Ljava/lang/String;
    return-void
.end method

.method public getColumns()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/LatestPoint;->j:Ljava/util/Map;
    return-object v0
.end method

.method public getFloor()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/LatestPoint;->h:Ljava/lang/String;
    return-object v0
.end method

.method public getLocateMode()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/LatestPoint;->m:Ljava/lang/String;
    return-object v0
.end method

.method public getObjectName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/LatestPoint;->i:Ljava/lang/String;
    return-object v0
.end method

.method public getRoadGrade()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/LatestPoint;->k:Ljava/lang/String;
    return-object v0
.end method

.method public getRoadName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/LatestPoint;->l:Ljava/lang/String;
    return-object v0
.end method

.method public getTransportMode()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/LatestPoint;->n:Ljava/lang/String;
    return-object v0
.end method

.method public setColumns(Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/LatestPoint;->j:Ljava/util/Map;
    return-void
.end method

.method public setFloor(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/LatestPoint;->h:Ljava/lang/String;
    return-void
.end method

.method public setLocateMode(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/LatestPoint;->m:Ljava/lang/String;
    return-void
.end method

.method public setObjectName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/LatestPoint;->i:Ljava/lang/String;
    return-void
.end method

.method public setRoadGrade(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/LatestPoint;->k:Ljava/lang/String;
    return-void
.end method

.method public setRoadName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/LatestPoint;->l:Ljava/lang/String;
    return-void
.end method

.method public setTransportMode(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/LatestPoint;->n:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 21
    move-object/from16 v0, p0
    iget-object v1, v0, Lcom/baidu/trace/api/track/LatestPoint;->a:Lcom/baidu/trace/model/LatLng;
    iget-object v2, v0, Lcom/baidu/trace/api/track/LatestPoint;->b:Lcom/baidu/trace/model/CoordType;
    iget-wide v3, v0, Lcom/baidu/trace/api/track/LatestPoint;->c:D
    iget-wide v5, v0, Lcom/baidu/trace/api/track/LatestPoint;->d:J
    iget v7, v0, Lcom/baidu/trace/api/track/LatestPoint;->e:I
    iget-wide v8, v0, Lcom/baidu/trace/api/track/LatestPoint;->f:D
    iget-wide v10, v0, Lcom/baidu/trace/api/track/LatestPoint;->g:D
    iget-object v12, v0, Lcom/baidu/trace/api/track/LatestPoint;->h:Ljava/lang/String;
    iget-object v13, v0, Lcom/baidu/trace/api/track/LatestPoint;->i:Ljava/lang/String;
    iget-object v14, v0, Lcom/baidu/trace/api/track/LatestPoint;->j:Ljava/util/Map;
    iget-object v15, v0, Lcom/baidu/trace/api/track/LatestPoint;->k:Ljava/lang/String;
    move-object/from16 v16, v15
    iget-object v15, v0, Lcom/baidu/trace/api/track/LatestPoint;->l:Ljava/lang/String;
    move-object/from16 v17, v15
    iget-object v15, v0, Lcom/baidu/trace/api/track/LatestPoint;->m:Ljava/lang/String;
    move-object/from16 v18, v15
    iget-object v15, v0, Lcom/baidu/trace/api/track/LatestPoint;->n:Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;
    move-object/from16 v19, v15
    const-string v15, "LatestPoint [location="
    invoke-direct { v0, v15 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", coordType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", radius="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3, v4 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", locTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5, v6 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", direction="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", speed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v8, v9 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", height="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v10, v11 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", floor="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", objectName="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", columns="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", roadGrade="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v16
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", roadName="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v17
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", locateMode="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v18
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", transportMode="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v19
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
