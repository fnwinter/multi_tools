.class public final Lcom/google/zxing/client/result/GeoParsedResult;
.super Lcom/google/zxing/client/result/ParsedResult;
.source "GeoParsedResult.java"

.field private final altitude:D

.field private final latitude:D

.field private final longitude:D

.field private final query:Ljava/lang/String;

.method constructor <init>(DDDLjava/lang/String;)V
  .registers 9
  .line 33
    sget-object v0, Lcom/google/zxing/client/result/ParsedResultType;->GEO:Lcom/google/zxing/client/result/ParsedResultType;
    invoke-direct { p0, v0 }, Lcom/google/zxing/client/result/ParsedResult;-><init>(Lcom/google/zxing/client/result/ParsedResultType;)V
  .line 34
    iput-wide p1, p0, Lcom/google/zxing/client/result/GeoParsedResult;->latitude:D
  .line 35
    iput-wide p3, p0, Lcom/google/zxing/client/result/GeoParsedResult;->longitude:D
  .line 36
    iput-wide p5, p0, Lcom/google/zxing/client/result/GeoParsedResult;->altitude:D
  .line 37
    iput-object p7, p0, Lcom/google/zxing/client/result/GeoParsedResult;->query:Ljava/lang/String;
    return-void
.end method

.method public getAltitude()D
  .registers 3
  .line 75
    iget-wide v0, p0, Lcom/google/zxing/client/result/GeoParsedResult;->altitude:D
    return-wide v0
.end method

.method public getDisplayResult()Ljava/lang/String;
  .registers 7
  .line 87
    new-instance v0, Ljava/lang/StringBuilder;
    const/16 v1, 20
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 88
    iget-wide v1, p0, Lcom/google/zxing/client/result/GeoParsedResult;->latitude:D
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
  .line 89
    const-string v1, ", "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 90
    iget-wide v2, p0, Lcom/google/zxing/client/result/GeoParsedResult;->longitude:D
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
  .line 91
    iget-wide v2, p0, Lcom/google/zxing/client/result/GeoParsedResult;->altitude:D
    const-wide/16 v4, 0
    cmpl-double v2, v2, v4
    if-lez v2, :L0
  .line 92
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 93
    iget-wide v1, p0, Lcom/google/zxing/client/result/GeoParsedResult;->altitude:D
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    const/16 v1, 109
  .line 94
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L0
  .line 96
    iget-object v1, p0, Lcom/google/zxing/client/result/GeoParsedResult;->query:Ljava/lang/String;
    if-eqz v1, :L1
  .line 97
    const-string v1, " ("
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 98
    iget-object v1, p0, Lcom/google/zxing/client/result/GeoParsedResult;->query:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/16 v1, 41
  .line 99
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L1
  .line 101
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getGeoURI()Ljava/lang/String;
  .registers 7
  .line 41
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "geo:"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 43
    iget-wide v1, p0, Lcom/google/zxing/client/result/GeoParsedResult;->latitude:D
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    const/16 v1, 44
  .line 44
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 45
    iget-wide v2, p0, Lcom/google/zxing/client/result/GeoParsedResult;->longitude:D
    invoke-virtual { v0, v2, v3 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
  .line 46
    iget-wide v2, p0, Lcom/google/zxing/client/result/GeoParsedResult;->altitude:D
    const-wide/16 v4, 0
    cmpl-double v2, v2, v4
    if-lez v2, :L0
  .line 47
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 48
    iget-wide v1, p0, Lcom/google/zxing/client/result/GeoParsedResult;->altitude:D
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
  :L0
  .line 50
    iget-object v1, p0, Lcom/google/zxing/client/result/GeoParsedResult;->query:Ljava/lang/String;
    if-eqz v1, :L1
    const/16 v1, 63
  .line 51
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 52
    iget-object v1, p0, Lcom/google/zxing/client/result/GeoParsedResult;->query:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
  .line 54
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getLatitude()D
  .registers 3
  .line 61
    iget-wide v0, p0, Lcom/google/zxing/client/result/GeoParsedResult;->latitude:D
    return-wide v0
.end method

.method public getLongitude()D
  .registers 3
  .line 68
    iget-wide v0, p0, Lcom/google/zxing/client/result/GeoParsedResult;->longitude:D
    return-wide v0
.end method

.method public getQuery()Ljava/lang/String;
  .registers 2
  .line 82
    iget-object v0, p0, Lcom/google/zxing/client/result/GeoParsedResult;->query:Ljava/lang/String;
    return-object v0
.end method
