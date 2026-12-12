.class public final Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;
.super Lcom/baidu/trace/model/BaseResponse;

.field private a:D

.field private b:I

.field private c:D

.field private d:D

.field private e:I

.field private f:I

.field private g:I

.field private h:I

.field private i:Lcom/baidu/trace/api/analysis/StartPoint;

.field private j:Lcom/baidu/trace/api/analysis/EndPoint;

.field private k:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/SpeedingInfo;",
      ">;"
    }
  .end annotation
.end field

.field private l:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;",
      ">;"
    }
  .end annotation
.end field

.field private m:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/HarshBreakingPoint;",
      ">;"
    }
  .end annotation
.end field

.field private n:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/HarshSteeringPoint;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseResponse;-><init>()V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;DIDDIIIILcom/baidu/trace/api/analysis/StartPoint;Lcom/baidu/trace/api/analysis/EndPoint;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/lang/String;",
      "DIDDIIII",
      "Lcom/baidu/trace/api/analysis/StartPoint;",
      "Lcom/baidu/trace/api/analysis/EndPoint;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/SpeedingInfo;",
      ">;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;",
      ">;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/HarshBreakingPoint;",
      ">;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/HarshSteeringPoint;",
      ">;)V"
    }
  .end annotation
  .registers 24
    move-object v0, p0
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    move-wide v1, p4
    iput-wide v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->a:D
    move v1, p6
    iput v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->b:I
    move-wide v1, p7
    iput-wide v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->c:D
    move-wide v1, p9
    iput-wide v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->d:D
    move v1, p11
    iput v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->e:I
    move v1, p12
    iput v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->f:I
    move/from16 v1, p13
    iput v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->g:I
    move/from16 v1, p14
    iput v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->h:I
    move-object/from16 v1, p15
    iput-object v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->i:Lcom/baidu/trace/api/analysis/StartPoint;
    move-object/from16 v1, p16
    iput-object v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->j:Lcom/baidu/trace/api/analysis/EndPoint;
    move-object/from16 v1, p17
    iput-object v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->k:Ljava/util/List;
    move-object/from16 v1, p18
    iput-object v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->l:Ljava/util/List;
    move-object/from16 v1, p19
    iput-object v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->m:Ljava/util/List;
    move-object/from16 v1, p20
    iput-object v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->n:Ljava/util/List;
    return-void
.end method

.method public final getAverageSpeed()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->c:D
    return-wide v0
.end method

.method public final getDistance()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->a:D
    return-wide v0
.end method

.method public final getDuration()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->b:I
    return v0
.end method

.method public final getEndPoint()Lcom/baidu/trace/api/analysis/EndPoint;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->j:Lcom/baidu/trace/api/analysis/EndPoint;
    return-object v0
.end method

.method public final getHarshAccelerationNum()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->f:I
    return v0
.end method

.method public final getHarshAccelerationPoints()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->l:Ljava/util/List;
    return-object v0
.end method

.method public final getHarshBreakingNum()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->g:I
    return v0
.end method

.method public final getHarshBreakingPoints()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/HarshBreakingPoint;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->m:Ljava/util/List;
    return-object v0
.end method

.method public final getHarshSteeringNum()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->h:I
    return v0
.end method

.method public final getHarshSteeringPoints()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/HarshSteeringPoint;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->n:Ljava/util/List;
    return-object v0
.end method

.method public final getMaxSpeed()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->d:D
    return-wide v0
.end method

.method public final getSpeedingNum()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->e:I
    return v0
.end method

.method public final getSpeedings()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/SpeedingInfo;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->k:Ljava/util/List;
    return-object v0
.end method

.method public final getStartPoint()Lcom/baidu/trace/api/analysis/StartPoint;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->i:Lcom/baidu/trace/api/analysis/StartPoint;
    return-object v0
.end method

.method public final setAverageSpeed(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->c:D
    return-void
.end method

.method public final setDistance(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->a:D
    return-void
.end method

.method public final setDuration(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->b:I
    return-void
.end method

.method public final setEndPoint(Lcom/baidu/trace/api/analysis/EndPoint;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->j:Lcom/baidu/trace/api/analysis/EndPoint;
    return-void
.end method

.method public final setHarshAccelerationNum(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->f:I
    return-void
.end method

.method public final setHarshAccelerationPoints(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/HarshAccelerationPoint;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->l:Ljava/util/List;
    return-void
.end method

.method public final setHarshBreakingNum(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->g:I
    return-void
.end method

.method public final setHarshBreakingPoints(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/HarshBreakingPoint;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->m:Ljava/util/List;
    return-void
.end method

.method public final setHarshSteeringNum(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->h:I
    return-void
.end method

.method public final setHarshSteeringPoints(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/HarshSteeringPoint;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->n:Ljava/util/List;
    return-void
.end method

.method public final setMaxSpeed(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->d:D
    return-void
.end method

.method public final setSpeedingNum(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->e:I
    return-void
.end method

.method public final setSpeedings(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/SpeedingInfo;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->k:Ljava/util/List;
    return-void
.end method

.method public final setStartPoint(Lcom/baidu/trace/api/analysis/StartPoint;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->i:Lcom/baidu/trace/api/analysis/StartPoint;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 24
    move-object/from16 v0, p0
    new-instance v1, Ljava/lang/StringBuffer;
    const-string v2, "["
    invoke-direct { v1, v2 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    iget-object v3, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->k:Ljava/util/List;
    const-string v4, "]"
    if-eqz v3, :L5
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    if-lez v3, :L5
    iget-object v3, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->k:Ljava/util/List;
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    const/4 v5, 0
    move v6, v5
  :L0
    if-ge v6, v3, :L5
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v7, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->k:Ljava/util/List;
    invoke-interface { v7, v6 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lcom/baidu/trace/api/analysis/SpeedingInfo;
    if-eqz v7, :L4
    invoke-virtual { v7 }, Lcom/baidu/trace/api/analysis/SpeedingInfo;->getPoints()Ljava/util/List;
    move-result-object v8
    if-eqz v8, :L4
    invoke-virtual { v7 }, Lcom/baidu/trace/api/analysis/SpeedingInfo;->getPoints()Ljava/util/List;
    move-result-object v8
    invoke-interface { v8 }, Ljava/util/List;->size()I
    move-result v8
    if-eqz v8, :L4
    invoke-virtual { v7 }, Lcom/baidu/trace/api/analysis/SpeedingInfo;->getPoints()Ljava/util/List;
    move-result-object v7
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v8
    move v9, v5
  :L1
    const-string v10, ","
    if-ge v9, v8, :L3
    invoke-interface { v7, v9 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v11
    check-cast v11, Lcom/baidu/trace/api/analysis/SpeedingPoint;
    invoke-virtual { v11 }, Lcom/baidu/trace/api/analysis/SpeedingPoint;->toString()Ljava/lang/String;
    move-result-object v11
    invoke-virtual { v1, v11 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    add-int/lit8 v11, v8, -1
    if-ge v9, v11, :L2
    invoke-virtual { v1, v10 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L2
    add-int/lit8 v9, v9, 1
    goto :L1
  :L3
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    add-int/lit8 v7, v3, -1
    if-ge v6, v7, :L4
    invoke-virtual { v1, v10 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L4
    add-int/lit8 v6, v6, 1
    goto :L0
  :L5
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget v2, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->tag:I
    iget v3, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->status:I
    iget-object v5, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->message:Ljava/lang/String;
    iget-wide v6, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->a:D
    iget v8, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->b:I
    iget-wide v9, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->c:D
    iget-wide v11, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->d:D
    iget v13, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->e:I
    iget v14, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->f:I
    iget v15, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->g:I
    move-object/from16 v16, v4
    iget v4, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->h:I
    move/from16 v17, v4
    iget-object v4, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->i:Lcom/baidu/trace/api/analysis/StartPoint;
    move-object/from16 v18, v4
    iget-object v4, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->j:Lcom/baidu/trace/api/analysis/EndPoint;
    invoke-virtual { v1 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v1
    move-object/from16 v19, v1
    iget-object v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->l:Ljava/util/List;
    move-object/from16 v20, v1
    iget-object v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->m:Ljava/util/List;
    move-object/from16 v21, v1
    iget-object v1, v0, Lcom/baidu/trace/api/analysis/DrivingBehaviorResponse;->n:Ljava/util/List;
    new-instance v0, Ljava/lang/StringBuilder;
    move-object/from16 v22, v1
    const-string v1, "DrivingBehaviorResponse [tag="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", status="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", message="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", distance="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6, v7 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", duration="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", averageSpeed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v9, v10 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", maxSpeed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v11, v12 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", speedingNum="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v13 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", harshAccelerationNum="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v14 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", harshBreakingNum="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v15 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", harshSteeringNum="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move/from16 v1, v17
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", startPoint="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v18
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", endPoint="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", speedingPoints="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v19
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", harshAccelerationPoints="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v20
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", harshBreakingPoints="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v21
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", harshSteeringPoints="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v22
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v16
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
