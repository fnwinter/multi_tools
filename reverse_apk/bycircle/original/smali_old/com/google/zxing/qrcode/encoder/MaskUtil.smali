.class final Lcom/google/zxing/qrcode/encoder/MaskUtil;
.super Ljava/lang/Object;
.source "MaskUtil.java"

.field private final static N1:I = 3

.field private final static N2:I = 3

.field private final static N3:I = 40

.field private final static N4:I = 10

.method private constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static applyMaskPenaltyRule1(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)I
  .registers 3
    const/4 v0, 1
  .line 41
    invoke-static { p0, v0 }, Lcom/google/zxing/qrcode/encoder/MaskUtil;->applyMaskPenaltyRule1Internal(Lcom/google/zxing/qrcode/encoder/ByteMatrix;Z)I
    move-result v0
    const/4 v1, 0
    invoke-static { p0, v1 }, Lcom/google/zxing/qrcode/encoder/MaskUtil;->applyMaskPenaltyRule1Internal(Lcom/google/zxing/qrcode/encoder/ByteMatrix;Z)I
    move-result p0
    add-int/2addr v0, p0
    return v0
.end method

.method private static applyMaskPenaltyRule1Internal(Lcom/google/zxing/qrcode/encoder/ByteMatrix;Z)I
  .registers 12
    if-eqz p1, :L0
  .line 199
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v0
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result v0
  :L1
    if-eqz p1, :L2
  .line 200
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result v1
    goto :L3
  :L2
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v1
  :L3
  .line 201
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getArray()[[B
    move-result-object p0
    const/4 v2, 0
    move v3, v2
    move v4, v3
  :L4
    if-ge v3, v0, :L13
    const/4 v5, -1
    move v6, v2
    move v7, v6
  :L5
    const/4 v8, 5
    if-ge v6, v1, :L11
    if-eqz p1, :L6
  .line 206
    aget-object v9, p0, v3
    aget-byte v9, v9, v6
    goto :L7
  :L6
    aget-object v9, p0, v6
    aget-byte v9, v9, v3
  :L7
    if-ne v9, v5, :L8
    add-int/lit8 v7, v7, 1
    goto :L10
  :L8
    if-lt v7, v8, :L9
    add-int/lit8 v7, v7, -2
    add-int/2addr v4, v7
  :L9
    const/4 v5, 1
    move v7, v5
    move v5, v9
  :L10
    add-int/lit8 v6, v6, 1
    goto :L5
  :L11
    if-lt v7, v8, :L12
    add-int/lit8 v7, v7, -2
    add-int/2addr v4, v7
  :L12
    add-int/lit8 v3, v3, 1
    goto :L4
  :L13
    return v4
.end method

.method static applyMaskPenaltyRule2(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)I
  .registers 11
  .line 51
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getArray()[[B
    move-result-object v0
  .line 52
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result v1
  .line 53
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result p0
    const/4 v2, 0
    move v3, v2
    move v4, v3
  :L0
    add-int/lit8 v5, p0, -1
    if-ge v3, v5, :L4
  .line 55
    aget-object v5, v0, v3
    move v6, v2
  :L1
    add-int/lit8 v7, v1, -1
    if-ge v6, v7, :L3
  .line 57
    aget-byte v7, v5, v6
    add-int/lit8 v8, v6, 1
  .line 58
    aget-byte v9, v5, v8
    if-ne v7, v9, :L2
    add-int/lit8 v9, v3, 1
    aget-object v9, v0, v9
    aget-byte v6, v9, v6
    if-ne v7, v6, :L2
    aget-byte v6, v9, v8
    if-ne v7, v6, :L2
    add-int/lit8 v4, v4, 1
  :L2
    move v6, v8
    goto :L1
  :L3
    add-int/lit8 v3, v3, 1
    goto :L0
  :L4
    mul-int/lit8 v4, v4, 3
    return v4
.end method

.method static applyMaskPenaltyRule3(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)I
  .registers 11
  .line 73
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getArray()[[B
    move-result-object v0
  .line 74
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result v1
  .line 75
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result p0
    const/4 v2, 0
    move v3, v2
    move v4, v3
  :L0
    if-ge v3, p0, :L7
    move v5, v2
  :L1
    if-ge v5, v1, :L6
  .line 78
    aget-object v6, v0, v3
    add-int/lit8 v7, v5, 6
    const/4 v8, 1
    if-ge v7, v1, :L3
  .line 79
    aget-byte v9, v6, v5
    if-ne v9, v8, :L3
    add-int/lit8 v9, v5, 1
    aget-byte v9, v6, v9
    if-nez v9, :L3
    add-int/lit8 v9, v5, 2
    aget-byte v9, v6, v9
    if-ne v9, v8, :L3
    add-int/lit8 v9, v5, 3
    aget-byte v9, v6, v9
    if-ne v9, v8, :L3
    add-int/lit8 v9, v5, 4
    aget-byte v9, v6, v9
    if-ne v9, v8, :L3
    add-int/lit8 v9, v5, 5
    aget-byte v9, v6, v9
    if-nez v9, :L3
    aget-byte v7, v6, v7
    if-ne v7, v8, :L3
    add-int/lit8 v7, v5, -4
  .line 87
    invoke-static { v6, v7, v5 }, Lcom/google/zxing/qrcode/encoder/MaskUtil;->isWhiteHorizontal([BII)Z
    move-result v7
    if-nez v7, :L2
    add-int/lit8 v7, v5, 7
    add-int/lit8 v9, v5, 11
    invoke-static { v6, v7, v9 }, Lcom/google/zxing/qrcode/encoder/MaskUtil;->isWhiteHorizontal([BII)Z
    move-result v6
    if-eqz v6, :L3
  :L2
    add-int/lit8 v4, v4, 1
  :L3
    add-int/lit8 v6, v3, 6
    if-ge v6, p0, :L5
  .line 90
    aget-object v7, v0, v3
    aget-byte v7, v7, v5
    if-ne v7, v8, :L5
    add-int/lit8 v7, v3, 1
    aget-object v7, v0, v7
    aget-byte v7, v7, v5
    if-nez v7, :L5
    add-int/lit8 v7, v3, 2
    aget-object v7, v0, v7
    aget-byte v7, v7, v5
    if-ne v7, v8, :L5
    add-int/lit8 v7, v3, 3
    aget-object v7, v0, v7
    aget-byte v7, v7, v5
    if-ne v7, v8, :L5
    add-int/lit8 v7, v3, 4
    aget-object v7, v0, v7
    aget-byte v7, v7, v5
    if-ne v7, v8, :L5
    add-int/lit8 v7, v3, 5
    aget-object v7, v0, v7
    aget-byte v7, v7, v5
    if-nez v7, :L5
    aget-object v6, v0, v6
    aget-byte v6, v6, v5
    if-ne v6, v8, :L5
    add-int/lit8 v6, v3, -4
  .line 98
    invoke-static { v0, v5, v6, v3 }, Lcom/google/zxing/qrcode/encoder/MaskUtil;->isWhiteVertical([[BIII)Z
    move-result v6
    if-nez v6, :L4
    add-int/lit8 v6, v3, 7
    add-int/lit8 v7, v3, 11
    invoke-static { v0, v5, v6, v7 }, Lcom/google/zxing/qrcode/encoder/MaskUtil;->isWhiteVertical([[BIII)Z
    move-result v6
    if-eqz v6, :L5
  :L4
    add-int/lit8 v4, v4, 1
  :L5
    add-int/lit8 v5, v5, 1
    goto/16 :L1
  :L6
    add-int/lit8 v3, v3, 1
    goto/16 :L0
  :L7
    mul-int/lit8 v4, v4, 40
    return v4
.end method

.method static applyMaskPenaltyRule4(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)I
  .registers 11
  .line 136
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getArray()[[B
    move-result-object v0
  .line 137
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result v1
  .line 138
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v2
    const/4 v3, 0
    move v4, v3
    move v5, v4
  :L0
    if-ge v4, v2, :L4
  .line 140
    aget-object v6, v0, v4
    move v7, v3
  :L1
    if-ge v7, v1, :L3
  .line 142
    aget-byte v8, v6, v7
    const/4 v9, 1
    if-ne v8, v9, :L2
    add-int/lit8 v5, v5, 1
  :L2
    add-int/lit8 v7, v7, 1
    goto :L1
  :L3
    add-int/lit8 v4, v4, 1
    goto :L0
  :L4
  .line 147
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result p0
    mul-int/2addr v0, p0
    mul-int/lit8 v5, v5, 2
    sub-int/2addr v5, v0
  .line 148
    invoke-static { v5 }, Ljava/lang/Math;->abs(I)I
    move-result p0
    mul-int/lit8 p0, p0, 10
    div-int/2addr p0, v0
    mul-int/lit8 p0, p0, 10
    return p0
.end method

.method static getDataMaskBit(III)Z
  .registers 4
    const/4 v0, 1
    packed-switch p0, :L12
  .line 188
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "Invalid mask pattern: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L0
    mul-int p0, p2, p1
  .line 185
    rem-int/lit8 p0, p0, 3
    add-int/2addr p2, p1
    and-int/lit8 p1, p2, 1
    add-int/2addr p0, p1
    goto :L2
  :L1
    mul-int/2addr p2, p1
    and-int/lit8 p0, p2, 1
  .line 181
    rem-int/lit8 p2, p2, 3
    add-int/2addr p0, p2
  :L2
    and-int/2addr p0, v0
    goto :L9
  :L3
    mul-int/2addr p2, p1
    and-int/lit8 p0, p2, 1
  .line 177
    rem-int/lit8 p2, p2, 3
    add-int/2addr p0, p2
    goto :L9
  :L4
  .line 173
    div-int/lit8 p2, p2, 2
    div-int/lit8 p1, p1, 3
    goto :L7
  :L5
    add-int/2addr p2, p1
  .line 170
    rem-int/lit8 p0, p2, 3
    goto :L9
  :L6
  .line 167
    rem-int/lit8 p0, p1, 3
    goto :L9
  :L7
    add-int/2addr p2, p1
  :L8
    and-int/lit8 p0, p2, 1
  :L9
    if-nez p0, :L10
    goto :L11
  :L10
    const/4 v0, 0
  :L11
    return v0
  :L12
  .packed-switch 0
    :L7
    :L8
    :L6
    :L5
    :L4
    :L3
    :L1
    :L0
  .end packed-switch
.end method

.method private static isWhiteHorizontal([BII)Z
  .registers 6
    const/4 v0, 0
    if-ltz p1, :L3
  .line 107
    array-length v1, p0
    if-ge v1, p2, :L0
    goto :L3
  :L0
    const/4 v1, 1
    if-ge p1, p2, :L2
  .line 111
    aget-byte v2, p0, p1
    if-ne v2, v1, :L1
    return v0
  :L1
    add-int/lit8 p1, p1, 1
    goto :L0
  :L2
    return v1
  :L3
    return v0
.end method

.method private static isWhiteVertical([[BIII)Z
  .registers 7
    const/4 v0, 0
    if-ltz p2, :L3
  .line 119
    array-length v1, p0
    if-ge v1, p3, :L0
    goto :L3
  :L0
    const/4 v1, 1
    if-ge p2, p3, :L2
  .line 123
    aget-object v2, p0, p2
    aget-byte v2, v2, p1
    if-ne v2, v1, :L1
    return v0
  :L1
    add-int/lit8 p2, p2, 1
    goto :L0
  :L2
    return v1
  :L3
    return v0
.end method
