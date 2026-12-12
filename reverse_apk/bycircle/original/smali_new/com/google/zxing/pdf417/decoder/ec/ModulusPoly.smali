.class final Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
.super Ljava/lang/Object;
.source "ModulusPoly.java"

.field private final coefficients:[I

.field private final field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;

.method constructor <init>(Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;[I)V
  .registers 6
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    array-length v0, p2
    if-eqz v0, :L4
  .line 31
    iput-object p1, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
  .line 32
    array-length p1, p2
    const/4 v0, 1
    if-le p1, v0, :L3
    const/4 v1, 0
  .line 33
    aget v2, p2, v1
    if-nez v2, :L3
  :L0
    if-ge v0, p1, :L1
  .line 36
    aget v2, p2, v0
    if-nez v2, :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    if-ne v0, p1, :L2
  .line 40
    filled-new-array { v1 }, [I
    move-result-object p1
    iput-object p1, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    return-void
  :L2
    sub-int/2addr p1, v0
  .line 42
    new-array p1, p1, [I
    iput-object p1, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
  .line 43
    array-length v2, p1
    invoke-static { p2, v0, p1, v1, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-void
  :L3
  .line 50
    iput-object p2, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    return-void
  :L4
  .line 29
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p1
.end method

.method add(Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;)Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
  .registers 10
  .line 104
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    iget-object v1, p1, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    invoke-virtual { v0, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 107
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->isZero()Z
    move-result v0
    if-eqz v0, :L0
    return-object p1
  :L0
  .line 110
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->isZero()Z
    move-result v0
    if-eqz v0, :L1
    return-object p0
  :L1
  .line 114
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
  .line 115
    iget-object p1, p1, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
  .line 116
    array-length v1, v0
    array-length v2, p1
    if-le v1, v2, :L2
    goto :L3
  :L2
    move-object v7, v0
    move-object v0, p1
    move-object p1, v7
  :L3
  .line 121
    array-length v1, v0
    new-array v1, v1, [I
  .line 122
    array-length v2, v0
    array-length v3, p1
    sub-int/2addr v2, v3
    const/4 v3, 0
  .line 124
    invoke-static { v0, v3, v1, v3, v2 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    move v3, v2
  :L4
  .line 126
    array-length v4, v0
    if-ge v3, v4, :L5
  .line 127
    iget-object v4, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    sub-int v5, v3, v2
    aget v5, p1, v5
    aget v6, v0, v3
    invoke-virtual { v4, v5, v6 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->add(II)I
    move-result v4
    aput v4, v1, v3
    add-int/lit8 v3, v3, 1
    goto :L4
  :L5
  .line 130
    new-instance p1, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    invoke-direct { p1, v0, v1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;-><init>(Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;[I)V
    return-object p1
  :L6
  .line 105
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "ModulusPolys do not have same ModulusGF field"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method evaluateAt(I)I
  .registers 7
    const/4 v0, 0
    if-nez p1, :L0
  .line 85
    invoke-virtual { p0, v0 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->getCoefficient(I)I
    move-result p1
    return p1
  :L0
    const/4 v1, 1
    if-ne p1, v1, :L3
  .line 90
    iget-object p1, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    array-length v1, p1
    move v2, v0
  :L1
    if-ge v0, v1, :L2
    aget v3, p1, v0
  .line 91
    iget-object v4, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    invoke-virtual { v4, v2, v3 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->add(II)I
    move-result v2
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
    return v2
  :L3
  .line 95
    iget-object v2, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    aget v0, v2, v0
  .line 96
    array-length v2, v2
  :L4
    if-ge v1, v2, :L5
  .line 98
    iget-object v3, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    invoke-virtual { v3, p1, v0 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->multiply(II)I
    move-result v0
    iget-object v4, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    aget v4, v4, v1
    invoke-virtual { v3, v0, v4 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->add(II)I
    move-result v0
    add-int/lit8 v1, v1, 1
    goto :L4
  :L5
    return v0
.end method

.method getCoefficient(I)I
  .registers 4
  .line 76
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    array-length v1, v0
    add-int/lit8 v1, v1, -1
    sub-int/2addr v1, p1
    aget p1, v0, v1
    return p1
.end method

.method getCoefficients()[I
  .registers 2
  .line 55
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    return-object v0
.end method

.method getDegree()I
  .registers 2
  .line 62
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    array-length v0, v0
    add-int/lit8 v0, v0, -1
    return v0
.end method

.method isZero()Z
  .registers 3
  .line 69
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    const/4 v1, 0
    aget v0, v0, v1
    if-nez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    return v1
.end method

.method multiply(I)Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
  .registers 7
    if-nez p1, :L0
  .line 175
    iget-object p1, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->getZero()Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    move-result-object p1
    return-object p1
  :L0
    const/4 v0, 1
    if-ne p1, v0, :L1
    return-object p0
  :L1
  .line 180
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    array-length v0, v0
  .line 181
    new-array v1, v0, [I
    const/4 v2, 0
  :L2
    if-ge v2, v0, :L3
  .line 183
    iget-object v3, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    iget-object v4, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    aget v4, v4, v2
    invoke-virtual { v3, v4, p1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->multiply(II)I
    move-result v3
    aput v3, v1, v2
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
  .line 185
    new-instance p1, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    invoke-direct { p1, v0, v1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;-><init>(Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;[I)V
    return-object p1
.end method

.method multiply(Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;)Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
  .registers 14
  .line 144
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    iget-object v1, p1, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    invoke-virtual { v0, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 147
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->isZero()Z
    move-result v0
    if-nez v0, :L5
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->isZero()Z
    move-result v0
    if-eqz v0, :L0
    goto :L5
  :L0
  .line 150
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
  .line 151
    array-length v1, v0
  .line 152
    iget-object p1, p1, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
  .line 153
    array-length v2, p1
    add-int v3, v1, v2
    add-int/lit8 v3, v3, -1
  .line 154
    new-array v3, v3, [I
    const/4 v4, 0
    move v5, v4
  :L1
    if-ge v5, v1, :L4
  .line 156
    aget v6, v0, v5
    move v7, v4
  :L2
    if-ge v7, v2, :L3
    add-int v8, v5, v7
  .line 158
    iget-object v9, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    aget v10, v3, v8
    aget v11, p1, v7
    invoke-virtual { v9, v6, v11 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->multiply(II)I
    move-result v11
    invoke-virtual { v9, v10, v11 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->add(II)I
    move-result v9
    aput v9, v3, v8
    add-int/lit8 v7, v7, 1
    goto :L2
  :L3
    add-int/lit8 v5, v5, 1
    goto :L1
  :L4
  .line 161
    new-instance p1, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    invoke-direct { p1, v0, v3 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;-><init>(Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;[I)V
    return-object p1
  :L5
  .line 148
    iget-object p1, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->getZero()Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    move-result-object p1
    return-object p1
  :L6
  .line 145
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "ModulusPolys do not have same ModulusGF field"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method multiplyByMonomial(II)Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
  .registers 7
    if-ltz p1, :L3
    if-nez p2, :L0
  .line 193
    iget-object p1, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->getZero()Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    move-result-object p1
    return-object p1
  :L0
  .line 195
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    array-length v0, v0
    add-int/2addr p1, v0
  .line 196
    new-array p1, p1, [I
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L2
  .line 198
    iget-object v2, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    iget-object v3, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    aget v3, v3, v1
    invoke-virtual { v2, v3, p2 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->multiply(II)I
    move-result v2
    aput v2, p1, v1
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
  .line 200
    new-instance p2, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    invoke-direct { p2, v0, p1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;-><init>(Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;[I)V
    return-object p2
  :L3
  .line 190
    new-instance p1, Ljava/lang/IllegalArgumentException;
    invoke-direct { p1 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p1
.end method

.method negative()Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
  .registers 7
  .line 165
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    array-length v0, v0
  .line 166
    new-array v1, v0, [I
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v0, :L1
  .line 168
    iget-object v4, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    iget-object v5, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->coefficients:[I
    aget v5, v5, v3
    invoke-virtual { v4, v2, v5 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;->subtract(II)I
    move-result v4
    aput v4, v1, v3
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
  .line 170
    new-instance v0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    iget-object v2, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    invoke-direct { v0, v2, v1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;-><init>(Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;[I)V
    return-object v0
.end method

.method subtract(Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;)Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
  .registers 4
  .line 134
    iget-object v0, p0, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    iget-object v1, p1, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->field:Lcom/google/zxing/pdf417/decoder/ec/ModulusGF;
    invoke-virtual { v0, v1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 137
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->isZero()Z
    move-result v0
    if-eqz v0, :L0
    return-object p0
  :L0
  .line 140
    invoke-virtual { p1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->negative()Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->add(Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;)Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;
    move-result-object p1
    return-object p1
  :L1
  .line 135
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "ModulusPolys do not have same ModulusGF field"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public toString()Ljava/lang/String;
  .registers 5
  .line 205
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->getDegree()I
    move-result v1
    mul-int/lit8 v1, v1, 8
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 206
    invoke-virtual { p0 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->getDegree()I
    move-result v1
  :L0
    if-ltz v1, :L7
  .line 207
    invoke-virtual { p0, v1 }, Lcom/google/zxing/pdf417/decoder/ec/ModulusPoly;->getCoefficient(I)I
    move-result v2
    if-eqz v2, :L6
    if-gez v2, :L1
  .line 210
    const-string v3, " - "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    neg-int v2, v2
    goto :L2
  :L1
  .line 213
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result v3
    if-lez v3, :L2
  .line 214
    const-string v3, " + "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L2
    const/4 v3, 1
    if-eqz v1, :L3
    if-eq v2, v3, :L4
  :L3
  .line 218
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  :L4
    if-eqz v1, :L6
    if-ne v1, v3, :L5
    const/16 v2, 120
  .line 222
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L6
  :L5
  .line 224
    const-string/jumbo v2, "x^"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 225
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  :L6
    add-int/lit8 v1, v1, -1
    goto :L0
  :L7
  .line 230
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
