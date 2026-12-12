.class public final Lcom/baidu/trace/api/track/HistoryTrackResponse;
.super Lcom/baidu/trace/model/BaseResponse;

.field private a:I

.field private b:I

.field private c:Ljava/lang/String;

.field private d:D

.field private e:D

.field private f:Lcom/baidu/trace/model/Point;

.field private g:Lcom/baidu/trace/model/Point;

.field private h:D

.field public trackPoints:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/TrackPoint;",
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

.method public constructor <init>(IILjava/lang/String;IILjava/lang/String;DDLcom/baidu/trace/model/Point;Lcom/baidu/trace/model/Point;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/lang/String;",
      "II",
      "Ljava/lang/String;",
      "DD",
      "Lcom/baidu/trace/model/Point;",
      "Lcom/baidu/trace/model/Point;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/TrackPoint;",
      ">;)V"
    }
  .end annotation
  .registers 14
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    iput p4, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->a:I
    iput p5, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->b:I
    iput-object p6, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->c:Ljava/lang/String;
    iput-wide p7, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->d:D
    iput-wide p9, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->e:D
    iput-object p11, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->f:Lcom/baidu/trace/model/Point;
    iput-object p12, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->g:Lcom/baidu/trace/model/Point;
    iput-object p13, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->trackPoints:Ljava/util/List;
    return-void
.end method

.method public final getDistance()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->d:D
    return-wide v0
.end method

.method public final getEndPoint()Lcom/baidu/trace/model/Point;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->g:Lcom/baidu/trace/model/Point;
    return-object v0
.end method

.method public final getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->c:Ljava/lang/String;
    return-object v0
.end method

.method public final getLowSpeedDistance()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->h:D
    return-wide v0
.end method

.method public final getSize()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->b:I
    return v0
.end method

.method public final getStartPoint()Lcom/baidu/trace/model/Point;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->f:Lcom/baidu/trace/model/Point;
    return-object v0
.end method

.method public final getTollDistance()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->e:D
    return-wide v0
.end method

.method public final getTotal()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->a:I
    return v0
.end method

.method public final getTrackPoints()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/TrackPoint;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->trackPoints:Ljava/util/List;
    return-object v0
.end method

.method public final setDistance(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->d:D
    return-void
.end method

.method public final setEndPoint(Lcom/baidu/trace/model/Point;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->g:Lcom/baidu/trace/model/Point;
    return-void
.end method

.method public final setEntityName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->c:Ljava/lang/String;
    return-void
.end method

.method public final setLowSpeedDistance(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->h:D
    return-void
.end method

.method public final setSize(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->b:I
    return-void
.end method

.method public final setStartPoint(Lcom/baidu/trace/model/Point;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->f:Lcom/baidu/trace/model/Point;
    return-void
.end method

.method public final setTollDistance(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->e:D
    return-void
.end method

.method public final setTotal(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->a:I
    return-void
.end method

.method public final setTrackPoints(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/TrackPoint;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->trackPoints:Ljava/util/List;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 19
    move-object/from16 v0, p0
    iget v1, v0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->tag:I
    iget v2, v0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->status:I
    iget-object v3, v0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->message:Ljava/lang/String;
    iget v4, v0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->a:I
    iget v5, v0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->b:I
    iget-object v6, v0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->c:Ljava/lang/String;
    iget-wide v7, v0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->d:D
    iget-wide v9, v0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->e:D
    iget-object v11, v0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->f:Lcom/baidu/trace/model/Point;
    iget-object v12, v0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->g:Lcom/baidu/trace/model/Point;
    iget-object v13, v0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->trackPoints:Ljava/util/List;
    iget-wide v14, v0, Lcom/baidu/trace/api/track/HistoryTrackResponse;->h:D
    new-instance v0, Ljava/lang/StringBuilder;
    move-wide/from16 v16, v14
    const-string v14, "HistoryTrackResponse [tag="
    invoke-direct { v0, v14 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", status="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", message="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", total="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", size="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", entityName="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", distance="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v7, v8 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", tollDistance="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v9, v10 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", startPoint="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", endPoint="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", trackPoints="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", lowSpeedDistance="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-wide/from16 v1, v16
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
