.class public Lcom/baidu/trace/model/ProcessOption;
.super Ljava/lang/Object;

.field private a:Z

.field private b:Z

.field private c:Z

.field private d:I

.field private e:Lcom/baidu/trace/model/TransportMode;

.field private f:I

.field private g:I

.method public constructor <init>()V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/baidu/trace/model/ProcessOption;->a:Z
    iput-boolean v0, p0, Lcom/baidu/trace/model/ProcessOption;->b:Z
    const/4 v1, 0
    iput-boolean v1, p0, Lcom/baidu/trace/model/ProcessOption;->c:Z
    iput v1, p0, Lcom/baidu/trace/model/ProcessOption;->d:I
    sget-object v1, Lcom/baidu/trace/model/TransportMode;->driving:Lcom/baidu/trace/model/TransportMode;
    iput-object v1, p0, Lcom/baidu/trace/model/ProcessOption;->e:Lcom/baidu/trace/model/TransportMode;
    iput v0, p0, Lcom/baidu/trace/model/ProcessOption;->f:I
    iput v0, p0, Lcom/baidu/trace/model/ProcessOption;->g:I
    return-void
.end method

.method public constructor <init>(ZZZILcom/baidu/trace/model/TransportMode;)V
  .registers 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/baidu/trace/model/ProcessOption;->a:Z
    iput-boolean v0, p0, Lcom/baidu/trace/model/ProcessOption;->b:Z
    const/4 v1, 0
    iput-boolean v1, p0, Lcom/baidu/trace/model/ProcessOption;->c:Z
    iput v1, p0, Lcom/baidu/trace/model/ProcessOption;->d:I
    sget-object v1, Lcom/baidu/trace/model/TransportMode;->driving:Lcom/baidu/trace/model/TransportMode;
    iput v0, p0, Lcom/baidu/trace/model/ProcessOption;->f:I
    iput v0, p0, Lcom/baidu/trace/model/ProcessOption;->g:I
    iput-boolean p1, p0, Lcom/baidu/trace/model/ProcessOption;->a:Z
    iput-boolean p2, p0, Lcom/baidu/trace/model/ProcessOption;->b:Z
    iput-boolean p3, p0, Lcom/baidu/trace/model/ProcessOption;->c:Z
    iput p4, p0, Lcom/baidu/trace/model/ProcessOption;->d:I
    iput-object p5, p0, Lcom/baidu/trace/model/ProcessOption;->e:Lcom/baidu/trace/model/TransportMode;
    return-void
.end method

.method public constructor <init>(ZZZILcom/baidu/trace/model/TransportMode;II)V
  .registers 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
    iput-boolean v0, p0, Lcom/baidu/trace/model/ProcessOption;->a:Z
    iput-boolean v0, p0, Lcom/baidu/trace/model/ProcessOption;->b:Z
    const/4 v0, 0
    iput-boolean v0, p0, Lcom/baidu/trace/model/ProcessOption;->c:Z
    iput v0, p0, Lcom/baidu/trace/model/ProcessOption;->d:I
    sget-object v0, Lcom/baidu/trace/model/TransportMode;->driving:Lcom/baidu/trace/model/TransportMode;
    iput-boolean p1, p0, Lcom/baidu/trace/model/ProcessOption;->a:Z
    iput-boolean p2, p0, Lcom/baidu/trace/model/ProcessOption;->b:Z
    iput-boolean p3, p0, Lcom/baidu/trace/model/ProcessOption;->c:Z
    iput p4, p0, Lcom/baidu/trace/model/ProcessOption;->d:I
    iput-object p5, p0, Lcom/baidu/trace/model/ProcessOption;->e:Lcom/baidu/trace/model/TransportMode;
    iput p6, p0, Lcom/baidu/trace/model/ProcessOption;->f:I
    iput p7, p0, Lcom/baidu/trace/model/ProcessOption;->g:I
    return-void
.end method

.method public getDenoiseStrength()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/model/ProcessOption;->f:I
    return v0
.end method

.method public getRadiusThreshold()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/model/ProcessOption;->d:I
    return v0
.end method

.method public getTransportMode()Lcom/baidu/trace/model/TransportMode;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/model/ProcessOption;->e:Lcom/baidu/trace/model/TransportMode;
    return-object v0
.end method

.method public getVacuateStrength()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/model/ProcessOption;->g:I
    return v0
.end method

.method public isNeedDenoise()Z
  .registers 2
    iget-boolean v0, p0, Lcom/baidu/trace/model/ProcessOption;->a:Z
    return v0
.end method

.method public isNeedMapMatch()Z
  .registers 2
    iget-boolean v0, p0, Lcom/baidu/trace/model/ProcessOption;->c:Z
    return v0
.end method

.method public isNeedVacuate()Z
  .registers 2
    iget-boolean v0, p0, Lcom/baidu/trace/model/ProcessOption;->b:Z
    return v0
.end method

.method public setDenoiseStrength(I)Lcom/baidu/trace/model/ProcessOption;
  .registers 2
    iput p1, p0, Lcom/baidu/trace/model/ProcessOption;->f:I
    return-object p0
.end method

.method public setNeedDenoise(Z)Lcom/baidu/trace/model/ProcessOption;
  .registers 2
    iput-boolean p1, p0, Lcom/baidu/trace/model/ProcessOption;->a:Z
    return-object p0
.end method

.method public setNeedMapMatch(Z)Lcom/baidu/trace/model/ProcessOption;
  .registers 2
    iput-boolean p1, p0, Lcom/baidu/trace/model/ProcessOption;->c:Z
    return-object p0
.end method

.method public setNeedVacuate(Z)Lcom/baidu/trace/model/ProcessOption;
  .registers 2
    iput-boolean p1, p0, Lcom/baidu/trace/model/ProcessOption;->b:Z
    return-object p0
.end method

.method public setRadiusThreshold(I)Lcom/baidu/trace/model/ProcessOption;
  .registers 2
    iput p1, p0, Lcom/baidu/trace/model/ProcessOption;->d:I
    return-object p0
.end method

.method public setTransportMode(Lcom/baidu/trace/model/TransportMode;)Lcom/baidu/trace/model/ProcessOption;
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/model/ProcessOption;->e:Lcom/baidu/trace/model/TransportMode;
    return-object p0
.end method

.method public setVacuateStrength(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/model/ProcessOption;->g:I
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 10
    iget-boolean v0, p0, Lcom/baidu/trace/model/ProcessOption;->a:Z
    iget-boolean v1, p0, Lcom/baidu/trace/model/ProcessOption;->b:Z
    iget-boolean v2, p0, Lcom/baidu/trace/model/ProcessOption;->c:Z
    iget v3, p0, Lcom/baidu/trace/model/ProcessOption;->d:I
    iget-object v4, p0, Lcom/baidu/trace/model/ProcessOption;->e:Lcom/baidu/trace/model/TransportMode;
    iget v5, p0, Lcom/baidu/trace/model/ProcessOption;->f:I
    iget v6, p0, Lcom/baidu/trace/model/ProcessOption;->g:I
    new-instance v7, Ljava/lang/StringBuilder;
    const-string v8, "ProcessOption [needDenoise="
    invoke-direct { v7, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, ", needVacuate="
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", needMapMatch="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", radiusThreshold="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", transportMode="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", denoiseStrength="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", vacuateStrength="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
