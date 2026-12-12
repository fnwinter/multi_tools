.class public Lcom/baidu/trace/api/analysis/SpeedingInfo;
.super Ljava/lang/Object;

.field private a:D

.field private b:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/SpeedingPoint;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(DLjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(D",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/SpeedingPoint;",
      ">;)V"
    }
  .end annotation
  .registers 4
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/SpeedingInfo;->a:D
    iput-object p3, p0, Lcom/baidu/trace/api/analysis/SpeedingInfo;->b:Ljava/util/List;
    return-void
.end method

.method public getDistance()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/SpeedingInfo;->a:D
    return-wide v0
.end method

.method public getPoints()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/SpeedingPoint;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/SpeedingInfo;->b:Ljava/util/List;
    return-object v0
.end method

.method public setDistance(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/SpeedingInfo;->a:D
    return-void
.end method

.method public setPoints(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/SpeedingPoint;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/SpeedingInfo;->b:Ljava/util/List;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 6
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/SpeedingInfo;->a:D
    iget-object v2, p0, Lcom/baidu/trace/api/analysis/SpeedingInfo;->b:Ljava/util/List;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "SpeedingInfo [distance="
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0, v1 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", points="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
