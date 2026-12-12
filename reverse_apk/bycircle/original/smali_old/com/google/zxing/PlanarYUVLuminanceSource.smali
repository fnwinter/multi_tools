.class public final Lcom/google/zxing/PlanarYUVLuminanceSource;
.super Lcom/google/zxing/LuminanceSource;
.source "PlanarYUVLuminanceSource.java"

.field private final static THUMBNAIL_SCALE_FACTOR:I = 2

.field private final dataHeight:I

.field private final dataWidth:I

.field private final left:I

.field private final top:I

.field private final yuvData:[B

.method public constructor <init>([BIIIIIIZ)V
  .registers 10
  .line 47
    invoke-direct { p0, p6, p7 }, Lcom/google/zxing/LuminanceSource;-><init>(II)V
    add-int v0, p4, p6
    if-gt v0, p2, :L1
    add-int v0, p5, p7
    if-gt v0, p3, :L1
  .line 53
    iput-object p1, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->yuvData:[B
  .line 54
    iput p2, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->dataWidth:I
  .line 55
    iput p3, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->dataHeight:I
  .line 56
    iput p4, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->left:I
  .line 57
    iput p5, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->top:I
    if-eqz p8, :L0
  .line 59
    invoke-direct { p0, p6, p7 }, Lcom/google/zxing/PlanarYUVLuminanceSource;->reverseHorizontal(II)V
  :L0
    return-void
  :L1
  .line 50
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Crop rectangle does not fit within image data."
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private reverseHorizontal(II)V
  .registers 11
  .line 157
    iget-object v0, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->yuvData:[B
  .line 158
    iget v1, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->top:I
    iget v2, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->dataWidth:I
    mul-int/2addr v1, v2
    iget v2, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->left:I
    add-int/2addr v1, v2
    const/4 v2, 0
  :L0
    if-ge v2, p2, :L3
  .line 159
    div-int/lit8 v3, p1, 2
    add-int/2addr v3, v1
    add-int v4, v1, p1
    add-int/lit8 v4, v4, -1
    move v5, v1
  :L1
    if-ge v5, v3, :L2
  .line 161
    aget-byte v6, v0, v5
  .line 162
    aget-byte v7, v0, v4
    aput-byte v7, v0, v5
  .line 163
    aput-byte v6, v0, v4
    add-int/lit8 v5, v5, 1
    add-int/lit8 v4, v4, -1
    goto :L1
  :L2
    add-int/lit8 v2, v2, 1
  .line 158
    iget v3, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->dataWidth:I
    add-int/2addr v1, v3
    goto :L0
  :L3
    return-void
.end method

.method public crop(IIII)Lcom/google/zxing/LuminanceSource;
  .registers 15
  .line 114
    new-instance v9, Lcom/google/zxing/PlanarYUVLuminanceSource;
    iget-object v1, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->yuvData:[B
    iget v2, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->dataWidth:I
    iget v3, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->dataHeight:I
    iget v0, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->left:I
    add-int v4, v0, p1
    iget p1, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->top:I
    add-int v5, p1, p2
    const/4 v8, 0
    move-object v0, v9
    move v6, p3
    move v7, p4
    invoke-direct/range { v0 .. v8 }, Lcom/google/zxing/PlanarYUVLuminanceSource;-><init>([BIIIIIIZ)V
    return-object v9
.end method

.method public getMatrix()[B
  .registers 8
  .line 79
    invoke-virtual { p0 }, Lcom/google/zxing/PlanarYUVLuminanceSource;->getWidth()I
    move-result v0
  .line 80
    invoke-virtual { p0 }, Lcom/google/zxing/PlanarYUVLuminanceSource;->getHeight()I
    move-result v1
  .line 84
    iget v2, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->dataWidth:I
    if-ne v0, v2, :L0
    iget v3, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->dataHeight:I
    if-ne v1, v3, :L0
  .line 85
    iget-object v0, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->yuvData:[B
    return-object v0
  :L0
    mul-int v3, v0, v1
  .line 89
    new-array v4, v3, [B
  .line 90
    iget v5, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->top:I
    mul-int/2addr v5, v2
    iget v6, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->left:I
    add-int/2addr v5, v6
    const/4 v6, 0
    if-ne v0, v2, :L1
  .line 94
    iget-object v0, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->yuvData:[B
    invoke-static { v0, v5, v4, v6, v3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object v4
  :L1
    if-ge v6, v1, :L2
    mul-int v2, v6, v0
  .line 101
    iget-object v3, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->yuvData:[B
    invoke-static { v3, v5, v4, v2, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 102
    iget v2, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->dataWidth:I
    add-int/2addr v5, v2
    add-int/lit8 v6, v6, 1
    goto :L1
  :L2
    return-object v4
.end method

.method public getRow(I[B)[B
  .registers 6
    if-ltz p1, :L2
  .line 65
    invoke-virtual { p0 }, Lcom/google/zxing/PlanarYUVLuminanceSource;->getHeight()I
    move-result v0
    if-ge p1, v0, :L2
  .line 68
    invoke-virtual { p0 }, Lcom/google/zxing/PlanarYUVLuminanceSource;->getWidth()I
    move-result v0
    if-eqz p2, :L0
  .line 69
    array-length v1, p2
    if-ge v1, v0, :L1
  :L0
  .line 70
    new-array p2, v0, [B
  :L1
  .line 72
    iget v1, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->top:I
    add-int/2addr p1, v1
    iget v1, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->dataWidth:I
    mul-int/2addr p1, v1
    iget v1, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->left:I
    add-int/2addr p1, v1
  .line 73
    iget-object v1, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->yuvData:[B
    const/4 v2, 0
    invoke-static { v1, p1, p2, v2, v0 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    return-object p2
  :L2
  .line 66
    new-instance p2, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Requested row is outside the image: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public getThumbnailHeight()I
  .registers 2
  .line 153
    invoke-virtual { p0 }, Lcom/google/zxing/PlanarYUVLuminanceSource;->getHeight()I
    move-result v0
    div-int/lit8 v0, v0, 2
    return v0
.end method

.method public getThumbnailWidth()I
  .registers 2
  .line 146
    invoke-virtual { p0 }, Lcom/google/zxing/PlanarYUVLuminanceSource;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
    return v0
.end method

.method public isCropSupported()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public renderThumbnail()[I
  .registers 13
  .line 125
    invoke-virtual { p0 }, Lcom/google/zxing/PlanarYUVLuminanceSource;->getWidth()I
    move-result v0
    div-int/lit8 v0, v0, 2
  .line 126
    invoke-virtual { p0 }, Lcom/google/zxing/PlanarYUVLuminanceSource;->getHeight()I
    move-result v1
    div-int/lit8 v1, v1, 2
    mul-int v2, v0, v1
  .line 127
    new-array v2, v2, [I
  .line 128
    iget-object v3, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->yuvData:[B
  .line 129
    iget v4, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->top:I
    iget v5, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->dataWidth:I
    mul-int/2addr v4, v5
    iget v5, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->left:I
    add-int/2addr v4, v5
    const/4 v5, 0
    move v6, v5
  :L0
    if-ge v6, v1, :L3
    mul-int v7, v6, v0
    move v8, v5
  :L1
    if-ge v8, v0, :L2
    mul-int/lit8 v9, v8, 2
    add-int/2addr v9, v4
  .line 134
    aget-byte v9, v3, v9
    and-int/lit16 v9, v9, 255
    add-int v10, v7, v8
    const v11, 65793
    mul-int/2addr v9, v11
    const/high16 v11, -256
    or-int/2addr v9, v11
  .line 135
    aput v9, v2, v10
    add-int/lit8 v8, v8, 1
    goto :L1
  :L2
  .line 137
    iget v7, p0, Lcom/google/zxing/PlanarYUVLuminanceSource;->dataWidth:I
    mul-int/lit8 v7, v7, 2
    add-int/2addr v4, v7
    add-int/lit8 v6, v6, 1
    goto :L0
  :L3
    return-object v2
.end method
