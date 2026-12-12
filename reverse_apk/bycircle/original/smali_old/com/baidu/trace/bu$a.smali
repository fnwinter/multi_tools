.class final Lcom/baidu/trace/bu$a;
.super Lcom/baidu/trace/api/fence/AlarmPoint;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/bu;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "a"
.end annotation

.method public constructor <init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;JD)V
  .registers 7
    invoke-direct/range { p0 .. p6 }, Lcom/baidu/trace/api/fence/AlarmPoint;-><init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;JD)V
    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
  .registers 12
    const/4 v0, 0
    if-nez p1, :L0
    return v0
  :L0
    const/4 v1, 1
    if-ne p0, p1, :L1
    return v1
  :L1
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    if-eq v2, v3, :L2
    return v0
  :L2
    check-cast p1, Lcom/baidu/trace/bu$a;
    iget-wide v2, p0, Lcom/baidu/trace/bu$a;->c:J
    iget-wide v4, p1, Lcom/baidu/trace/bu$a;->c:J
    cmp-long v2, v2, v4
    if-eqz v2, :L3
    move v1, v0
  :L3
    iget-object v2, p0, Lcom/baidu/trace/bu$a;->a:Lcom/baidu/trace/model/LatLng;
    iget-wide v2, v2, Lcom/baidu/trace/model/LatLng;->latitude:D
    iget-object v4, p0, Lcom/baidu/trace/bu$a;->a:Lcom/baidu/trace/model/LatLng;
    iget-wide v4, v4, Lcom/baidu/trace/model/LatLng;->longitude:D
    iget-object v6, p1, Lcom/baidu/trace/bu$a;->a:Lcom/baidu/trace/model/LatLng;
    iget-wide v6, v6, Lcom/baidu/trace/model/LatLng;->latitude:D
    iget-object p1, p1, Lcom/baidu/trace/bu$a;->a:Lcom/baidu/trace/model/LatLng;
    iget-wide v8, p1, Lcom/baidu/trace/model/LatLng;->longitude:D
    invoke-static { v2, v3 }, Ljava/lang/Double;->doubleToLongBits(D)J
    move-result-wide v2
    invoke-static { v6, v7 }, Ljava/lang/Double;->doubleToLongBits(D)J
    move-result-wide v6
    cmp-long p1, v2, v6
    if-eqz p1, :L4
    move v1, v0
  :L4
    invoke-static { v4, v5 }, Ljava/lang/Double;->doubleToLongBits(D)J
    move-result-wide v2
    invoke-static { v8, v9 }, Ljava/lang/Double;->doubleToLongBits(D)J
    move-result-wide v4
    cmp-long p1, v2, v4
    if-eqz p1, :L5
    goto :L6
  :L5
    move v0, v1
  :L6
    return v0
.end method

.method public final hashCode()I
  .registers 2
    invoke-super { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    return v0
.end method

.method public final toString()Ljava/lang/String;
  .registers 9
    iget-object v0, p0, Lcom/baidu/trace/bu$a;->a:Lcom/baidu/trace/model/LatLng;
    iget-object v1, p0, Lcom/baidu/trace/bu$a;->b:Lcom/baidu/trace/model/CoordType;
    iget-wide v2, p0, Lcom/baidu/trace/bu$a;->c:J
    iget-wide v4, p0, Lcom/baidu/trace/bu$a;->d:D
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "TrackPoint [location="
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, ", coordType="
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", locTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", radius="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4, v5 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
