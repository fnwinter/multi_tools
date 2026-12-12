.class public Lcom/baidu/trace/api/track/TrackPoint;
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

.field private o:I

.field private p:D

.field private q:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->b:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 4
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->h:Ljava/lang/String;
    iput-object p2, p0, Lcom/baidu/trace/api/track/TrackPoint;->i:Ljava/lang/String;
    iput-object p3, p0, Lcom/baidu/trace/api/track/TrackPoint;->j:Ljava/util/Map;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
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
  .registers 8
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->h:Ljava/lang/String;
    iput-object p2, p0, Lcom/baidu/trace/api/track/TrackPoint;->i:Ljava/lang/String;
    iput-object p3, p0, Lcom/baidu/trace/api/track/TrackPoint;->j:Ljava/util/Map;
    iput-object p4, p0, Lcom/baidu/trace/api/track/TrackPoint;->k:Ljava/lang/String;
    iput-object p5, p0, Lcom/baidu/trace/api/track/TrackPoint;->l:Ljava/lang/String;
    iput-object p6, p0, Lcom/baidu/trace/api/track/TrackPoint;->m:Ljava/lang/String;
    iput-object p7, p0, Lcom/baidu/trace/api/track/TrackPoint;->n:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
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
      "D",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 11
    invoke-direct { p0 }, Lcom/baidu/trace/model/Point;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->h:Ljava/lang/String;
    iput-object p2, p0, Lcom/baidu/trace/api/track/TrackPoint;->i:Ljava/lang/String;
    iput-object p3, p0, Lcom/baidu/trace/api/track/TrackPoint;->j:Ljava/util/Map;
    iput-object p4, p0, Lcom/baidu/trace/api/track/TrackPoint;->k:Ljava/lang/String;
    iput-object p5, p0, Lcom/baidu/trace/api/track/TrackPoint;->l:Ljava/lang/String;
    iput-object p6, p0, Lcom/baidu/trace/api/track/TrackPoint;->m:Ljava/lang/String;
    iput-object p7, p0, Lcom/baidu/trace/api/track/TrackPoint;->n:Ljava/lang/String;
    iput-wide p8, p0, Lcom/baidu/trace/api/track/TrackPoint;->p:D
    iput-object p10, p0, Lcom/baidu/trace/api/track/TrackPoint;->q:Ljava/lang/String;
    return-void
.end method

.method public getCarLimitSpeed()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/TrackPoint;->p:D
    return-wide v0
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
    iget-object v0, p0, Lcom/baidu/trace/api/track/TrackPoint;->j:Ljava/util/Map;
    return-object v0
.end method

.method public getCreateTime()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/TrackPoint;->h:Ljava/lang/String;
    return-object v0
.end method

.method public getFloor()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/TrackPoint;->q:Ljava/lang/String;
    return-object v0
.end method

.method public getLocateMode()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/TrackPoint;->m:Ljava/lang/String;
    return-object v0
.end method

.method public getObjectName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/TrackPoint;->i:Ljava/lang/String;
    return-object v0
.end method

.method public getRoadGrade()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/TrackPoint;->k:Ljava/lang/String;
    return-object v0
.end method

.method public getRoadName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/TrackPoint;->l:Ljava/lang/String;
    return-object v0
.end method

.method public getSupplement()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/track/TrackPoint;->o:I
    return v0
.end method

.method public getTransportMode()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/TrackPoint;->n:Ljava/lang/String;
    return-object v0
.end method

.method public setCarLimitSpeed(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->p:D
    return-void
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
    iput-object p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->j:Ljava/util/Map;
    return-void
.end method

.method public setCreateTime(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->h:Ljava/lang/String;
    return-void
.end method

.method public setFloor(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->q:Ljava/lang/String;
    return-void
.end method

.method public setLocateMode(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->m:Ljava/lang/String;
    return-void
.end method

.method public setObjectName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->i:Ljava/lang/String;
    return-void
.end method

.method public setRoadGrade(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->k:Ljava/lang/String;
    return-void
.end method

.method public setRoadName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->l:Ljava/lang/String;
    return-void
.end method

.method public setSupplement(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->o:I
    return-void
.end method

.method public setTransportMode(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/TrackPoint;->n:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 25
    move-object/from16 v0, p0
    iget-object v1, v0, Lcom/baidu/trace/api/track/TrackPoint;->a:Lcom/baidu/trace/model/LatLng;
    iget-object v2, v0, Lcom/baidu/trace/api/track/TrackPoint;->b:Lcom/baidu/trace/model/CoordType;
    iget-wide v3, v0, Lcom/baidu/trace/api/track/TrackPoint;->c:D
    iget-wide v5, v0, Lcom/baidu/trace/api/track/TrackPoint;->d:J
    iget v7, v0, Lcom/baidu/trace/api/track/TrackPoint;->e:I
    iget-wide v8, v0, Lcom/baidu/trace/api/track/TrackPoint;->f:D
    iget-wide v10, v0, Lcom/baidu/trace/api/track/TrackPoint;->g:D
    iget-object v12, v0, Lcom/baidu/trace/api/track/TrackPoint;->h:Ljava/lang/String;
    iget-object v13, v0, Lcom/baidu/trace/api/track/TrackPoint;->i:Ljava/lang/String;
    iget-object v14, v0, Lcom/baidu/trace/api/track/TrackPoint;->j:Ljava/util/Map;
    iget-object v15, v0, Lcom/baidu/trace/api/track/TrackPoint;->k:Ljava/lang/String;
    move-object/from16 v16, v15
    iget-object v15, v0, Lcom/baidu/trace/api/track/TrackPoint;->l:Ljava/lang/String;
    move-object/from16 v17, v15
    iget-object v15, v0, Lcom/baidu/trace/api/track/TrackPoint;->m:Ljava/lang/String;
    move-object/from16 v18, v15
    iget-object v15, v0, Lcom/baidu/trace/api/track/TrackPoint;->n:Ljava/lang/String;
    move-object/from16 v19, v15
    iget v15, v0, Lcom/baidu/trace/api/track/TrackPoint;->o:I
    move-object/from16 v20, v14
    move/from16 v21, v15
    iget-wide v14, v0, Lcom/baidu/trace/api/track/TrackPoint;->p:D
    move-wide/from16 v22, v14
    iget-object v14, v0, Lcom/baidu/trace/api/track/TrackPoint;->q:Ljava/lang/String;
    new-instance v15, Ljava/lang/StringBuilder;
    const-string v0, "TrackPoint [location="
    invoke-direct { v15, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v15, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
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
    const-string v1, ", createTime="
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
    move-object/from16 v1, v20
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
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
    const-string v1, ", supplement="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move/from16 v1, v21
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", carLimitSpeed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-wide/from16 v1, v22
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", floor="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
