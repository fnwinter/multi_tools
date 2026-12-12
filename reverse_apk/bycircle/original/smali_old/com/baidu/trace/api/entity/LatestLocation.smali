.class public Lcom/baidu/trace/api/entity/LatestLocation;
.super Lcom/baidu/trace/model/Point;

.field private h:Ljava/lang/String;

.field private i:D

.field private j:Ljava/lang/String;

.field private k:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/entity/LatestLocation;->b:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;D)V
  .registers 4
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/entity/LatestLocation;->h:Ljava/lang/String;
    iput-wide p2, p0, Lcom/baidu/trace/api/entity/LatestLocation;->i:D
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
    iget-object v0, p0, Lcom/baidu/trace/api/entity/LatestLocation;->k:Ljava/util/Map;
    return-object v0
.end method

.method public getDistance()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/entity/LatestLocation;->i:D
    return-wide v0
.end method

.method public getFloor()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/LatestLocation;->h:Ljava/lang/String;
    return-object v0
.end method

.method public getObjectName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/LatestLocation;->j:Ljava/lang/String;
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
    iput-object p1, p0, Lcom/baidu/trace/api/entity/LatestLocation;->k:Ljava/util/Map;
    return-void
.end method

.method public setDistance(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/entity/LatestLocation;->i:D
    return-void
.end method

.method public setFloor(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/LatestLocation;->h:Ljava/lang/String;
    return-void
.end method

.method public setObjectName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/LatestLocation;->j:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 19
    move-object/from16 v0, p0
    iget-object v1, v0, Lcom/baidu/trace/api/entity/LatestLocation;->a:Lcom/baidu/trace/model/LatLng;
    iget-object v2, v0, Lcom/baidu/trace/api/entity/LatestLocation;->b:Lcom/baidu/trace/model/CoordType;
    iget-wide v3, v0, Lcom/baidu/trace/api/entity/LatestLocation;->c:D
    iget-wide v5, v0, Lcom/baidu/trace/api/entity/LatestLocation;->d:J
    iget v7, v0, Lcom/baidu/trace/api/entity/LatestLocation;->e:I
    iget-wide v8, v0, Lcom/baidu/trace/api/entity/LatestLocation;->f:D
    iget-wide v10, v0, Lcom/baidu/trace/api/entity/LatestLocation;->g:D
    iget-object v12, v0, Lcom/baidu/trace/api/entity/LatestLocation;->h:Ljava/lang/String;
    iget-wide v13, v0, Lcom/baidu/trace/api/entity/LatestLocation;->i:D
    iget-object v15, v0, Lcom/baidu/trace/api/entity/LatestLocation;->j:Ljava/lang/String;
    move-object/from16 v16, v15
    iget-object v15, v0, Lcom/baidu/trace/api/entity/LatestLocation;->k:Ljava/util/Map;
    new-instance v0, Ljava/lang/StringBuilder;
    move-object/from16 v17, v15
    const-string v15, "LatestLocation [location="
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
    const-string v1, ", distance="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v13, v14 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", objectName="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v16
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", columns="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v17
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
