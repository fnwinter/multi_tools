.class public Lcom/liulishuo/okdownload/SpeedCalculator;
.super Ljava/lang/Object;
.source "SpeedCalculator.java"

.field allIncreaseBytes:J

.field beginTimestamp:J

.field bytesPerSecond:J

.field endTimestamp:J

.field increaseBytes:J

.field timestamp:J

.method public constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static humanReadableSpeed(JZ)Ljava/lang/String;
  .registers 4
  .line 161
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-static { p0, p1, p2 }, Lcom/liulishuo/okdownload/core/Util;->humanReadableBytes(JZ)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "/s"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public averageSpeed()Ljava/lang/String;
  .registers 2
  .line 153
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->speedFromBegin()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public declared-synchronized downloading(J)V
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 7
    monitor-enter p0
  :L0
  .line 50
    iget-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->timestamp:J
    const-wide/16 v2, 0
    cmp-long v0, v0, v2
    if-nez v0, :L1
  .line 51
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->nowMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->timestamp:J
  .line 52
    iput-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->beginTimestamp:J
  :L1
  .line 55
    iget-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->increaseBytes:J
    add-long/2addr v0, p1
    iput-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->increaseBytes:J
  .line 56
    iget-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->allIncreaseBytes:J
    add-long/2addr v0, p1
    iput-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->allIncreaseBytes:J
  :L2
  .line 57
    monitor-exit p0
    return-void
  :L3
    move-exception p1
  :L4
    monitor-exit p0
  :L5
    throw p1
.end method

.method public declared-synchronized endTask()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 103
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->nowMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->endTimestamp:J
  :L1
  .line 104
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized flush()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 9
    monitor-enter p0
  :L0
  .line 60
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->nowMillis()J
    move-result-wide v0
  .line 61
    iget-wide v2, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->increaseBytes:J
  .line 62
    iget-wide v4, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->timestamp:J
    sub-long v4, v0, v4
    const-wide/16 v6, 1
    invoke-static { v6, v7, v4, v5 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v4
    const-wide/16 v6, 0
  .line 64
    iput-wide v6, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->increaseBytes:J
  .line 65
    iput-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->timestamp:J
    long-to-float v0, v2
    long-to-float v1, v4
    div-float/2addr v0, v1
    const/high16 v1, 17530
    mul-float/2addr v0, v1
    float-to-long v0, v0
  .line 68
    iput-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->bytesPerSecond:J
  :L1
  .line 69
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public declared-synchronized getBytesPerSecondAndFlush()J
  .catchall { :L0 .. :L1 } :L6
  .catchall { :L2 .. :L3 } :L6
  .catchall { :L4 .. :L5 } :L6
  .catchall { :L7 .. :L8 } :L6
  .registers 8
    monitor-enter p0
  :L0
  .line 84
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->nowMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->timestamp:J
    sub-long/2addr v0, v2
    const-wide/16 v2, 1000
    cmp-long v2, v0, v2
    const-wide/16 v3, 0
    if-gez v2, :L2
  .line 85
    iget-wide v5, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->bytesPerSecond:J
  :L1
    cmp-long v2, v5, v3
    if-eqz v2, :L2
    monitor-exit p0
    return-wide v5
  :L2
  .line 88
    iget-wide v5, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->bytesPerSecond:J
  :L3
    cmp-long v2, v5, v3
    if-nez v2, :L4
    const-wide/16 v5, 500
    cmp-long v0, v0, v5
    if-gez v0, :L4
    monitor-exit p0
    return-wide v3
  :L4
  .line 90
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->getInstantBytesPerSecondAndFlush()J
    move-result-wide v0
  :L5
    monitor-exit p0
    return-wide v0
  :L6
    move-exception v0
  :L7
    monitor-exit p0
  :L8
    throw v0
.end method

.method public declared-synchronized getBytesPerSecondFromBegin()J
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 7
    monitor-enter p0
  :L0
  .line 94
    iget-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->endTimestamp:J
    const-wide/16 v2, 0
    cmp-long v2, v0, v2
    if-nez v2, :L1
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->nowMillis()J
    move-result-wide v0
  :L1
  .line 95
    iget-wide v2, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->allIncreaseBytes:J
  .line 96
    iget-wide v4, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->beginTimestamp:J
    sub-long/2addr v0, v4
    const-wide/16 v4, 1
    invoke-static { v4, v5, v0, v1 }, Ljava/lang/Math;->max(JJ)J
    move-result-wide v0
  :L2
    long-to-float v2, v2
    long-to-float v0, v0
    div-float/2addr v2, v0
    const/high16 v0, 17530
    mul-float/2addr v2, v0
    float-to-long v0, v2
  .line 99
    monitor-exit p0
    return-wide v0
  :L3
    move-exception v0
  :L4
    monitor-exit p0
  :L5
    throw v0
.end method

.method public getInstantBytesPerSecondAndFlush()J
  .registers 3
  .line 75
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->flush()V
  .line 76
    iget-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->bytesPerSecond:J
    return-wide v0
.end method

.method public declared-synchronized getInstantSpeedDurationMillis()J
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    monitor-enter p0
  :L0
  .line 128
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->nowMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->timestamp:J
  :L1
    sub-long/2addr v0, v2
    monitor-exit p0
    return-wide v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public getSpeedWithBinaryAndFlush()Ljava/lang/String;
  .registers 4
  .line 139
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->getInstantBytesPerSecondAndFlush()J
    move-result-wide v0
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Lcom/liulishuo/okdownload/SpeedCalculator;->humanReadableSpeed(JZ)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getSpeedWithSIAndFlush()Ljava/lang/String;
  .registers 4
  .line 149
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->getInstantBytesPerSecondAndFlush()J
    move-result-wide v0
    const/4 v2, 1
    invoke-static { v0, v1, v2 }, Lcom/liulishuo/okdownload/SpeedCalculator;->humanReadableSpeed(JZ)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public instantSpeed()Ljava/lang/String;
  .registers 2
  .line 110
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->getSpeedWithSIAndFlush()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public lastSpeed()Ljava/lang/String;
  .registers 4
  .line 124
    iget-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->bytesPerSecond:J
    const/4 v2, 1
    invoke-static { v0, v1, v2 }, Lcom/liulishuo/okdownload/SpeedCalculator;->humanReadableSpeed(JZ)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method nowMillis()J
  .registers 3
  .line 46
    invoke-static { }, Landroid/os/SystemClock;->uptimeMillis()J
    move-result-wide v0
    return-wide v0
.end method

.method public declared-synchronized reset()V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
    const-wide/16 v0, 0
  :L0
  .line 35
    iput-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->timestamp:J
  .line 36
    iput-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->increaseBytes:J
  .line 37
    iput-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->bytesPerSecond:J
  .line 39
    iput-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->beginTimestamp:J
  .line 40
    iput-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->endTimestamp:J
  .line 41
    iput-wide v0, p0, Lcom/liulishuo/okdownload/SpeedCalculator;->allIncreaseBytes:J
  :L1
  .line 42
    monitor-exit p0
    return-void
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method public speed()Ljava/lang/String;
  .registers 4
  .line 117
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->getBytesPerSecondAndFlush()J
    move-result-wide v0
    const/4 v2, 1
    invoke-static { v0, v1, v2 }, Lcom/liulishuo/okdownload/SpeedCalculator;->humanReadableSpeed(JZ)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public speedFromBegin()Ljava/lang/String;
  .registers 4
  .line 157
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/SpeedCalculator;->getBytesPerSecondFromBegin()J
    move-result-wide v0
    const/4 v2, 1
    invoke-static { v0, v1, v2 }, Lcom/liulishuo/okdownload/SpeedCalculator;->humanReadableSpeed(JZ)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
