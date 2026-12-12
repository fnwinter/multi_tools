.class public Lcom/baidu/trace/model/Point;
.super Ljava/lang/Object;

.field protected a:Lcom/baidu/trace/model/LatLng;

.field protected b:Lcom/baidu/trace/model/CoordType;

.field protected c:D

.field protected d:J

.field protected e:I

.field protected f:D

.field protected g:D

.method public constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    sget-object v0, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object v0, p0, Lcom/baidu/trace/model/Point;->b:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;)V
  .registers 4
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    sget-object v0, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object p1, p0, Lcom/baidu/trace/model/Point;->a:Lcom/baidu/trace/model/LatLng;
    iput-object p2, p0, Lcom/baidu/trace/model/Point;->b:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public getCoordType()Lcom/baidu/trace/model/CoordType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/model/Point;->b:Lcom/baidu/trace/model/CoordType;
    return-object v0
.end method

.method public getDirection()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/model/Point;->e:I
    return v0
.end method

.method public getHeight()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/model/Point;->g:D
    return-wide v0
.end method

.method public getLocTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/model/Point;->d:J
    return-wide v0
.end method

.method public getLocation()Lcom/baidu/trace/model/LatLng;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/model/Point;->a:Lcom/baidu/trace/model/LatLng;
    return-object v0
.end method

.method public getRadius()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/model/Point;->c:D
    return-wide v0
.end method

.method public getSpeed()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/model/Point;->f:D
    return-wide v0
.end method

.method public setCoordType(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/model/Point;->b:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public setDirection(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/model/Point;->e:I
    return-void
.end method

.method public setHeight(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/model/Point;->g:D
    return-void
.end method

.method public setLocTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/model/Point;->d:J
    return-void
.end method

.method public setLocation(Lcom/baidu/trace/model/LatLng;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/model/Point;->a:Lcom/baidu/trace/model/LatLng;
    return-void
.end method

.method public setRadius(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/model/Point;->c:D
    return-void
.end method

.method public setSpeed(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/model/Point;->f:D
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 14
    iget-object v0, p0, Lcom/baidu/trace/model/Point;->a:Lcom/baidu/trace/model/LatLng;
    iget-object v1, p0, Lcom/baidu/trace/model/Point;->b:Lcom/baidu/trace/model/CoordType;
    iget-wide v2, p0, Lcom/baidu/trace/model/Point;->c:D
    iget-wide v4, p0, Lcom/baidu/trace/model/Point;->d:J
    iget v6, p0, Lcom/baidu/trace/model/Point;->e:I
    iget-wide v7, p0, Lcom/baidu/trace/model/Point;->f:D
    iget-wide v9, p0, Lcom/baidu/trace/model/Point;->g:D
    new-instance v11, Ljava/lang/StringBuilder;
    const-string v12, "Point [location="
    invoke-direct { v11, v12 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v11, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v11, ", coordType="
    invoke-virtual { v0, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", radius="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", locTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4, v5 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", direction="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", speed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v7, v8 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", height="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v9, v10 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
