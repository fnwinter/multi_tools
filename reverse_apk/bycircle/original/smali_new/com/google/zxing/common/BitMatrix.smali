.class public final Lcom/google/zxing/common/BitMatrix;
.super Ljava/lang/Object;
.implements Ljava/lang/Cloneable;
.source "BitMatrix.java"

.field private bits:[I

.field private height:I

.field private rowSize:I

.field private width:I

.method public constructor <init>(I)V
  .registers 2
  .line 49
    invoke-direct { p0, p1, p1 }, Lcom/google/zxing/common/BitMatrix;-><init>(II)V
    return-void
.end method

.method public constructor <init>(II)V
  .registers 4
  .line 58
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 1
    if-lt p1, v0, :L0
    if-lt p2, v0, :L0
  .line 62
    iput p1, p0, Lcom/google/zxing/common/BitMatrix;->width:I
  .line 63
    iput p2, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    add-int/lit8 p1, p1, 31
  .line 64
    div-int/lit8 p1, p1, 32
    iput p1, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    mul-int/2addr p1, p2
  .line 65
    new-array p1, p1, [I
    iput-object p1, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    return-void
  :L0
  .line 60
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Both dimensions must be greater than 0"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private constructor <init>(III[I)V
  .registers 5
  .line 68
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 69
    iput p1, p0, Lcom/google/zxing/common/BitMatrix;->width:I
  .line 70
    iput p2, p0, Lcom/google/zxing/common/BitMatrix;->height:I
  .line 71
    iput p3, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
  .line 72
    iput-object p4, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    return-void
.end method

.method private buildToString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 9
  .line 522
    new-instance v0, Ljava/lang/StringBuilder;
    iget v1, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    iget v2, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    add-int/lit8 v2, v2, 1
    mul-int/2addr v1, v2
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v1, 0
    move v2, v1
  :L0
  .line 523
    iget v3, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    if-ge v2, v3, :L5
    move v3, v1
  :L1
  .line 524
    iget v4, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    if-ge v3, v4, :L4
  .line 525
    invoke-virtual { p0, v3, v2 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v4
    if-eqz v4, :L2
    move-object v4, p1
    goto :L3
  :L2
    move-object v4, p2
  :L3
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 1
    goto :L1
  :L4
  .line 527
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L5
  .line 529
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public static parse(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/google/zxing/common/BitMatrix;
  .registers 14
    if-eqz p0, :L18
  .line 101
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    new-array v0, v0, [Z
    const/4 v1, -1
    const/4 v2, 0
    move v6, v1
    move v3, v2
    move v4, v3
    move v5, v4
    move v7, v5
  :L0
  .line 107
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v8
    const-string v9, "row lengths do not match"
    if-ge v3, v8, :L10
  .line 108
    invoke-virtual { p0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v8
    const/16 v10, 10
    if-eq v8, v10, :L5
  .line 109
    invoke-virtual { p0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v8
    const/16 v10, 13
    if-ne v8, v10, :L1
    goto :L5
  :L1
  .line 120
    invoke-virtual { p0, p1, v3 }, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z
    move-result v8
    if-eqz v8, :L3
  .line 121
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v8
    add-int/2addr v3, v8
    const/4 v8, 1
  .line 122
    aput-boolean v8, v0, v4
  :L2
    add-int/lit8 v4, v4, 1
    goto :L0
  :L3
  .line 124
    invoke-virtual { p0, p2, v3 }, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z
    move-result v8
    if-eqz v8, :L4
  .line 125
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result v8
    add-int/2addr v3, v8
  .line 126
    aput-boolean v2, v0, v4
    goto :L2
  :L4
  .line 129
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "illegal character encountered: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 130
    invoke-virtual { p0, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
    if-le v4, v5, :L9
    if-ne v6, v1, :L6
    sub-int v6, v4, v5
    goto :L7
  :L6
    sub-int v5, v4, v5
    if-ne v5, v6, :L8
  :L7
    add-int/lit8 v7, v7, 1
    move v5, v4
    goto :L9
  :L8
  .line 114
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-direct { p0, v9 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L9
    add-int/lit8 v3, v3, 1
    goto :L0
  :L10
    if-le v4, v5, :L14
    if-ne v6, v1, :L11
    sub-int p0, v4, v5
    move v6, p0
    goto :L12
  :L11
    sub-int p0, v4, v5
    if-ne p0, v6, :L13
  :L12
    add-int/lit8 v7, v7, 1
    goto :L14
  :L13
  .line 139
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-direct { p0, v9 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L14
  .line 144
    new-instance p0, Lcom/google/zxing/common/BitMatrix;
    invoke-direct { p0, v6, v7 }, Lcom/google/zxing/common/BitMatrix;-><init>(II)V
  :L15
    if-ge v2, v4, :L17
  .line 146
    aget-boolean p1, v0, v2
    if-eqz p1, :L16
  .line 147
    rem-int p1, v2, v6
    div-int p2, v2, v6
    invoke-virtual { p0, p1, p2 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L16
    add-int/lit8 v2, v2, 1
    goto :L15
  :L17
    return-object p0
  :L18
  .line 98
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-direct { p0 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p0
.end method

.method public static parse([[Z)Lcom/google/zxing/common/BitMatrix;
  .registers 9
  .line 82
    array-length v0, p0
    const/4 v1, 0
  .line 83
    aget-object v2, p0, v1
    array-length v2, v2
  .line 84
    new-instance v3, Lcom/google/zxing/common/BitMatrix;
    invoke-direct { v3, v2, v0 }, Lcom/google/zxing/common/BitMatrix;-><init>(II)V
    move v4, v1
  :L0
    if-ge v4, v0, :L4
  .line 86
    aget-object v5, p0, v4
    move v6, v1
  :L1
    if-ge v6, v2, :L3
  .line 88
    aget-boolean v7, v5, v6
    if-eqz v7, :L2
  .line 89
    invoke-virtual { v3, v6, v4 }, Lcom/google/zxing/common/BitMatrix;->set(II)V
  :L2
    add-int/lit8 v6, v6, 1
    goto :L1
  :L3
    add-int/lit8 v4, v4, 1
    goto :L0
  :L4
    return-object v3
.end method

.method public clear()V
  .registers 5
  .line 226
    iget-object v0, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    array-length v0, v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L1
  .line 228
    iget-object v3, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    aput v1, v3, v2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    return-void
.end method

.method public clone()Lcom/google/zxing/common/BitMatrix;
  .registers 6
  .line 534
    new-instance v0, Lcom/google/zxing/common/BitMatrix;
    iget v1, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    iget v2, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    iget v3, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    iget-object v4, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    invoke-virtual { v4 }, [I->clone()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, [I
    invoke-direct { v0, v1, v2, v3, v4 }, Lcom/google/zxing/common/BitMatrix;-><init>(III[I)V
    return-object v0
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/CloneNotSupportedException;
    }
  .end annotation
  .registers 2
  .line 36
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->clone()Lcom/google/zxing/common/BitMatrix;
    move-result-object v0
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 5
  .line 474
    instance-of v0, p1, Lcom/google/zxing/common/BitMatrix;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 477
    check-cast p1, Lcom/google/zxing/common/BitMatrix;
  .line 478
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    iget v2, p1, Lcom/google/zxing/common/BitMatrix;->width:I
    if-ne v0, v2, :L1
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    iget v2, p1, Lcom/google/zxing/common/BitMatrix;->height:I
    if-ne v0, v2, :L1
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    iget v2, p1, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    if-ne v0, v2, :L1
    iget-object v0, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    iget-object p1, p1, Lcom/google/zxing/common/BitMatrix;->bits:[I
  .line 479
    invoke-static { v0, p1 }, Ljava/util/Arrays;->equals([I[I)Z
    move-result p1
    if-eqz p1, :L1
    const/4 p1, 1
    return p1
  :L1
    return v1
.end method

.method public flip()V
  .registers 5
  .line 196
    iget-object v0, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    array-length v0, v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 198
    iget-object v2, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    aget v3, v2, v1
    not-int v3, v3
    aput v3, v2, v1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method public flip(II)V
  .registers 6
  .line 188
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    mul-int/2addr p2, v0
    div-int/lit8 v0, p1, 32
    add-int/2addr p2, v0
  .line 189
    iget-object v0, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    aget v1, v0, p2
    and-int/lit8 p1, p1, 31
    const/4 v2, 1
    shl-int p1, v2, p1
    xor-int/2addr p1, v1
    aput p1, v0, p2
    return-void
.end method

.method public get(II)Z
  .registers 4
  .line 161
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    mul-int/2addr p2, v0
    div-int/lit8 v0, p1, 32
    add-int/2addr p2, v0
  .line 162
    iget-object v0, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    aget p2, v0, p2
    and-int/lit8 p1, p1, 31
    ushr-int p1, p2, p1
    const/4 p2, 1
    and-int/2addr p1, p2
    if-eqz p1, :L0
    return p2
  :L0
    const/4 p1, 0
    return p1
.end method

.method public getBottomRightOnBit()[I
  .registers 6
  .line 430
    iget-object v0, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    array-length v0, v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L1
  .line 431
    iget-object v1, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    aget v1, v1, v0
    if-nez v1, :L1
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
    if-gez v0, :L2
    const/4 v0, 0
    return-object v0
  :L2
  .line 438
    iget v1, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    div-int v2, v0, v1
  .line 439
    rem-int v1, v0, v1
    mul-int/lit8 v1, v1, 32
  .line 441
    iget-object v3, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    aget v0, v3, v0
    const/16 v3, 31
  :L3
    ushr-int v4, v0, v3
    if-nez v4, :L4
    add-int/lit8 v3, v3, -1
    goto :L3
  :L4
    add-int/2addr v1, v3
  .line 448
    filled-new-array { v1, v2 }, [I
    move-result-object v0
    return-object v0
.end method

.method public getEnclosingRectangle()[I
  .registers 12
  .line 360
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->width:I
  .line 361
    iget v1, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    const/4 v2, -1
    const/4 v3, 0
    move v4, v2
    move v5, v3
  :L0
  .line 365
    iget v6, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    if-ge v5, v6, :L11
    move v6, v3
  :L1
  .line 366
    iget v7, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    if-ge v6, v7, :L10
  .line 367
    iget-object v8, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    mul-int/2addr v7, v5
    add-int/2addr v7, v6
    aget v7, v8, v7
    if-eqz v7, :L9
    if-ge v5, v1, :L2
    move v1, v5
  :L2
    if-le v5, v4, :L3
    move v4, v5
  :L3
    mul-int/lit8 v8, v6, 32
    if-ge v8, v0, :L6
    move v9, v3
  :L4
    rsub-int/lit8 v10, v9, 31
    shl-int v10, v7, v10
    if-nez v10, :L5
    add-int/lit8 v9, v9, 1
    goto :L4
  :L5
    add-int/2addr v9, v8
    if-ge v9, v0, :L6
    move v0, v9
  :L6
    add-int/lit8 v9, v8, 31
    if-le v9, v2, :L9
    const/16 v9, 31
  :L7
    ushr-int v10, v7, v9
    if-nez v10, :L8
    add-int/lit8 v9, v9, -1
    goto :L7
  :L8
    add-int/2addr v8, v9
    if-le v8, v2, :L9
    move v2, v8
  :L9
    add-int/lit8 v6, v6, 1
    goto :L1
  :L10
    add-int/lit8 v5, v5, 1
    goto :L0
  :L11
    if-lt v2, v0, :L13
    if-ge v4, v1, :L12
    goto :L13
  :L12
    sub-int/2addr v2, v0
    add-int/lit8 v2, v2, 1
    sub-int/2addr v4, v1
    add-int/lit8 v4, v4, 1
  .line 401
    filled-new-array { v0, v1, v2, v4 }, [I
    move-result-object v0
    return-object v0
  :L13
    const/4 v0, 0
    return-object v0
.end method

.method public getHeight()I
  .registers 2
  .line 462
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    return v0
.end method

.method public getRow(ILcom/google/zxing/common/BitArray;)Lcom/google/zxing/common/BitArray;
  .registers 7
    if-eqz p2, :L1
  .line 269
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v0
    iget v1, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    if-ge v0, v1, :L0
    goto :L1
  :L0
  .line 272
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitArray;->clear()V
    goto :L2
  :L1
  .line 270
    new-instance p2, Lcom/google/zxing/common/BitArray;
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    invoke-direct { p2, v0 }, Lcom/google/zxing/common/BitArray;-><init>(I)V
  :L2
  .line 274
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    mul-int/2addr p1, v0
    const/4 v0, 0
  :L3
  .line 275
    iget v1, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    if-ge v0, v1, :L4
    mul-int/lit8 v1, v0, 32
  .line 276
    iget-object v2, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    add-int v3, p1, v0
    aget v2, v2, v3
    invoke-virtual { p2, v1, v2 }, Lcom/google/zxing/common/BitArray;->setBulk(II)V
    add-int/lit8 v0, v0, 1
    goto :L3
  :L4
    return-object p2
.end method

.method public getRowSize()I
  .registers 2
  .line 469
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    return v0
.end method

.method public getTopLeftOnBit()[I
  .registers 6
    const/4 v0, 0
    move v1, v0
  :L0
  .line 411
    iget-object v2, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    array-length v3, v2
    if-ge v1, v3, :L1
    aget v3, v2, v1
    if-nez v3, :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 414
    array-length v3, v2
    if-ne v1, v3, :L2
    const/4 v0, 0
    return-object v0
  :L2
  .line 417
    iget v3, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    div-int v4, v1, v3
  .line 418
    rem-int v3, v1, v3
    mul-int/lit8 v3, v3, 32
  .line 420
    aget v1, v2, v1
  :L3
    rsub-int/lit8 v2, v0, 31
    shl-int v2, v1, v2
    if-nez v2, :L4
    add-int/lit8 v0, v0, 1
    goto :L3
  :L4
    add-int/2addr v3, v0
  .line 426
    filled-new-array { v3, v4 }, [I
    move-result-object v0
    return-object v0
.end method

.method public getWidth()I
  .registers 2
  .line 455
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    return v0
.end method

.method public hashCode()I
  .registers 3
  .line 484
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    mul-int/lit8 v1, v0, 31
    add-int/2addr v1, v0
    mul-int/lit8 v1, v1, 31
  .line 486
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    add-int/2addr v1, v0
    mul-int/lit8 v1, v1, 31
  .line 487
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    add-int/2addr v1, v0
    mul-int/lit8 v1, v1, 31
  .line 488
    iget-object v0, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    invoke-static { v0 }, Ljava/util/Arrays;->hashCode([I)I
    move-result v0
    add-int/2addr v1, v0
    return v1
.end method

.method public rotate(I)V
  .registers 3
  .line 295
    rem-int/lit16 p1, p1, 360
    if-eqz p1, :L3
    const/16 v0, 90
    if-eq p1, v0, :L2
    const/16 v0, 180
    if-eq p1, v0, :L1
    const/16 v0, 270
    if-ne p1, v0, :L0
  .line 305
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->rotate90()V
  .line 306
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->rotate180()V
    return-void
  :L0
  .line 309
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "degrees must be a multiple of 0, 90, 180, or 270"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 302
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->rotate180()V
    return-void
  :L2
  .line 299
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->rotate90()V
  :L3
    return-void
.end method

.method public rotate180()V
  .registers 6
  .line 316
    new-instance v0, Lcom/google/zxing/common/BitArray;
    iget v1, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    invoke-direct { v0, v1 }, Lcom/google/zxing/common/BitArray;-><init>(I)V
  .line 317
    new-instance v1, Lcom/google/zxing/common/BitArray;
    iget v2, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    invoke-direct { v1, v2 }, Lcom/google/zxing/common/BitArray;-><init>(I)V
  .line 318
    iget v2, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    add-int/lit8 v2, v2, 1
    div-int/lit8 v2, v2, 2
    const/4 v3, 0
  :L0
    if-ge v3, v2, :L1
  .line 320
    invoke-virtual { p0, v3, v0 }, Lcom/google/zxing/common/BitMatrix;->getRow(ILcom/google/zxing/common/BitArray;)Lcom/google/zxing/common/BitArray;
    move-result-object v0
  .line 321
    iget v4, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    add-int/lit8 v4, v4, -1
    sub-int/2addr v4, v3
  .line 322
    invoke-virtual { p0, v4, v1 }, Lcom/google/zxing/common/BitMatrix;->getRow(ILcom/google/zxing/common/BitArray;)Lcom/google/zxing/common/BitArray;
    move-result-object v1
  .line 323
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->reverse()V
  .line 324
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitArray;->reverse()V
  .line 325
    invoke-virtual { p0, v3, v1 }, Lcom/google/zxing/common/BitMatrix;->setRow(ILcom/google/zxing/common/BitArray;)V
  .line 326
    invoke-virtual { p0, v4, v0 }, Lcom/google/zxing/common/BitMatrix;->setRow(ILcom/google/zxing/common/BitArray;)V
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
    return-void
.end method

.method public rotate90()V
  .registers 12
  .line 334
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->height:I
  .line 335
    iget v1, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    add-int/lit8 v2, v0, 31
  .line 336
    div-int/lit8 v2, v2, 32
    mul-int v3, v2, v1
  .line 337
    new-array v3, v3, [I
    const/4 v4, 0
    move v5, v4
  :L0
  .line 339
    iget v6, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    if-ge v5, v6, :L4
    move v6, v4
  :L1
  .line 340
    iget v7, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    if-ge v6, v7, :L3
  .line 341
    iget v7, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    mul-int/2addr v7, v5
    div-int/lit8 v8, v6, 32
    add-int/2addr v7, v8
  .line 342
    iget-object v8, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    aget v7, v8, v7
    and-int/lit8 v8, v6, 31
    ushr-int/2addr v7, v8
    const/4 v8, 1
    and-int/2addr v7, v8
    if-eqz v7, :L2
    add-int/lit8 v7, v1, -1
    sub-int/2addr v7, v6
    mul-int/2addr v7, v2
  .line 343
    div-int/lit8 v9, v5, 32
    add-int/2addr v7, v9
  .line 344
    aget v9, v3, v7
    and-int/lit8 v10, v5, 31
    shl-int/2addr v8, v10
    or-int/2addr v8, v9
    aput v8, v3, v7
  :L2
    add-int/lit8 v6, v6, 1
    goto :L1
  :L3
    add-int/lit8 v5, v5, 1
    goto :L0
  :L4
  .line 348
    iput v0, p0, Lcom/google/zxing/common/BitMatrix;->width:I
  .line 349
    iput v1, p0, Lcom/google/zxing/common/BitMatrix;->height:I
  .line 350
    iput v2, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
  .line 351
    iput-object v3, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    return-void
.end method

.method public set(II)V
  .registers 6
  .line 172
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    mul-int/2addr p2, v0
    div-int/lit8 v0, p1, 32
    add-int/2addr p2, v0
  .line 173
    iget-object v0, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    aget v1, v0, p2
    and-int/lit8 p1, p1, 31
    const/4 v2, 1
    shl-int p1, v2, p1
    or-int/2addr p1, v1
    aput p1, v0, p2
    return-void
.end method

.method public setRegion(IIII)V
  .registers 12
    if-ltz p2, :L6
    if-ltz p1, :L6
    const/4 v0, 1
    if-lt p4, v0, :L5
    if-lt p3, v0, :L5
    add-int/2addr p3, p1
    add-int/2addr p4, p2
  .line 249
    iget v1, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    if-gt p4, v1, :L4
    iget v1, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    if-gt p3, v1, :L4
  :L0
    if-ge p2, p4, :L3
  .line 253
    iget v1, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    mul-int/2addr v1, p2
    move v2, p1
  :L1
    if-ge v2, p3, :L2
  .line 255
    iget-object v3, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    div-int/lit8 v4, v2, 32
    add-int/2addr v4, v1
    aget v5, v3, v4
    and-int/lit8 v6, v2, 31
    shl-int v6, v0, v6
    or-int/2addr v5, v6
    aput v5, v3, v4
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
    add-int/lit8 p2, p2, 1
    goto :L0
  :L3
    return-void
  :L4
  .line 250
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "The region must fit inside the matrix"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L5
  .line 245
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Height and width must be at least 1"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L6
  .line 242
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Left and top must be nonnegative"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setRow(ILcom/google/zxing/common/BitArray;)V
  .registers 6
  .line 286
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitArray;->getBitArray()[I
    move-result-object p2
    iget-object v0, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    iget v1, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    mul-int/2addr p1, v1
    const/4 v2, 0
    invoke-static { p2, v2, v0, p1, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 497
    const-string v0, "X "
    const-string v1, "  "
    invoke-virtual { p0, v0, v1 }, Lcom/google/zxing/common/BitMatrix;->toString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public toString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 506
    const-string v0, "\n"
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/zxing/common/BitMatrix;->buildToString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public toString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 4
  .line 518
    invoke-direct { p0, p1, p2, p3 }, Lcom/google/zxing/common/BitMatrix;->buildToString(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public unset(II)V
  .registers 6
  .line 177
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    mul-int/2addr p2, v0
    div-int/lit8 v0, p1, 32
    add-int/2addr p2, v0
  .line 178
    iget-object v0, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    aget v1, v0, p2
    and-int/lit8 p1, p1, 31
    const/4 v2, 1
    shl-int p1, v2, p1
    not-int p1, p1
    and-int/2addr p1, v1
    aput p1, v0, p2
    return-void
.end method

.method public xor(Lcom/google/zxing/common/BitMatrix;)V
  .registers 12
  .line 209
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    iget v1, p1, Lcom/google/zxing/common/BitMatrix;->width:I
    if-ne v0, v1, :L4
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    iget v1, p1, Lcom/google/zxing/common/BitMatrix;->height:I
    if-ne v0, v1, :L4
    iget v0, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    iget v1, p1, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    if-ne v0, v1, :L4
  .line 212
    new-instance v0, Lcom/google/zxing/common/BitArray;
    iget v1, p0, Lcom/google/zxing/common/BitMatrix;->width:I
    invoke-direct { v0, v1 }, Lcom/google/zxing/common/BitArray;-><init>(I)V
    const/4 v1, 0
    move v2, v1
  :L0
  .line 213
    iget v3, p0, Lcom/google/zxing/common/BitMatrix;->height:I
    if-ge v2, v3, :L3
  .line 214
    iget v3, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    mul-int/2addr v3, v2
  .line 215
    invoke-virtual { p1, v2, v0 }, Lcom/google/zxing/common/BitMatrix;->getRow(ILcom/google/zxing/common/BitArray;)Lcom/google/zxing/common/BitArray;
    move-result-object v4
    invoke-virtual { v4 }, Lcom/google/zxing/common/BitArray;->getBitArray()[I
    move-result-object v4
    move v5, v1
  :L1
  .line 216
    iget v6, p0, Lcom/google/zxing/common/BitMatrix;->rowSize:I
    if-ge v5, v6, :L2
  .line 217
    iget-object v6, p0, Lcom/google/zxing/common/BitMatrix;->bits:[I
    add-int v7, v3, v5
    aget v8, v6, v7
    aget v9, v4, v5
    xor-int/2addr v8, v9
    aput v8, v6, v7
    add-int/lit8 v5, v5, 1
    goto :L1
  :L2
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
    return-void
  :L4
  .line 210
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "input matrix dimensions do not match"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
