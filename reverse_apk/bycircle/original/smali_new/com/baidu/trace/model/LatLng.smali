.class public final Lcom/baidu/trace/model/LatLng;
.super Ljava/lang/Object;

.field public latitude:D

.field public longitude:D

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(DD)V
  .registers 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-wide p1, p0, Lcom/baidu/trace/model/LatLng;->latitude:D
    iput-wide p3, p0, Lcom/baidu/trace/model/LatLng;->longitude:D
    return-void
.end method

.method public final getLatitude()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/model/LatLng;->latitude:D
    return-wide v0
.end method

.method public final getLongitude()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/model/LatLng;->longitude:D
    return-wide v0
.end method

.method public final setLatitude(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/model/LatLng;->latitude:D
    return-void
.end method

.method public final setLongitude(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/model/LatLng;->longitude:D
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 7
    iget-wide v0, p0, Lcom/baidu/trace/model/LatLng;->latitude:D
    iget-wide v2, p0, Lcom/baidu/trace/model/LatLng;->longitude:D
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "LatLng [latitude="
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v0, v1 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", longitude="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
