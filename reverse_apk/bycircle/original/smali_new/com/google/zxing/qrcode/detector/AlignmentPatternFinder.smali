.class final Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;
.super Ljava/lang/Object;
.source "AlignmentPatternFinder.java"

.field private final crossCheckStateCount:[I

.field private final height:I

.field private final image:Lcom/google/zxing/common/BitMatrix;

.field private final moduleSize:F

.field private final possibleCenters:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/zxing/qrcode/detector/AlignmentPattern;",
      ">;"
    }
  .end annotation
.end field

.field private final resultPointCallback:Lcom/google/zxing/ResultPointCallback;

.field private final startX:I

.field private final startY:I

.field private final width:I

.method constructor <init>(Lcom/google/zxing/common/BitMatrix;IIIIFLcom/google/zxing/ResultPointCallback;)V
  .registers 9
  .line 68
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 69
    iput-object p1, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
  .line 70
    new-instance p1, Ljava/util/ArrayList;
    const/4 v0, 5
    invoke-direct { p1, v0 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object p1, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->possibleCenters:Ljava/util/List;
  .line 71
    iput p2, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->startX:I
  .line 72
    iput p3, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->startY:I
  .line 73
    iput p4, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->width:I
  .line 74
    iput p5, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->height:I
  .line 75
    iput p6, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->moduleSize:F
    const/4 p1, 3
  .line 76
    new-array p1, p1, [I
    iput-object p1, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->crossCheckStateCount:[I
  .line 77
    iput-object p7, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->resultPointCallback:Lcom/google/zxing/ResultPointCallback;
    return-void
.end method

.method private static centerFromEnd([II)F
  .registers 3
    const/4 v0, 2
  .line 161
    aget v0, p0, v0
    sub-int/2addr p1, v0
    int-to-float p1, p1
    const/4 v0, 1
    aget p0, p0, v0
    int-to-float p0, p0
    const/high16 v0, 16384
    div-float/2addr p0, v0
    sub-float/2addr p1, p0
    return p1
.end method

.method private crossCheckVertical(IIII)F
  .registers 14
  .line 193
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
  .line 195
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v1
  .line 196
    iget-object v2, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->crossCheckStateCount:[I
    const/4 v3, 0
  .line 197
    aput v3, v2, v3
    const/4 v4, 1
  .line 198
    aput v3, v2, v4
    const/4 v5, 2
  .line 199
    aput v3, v2, v5
    move v6, p1
  :L0
    if-ltz v6, :L1
  .line 203
    invoke-virtual { v0, p2, v6 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v7
    if-eqz v7, :L1
    aget v7, v2, v4
    if-gt v7, p3, :L1
    add-int/lit8 v7, v7, 1
  .line 204
    aput v7, v2, v4
    add-int/lit8 v6, v6, -1
    goto :L0
  :L1
    const/high16 v7, 32704
    if-ltz v6, :L11
  .line 208
    aget v8, v2, v4
    if-le v8, p3, :L2
    goto/16 :L11
  :L2
    if-ltz v6, :L3
  .line 211
    invoke-virtual { v0, p2, v6 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v8
    if-nez v8, :L3
    aget v8, v2, v3
    if-gt v8, p3, :L3
    add-int/lit8 v8, v8, 1
  .line 212
    aput v8, v2, v3
    add-int/lit8 v6, v6, -1
    goto :L2
  :L3
  .line 215
    aget v6, v2, v3
    if-le v6, p3, :L4
    return v7
  :L4
    add-int/2addr p1, v4
  :L5
    if-ge p1, v1, :L6
  .line 221
    invoke-virtual { v0, p2, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v6
    if-eqz v6, :L6
    aget v6, v2, v4
    if-gt v6, p3, :L6
    add-int/lit8 v6, v6, 1
  .line 222
    aput v6, v2, v4
    add-int/lit8 p1, p1, 1
    goto :L5
  :L6
    if-eq p1, v1, :L11
  .line 225
    aget v6, v2, v4
    if-le v6, p3, :L7
    goto :L11
  :L7
    if-ge p1, v1, :L8
  .line 228
    invoke-virtual { v0, p2, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v6
    if-nez v6, :L8
    aget v6, v2, v5
    if-gt v6, p3, :L8
    add-int/lit8 v6, v6, 1
  .line 229
    aput v6, v2, v5
    add-int/lit8 p1, p1, 1
    goto :L7
  :L8
  .line 232
    aget p2, v2, v5
    if-le p2, p3, :L9
    return v7
  :L9
  .line 236
    aget p3, v2, v3
    aget v0, v2, v4
    add-int/2addr p3, v0
    add-int/2addr p3, p2
    sub-int/2addr p3, p4
  .line 237
    invoke-static { p3 }, Ljava/lang/Math;->abs(I)I
    move-result p2
    mul-int/lit8 p2, p2, 5
    mul-int/2addr p4, v5
    if-lt p2, p4, :L10
    return v7
  :L10
  .line 241
    invoke-direct { p0, v2 }, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->foundPatternCross([I)Z
    move-result p2
    if-eqz p2, :L11
    invoke-static { v2, p1 }, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->centerFromEnd([II)F
    move-result p1
    return p1
  :L11
    return v7
.end method

.method private foundPatternCross([I)Z
  .registers 7
  .line 170
    iget v0, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->moduleSize:F
    const/high16 v1, 16384
    div-float v1, v0, v1
    const/4 v2, 0
    move v3, v2
  :L0
    const/4 v4, 3
    if-ge v3, v4, :L2
  .line 173
    aget v4, p1, v3
    int-to-float v4, v4
    sub-float v4, v0, v4
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    cmpl-float v4, v4, v1
    if-ltz v4, :L1
    return v2
  :L1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
    const/4 p1, 1
    return p1
.end method

.method private handlePossibleCenter([III)Lcom/google/zxing/qrcode/detector/AlignmentPattern;
  .registers 10
    const/4 v0, 0
  .line 256
    aget v1, p1, v0
    const/4 v2, 1
    aget v3, p1, v2
    add-int/2addr v1, v3
    const/4 v3, 2
    aget v4, p1, v3
    add-int/2addr v1, v4
  .line 257
    invoke-static { p1, p3 }, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->centerFromEnd([II)F
    move-result p3
    float-to-int v4, p3
  .line 258
    aget v5, p1, v2
    mul-int/2addr v5, v3
    invoke-direct { p0, p2, v4, v5, v1 }, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->crossCheckVertical(IIII)F
    move-result p2
  .line 259
    invoke-static { p2 }, Ljava/lang/Float;->isNaN(F)Z
    move-result v1
    if-nez v1, :L2
  .line 260
    aget v0, p1, v0
    aget v1, p1, v2
    add-int/2addr v0, v1
    aget p1, p1, v3
    add-int/2addr v0, p1
    int-to-float p1, v0
    const/high16 v0, 16448
    div-float/2addr p1, v0
  .line 261
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/zxing/qrcode/detector/AlignmentPattern;
  .line 263
    invoke-virtual { v1, p1, p2, p3 }, Lcom/google/zxing/qrcode/detector/AlignmentPattern;->aboutEquals(FFF)Z
    move-result v2
    if-eqz v2, :L0
  .line 264
    invoke-virtual { v1, p2, p3, p1 }, Lcom/google/zxing/qrcode/detector/AlignmentPattern;->combineEstimate(FFF)Lcom/google/zxing/qrcode/detector/AlignmentPattern;
    move-result-object p1
    return-object p1
  :L1
  .line 268
    new-instance v0, Lcom/google/zxing/qrcode/detector/AlignmentPattern;
    invoke-direct { v0, p3, p2, p1 }, Lcom/google/zxing/qrcode/detector/AlignmentPattern;-><init>(FFF)V
  .line 269
    iget-object p1, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { p1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 270
    iget-object p1, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->resultPointCallback:Lcom/google/zxing/ResultPointCallback;
    if-eqz p1, :L2
  .line 271
    invoke-interface { p1, v0 }, Lcom/google/zxing/ResultPointCallback;->foundPossibleResultPoint(Lcom/google/zxing/ResultPoint;)V
  :L2
    const/4 p1, 0
    return-object p1
.end method

.method find()Lcom/google/zxing/qrcode/detector/AlignmentPattern;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 14
  .line 88
    iget v0, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->startX:I
  .line 89
    iget v1, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->height:I
  .line 90
    iget v2, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->width:I
    add-int/2addr v2, v0
  .line 91
    iget v3, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->startY:I
    div-int/lit8 v4, v1, 2
    add-int/2addr v3, v4
    const/4 v4, 3
  .line 94
    new-array v4, v4, [I
    const/4 v5, 0
    move v6, v5
  :L0
    if-ge v6, v1, :L14
    and-int/lit8 v7, v6, 1
    const/4 v8, 2
    if-nez v7, :L1
    add-int/lit8 v7, v6, 1
  .line 97
    div-int/2addr v7, v8
    goto :L2
  :L1
    add-int/lit8 v7, v6, 1
    div-int/2addr v7, v8
    neg-int v7, v7
  :L2
    add-int/2addr v7, v3
  .line 98
    aput v5, v4, v5
    const/4 v9, 1
  .line 99
    aput v5, v4, v9
  .line 100
    aput v5, v4, v8
    move v10, v0
  :L3
    if-ge v10, v2, :L4
  .line 105
    iget-object v11, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v11, v10, v7 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v11
    if-nez v11, :L4
    add-int/lit8 v10, v10, 1
    goto :L3
  :L4
    move v11, v5
  :L5
    if-ge v10, v2, :L12
  .line 110
    iget-object v12, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v12, v10, v7 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v12
    if-eqz v12, :L9
    if-ne v11, v9, :L6
  .line 113
    aget v12, v4, v9
    add-int/2addr v12, v9
    aput v12, v4, v9
    goto :L11
  :L6
    if-ne v11, v8, :L8
  .line 116
    invoke-direct { p0, v4 }, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->foundPatternCross([I)Z
    move-result v11
    if-eqz v11, :L7
  .line 117
    invoke-direct { p0, v4, v7, v10 }, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->handlePossibleCenter([III)Lcom/google/zxing/qrcode/detector/AlignmentPattern;
    move-result-object v11
    if-eqz v11, :L7
    return-object v11
  :L7
  .line 122
    aget v11, v4, v8
    aput v11, v4, v5
  .line 123
    aput v9, v4, v9
  .line 124
    aput v5, v4, v8
    move v11, v9
    goto :L11
  :L8
    add-int/lit8 v11, v11, 1
  .line 127
    aget v12, v4, v11
    add-int/2addr v12, v9
    aput v12, v4, v11
    goto :L11
  :L9
    if-ne v11, v9, :L10
    add-int/lit8 v11, v11, 1
  :L10
  .line 134
    aget v12, v4, v11
    add-int/2addr v12, v9
    aput v12, v4, v11
  :L11
    add-int/lit8 v10, v10, 1
    goto :L5
  :L12
  .line 138
    invoke-direct { p0, v4 }, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->foundPatternCross([I)Z
    move-result v8
    if-eqz v8, :L13
  .line 139
    invoke-direct { p0, v4, v7, v2 }, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->handlePossibleCenter([III)Lcom/google/zxing/qrcode/detector/AlignmentPattern;
    move-result-object v7
    if-eqz v7, :L13
    return-object v7
  :L13
    add-int/lit8 v6, v6, 1
    goto :L0
  :L14
  .line 149
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L15
  .line 150
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/AlignmentPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v0, v5 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/zxing/qrcode/detector/AlignmentPattern;
    return-object v0
  :L15
  .line 153
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
.end method
