.class public Lcom/baidu/trace/api/fence/AlarmPoint;
.super Ljava/lang/Object;

.field protected a:Lcom/baidu/trace/model/LatLng;

.field protected b:Lcom/baidu/trace/model/CoordType;

.field protected c:J

.field protected d:D

.field private e:J

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;JD)V
  .registers 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->a:Lcom/baidu/trace/model/LatLng;
    iput-object p2, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->b:Lcom/baidu/trace/model/CoordType;
    iput-wide p3, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->c:J
    iput-wide p5, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->d:D
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;JJD)V
  .registers 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->a:Lcom/baidu/trace/model/LatLng;
    iput-object p2, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->b:Lcom/baidu/trace/model/CoordType;
    iput-wide p3, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->c:J
    iput-wide p5, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->e:J
    iput-wide p7, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->d:D
    return-void
.end method

.method public getCoordType()Lcom/baidu/trace/model/CoordType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->b:Lcom/baidu/trace/model/CoordType;
    return-object v0
.end method

.method public getCreateTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->e:J
    return-wide v0
.end method

.method public getLocTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->c:J
    return-wide v0
.end method

.method public getLocation()Lcom/baidu/trace/model/LatLng;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->a:Lcom/baidu/trace/model/LatLng;
    return-object v0
.end method

.method public getRadius()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->d:D
    return-wide v0
.end method

.method public setCoordType(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->b:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public setCreateTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->e:J
    return-void
.end method

.method public setLocTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->c:J
    return-void
.end method

.method public setLocation(Lcom/baidu/trace/model/LatLng;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->a:Lcom/baidu/trace/model/LatLng;
    return-void
.end method

.method public setRadius(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->d:D
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 11
    iget-object v0, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->a:Lcom/baidu/trace/model/LatLng;
    iget-object v1, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->b:Lcom/baidu/trace/model/CoordType;
    iget-wide v2, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->c:J
    iget-wide v4, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->e:J
    iget-wide v6, p0, Lcom/baidu/trace/api/fence/AlarmPoint;->d:D
    new-instance v8, Ljava/lang/StringBuilder;
    const-string v9, "AlarmPoint [location="
    invoke-direct { v8, v9 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, ", coordType="
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", locTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", createTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4, v5 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", radius = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6, v7 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
