.class final Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
.super Ljava/lang/Object;
.source "GenericGFPoly.java"

.field private final coefficients:[I

.field private final field:Lcom/google/zxing/common/reedsolomon/GenericGF;

.method constructor <init>(Lcom/google/zxing/common/reedsolomon/GenericGF;[I)V
  .registers 6
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 43
    array-length v0, p2
    if-eqz v0, :L4
  .line 46
    iput-object p1, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
  .line 47
    array-length p1, p2
    const/4 v0, 1
    if-le p1, v0, :L3
    const/4 v1, 0
  .line 48
    aget v2, p2, v1
    if-nez v2, :L3
  :L0
    if-ge v0, p1, :L1
  .line 51
    aget v2, p2, v0
    if-nez v2, :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    if-ne v0, p1, :L2
  .line 55
    filled-new-array { v1 }, [I
    move-result-object p1
    iput-object p1, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
    return-void
  :L2
    sub-int/2addr p1, v0
  .line 57
    new-array p1, p1, [I
    iput-object p1, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
  .line 58
    array-length v2, p1
    invoke-static { p2, v0, p1, v1, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-void
  :L3
  .line 65
    iput-object p2, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
    return-void
  :L4
  .line 44
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p1
.end method

.method addOrSubtract(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
  .registers 9
  .line 119
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    iget-object v1, p1, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v0, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 122
    invoke-virtual { p0 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->isZero()Z
    move-result v0
    if-eqz v0, :L0
    return-object p1
  :L0
  .line 125
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->isZero()Z
    move-result v0
    if-eqz v0, :L1
    return-object p0
  :L1
  .line 129
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
  .line 130
    iget-object p1, p1, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
  .line 131
    array-length v1, v0
    array-length v2, p1
    if-le v1, v2, :L2
    goto :L3
  :L2
    move-object v6, v0
    move-object v0, p1
    move-object p1, v6
  :L3
  .line 136
    array-length v1, v0
    new-array v1, v1, [I
  .line 137
    array-length v2, v0
    array-length v3, p1
    sub-int/2addr v2, v3
    const/4 v3, 0
  .line 139
    invoke-static { v0, v3, v1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    move v3, v2
  :L4
  .line 141
    array-length v4, v0
    if-ge v3, v4, :L5
    sub-int v4, v3, v2
  .line 142
    aget v4, p1, v4
    aget v5, v0, v3
    invoke-static { v4, v5 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->addOrSubtract(II)I
    move-result v4
    aput v4, v1, v3
    add-int/lit8 v3, v3, 1
    goto :L4
  :L5
  .line 145
    new-instance p1, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-direct { p1, v0, v1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;[I)V
    return-object p1
  :L6
  .line 120
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "GenericGFPolys do not have same GenericGF field"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method divide(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;)[Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
  .registers 9
  .line 201
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    iget-object v1, p1, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v0, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
  .line 204
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->isZero()Z
    move-result v0
    if-nez v0, :L2
  .line 208
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v0 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->getZero()Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v0
  .line 211
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v1
    invoke-virtual { p1, v1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getCoefficient(I)I
    move-result v1
  .line 212
    iget-object v2, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v2, v1 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->inverse(I)I
    move-result v1
    move-object v2, p0
  :L0
  .line 214
    invoke-virtual { v2 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v3
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v4
    if-lt v3, v4, :L1
    invoke-virtual { v2 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->isZero()Z
    move-result v3
    if-nez v3, :L1
  .line 215
    invoke-virtual { v2 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v3
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v4
    sub-int/2addr v3, v4
  .line 216
    iget-object v4, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v2 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v5
    invoke-virtual { v2, v5 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getCoefficient(I)I
    move-result v5
    invoke-virtual { v4, v5, v1 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->multiply(II)I
    move-result v4
  .line 217
    invoke-virtual { p1, v3, v4 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->multiplyByMonomial(II)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v5
  .line 218
    iget-object v6, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v6, v3, v4 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->buildMonomial(II)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v3
  .line 219
    invoke-virtual { v0, v3 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->addOrSubtract(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v0
  .line 220
    invoke-virtual { v2, v5 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->addOrSubtract(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object v2
    goto :L0
  :L1
  .line 223
    filled-new-array { v0, v2 }, [Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object p1
    return-object p1
  :L2
  .line 205
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Divide by 0"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
  .line 202
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "GenericGFPolys do not have same GenericGF field"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method evaluateAt(I)I
  .registers 6
    const/4 v0, 0
    if-nez p1, :L0
  .line 100
    invoke-virtual { p0, v0 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getCoefficient(I)I
    move-result p1
    return p1
  :L0
    const/4 v1, 1
    if-ne p1, v1, :L3
  .line 105
    iget-object p1, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
    array-length v1, p1
    move v2, v0
  :L1
    if-ge v0, v1, :L2
    aget v3, p1, v0
  .line 106
    invoke-static { v2, v3 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->addOrSubtract(II)I
    move-result v2
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
    return v2
  :L3
  .line 110
    iget-object v2, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
    aget v0, v2, v0
  .line 111
    array-length v2, v2
  :L4
    if-ge v1, v2, :L5
  .line 113
    iget-object v3, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v3, p1, v0 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->multiply(II)I
    move-result v0
    iget-object v3, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
    aget v3, v3, v1
    invoke-static { v0, v3 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->addOrSubtract(II)I
    move-result v0
    add-int/lit8 v1, v1, 1
    goto :L4
  :L5
    return v0
.end method

.method getCoefficient(I)I
  .registers 4
  .line 91
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
    array-length v1, v0
    add-int/lit8 v1, v1, -1
    sub-int/2addr v1, p1
    aget p1, v0, v1
    return p1
.end method

.method getCoefficients()[I
  .registers 2
  .line 70
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
    return-object v0
.end method

.method getDegree()I
  .registers 2
  .line 77
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
    array-length v0, v0
    add-int/lit8 v0, v0, -1
    return v0
.end method

.method isZero()Z
  .registers 3
  .line 84
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
    const/4 v1, 0
    aget v0, v0, v1
    if-nez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    return v1
.end method

.method multiply(I)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
  .registers 7
    if-nez p1, :L0
  .line 172
    iget-object p1, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->getZero()Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object p1
    return-object p1
  :L0
    const/4 v0, 1
    if-ne p1, v0, :L1
    return-object p0
  :L1
  .line 177
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
    array-length v0, v0
  .line 178
    new-array v1, v0, [I
    const/4 v2, 0
  :L2
    if-ge v2, v0, :L3
  .line 180
    iget-object v3, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    iget-object v4, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
    aget v4, v4, v2
    invoke-virtual { v3, v4, p1 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->multiply(II)I
    move-result v3
    aput v3, v1, v2
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
  .line 182
    new-instance p1, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-direct { p1, v0, v1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;[I)V
    return-object p1
.end method

.method multiply(Lcom/google/zxing/common/reedsolomon/GenericGFPoly;)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
  .registers 14
  .line 149
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    iget-object v1, p1, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v0, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 152
    invoke-virtual { p0 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->isZero()Z
    move-result v0
    if-nez v0, :L5
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->isZero()Z
    move-result v0
    if-eqz v0, :L0
    goto :L5
  :L0
  .line 155
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
  .line 156
    array-length v1, v0
  .line 157
    iget-object p1, p1, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
  .line 158
    array-length v2, p1
    add-int v3, v1, v2
    add-int/lit8 v3, v3, -1
  .line 159
    new-array v3, v3, [I
    const/4 v4, 0
    move v5, v4
  :L1
    if-ge v5, v1, :L4
  .line 161
    aget v6, v0, v5
    move v7, v4
  :L2
    if-ge v7, v2, :L3
    add-int v8, v5, v7
  .line 163
    aget v9, v3, v8
    iget-object v10, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    aget v11, p1, v7
  .line 164
    invoke-virtual { v10, v6, v11 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->multiply(II)I
    move-result v10
  .line 163
    invoke-static { v9, v10 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->addOrSubtract(II)I
    move-result v9
    aput v9, v3, v8
    add-int/lit8 v7, v7, 1
    goto :L2
  :L3
    add-int/lit8 v5, v5, 1
    goto :L1
  :L4
  .line 167
    new-instance p1, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-direct { p1, v0, v3 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;[I)V
    return-object p1
  :L5
  .line 153
    iget-object p1, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->getZero()Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object p1
    return-object p1
  :L6
  .line 150
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "GenericGFPolys do not have same GenericGF field"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method multiplyByMonomial(II)Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
  .registers 7
    if-ltz p1, :L3
    if-nez p2, :L0
  .line 190
    iget-object p1, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { p1 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->getZero()Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    move-result-object p1
    return-object p1
  :L0
  .line 192
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
    array-length v0, v0
    add-int/2addr p1, v0
  .line 193
    new-array p1, p1, [I
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L2
  .line 195
    iget-object v2, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    iget-object v3, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->coefficients:[I
    aget v3, v3, v1
    invoke-virtual { v2, v3, p2 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->multiply(II)I
    move-result v2
    aput v2, p1, v1
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
  .line 197
    new-instance p2, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;
    iget-object v0, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-direct { p2, v0, p1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;-><init>(Lcom/google/zxing/common/reedsolomon/GenericGF;[I)V
    return-object p2
  :L3
  .line 187
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p1
.end method

.method public toString()Ljava/lang/String;
  .registers 6
  .line 228
    invoke-virtual { p0 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->isZero()Z
    move-result v0
    if-eqz v0, :L0
  .line 229
    const-string v0, "0"
    return-object v0
  :L0
  .line 231
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-virtual { p0 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v1
    mul-int/lit8 v1, v1, 8
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 232
    invoke-virtual { p0 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v1
  :L1
    if-ltz v1, :L12
  .line 233
    invoke-virtual { p0, v1 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getCoefficient(I)I
    move-result v2
    if-eqz v2, :L11
    if-gez v2, :L4
  .line 236
    invoke-virtual { p0 }, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->getDegree()I
    move-result v3
    if-ne v1, v3, :L2
  .line 237
    const-string v3, "-"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L3
  :L2
  .line 239
    const-string v3, " - "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L3
    neg-int v2, v2
    goto :L5
  :L4
  .line 243
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v3
    if-lez v3, :L5
  .line 244
    const-string v3, " + "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L5
    const/4 v3, 1
    if-eqz v1, :L6
    if-eq v2, v3, :L9
  :L6
  .line 248
    iget-object v4, p0, Lcom/google/zxing/common/reedsolomon/GenericGFPoly;->field:Lcom/google/zxing/common/reedsolomon/GenericGF;
    invoke-virtual { v4, v2 }, Lcom/google/zxing/common/reedsolomon/GenericGF;->log(I)I
    move-result v2
    if-nez v2, :L7
    const/16 v2, 49
  .line 250
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L9
  :L7
    if-ne v2, v3, :L8
    const/16 v2, 97
  .line 252
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L9
  :L8
  .line 254
    const-string v4, "a^"
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 255
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  :L9
    if-eqz v1, :L11
    if-ne v1, v3, :L10
    const/16 v2, 120
  .line 260
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L11
  :L10
  .line 262
    const-string/jumbo v2, "x^"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 263
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  :L11
    add-int/lit8 v1, v1, -1
    goto :L1
  :L12
  .line 268
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
