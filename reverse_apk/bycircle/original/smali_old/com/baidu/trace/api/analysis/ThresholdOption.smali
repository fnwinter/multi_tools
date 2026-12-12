.class public final Lcom/baidu/trace/api/analysis/ThresholdOption;
.super Ljava/lang/Object;

.field private a:D

.field private b:D

.field private c:D

.field private d:D

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(DDDD)V
  .registers 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->a:D
    iput-wide p3, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->b:D
    iput-wide p5, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->c:D
    iput-wide p7, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->d:D
    return-void
.end method

.method public final getHarshAccelerationThreshold()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->b:D
    return-wide v0
.end method

.method public final getHarshBreakingThreshold()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->c:D
    return-wide v0
.end method

.method public final getHarshSteeringThreshold()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->d:D
    return-wide v0
.end method

.method public final getSpeedingThreshold()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->a:D
    return-wide v0
.end method

.method public final setHarshAccelerationThreshold(D)Lcom/baidu/trace/api/analysis/ThresholdOption;
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->b:D
    return-object p0
.end method

.method public final setHarshBreakingThreshold(D)Lcom/baidu/trace/api/analysis/ThresholdOption;
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->c:D
    return-object p0
.end method

.method public final setHarshSteeringThreshold(D)Lcom/baidu/trace/api/analysis/ThresholdOption;
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->d:D
    return-object p0
.end method

.method public final setSpeedingThreshold(D)Lcom/baidu/trace/api/analysis/ThresholdOption;
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->a:D
    return-object p0
.end method

.method public final toString()Ljava/lang/String;
  .registers 5
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, "ThresholdOption{speedingThreshold="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    iget-wide v1, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->a:D
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    const-string v1, ", harshAccelerationThreshold="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-wide v2, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->b:D
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    const-string v1, ", harshBreakingThreshold="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-wide v2, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->c:D
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    const-string v1, ", harshSteeringThreshold="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-wide v2, p0, Lcom/baidu/trace/api/analysis/ThresholdOption;->d:D
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
