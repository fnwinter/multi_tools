.class public final Lcom/google/zxing/datamatrix/detector/Detector;
.super Ljava/lang/Object;
.source "Detector.java"

.field private final image:Lcom/google/zxing/common/BitMatrix;

.field private final rectangleDetector:Lcom/google/zxing/common/detector/WhiteRectangleDetector;

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 3
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 38
    iput-object p1, p0, Lcom/google/zxing/datamatrix/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
  .line 39
    new-instance v0, Lcom/google/zxing/common/detector/WhiteRectangleDetector;
    invoke-direct { v0, p1 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;-><init>(Lcom/google/zxing/common/BitMatrix;)V
    iput-object v0, p0, Lcom/google/zxing/datamatrix/detector/Detector;->rectangleDetector:Lcom/google/zxing/common/detector/WhiteRectangleDetector;
    return-void
.end method

.method private correctTopRight([Lcom/google/zxing/ResultPoint;)Lcom/google/zxing/ResultPoint;
  .registers 14
    const/4 v0, 0
  .line 207
    aget-object v0, p1, v0
    const/4 v1, 1
  .line 208
    aget-object v2, p1, v1
    const/4 v3, 2
  .line 209
    aget-object v3, p1, v3
    const/4 v4, 3
  .line 210
    aget-object p1, p1, v4
  .line 213
    invoke-direct { p0, v0, p1 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v4
  .line 214
    invoke-direct { p0, v2, p1 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v5
    add-int/2addr v5, v1
    mul-int/lit8 v5, v5, 4
  .line 215
    invoke-static { v0, v2, v5 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object v5
    add-int/2addr v4, v1
    mul-int/lit8 v4, v4, 4
  .line 216
    invoke-static { v3, v2, v4 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object v4
  .line 218
    invoke-direct { p0, v5, p1 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v6
  .line 219
    invoke-direct { p0, v4, p1 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v7
  .line 221
    new-instance v8, Lcom/google/zxing/ResultPoint;
  .line 222
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v9
    invoke-virtual { v3 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v10
    invoke-virtual { v2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v11
    sub-float/2addr v10, v11
    add-int/2addr v6, v1
    int-to-float v6, v6
    div-float/2addr v10, v6
    add-float/2addr v9, v10
  .line 223
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v10
    invoke-virtual { v3 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v3
    invoke-virtual { v2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v11
    sub-float/2addr v3, v11
    div-float/2addr v3, v6
    add-float/2addr v10, v3
    invoke-direct { v8, v9, v10 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
  .line 224
    new-instance v3, Lcom/google/zxing/ResultPoint;
  .line 225
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v6
    invoke-virtual { v0 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v9
    invoke-virtual { v2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v10
    sub-float/2addr v9, v10
    add-int/2addr v7, v1
    int-to-float v1, v7
    div-float/2addr v9, v1
    add-float/2addr v6, v9
  .line 226
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p1
    invoke-virtual { v0 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v0
    invoke-virtual { v2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v2
    sub-float/2addr v0, v2
    div-float/2addr v0, v1
    add-float/2addr p1, v0
    invoke-direct { v3, v6, p1 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
  .line 228
    invoke-direct { p0, v8 }, Lcom/google/zxing/datamatrix/detector/Detector;->isValid(Lcom/google/zxing/ResultPoint;)Z
    move-result p1
    if-nez p1, :L1
  .line 229
    invoke-direct { p0, v3 }, Lcom/google/zxing/datamatrix/detector/Detector;->isValid(Lcom/google/zxing/ResultPoint;)Z
    move-result p1
    if-eqz p1, :L0
    return-object v3
  :L0
    const/4 p1, 0
    return-object p1
  :L1
  .line 234
    invoke-direct { p0, v3 }, Lcom/google/zxing/datamatrix/detector/Detector;->isValid(Lcom/google/zxing/ResultPoint;)Z
    move-result p1
    if-nez p1, :L2
    return-object v8
  :L2
  .line 238
    invoke-direct { p0, v5, v8 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result p1
    invoke-direct { p0, v4, v8 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v0
    add-int/2addr p1, v0
  .line 239
    invoke-direct { p0, v5, v3 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v0
    invoke-direct { p0, v4, v3 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v1
    add-int/2addr v0, v1
    if-le p1, v0, :L3
    return-object v8
  :L3
    return-object v3
.end method

.method private detectSolid1([Lcom/google/zxing/ResultPoint;)[Lcom/google/zxing/ResultPoint;
  .registers 14
    const/4 v0, 0
  .line 121
    aget-object v1, p1, v0
    const/4 v2, 1
  .line 122
    aget-object v3, p1, v2
    const/4 v4, 3
  .line 123
    aget-object v5, p1, v4
    const/4 v6, 2
  .line 124
    aget-object p1, p1, v6
  .line 126
    invoke-direct { p0, v1, v3 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v7
  .line 127
    invoke-direct { p0, v3, v5 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v8
  .line 128
    invoke-direct { p0, v5, p1 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v9
  .line 129
    invoke-direct { p0, p1, v1 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v10
    const/4 v11, 4
  .line 135
    new-array v11, v11, [Lcom/google/zxing/ResultPoint;
    aput-object p1, v11, v0
    aput-object v1, v11, v2
    aput-object v3, v11, v6
    aput-object v5, v11, v4
    if-le v7, v8, :L0
  .line 138
    aput-object v1, v11, v0
  .line 139
    aput-object v3, v11, v2
  .line 140
    aput-object v5, v11, v6
  .line 141
    aput-object p1, v11, v4
    move v7, v8
  :L0
    if-le v7, v9, :L1
  .line 145
    aput-object v3, v11, v0
  .line 146
    aput-object v5, v11, v2
  .line 147
    aput-object p1, v11, v6
  .line 148
    aput-object v1, v11, v4
    goto :L2
  :L1
    move v9, v7
  :L2
    if-le v9, v10, :L3
  .line 151
    aput-object v5, v11, v0
  .line 152
    aput-object p1, v11, v2
  .line 153
    aput-object v1, v11, v6
  .line 154
    aput-object v3, v11, v4
  :L3
    return-object v11
.end method

.method private detectSolid2([Lcom/google/zxing/ResultPoint;)[Lcom/google/zxing/ResultPoint;
  .registers 12
    const/4 v0, 0
  .line 167
    aget-object v1, p1, v0
    const/4 v2, 1
  .line 168
    aget-object v3, p1, v2
    const/4 v4, 2
  .line 169
    aget-object v5, p1, v4
    const/4 v6, 3
  .line 170
    aget-object v7, p1, v6
  .line 174
    invoke-direct { p0, v1, v7 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v8
    add-int/2addr v8, v2
    mul-int/lit8 v8, v8, 4
  .line 175
    invoke-static { v3, v5, v8 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object v9
  .line 176
    invoke-static { v5, v3, v8 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object v8
  .line 177
    invoke-direct { p0, v9, v1 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v9
  .line 178
    invoke-direct { p0, v8, v7 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v8
    if-ge v9, v8, :L0
  .line 185
    aput-object v1, p1, v0
  .line 186
    aput-object v3, p1, v2
  .line 187
    aput-object v5, p1, v4
  .line 188
    aput-object v7, p1, v6
    goto :L1
  :L0
  .line 191
    aput-object v3, p1, v0
  .line 192
    aput-object v5, p1, v2
  .line 193
    aput-object v7, p1, v4
  .line 194
    aput-object v1, p1, v6
  :L1
    return-object p1
.end method

.method private isValid(Lcom/google/zxing/ResultPoint;)Z
  .registers 6
  .line 304
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-ltz v0, :L0
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    iget-object v2, p0, Lcom/google/zxing/datamatrix/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v2 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v2
    const/4 v3, 1
    sub-int/2addr v2, v3
    int-to-float v2, v2
    cmpg-float v0, v0, v2
    if-gtz v0, :L0
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v0
    cmpl-float v0, v0, v1
    if-lez v0, :L0
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p1
    iget-object v0, p0, Lcom/google/zxing/datamatrix/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v0
    sub-int/2addr v0, v3
    int-to-float v0, v0
    cmpg-float p1, p1, v0
    if-gtz p1, :L0
    goto :L1
  :L0
    const/4 v3, 0
  :L1
    return v3
.end method

.method private static moveAway(Lcom/google/zxing/ResultPoint;FF)Lcom/google/zxing/ResultPoint;
  .registers 5
  .line 97
    invoke-virtual { p0 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
  .line 98
    invoke-virtual { p0 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p0
    cmpg-float p1, v0, p1
    const/high16 v1, 16256
    if-gez p1, :L0
    sub-float/2addr v0, v1
    goto :L1
  :L0
    add-float/2addr v0, v1
  :L1
    cmpg-float p1, p0, p2
    if-gez p1, :L2
    sub-float/2addr p0, v1
    goto :L3
  :L2
    add-float/2addr p0, v1
  :L3
  .line 112
    new-instance p1, Lcom/google/zxing/ResultPoint;
    invoke-direct { p1, v0, p0 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object p1
.end method

.method private static sampleGrid(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;II)Lcom/google/zxing/common/BitMatrix;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 27
    move-object/from16 v1, p0
    move/from16 v2, p5
    move/from16 v3, p6
  .line 315
    invoke-static { }, Lcom/google/zxing/common/GridSampler;->getInstance()Lcom/google/zxing/common/GridSampler;
    move-result-object v0
    move/from16 v4, p5
    int-to-float v4, v4
    const/high16 v5, 16128
    sub-float v6, v4, v5
    move v8, v6
    move/from16 v4, p6
    int-to-float v4, v4
    sub-float v11, v4, v5
    move v9, v11
  .line 328
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v12
  .line 329
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v13
  .line 330
    invoke-virtual/range { p4 .. p4 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v14
  .line 331
    invoke-virtual/range { p4 .. p4 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v15
  .line 332
    invoke-virtual/range { p3 .. p3 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v16
  .line 333
    invoke-virtual/range { p3 .. p3 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v17
  .line 334
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v18
  .line 335
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v19
    const/high16 v4, 16128
    const/high16 v7, 16128
    const/high16 v10, 16128
  .line 317
    invoke-virtual/range { v0 .. v19 }, Lcom/google/zxing/common/GridSampler;->sampleGrid(Lcom/google/zxing/common/BitMatrix;IIFFFFFFFFFFFFFFFF)Lcom/google/zxing/common/BitMatrix;
    move-result-object v0
    return-object v0
.end method

.method private static shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
  .registers 5
  .line 91
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    invoke-virtual { p0 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v1
    sub-float/2addr v0, v1
    add-int/lit8 p2, p2, 1
    int-to-float p2, p2
    div-float/2addr v0, p2
  .line 92
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p1
    invoke-virtual { p0 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v1
    sub-float/2addr p1, v1
    div-float/2addr p1, p2
  .line 93
    new-instance p2, Lcom/google/zxing/ResultPoint;
    invoke-virtual { p0 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v1
    add-float/2addr v1, v0
    invoke-virtual { p0 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result p0
    add-float/2addr p0, p1
    invoke-direct { p2, v1, p0 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    return-object p2
.end method

.method private shiftToModuleCenter([Lcom/google/zxing/ResultPoint;)[Lcom/google/zxing/ResultPoint;
  .registers 16
    const/4 v0, 0
  .line 255
    aget-object v1, p1, v0
    const/4 v2, 1
  .line 256
    aget-object v3, p1, v2
    const/4 v4, 2
  .line 257
    aget-object v5, p1, v4
    const/4 v6, 3
  .line 258
    aget-object p1, p1, v6
  .line 261
    invoke-direct { p0, v1, p1 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v7
    add-int/2addr v7, v2
  .line 262
    invoke-direct { p0, v5, p1 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v8
    add-int/2addr v8, v2
    const/4 v9, 4
    mul-int/2addr v8, v9
  .line 265
    invoke-static { v1, v3, v8 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object v8
    mul-int/2addr v7, v9
  .line 266
    invoke-static { v5, v3, v7 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object v7
  .line 269
    invoke-direct { p0, v8, p1 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v8
    add-int/lit8 v10, v8, 1
  .line 270
    invoke-direct { p0, v7, p1 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v7
    add-int/lit8 v11, v7, 1
    and-int/lit8 v12, v10, 1
    if-ne v12, v2, :L0
    add-int/lit8 v10, v8, 2
  :L0
    and-int/lit8 v8, v11, 1
    if-ne v8, v2, :L1
    add-int/lit8 v11, v7, 2
  :L1
  .line 280
    invoke-virtual { v1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v7
    invoke-virtual { v3 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v8
    add-float/2addr v7, v8
    invoke-virtual { v5 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v8
    add-float/2addr v7, v8
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v8
    add-float/2addr v7, v8
    const/high16 v8, 16512
    div-float/2addr v7, v8
  .line 281
    invoke-virtual { v1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v12
    invoke-virtual { v3 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v13
    add-float/2addr v12, v13
    invoke-virtual { v5 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v13
    add-float/2addr v12, v13
    invoke-virtual { p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v13
    add-float/2addr v12, v13
    div-float/2addr v12, v8
  .line 282
    invoke-static { v1, v7, v12 }, Lcom/google/zxing/datamatrix/detector/Detector;->moveAway(Lcom/google/zxing/ResultPoint;FF)Lcom/google/zxing/ResultPoint;
    move-result-object v1
  .line 283
    invoke-static { v3, v7, v12 }, Lcom/google/zxing/datamatrix/detector/Detector;->moveAway(Lcom/google/zxing/ResultPoint;FF)Lcom/google/zxing/ResultPoint;
    move-result-object v3
  .line 284
    invoke-static { v5, v7, v12 }, Lcom/google/zxing/datamatrix/detector/Detector;->moveAway(Lcom/google/zxing/ResultPoint;FF)Lcom/google/zxing/ResultPoint;
    move-result-object v5
  .line 285
    invoke-static { p1, v7, v12 }, Lcom/google/zxing/datamatrix/detector/Detector;->moveAway(Lcom/google/zxing/ResultPoint;FF)Lcom/google/zxing/ResultPoint;
    move-result-object p1
    mul-int/2addr v11, v9
  .line 291
    invoke-static { v1, v3, v11 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object v7
    mul-int/2addr v10, v9
  .line 292
    invoke-static { v7, p1, v10 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object v7
  .line 293
    invoke-static { v3, v1, v11 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object v8
  .line 294
    invoke-static { v8, v5, v10 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object v8
  .line 295
    invoke-static { v5, p1, v11 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object v12
  .line 296
    invoke-static { v12, v3, v10 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object v3
  .line 297
    invoke-static { p1, v5, v11 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object p1
  .line 298
    invoke-static { p1, v1, v10 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftPoint(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;I)Lcom/google/zxing/ResultPoint;
    move-result-object p1
  .line 300
    new-array v1, v9, [Lcom/google/zxing/ResultPoint;
    aput-object v7, v1, v0
    aput-object v8, v1, v2
    aput-object v3, v1, v4
    aput-object p1, v1, v6
    return-object v1
.end method

.method private transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
  .registers 21
    move-object/from16 v0, p0
  .line 343
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v1
    float-to-int v1, v1
  .line 344
    invoke-virtual/range { p1 .. p1 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v2
    float-to-int v2, v2
  .line 345
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v3
    float-to-int v3, v3
  .line 346
    iget-object v4, v0, Lcom/google/zxing/datamatrix/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v4 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v4
    const/4 v5, 1
    sub-int/2addr v4, v5
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v6
    float-to-int v6, v6
    invoke-static { v4, v6 }, Ljava/lang/Math;->min(II)I
    move-result v4
    sub-int v6, v4, v2
  .line 348
    invoke-static { v6 }, Ljava/lang/Math;->abs(I)I
    move-result v6
    sub-int v7, v3, v1
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v7
    const/4 v8, 0
    if-le v6, v7, :L0
    move v6, v5
    goto :L1
  :L0
    move v6, v8
  :L1
    if-eqz v6, :L2
    move/from16 v16, v2
    move v2, v1
    move/from16 v1, v16
    move/from16 v17, v4
    move v4, v3
    move/from16 v3, v17
  :L2
    sub-int v7, v3, v1
  .line 358
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v7
    sub-int v9, v4, v2
  .line 359
    invoke-static { v9 }, Ljava/lang/Math;->abs(I)I
    move-result v9
    neg-int v10, v7
  .line 360
    div-int/lit8 v10, v10, 2
    const/4 v11, -1
    if-ge v2, v4, :L3
    move v12, v5
    goto :L4
  :L3
    move v12, v11
  :L4
    if-ge v1, v3, :L5
    goto :L6
  :L5
    move v5, v11
  :L6
  .line 364
    iget-object v11, v0, Lcom/google/zxing/datamatrix/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    if-eqz v6, :L7
    move v13, v2
    goto :L8
  :L7
    move v13, v1
  :L8
    if-eqz v6, :L9
    move v14, v1
    goto :L10
  :L9
    move v14, v2
  :L10
    invoke-virtual { v11, v13, v14 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v11
  :L11
    if-eq v1, v3, :L19
  .line 366
    iget-object v13, v0, Lcom/google/zxing/datamatrix/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    if-eqz v6, :L12
    move v14, v2
    goto :L13
  :L12
    move v14, v1
  :L13
    if-eqz v6, :L14
    move v15, v1
    goto :L15
  :L14
    move v15, v2
  :L15
    invoke-virtual { v13, v14, v15 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v13
    if-eq v13, v11, :L16
    add-int/lit8 v8, v8, 1
    move v11, v13
  :L16
    add-int/2addr v10, v9
    if-lez v10, :L18
    if-ne v2, v4, :L17
    goto :L19
  :L17
    add-int/2addr v2, v12
    sub-int/2addr v10, v7
  :L18
    add-int/2addr v1, v5
    goto :L11
  :L19
    return v8
.end method

.method public detect()Lcom/google/zxing/common/DetectorResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 16
  .line 50
    iget-object v0, p0, Lcom/google/zxing/datamatrix/detector/Detector;->rectangleDetector:Lcom/google/zxing/common/detector/WhiteRectangleDetector;
    invoke-virtual { v0 }, Lcom/google/zxing/common/detector/WhiteRectangleDetector;->detect()[Lcom/google/zxing/ResultPoint;
    move-result-object v0
  .line 52
    invoke-direct { p0, v0 }, Lcom/google/zxing/datamatrix/detector/Detector;->detectSolid1([Lcom/google/zxing/ResultPoint;)[Lcom/google/zxing/ResultPoint;
    move-result-object v0
  .line 53
    invoke-direct { p0, v0 }, Lcom/google/zxing/datamatrix/detector/Detector;->detectSolid2([Lcom/google/zxing/ResultPoint;)[Lcom/google/zxing/ResultPoint;
    move-result-object v0
  .line 54
    invoke-direct { p0, v0 }, Lcom/google/zxing/datamatrix/detector/Detector;->correctTopRight([Lcom/google/zxing/ResultPoint;)Lcom/google/zxing/ResultPoint;
    move-result-object v1
    const/4 v2, 3
    aput-object v1, v0, v2
    if-eqz v1, :L4
  .line 58
    invoke-direct { p0, v0 }, Lcom/google/zxing/datamatrix/detector/Detector;->shiftToModuleCenter([Lcom/google/zxing/ResultPoint;)[Lcom/google/zxing/ResultPoint;
    move-result-object v0
    const/4 v1, 0
  .line 60
    aget-object v10, v0, v1
    const/4 v11, 1
  .line 61
    aget-object v12, v0, v11
    const/4 v13, 2
  .line 62
    aget-object v14, v0, v13
  .line 63
    aget-object v0, v0, v2
  .line 65
    invoke-direct { p0, v10, v0 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v3
    add-int/lit8 v4, v3, 1
  .line 66
    invoke-direct { p0, v14, v0 }, Lcom/google/zxing/datamatrix/detector/Detector;->transitionsBetween(Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;)I
    move-result v5
    add-int/lit8 v6, v5, 1
    and-int/lit8 v7, v4, 1
    if-ne v7, v11, :L0
    add-int/lit8 v4, v3, 2
  :L0
    and-int/lit8 v3, v6, 1
    if-ne v3, v11, :L1
    add-int/lit8 v6, v5, 2
  :L1
    mul-int/lit8 v3, v4, 4
    mul-int/lit8 v5, v6, 6
    if-ge v3, v5, :L2
    mul-int/lit8 v3, v6, 4
    mul-int/lit8 v5, v4, 6
    if-ge v3, v5, :L2
  .line 76
    invoke-static { v4, v6 }, Ljava/lang/Math;->max(II)I
    move-result v3
    move v8, v3
    move v9, v8
    goto :L3
  :L2
    move v8, v4
    move v9, v6
  :L3
  .line 79
    iget-object v3, p0, Lcom/google/zxing/datamatrix/detector/Detector;->image:Lcom/google/zxing/common/BitMatrix;
    move-object v4, v10
    move-object v5, v12
    move-object v6, v14
    move-object v7, v0
    invoke-static/range { v3 .. v9 }, Lcom/google/zxing/datamatrix/detector/Detector;->sampleGrid(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;Lcom/google/zxing/ResultPoint;II)Lcom/google/zxing/common/BitMatrix;
    move-result-object v3
  .line 87
    new-instance v4, Lcom/google/zxing/common/DetectorResult;
    const/4 v5, 4
    new-array v5, v5, [Lcom/google/zxing/ResultPoint;
    aput-object v10, v5, v1
    aput-object v12, v5, v11
    aput-object v14, v5, v13
    aput-object v0, v5, v2
    invoke-direct { v4, v3, v5 }, Lcom/google/zxing/common/DetectorResult;-><init>(Lcom/google/zxing/common/BitMatrix;[Lcom/google/zxing/ResultPoint;)V
    return-object v4
  :L4
  .line 56
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
.end method
