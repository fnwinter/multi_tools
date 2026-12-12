.class public abstract Lcom/google/zxing/common/GridSampler;
.super Ljava/lang/Object;
.source "GridSampler.java"

.field private static gridSampler:Lcom/google/zxing/common/GridSampler;

.method static constructor <clinit>()V
  .registers 1
  .line 36
    new-instance v0, Lcom/google/zxing/common/DefaultGridSampler;
    invoke-direct { v0 }, Lcom/google/zxing/common/DefaultGridSampler;-><init>()V
    sput-object v0, Lcom/google/zxing/common/GridSampler;->gridSampler:Lcom/google/zxing/common/GridSampler;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method protected static checkAndNudgePoints(Lcom/google/zxing/common/BitMatrix;[F)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 12
  .line 121
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v0
  .line 122
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result p0
  .line 125
    array-length v1, p1
    const/4 v2, 1
    sub-int/2addr v1, v2
    const/4 v3, 0
    move v5, v2
    move v4, v3
  :L0
    const/4 v6, 0
    const/4 v7, -1
    if-ge v4, v1, :L9
    if-eqz v5, :L9
  .line 127
    aget v5, p1, v4
    float-to-int v5, v5
    add-int/lit8 v8, v4, 1
  .line 128
    aget v9, p1, v8
    float-to-int v9, v9
    if-lt v5, v7, :L8
    if-gt v5, v0, :L8
    if-lt v9, v7, :L8
    if-gt v9, p0, :L8
    if-ne v5, v7, :L2
  .line 134
    aput v6, p1, v4
  :L1
    move v5, v2
    goto :L4
  :L2
    if-ne v5, v0, :L3
    add-int/lit8 v5, v0, -1
    int-to-float v5, v5
  .line 137
    aput v5, p1, v4
    goto :L1
  :L3
    move v5, v3
  :L4
    if-ne v9, v7, :L6
  .line 141
    aput v6, p1, v8
  :L5
    move v5, v2
    goto :L7
  :L6
    if-ne v9, p0, :L7
    add-int/lit8 v5, p0, -1
    int-to-float v5, v5
  .line 144
    aput v5, p1, v8
    goto :L5
  :L7
    add-int/lit8 v4, v4, 2
    goto :L0
  :L8
  .line 130
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
  :L9
  .line 150
    array-length v1, p1
    add-int/lit8 v1, v1, -2
    move v4, v2
  :L10
    if-ltz v1, :L19
    if-eqz v4, :L19
  .line 151
    aget v4, p1, v1
    float-to-int v4, v4
    add-int/lit8 v5, v1, 1
  .line 152
    aget v8, p1, v5
    float-to-int v8, v8
    if-lt v4, v7, :L18
    if-gt v4, v0, :L18
    if-lt v8, v7, :L18
    if-gt v8, p0, :L18
    if-ne v4, v7, :L12
  .line 158
    aput v6, p1, v1
  :L11
    move v4, v2
    goto :L14
  :L12
    if-ne v4, v0, :L13
    add-int/lit8 v4, v0, -1
    int-to-float v4, v4
  .line 161
    aput v4, p1, v1
    goto :L11
  :L13
    move v4, v3
  :L14
    if-ne v8, v7, :L16
  .line 165
    aput v6, p1, v5
  :L15
    move v4, v2
    goto :L17
  :L16
    if-ne v8, p0, :L17
    add-int/lit8 v4, p0, -1
    int-to-float v4, v4
  .line 168
    aput v4, p1, v5
    goto :L15
  :L17
    add-int/lit8 v1, v1, -2
    goto :L10
  :L18
  .line 154
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
  :L19
    return-void
.end method

.method public static getInstance()Lcom/google/zxing/common/GridSampler;
  .registers 1
  .line 55
    sget-object v0, Lcom/google/zxing/common/GridSampler;->gridSampler:Lcom/google/zxing/common/GridSampler;
    return-object v0
.end method

.method public static setGridSampler(Lcom/google/zxing/common/GridSampler;)V
  .registers 1
  .line 48
    sput-object p0, Lcom/google/zxing/common/GridSampler;->gridSampler:Lcom/google/zxing/common/GridSampler;
    return-void
.end method

.method public abstract sampleGrid(Lcom/google/zxing/common/BitMatrix;IIFFFFFFFFFFFFFFFF)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
.end method

.method public abstract sampleGrid(Lcom/google/zxing/common/BitMatrix;IILcom/google/zxing/common/PerspectiveTransform;)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
.end method
