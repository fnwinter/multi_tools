.class public abstract Lcom/google/zxing/LuminanceSource;
.super Ljava/lang/Object;
.source "LuminanceSource.java"

.field private final height:I

.field private final width:I

.method protected constructor <init>(II)V
  .registers 3
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    iput p1, p0, Lcom/google/zxing/LuminanceSource;->width:I
  .line 35
    iput p2, p0, Lcom/google/zxing/LuminanceSource;->height:I
    return-void
.end method

.method public crop(IIII)Lcom/google/zxing/LuminanceSource;
  .registers 5
  .line 94
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "This luminance source does not support cropping."
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public final getHeight()I
  .registers 2
  .line 73
    iget v0, p0, Lcom/google/zxing/LuminanceSource;->height:I
    return v0
.end method

.method public abstract getMatrix()[B
.end method

.method public abstract getRow(I[B)[B
.end method

.method public final getWidth()I
  .registers 2
  .line 66
    iget v0, p0, Lcom/google/zxing/LuminanceSource;->width:I
    return v0
.end method

.method public invert()Lcom/google/zxing/LuminanceSource;
  .registers 2
  .line 109
    new-instance v0, Lcom/google/zxing/InvertedLuminanceSource;
    invoke-direct { v0, p0 }, Lcom/google/zxing/InvertedLuminanceSource;-><init>(Lcom/google/zxing/LuminanceSource;)V
    return-object v0
.end method

.method public isCropSupported()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public isRotateSupported()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public rotateCounterClockwise()Lcom/google/zxing/LuminanceSource;
  .registers 3
  .line 119
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "This luminance source does not support rotation by 90 degrees."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public rotateCounterClockwise45()Lcom/google/zxing/LuminanceSource;
  .registers 3
  .line 129
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "This luminance source does not support rotation by 45 degrees."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public final toString()Ljava/lang/String;
  .registers 8
  .line 134
    iget v0, p0, Lcom/google/zxing/LuminanceSource;->width:I
    new-array v0, v0, [B
  .line 135
    new-instance v1, Ljava/lang/StringBuilder;
    iget v2, p0, Lcom/google/zxing/LuminanceSource;->height:I
    iget v3, p0, Lcom/google/zxing/LuminanceSource;->width:I
    add-int/lit8 v3, v3, 1
    mul-int/2addr v2, v3
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v2, 0
    move v3, v2
  :L0
  .line 136
    iget v4, p0, Lcom/google/zxing/LuminanceSource;->height:I
    if-ge v3, v4, :L7
  .line 137
    invoke-virtual { p0, v3, v0 }, Lcom/google/zxing/LuminanceSource;->getRow(I[B)[B
    move-result-object v0
    move v4, v2
  :L1
  .line 138
    iget v5, p0, Lcom/google/zxing/LuminanceSource;->width:I
    if-ge v4, v5, :L6
  .line 139
    aget-byte v5, v0, v4
    and-int/lit16 v5, v5, 255
    const/16 v6, 64
    if-ge v5, v6, :L2
    const/16 v5, 35
    goto :L5
  :L2
    const/16 v6, 128
    if-ge v5, v6, :L3
    const/16 v5, 43
    goto :L5
  :L3
    const/16 v6, 192
    if-ge v5, v6, :L4
    const/16 v5, 46
    goto :L5
  :L4
    const/16 v5, 32
  :L5
  .line 150
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v4, v4, 1
    goto :L1
  :L6
    const/16 v4, 10
  .line 152
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 1
    goto :L0
  :L7
  .line 154
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
