.class public final Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;
.super Ljava/lang/Object;
.source "ReedSolomonDecoder.java"

.field private final field:Lcom/google/zxing/common/reedsolomon/GenericGF;

.method public constructor <init>(Lcom/google/zxing/common/reedsolomon/GenericGF;)V
  .registers 2
  .line 45
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 46
    iput-object p1, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    return-void
.end method

.method private findErrorLocations(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/common/reedsolomon/ReedSolomonException;
    }
  .end annotation
  .registers 7
  .line 161
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 163
    invoke-virtual { p1, v1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getCoefficient(I)I
    move-result p1
    filled-new-array { p1 }, [I
    move-result-object p1
    return-object p1
  :L0
  .line 165
    new-array v2, v0, [I
    const/4 v3, 0
  :L1
  .line 167
    iget-object v4, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v4 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->getSize()I
    move-result v4
    if-ge v1, v4, :L3
    if-ge v3, v0, :L3
  .line 168
    invoke-virtual { p1, v1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->evaluateAt(I)I
    move-result v4
    if-nez v4, :L2
  .line 169
    iget-object v4, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v4, v1 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->inverse(I)I
    move-result v4
    aput v4, v2, v3
    add-int/lit8 v3, v3, 1
  :L2
    add-int/lit8 v1, v1, 1
    goto :L1
  :L3
    if-ne v3, v0, :L4
    return-object v2
  :L4
  .line 174
    new-instance p1, Lcom/google/zxing/common/reedsolomon/ReedSolomonException;
    const-string v0, "Error locator degree does not match number of roots"
    invoke-direct { p1, v0 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private findErrorMagnitudes(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;[I)[I
  .registers 12
  .line 181
    array-length v0, p2
  .line 182
    new-array v1, v0, [I
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v0, :L7
  .line 184
    iget-object v4, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    aget v5, p2, v3
    invoke-virtual { v4, v5 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->inverse(I)I
    move-result v4
    const/4 v5, 1
    move v6, v2
  :L1
    if-ge v6, v0, :L5
    if-eq v3, v6, :L4
  .line 192
    iget-object v7, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    aget v8, p2, v6
    invoke-virtual { v7, v8, v4 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->multiply(II)I
    move-result v7
    and-int/lit8 v8, v7, 1
    if-nez v8, :L2
    or-int/lit8 v7, v7, 1
    goto :L3
  :L2
    and-int/lit8 v7, v7, -2
  :L3
  .line 194
    iget-object v8, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v8, v5, v7 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->multiply(II)I
    move-result v5
  :L4
    add-int/lit8 v6, v6, 1
    goto :L1
  :L5
  .line 197
    iget-object v6, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { p1, v4 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->evaluateAt(I)I
    move-result v7
    iget-object v8, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
  .line 198
    invoke-virtual { v8, v5 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->inverse(I)I
    move-result v5
  .line 197
    invoke-virtual { v6, v7, v5 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->multiply(II)I
    move-result v5
    aput v5, v1, v3
  .line 199
    iget-object v5, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v5 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->getGeneratorBase()I
    move-result v5
    if-eqz v5, :L6
  .line 200
    iget-object v5, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    aget v6, v1, v3
    invoke-virtual { v5, v6, v4 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->multiply(II)I
    move-result v4
    aput v4, v1, v3
  :L6
    add-int/lit8 v3, v3, 1
    goto :L0
  :L7
    return-object v1
.end method

.method private runEuclideanAlgorithm(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;Lcom/google/zxing/common/reedsolomon/GenericGFPoly;I)[Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/common/reedsolomon/ReedSolomonException;
    }
  .end annotation
  .registers 13
  .line 106
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v0
    invoke-virtual { p2 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v1
    if-ge v0, v1, :L0
    move-object v7, p2
    move-object p2, p1
    move-object p1, v7
  :L0
  .line 114
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v0 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->getZero()Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v0
  .line 115
    iget-object v1, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v1 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->getOne()Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v1
  :L1
    move-object v7, p2
    move-object p2, p1
    move-object p1, v7
    move-object v8, v1
    move-object v1, v0
    move-object v0, v8
  .line 118
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v2
    const/4 v3, 2
    mul-int/2addr v2, v3
    if-lt v2, p3, :L6
  .line 125
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->isZero()Z
    move-result v2
    if-nez v2, :L5
  .line 130
    iget-object v2, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v2 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->getZero()Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v2
  .line 131
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v3
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getCoefficient(I)I
    move-result v3
  .line 132
    iget-object v4, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v4, v3 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->inverse(I)I
    move-result v3
  :L2
  .line 133
    invoke-virtual { p2 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v4
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v5
    if-lt v4, v5, :L3
    invoke-virtual { p2 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->isZero()Z
    move-result v4
    if-nez v4, :L3
  .line 134
    invoke-virtual { p2 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v4
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v5
    sub-int/2addr v4, v5
  .line 135
    iget-object v5, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { p2 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v6
    invoke-virtual { p2, v6 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getCoefficient(I)I
    move-result v6
    invoke-virtual { v5, v6, v3 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->multiply(II)I
    move-result v5
  .line 136
    iget-object v6, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v6, v4, v5 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->buildMonomial(II)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v6
    invoke-virtual { v2, v6 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->addOrSubtract(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v2
  .line 137
    invoke-virtual { p1, v4, v5 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->multiplyByMonomial(II)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v4
    invoke-virtual { p2, v4 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->addOrSubtract(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object p2
    goto :L2
  :L3
  .line 140
    invoke-virtual { v2, v0 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->multiply(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v2
    invoke-virtual { v2, v1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->addOrSubtract(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v1
  .line 142
    invoke-virtual { p2 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v2
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v3
    if-ge v2, v3, :L4
    goto :L1
  :L4
  .line 143
    new-instance p3, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Division algorithm failed to reduce polynomial? r: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, ", rLast: "
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p3, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p3
  :L5
  .line 127
    new-instance p1, Lcom/google/zxing/common/reedsolomon/ReedSolomonException;
    const-string p2, "r_{i-1} was zero"
    invoke-direct { p1, p2 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonException;-><init>(Ljava/lang/String;)V
    throw p1
  :L6
    const/4 p2, 0
  .line 148
    invoke-virtual { v0, p2 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getCoefficient(I)I
    move-result p3
    if-eqz p3, :L7
  .line 153
    iget-object v1, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v1, p3 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->inverse(I)I
    move-result p3
  .line 154
    invoke-virtual { v0, p3 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->multiply(I)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v0
  .line 155
    invoke-virtual { p1, p3 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->multiply(I)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object p1
  .line 156
    new-array p3, v3, [Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    aput-object v0, p3, p2
    const/4 p2, 1
    aput-object p1, p3, p2
    return-object p3
  :L7
  .line 150
    new-instance p1, Lcom/google/zxing/common/reedsolomon/ReedSolomonException;
    const-string p2, "sigmaTilde(0) was zero"
    invoke-direct { p1, p2 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public decode([II)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/common/reedsolomon/ReedSolomonException;
    }
  .end annotation
  .registers 3
  .line 59
    invoke-virtual { p0, p1, p2 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->decodeWithECCount([II)I
    return-void
.end method

.method public decodeWithECCount([II)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/common/reedsolomon/ReedSolomonException;
    }
  .end annotation
  .registers 11
  .line 73
    new-instance v0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    iget-object v1, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-direct { v0, v1, p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;[I)V
  .line 74
    new-array v1, p2, [I
    const/4 v2, 1
    const/4 v3, 0
    move v5, v2
    move v4, v3
  :L0
    if-ge v4, p2, :L2
  .line 77
    iget-object v6, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v6 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->getGeneratorBase()I
    move-result v7
    add-int/2addr v7, v4
    invoke-virtual { v6, v7 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->exp(I)I
    move-result v6
    invoke-virtual { v0, v6 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->evaluateAt(I)I
    move-result v6
    add-int/lit8 v7, p2, -1
    sub-int/2addr v7, v4
  .line 78
    aput v6, v1, v7
    if-eqz v6, :L1
    move v5, v3
  :L1
    add-int/lit8 v4, v4, 1
    goto :L0
  :L2
    if-eqz v5, :L3
    return v3
  :L3
  .line 86
    new-instance v0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    iget-object v4, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-direct { v0, v4, v1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;[I)V
  .line 87
    iget-object v1, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
  .line 88
    invoke-virtual { v1, p2, v2 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->buildMonomial(II)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v1
    invoke-direct { p0, v1, v0, p2 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->runEuclideanAlgorithm(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;Lcom/google/zxing/common/reedsolomon/GenericGFPoly;I)[Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object p2
  .line 89
    aget-object v0, p2, v3
  .line 90
    aget-object p2, p2, v2
  .line 91
    invoke-direct { p0, v0 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->findErrorLocations(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;)[I
    move-result-object v0
  .line 92
    invoke-direct { p0, p2, v0 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->findErrorMagnitudes(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;[I)[I
    move-result-object p2
  :L4
  .line 93
    array-length v1, v0
    if-ge v3, v1, :L6
  .line 94
    array-length v1, p1
    sub-int/2addr v1, v2
    iget-object v4, p0, Lcom/google/zxing/common/reedsolomon/ReedSolomonDecoder;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    aget v5, v0, v3
    invoke-virtual { v4, v5 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->log(I)I
    move-result v4
    sub-int/2addr v1, v4
    if-ltz v1, :L5
  .line 98
    aget v4, p1, v1
    aget v5, p2, v3
    invoke-static { v4, v5 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->addOrSubtract(II)I
    move-result v4
    aput v4, p1, v1
    add-int/lit8 v3, v3, 1
    goto :L4
  :L5
  .line 96
    new-instance p1, Lcom/google/zxing/common/reedsolomon/ReedSolomonException;
    const-string p2, "Bad error location"
    invoke-direct { p1, p2 }, Lcom/google/zxing/common/reedsolomon/ReedSolomonException;-><init>(Ljava/lang/String;)V
    throw p1
  :L6
  .line 100
    array-length p1, v0
    return p1
.end method
