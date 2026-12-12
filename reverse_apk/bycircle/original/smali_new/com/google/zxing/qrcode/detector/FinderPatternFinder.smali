.class public Lcom/google/zxing/qrcode/detector/FinderPatternFinder;
.super Ljava/lang/Object;
.source "FinderPatternFinder.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/qrcode/detector/FinderPatternFinder$EstimatedModuleComparator;
  }
.end annotation

.field private final static CENTER_QUORUM:I = 2

.field protected final static MAX_MODULES:I = 97

.field protected final static MIN_SKIP:I = 3

.field private final static moduleComparator:Lcom/google/zxing/qrcode/detector/FinderPatternFinder$EstimatedModuleComparator;

.field private final crossCheckStateCount:[I

.field private hasSkipped:Z

.field private final image:Lcom/google/zxing/common/BitMatrix;

.field private final possibleCenters:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/zxing/qrcode/detector/FinderPattern;",
      ">;"
    }
  .end annotation
.end field

.field private final resultPointCallback:Lcom/google/zxing/ResultPointCallback;

.method static constructor <clinit>()V
  .registers 2
  .line 45
    new-instance v0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder$EstimatedModuleComparator;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder$EstimatedModuleComparator;-><init>(Lcom/google/zxing/qrcode/detector/FinderPatternFinder$1;)V
    sput-object v0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->moduleComparator:Lcom/google/zxing/qrcode/detector/FinderPatternFinder$EstimatedModuleComparator;
    return-void
.end method

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;)V
  .registers 3
    const/4 v0, 0
  .line 61
    invoke-direct { p0, p1, v0 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;-><init>(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPointCallback;)V
    return-void
.end method

.method public constructor <init>(Lcom/google/zxing/common/BitMatrix;Lcom/google/zxing/ResultPointCallback;)V
  .registers 3
  .line 64
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 65
    iput-object p1, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
  .line 66
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    iput-object p1, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    const/4 p1, 5
  .line 67
    new-array p1, p1, [I
    iput-object p1, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->crossCheckStateCount:[I
  .line 68
    iput-object p2, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->resultPointCallback:Lcom/google/zxing/ResultPointCallback;
    return-void
.end method

.method private static centerFromEnd([II)F
  .registers 3
    const/4 v0, 4
  .line 177
    aget v0, p0, v0
    sub-int/2addr p1, v0
    const/4 v0, 3
    aget v0, p0, v0
    sub-int/2addr p1, v0
    int-to-float p1, p1
    const/4 v0, 2
    aget p0, p0, v0
    int-to-float p0, p0
    const/high16 v0, 16384
    div-float/2addr p0, v0
    sub-float/2addr p1, p0
    return p1
.end method

.method private crossCheckDiagonal(II)Z
  .registers 13
  .line 273
    invoke-direct { p0 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->getCrossCheckStateCount()[I
    move-result-object v0
    const/4 v1, 0
    move v2, v1
  :L0
    const/4 v3, 2
    const/4 v4, 1
    if-lt p1, v2, :L1
    if-lt p2, v2, :L1
  .line 277
    iget-object v5, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    sub-int v6, p2, v2
    sub-int v7, p1, v2
    invoke-virtual { v5, v6, v7 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v5
    if-eqz v5, :L1
  .line 278
    aget v5, v0, v3
    add-int/2addr v5, v4
    aput v5, v0, v3
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 281
    aget v5, v0, v3
    if-nez v5, :L2
    return v1
  :L2
    if-lt p1, v2, :L3
    if-lt p2, v2, :L3
  .line 286
    iget-object v5, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    sub-int v6, p2, v2
    sub-int v7, p1, v2
    invoke-virtual { v5, v6, v7 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v5
    if-nez v5, :L3
  .line 287
    aget v5, v0, v4
    add-int/2addr v5, v4
    aput v5, v0, v4
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
  .line 290
    aget v5, v0, v4
    if-nez v5, :L4
    return v1
  :L4
    if-lt p1, v2, :L5
    if-lt p2, v2, :L5
  .line 295
    iget-object v5, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    sub-int v6, p2, v2
    sub-int v7, p1, v2
    invoke-virtual { v5, v6, v7 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v5
    if-eqz v5, :L5
  .line 296
    aget v5, v0, v1
    add-int/2addr v5, v4
    aput v5, v0, v1
    add-int/lit8 v2, v2, 1
    goto :L4
  :L5
  .line 299
    aget v2, v0, v1
    if-nez v2, :L6
    return v1
  :L6
  .line 303
    iget-object v2, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v2 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v2
  .line 304
    iget-object v5, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v5 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v5
    move v6, v4
  :L7
    add-int v7, p1, v6
    if-ge v7, v2, :L8
    add-int v8, p2, v6
    if-ge v8, v5, :L8
  .line 308
    iget-object v9, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v9, v8, v7 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v7
    if-eqz v7, :L8
  .line 309
    aget v7, v0, v3
    add-int/2addr v7, v4
    aput v7, v0, v3
    add-int/lit8 v6, v6, 1
    goto :L7
  :L8
    add-int v3, p1, v6
    const/4 v7, 3
    if-ge v3, v2, :L9
    add-int v8, p2, v6
    if-ge v8, v5, :L9
  .line 313
    iget-object v9, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v9, v8, v3 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v3
    if-nez v3, :L9
  .line 314
    aget v3, v0, v7
    add-int/2addr v3, v4
    aput v3, v0, v7
    add-int/lit8 v6, v6, 1
    goto :L8
  :L9
  .line 317
    aget v3, v0, v7
    if-nez v3, :L10
    return v1
  :L10
    add-int v3, p1, v6
    const/4 v7, 4
    if-ge v3, v2, :L11
    add-int v8, p2, v6
    if-ge v8, v5, :L11
  .line 321
    iget-object v9, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v9, v8, v3 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v3
    if-eqz v3, :L11
  .line 322
    aget v3, v0, v7
    add-int/2addr v3, v4
    aput v3, v0, v7
    add-int/lit8 v6, v6, 1
    goto :L10
  :L11
  .line 325
    aget p1, v0, v7
    if-nez p1, :L12
    return v1
  :L12
  .line 329
    invoke-static { v0 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->foundPatternDiagonal([I)Z
    move-result p1
    return p1
.end method

.method private crossCheckHorizontal(IIII)F
  .registers 15
  .line 417
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
  .line 419
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v1
  .line 420
    invoke-direct { p0 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->getCrossCheckStateCount()[I
    move-result-object v2
    move v3, p1
  :L0
    const/4 v4, 2
    const/4 v5, 1
    if-ltz v3, :L1
  .line 423
    invoke-virtual { v0, v3, p2 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v6
    if-eqz v6, :L1
  .line 424
    aget v6, v2, v4
    add-int/2addr v6, v5
    aput v6, v2, v4
    add-int/lit8 v3, v3, -1
    goto :L0
  :L1
    const/high16 v6, 32704
    if-gez v3, :L2
    return v6
  :L2
    if-ltz v3, :L3
  .line 430
    invoke-virtual { v0, v3, p2 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v7
    if-nez v7, :L3
    aget v7, v2, v5
    if-gt v7, p3, :L3
    add-int/lit8 v7, v7, 1
  .line 431
    aput v7, v2, v5
    add-int/lit8 v3, v3, -1
    goto :L2
  :L3
    if-ltz v3, :L15
  .line 434
    aget v7, v2, v5
    if-le v7, p3, :L4
    goto/16 :L15
  :L4
    const/4 v7, 0
    if-ltz v3, :L5
  .line 437
    invoke-virtual { v0, v3, p2 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v8
    if-eqz v8, :L5
    aget v8, v2, v7
    if-gt v8, p3, :L5
    add-int/lit8 v8, v8, 1
  .line 438
    aput v8, v2, v7
    add-int/lit8 v3, v3, -1
    goto :L4
  :L5
  .line 441
    aget v3, v2, v7
    if-le v3, p3, :L6
    return v6
  :L6
    add-int/2addr p1, v5
  :L7
    if-ge p1, v1, :L8
  .line 446
    invoke-virtual { v0, p1, p2 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v3
    if-eqz v3, :L8
  .line 447
    aget v3, v2, v4
    add-int/2addr v3, v5
    aput v3, v2, v4
    add-int/lit8 p1, p1, 1
    goto :L7
  :L8
    if-ne p1, v1, :L9
    return v6
  :L9
    const/4 v3, 3
    if-ge p1, v1, :L10
  .line 453
    invoke-virtual { v0, p1, p2 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v8
    if-nez v8, :L10
    aget v8, v2, v3
    if-ge v8, p3, :L10
    add-int/lit8 v8, v8, 1
  .line 454
    aput v8, v2, v3
    add-int/lit8 p1, p1, 1
    goto :L9
  :L10
    if-eq p1, v1, :L15
  .line 457
    aget v8, v2, v3
    if-lt v8, p3, :L11
    goto :L15
  :L11
    const/4 v8, 4
    if-ge p1, v1, :L12
  .line 460
    invoke-virtual { v0, p1, p2 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v9
    if-eqz v9, :L12
    aget v9, v2, v8
    if-ge v9, p3, :L12
    add-int/lit8 v9, v9, 1
  .line 461
    aput v9, v2, v8
    add-int/lit8 p1, p1, 1
    goto :L11
  :L12
  .line 464
    aget p2, v2, v8
    if-lt p2, p3, :L13
    return v6
  :L13
  .line 470
    aget p3, v2, v7
    aget v0, v2, v5
    add-int/2addr p3, v0
    aget v0, v2, v4
    add-int/2addr p3, v0
    aget v0, v2, v3
    add-int/2addr p3, v0
    add-int/2addr p3, p2
    sub-int/2addr p3, p4
  .line 472
    invoke-static { p3 }, Ljava/lang/Math;->abs(I)I
    move-result p2
    mul-int/lit8 p2, p2, 5
    if-lt p2, p4, :L14
    return v6
  :L14
  .line 476
    invoke-static { v2 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->foundPatternCross([I)Z
    move-result p2
    if-eqz p2, :L15
    invoke-static { v2, p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->centerFromEnd([II)F
    move-result p1
    return p1
  :L15
    return v6
.end method

.method private crossCheckVertical(IIII)F
  .registers 15
  .line 345
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
  .line 347
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v1
  .line 348
    invoke-direct { p0 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->getCrossCheckStateCount()[I
    move-result-object v2
    move v3, p1
  :L0
    const/4 v4, 2
    const/4 v5, 1
    if-ltz v3, :L1
  .line 352
    invoke-virtual { v0, p2, v3 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v6
    if-eqz v6, :L1
  .line 353
    aget v6, v2, v4
    add-int/2addr v6, v5
    aput v6, v2, v4
    add-int/lit8 v3, v3, -1
    goto :L0
  :L1
    const/high16 v6, 32704
    if-gez v3, :L2
    return v6
  :L2
    if-ltz v3, :L3
  .line 359
    invoke-virtual { v0, p2, v3 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v7
    if-nez v7, :L3
    aget v7, v2, v5
    if-gt v7, p3, :L3
    add-int/lit8 v7, v7, 1
  .line 360
    aput v7, v2, v5
    add-int/lit8 v3, v3, -1
    goto :L2
  :L3
    if-ltz v3, :L15
  .line 364
    aget v7, v2, v5
    if-le v7, p3, :L4
    goto/16 :L15
  :L4
    const/4 v7, 0
    if-ltz v3, :L5
  .line 367
    invoke-virtual { v0, p2, v3 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v8
    if-eqz v8, :L5
    aget v8, v2, v7
    if-gt v8, p3, :L5
    add-int/lit8 v8, v8, 1
  .line 368
    aput v8, v2, v7
    add-int/lit8 v3, v3, -1
    goto :L4
  :L5
  .line 371
    aget v3, v2, v7
    if-le v3, p3, :L6
    return v6
  :L6
    add-int/2addr p1, v5
  :L7
    if-ge p1, v1, :L8
  .line 377
    invoke-virtual { v0, p2, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v3
    if-eqz v3, :L8
  .line 378
    aget v3, v2, v4
    add-int/2addr v3, v5
    aput v3, v2, v4
    add-int/lit8 p1, p1, 1
    goto :L7
  :L8
    if-ne p1, v1, :L9
    return v6
  :L9
    const/4 v3, 3
    if-ge p1, v1, :L10
  .line 384
    invoke-virtual { v0, p2, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v8
    if-nez v8, :L10
    aget v8, v2, v3
    if-ge v8, p3, :L10
    add-int/lit8 v8, v8, 1
  .line 385
    aput v8, v2, v3
    add-int/lit8 p1, p1, 1
    goto :L9
  :L10
    if-eq p1, v1, :L15
  .line 388
    aget v8, v2, v3
    if-lt v8, p3, :L11
    goto :L15
  :L11
    const/4 v8, 4
    if-ge p1, v1, :L12
  .line 391
    invoke-virtual { v0, p2, p1 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v9
    if-eqz v9, :L12
    aget v9, v2, v8
    if-ge v9, p3, :L12
    add-int/lit8 v9, v9, 1
  .line 392
    aput v9, v2, v8
    add-int/lit8 p1, p1, 1
    goto :L11
  :L12
  .line 395
    aget p2, v2, v8
    if-lt p2, p3, :L13
    return v6
  :L13
  .line 401
    aget p3, v2, v7
    aget v0, v2, v5
    add-int/2addr p3, v0
    aget v0, v2, v4
    add-int/2addr p3, v0
    aget v0, v2, v3
    add-int/2addr p3, v0
    add-int/2addr p3, p2
    sub-int/2addr p3, p4
  .line 403
    invoke-static { p3 }, Ljava/lang/Math;->abs(I)I
    move-result p2
    mul-int/lit8 p2, p2, 5
    mul-int/2addr p4, v4
    if-lt p2, p4, :L14
    return v6
  :L14
  .line 407
    invoke-static { v2 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->foundPatternCross([I)Z
    move-result p2
    if-eqz p2, :L15
    invoke-static { v2, p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->centerFromEnd([II)F
    move-result p1
    return p1
  :L15
    return v6
.end method

.method protected static doClearCounts([I)V
  .registers 2
    const/4 v0, 0
  .line 252
    invoke-static { p0, v0 }, Ljava/util/Arrays;->fill([II)V
    return-void
.end method

.method protected static doShiftCounts2([I)V
  .registers 7
    const/4 v0, 2
  .line 256
    aget v1, p0, v0
    const/4 v2, 0
    aput v1, p0, v2
    const/4 v1, 3
  .line 257
    aget v3, p0, v1
    const/4 v4, 1
    aput v3, p0, v4
    const/4 v3, 4
  .line 258
    aget v5, p0, v3
    aput v5, p0, v0
  .line 259
    aput v4, p0, v1
  .line 260
    aput v2, p0, v3
    return-void
.end method

.method private findRowSkip()I
  .registers 8
  .line 550
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v1, 0
    const/4 v2, 1
    if-gt v0, v2, :L0
    return v1
  :L0
  .line 555
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v3, 0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/google/zxing/qrcode/detector/FinderPattern;
  .line 556
    invoke-virtual { v4 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getCount()I
    move-result v5
    const/4 v6, 2
    if-lt v5, v6, :L1
    if-nez v3, :L2
    move-object v3, v4
    goto :L1
  :L2
  .line 565
    iput-boolean v2, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->hasSkipped:Z
  .line 566
    invoke-virtual { v3 }, Lcom/google/zxing/ResultPoint;->getX()F
    move-result v0
    invoke-virtual { v4 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getX()F
    move-result v1
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 567
    invoke-virtual { v3 }, Lcom/google/zxing/ResultPoint;->getY()F
    move-result v1
    invoke-virtual { v4 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getY()F
    move-result v2
    sub-float/2addr v1, v2
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
    sub-float/2addr v0, v1
    float-to-int v0, v0
    div-int/2addr v0, v6
    return v0
  :L3
    return v1
.end method

.method protected static foundPatternCross([I)Z
  .registers 8
    const/4 v0, 0
    move v1, v0
    move v2, v1
  :L0
    const/4 v3, 5
    if-ge v1, v3, :L2
  .line 188
    aget v3, p0, v1
    if-nez v3, :L1
    return v0
  :L1
    add-int/2addr v2, v3
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    const/4 v1, 7
    if-ge v2, v1, :L3
    return v0
  :L3
    int-to-float v1, v2
    const/high16 v2, 16608
    div-float/2addr v1, v2
    const/high16 v2, 16384
    div-float v2, v1, v2
  .line 200
    aget v3, p0, v0
    int-to-float v3, v3
    sub-float v3, v1, v3
  .line 201
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    cmpg-float v3, v3, v2
    if-gez v3, :L4
    const/4 v3, 1
    aget v4, p0, v3
    int-to-float v4, v4
    sub-float v4, v1, v4
  .line 202
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    cmpg-float v4, v4, v2
    if-gez v4, :L4
    const/high16 v4, 16448
    mul-float v5, v1, v4
    const/4 v6, 2
    aget v6, p0, v6
    int-to-float v6, v6
    sub-float/2addr v5, v6
  .line 203
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    mul-float/2addr v4, v2
    cmpg-float v4, v5, v4
    if-gez v4, :L4
    const/4 v4, 3
    aget v4, p0, v4
    int-to-float v4, v4
    sub-float v4, v1, v4
  .line 204
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    cmpg-float v4, v4, v2
    if-gez v4, :L4
    const/4 v4, 4
    aget p0, p0, v4
    int-to-float p0, p0
    sub-float/2addr v1, p0
  .line 205
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result p0
    cmpg-float p0, p0, v2
    if-gez p0, :L4
    return v3
  :L4
    return v0
.end method

.method protected static foundPatternDiagonal([I)Z
  .registers 8
    const/4 v0, 0
    move v1, v0
    move v2, v1
  :L0
    const/4 v3, 5
    if-ge v1, v3, :L2
  .line 216
    aget v3, p0, v1
    if-nez v3, :L1
    return v0
  :L1
    add-int/2addr v2, v3
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    const/4 v1, 7
    if-ge v2, v1, :L3
    return v0
  :L3
    int-to-float v1, v2
    const/high16 v2, 16608
    div-float/2addr v1, v2
    const v2, 1068146622
    div-float v2, v1, v2
  .line 228
    aget v3, p0, v0
    int-to-float v3, v3
    sub-float v3, v1, v3
  .line 229
    invoke-static { v3 }, Ljava/lang/Math;->abs(F)F
    move-result v3
    cmpg-float v3, v3, v2
    if-gez v3, :L4
    const/4 v3, 1
    aget v4, p0, v3
    int-to-float v4, v4
    sub-float v4, v1, v4
  .line 230
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    cmpg-float v4, v4, v2
    if-gez v4, :L4
    const/high16 v4, 16448
    mul-float v5, v1, v4
    const/4 v6, 2
    aget v6, p0, v6
    int-to-float v6, v6
    sub-float/2addr v5, v6
  .line 231
    invoke-static { v5 }, Ljava/lang/Math;->abs(F)F
    move-result v5
    mul-float/2addr v4, v2
    cmpg-float v4, v5, v4
    if-gez v4, :L4
    const/4 v4, 3
    aget v4, p0, v4
    int-to-float v4, v4
    sub-float v4, v1, v4
  .line 232
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    cmpg-float v4, v4, v2
    if-gez v4, :L4
    const/4 v4, 4
    aget p0, p0, v4
    int-to-float p0, p0
    sub-float/2addr v1, p0
  .line 233
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result p0
    cmpg-float p0, p0, v2
    if-gez p0, :L4
    return v3
  :L4
    return v0
.end method

.method private getCrossCheckStateCount()[I
  .registers 2
  .line 237
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->crossCheckStateCount:[I
    invoke-static { v0 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->doClearCounts([I)V
  .line 238
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->crossCheckStateCount:[I
    return-object v0
.end method

.method private haveMultiplyConfirmedCenters()Z
  .registers 10
  .line 582
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
  .line 583
    iget-object v1, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
    const/4 v2, 0
    const/4 v3, 0
    move v4, v2
    move v5, v3
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v6
    if-eqz v6, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/google/zxing/qrcode/detector/FinderPattern;
  .line 584
    invoke-virtual { v6 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getCount()I
    move-result v7
    const/4 v8, 2
    if-lt v7, v8, :L0
    add-int/lit8 v4, v4, 1
  .line 586
    invoke-virtual { v6 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v6
    add-float/2addr v5, v6
    goto :L0
  :L1
    const/4 v1, 3
    if-ge v4, v1, :L2
    return v2
  :L2
    int-to-float v0, v0
    div-float v0, v5, v0
  .line 598
    iget-object v1, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/google/zxing/qrcode/detector/FinderPattern;
  .line 599
    invoke-virtual { v4 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v4
    sub-float/2addr v4, v0
    invoke-static { v4 }, Ljava/lang/Math;->abs(F)F
    move-result v4
    add-float/2addr v3, v4
    goto :L3
  :L4
    const v0, 1028443341
    mul-float/2addr v5, v0
    cmpg-float v0, v3, v5
    if-gtz v0, :L5
    const/4 v0, 1
    return v0
  :L5
    return v2
.end method

.method private selectBestPatterns()[Lcom/google/zxing/qrcode/detector/FinderPattern;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 27
    move-object/from16 v0, p0
  .line 620
    iget-object v1, v0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 3
    if-lt v1, v2, :L19
  .line 626
    iget-object v1, v0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    const/4 v4, 2
    if-eqz v3, :L1
  .line 627
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/zxing/qrcode/detector/FinderPattern;
    invoke-virtual { v3 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getCount()I
    move-result v3
    if-ge v3, v4, :L0
  .line 628
    invoke-interface { v1 }, Ljava/util/Iterator;->remove()V
    goto :L0
  :L1
  .line 635
    iget-object v1, v0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    sget-object v3, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->moduleComparator:Lcom/google/zxing/qrcode/detector/FinderPatternFinder$EstimatedModuleComparator;
    invoke-static { v1, v3 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 638
    new-array v1, v2, [Lcom/google/zxing/qrcode/detector/FinderPattern;
    const-wide v5, 9218868437227405311L
    move-wide v7, v5
    const/4 v3, 0
  :L2
  .line 640
    iget-object v9, v0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v9 }, Ljava/util/List;->size()I
    move-result v9
    sub-int/2addr v9, v4
    if-ge v3, v9, :L17
  .line 641
    iget-object v9, v0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v9, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Lcom/google/zxing/qrcode/detector/FinderPattern;
  .line 642
    invoke-virtual { v9 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v10
    add-int/lit8 v3, v3, 1
    move v11, v3
  :L3
  .line 644
    iget-object v12, v0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v12 }, Ljava/util/List;->size()I
    move-result v12
    const/4 v13, 1
    sub-int/2addr v12, v13
    if-ge v11, v12, :L2
  .line 645
    iget-object v12, v0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v12, v11 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v12
    check-cast v12, Lcom/google/zxing/qrcode/detector/FinderPattern;
  .line 646
    invoke-static { v9, v12 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->squaredDistance(Lcom/google/zxing/qrcode/detector/FinderPattern;Lcom/google/zxing/qrcode/detector/FinderPattern;)D
    move-result-wide v14
    add-int/lit8 v11, v11, 1
    move/from16 v17, v4
    move v2, v11
    const/16 v16, 0
  :L4
  .line 648
    iget-object v4, v0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v4 }, Ljava/util/List;->size()I
    move-result v4
    if-ge v2, v4, :L16
  .line 649
    iget-object v4, v0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v4, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/google/zxing/qrcode/detector/FinderPattern;
  .line 650
    invoke-virtual { v4 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getEstimatedModuleSize()F
    move-result v18
    const v19, 1068708659
    mul-float v19, v19, v10
    cmpl-float v18, v18, v19
    if-lez v18, :L5
    goto :L15
  :L5
  .line 657
    invoke-static { v12, v4 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->squaredDistance(Lcom/google/zxing/qrcode/detector/FinderPattern;Lcom/google/zxing/qrcode/detector/FinderPattern;)D
    move-result-wide v18
  .line 658
    invoke-static { v9, v4 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->squaredDistance(Lcom/google/zxing/qrcode/detector/FinderPattern;Lcom/google/zxing/qrcode/detector/FinderPattern;)D
    move-result-wide v20
    cmpg-double v22, v14, v18
    if-gez v22, :L9
    cmpl-double v22, v18, v20
    if-lez v22, :L7
    cmpg-double v22, v14, v20
    if-gez v22, :L6
    goto :L8
  :L6
    move-wide/from16 v22, v20
    goto :L10
  :L7
    move-wide/from16 v22, v20
    move-wide/from16 v20, v18
    move-wide/from16 v18, v22
  :L8
    move-wide/from16 v22, v14
    goto :L14
  :L9
    cmpg-double v22, v18, v20
    if-gez v22, :L12
    cmpg-double v22, v14, v20
    if-gez v22, :L11
    move-wide/from16 v22, v18
    move-wide/from16 v18, v20
  :L10
    move-wide/from16 v20, v14
    goto :L14
  :L11
    move-wide/from16 v22, v18
    goto :L13
  :L12
    move-wide/from16 v22, v20
    move-wide/from16 v20, v18
  :L13
    move-wide/from16 v18, v14
  :L14
    const-wide/high16 v24, 16384
    mul-double v20, v20, v24
    sub-double v20, v18, v20
  .line 698
    invoke-static/range { v20 .. v21 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v20
    mul-double v22, v22, v24
    sub-double v18, v18, v22
    invoke-static/range { v18 .. v19 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v18
    add-double v20, v20, v18
    cmpg-double v18, v20, v7
    if-gez v18, :L15
  .line 701
    aput-object v9, v1, v16
  .line 702
    aput-object v12, v1, v13
  .line 703
    aput-object v4, v1, v17
    move-wide/from16 v7, v20
  :L15
    add-int/lit8 v2, v2, 1
    goto :L4
  :L16
    move/from16 v4, v17
    goto/16 :L3
  :L17
    cmpl-double v2, v7, v5
    if-eqz v2, :L18
    return-object v1
  :L18
  .line 710
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v1
    throw v1
  :L19
  .line 623
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v1
    throw v1
.end method

.method private static squaredDistance(Lcom/google/zxing/qrcode/detector/FinderPattern;Lcom/google/zxing/qrcode/detector/FinderPattern;)D
  .registers 4
  .line 608
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getX()F
    move-result v0
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getX()F
    move-result v1
    sub-float/2addr v0, v1
    float-to-double v0, v0
  .line 609
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getY()F
    move-result p0
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->getY()F
    move-result p1
    sub-float/2addr p0, p1
    float-to-double p0, p0
    mul-double/2addr v0, v0
    mul-double/2addr p0, p0
    add-double/2addr v0, p0
    return-wide v0
.end method

.method protected final clearCounts([I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 243
    invoke-static { p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->doClearCounts([I)V
    return-void
.end method

.method final find(Ljava/util/Map;)Lcom/google/zxing/qrcode/detector/FinderPatternInfo;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/qrcode/detector/FinderPatternInfo;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 13
    const/4 v0, 0
    const/4 v1, 1
    if-eqz p1, :L0
  .line 80
    sget-object v2, Lcom/google/zxing/DecodeHintType;->TRY_HARDER:Lcom/google/zxing/DecodeHintType;
    invoke-interface { p1, v2 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    move p1, v1
    goto :L1
  :L0
    move p1, v0
  :L1
  .line 81
    iget-object v2, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v2 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v2
  .line 82
    iget-object v3, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v3 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v3
    mul-int/lit8 v4, v2, 3
  .line 90
    div-int/lit16 v4, v4, 388
    const/4 v5, 3
    if-lt v4, v5, :L2
    if-eqz p1, :L3
  :L2
    move v4, v5
  :L3
    const/4 p1, 5
  .line 96
    new-array p1, p1, [I
    add-int/lit8 v6, v4, -1
    move v7, v0
  :L4
    if-ge v6, v2, :L18
    if-nez v7, :L18
  .line 99
    invoke-static { p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->doClearCounts([I)V
    move v8, v0
    move v9, v8
  :L5
    if-ge v8, v3, :L16
  .line 102
    iget-object v10, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v10, v8, v6 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v10
    if-eqz v10, :L7
    and-int/lit8 v10, v9, 1
    if-ne v10, v1, :L6
    add-int/lit8 v9, v9, 1
  :L6
  .line 107
    aget v10, p1, v9
    add-int/2addr v10, v1
    aput v10, p1, v9
    goto :L15
  :L7
    and-int/lit8 v10, v9, 1
    if-nez v10, :L14
    const/4 v10, 4
    if-ne v9, v10, :L13
  .line 111
    invoke-static { p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->foundPatternCross([I)Z
    move-result v9
    if-eqz v9, :L11
  .line 112
    invoke-virtual { p0, p1, v6, v8 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->handlePossibleCenter([III)Z
    move-result v9
    if-eqz v9, :L10
  .line 117
    iget-boolean v4, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->hasSkipped:Z
    const/4 v9, 2
    if-eqz v4, :L8
  .line 118
    invoke-direct { p0 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->haveMultiplyConfirmedCenters()Z
    move-result v7
    goto :L9
  :L8
  .line 120
    invoke-direct { p0 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->findRowSkip()I
    move-result v4
  .line 121
    aget v10, p1, v9
    if-le v4, v10, :L9
    sub-int/2addr v4, v10
    sub-int/2addr v4, v9
    add-int/2addr v6, v4
    add-int/lit8 v8, v3, -1
  :L9
  .line 141
    invoke-static { p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->doClearCounts([I)V
    move v4, v9
    move v9, v0
    goto :L15
  :L10
  .line 135
    invoke-static { p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->doShiftCounts2([I)V
    goto :L12
  :L11
  .line 143
    invoke-static { p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->doShiftCounts2([I)V
  :L12
    move v9, v5
    goto :L15
  :L13
    add-int/lit8 v9, v9, 1
  .line 147
    aget v10, p1, v9
    add-int/2addr v10, v1
    aput v10, p1, v9
    goto :L15
  :L14
  .line 150
    aget v10, p1, v9
    add-int/2addr v10, v1
    aput v10, p1, v9
  :L15
    add-int/2addr v8, v1
    goto :L5
  :L16
  .line 154
    invoke-static { p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->foundPatternCross([I)Z
    move-result v8
    if-eqz v8, :L17
  .line 155
    invoke-virtual { p0, p1, v6, v3 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->handlePossibleCenter([III)Z
    move-result v8
    if-eqz v8, :L17
  .line 157
    aget v4, p1, v0
  .line 158
    iget-boolean v8, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->hasSkipped:Z
    if-eqz v8, :L17
  .line 160
    invoke-direct { p0 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->haveMultiplyConfirmedCenters()Z
    move-result v7
  :L17
    add-int/2addr v6, v4
    goto :L4
  :L18
  .line 166
    invoke-direct { p0 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->selectBestPatterns()[Lcom/google/zxing/qrcode/detector/FinderPattern;
    move-result-object p1
  .line 167
    invoke-static { p1 }, Lcom/google/zxing/ResultPoint;->orderBestPatterns([Lcom/google/zxing/ResultPoint;)V
  .line 169
    new-instance v0, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;
    invoke-direct { v0, p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternInfo;-><init>([Lcom/google/zxing/qrcode/detector/FinderPattern;)V
    return-object v0
.end method

.method protected final getImage()Lcom/google/zxing/common/BitMatrix;
  .registers 2
  .line 72
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->image:Lcom/google/zxing/common/BitMatrix;
    return-object v0
.end method

.method protected final getPossibleCenters()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/google/zxing/qrcode/detector/FinderPattern;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 76
    iget-object v0, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    return-object v0
.end method

.method protected final handlePossibleCenter([III)Z
  .registers 9
    const/4 v0, 0
  .line 511
    aget v1, p1, v0
    const/4 v2, 1
    aget v3, p1, v2
    add-int/2addr v1, v3
    const/4 v3, 2
    aget v4, p1, v3
    add-int/2addr v1, v4
    const/4 v4, 3
    aget v4, p1, v4
    add-int/2addr v1, v4
    const/4 v4, 4
    aget v4, p1, v4
    add-int/2addr v1, v4
  .line 513
    invoke-static { p1, p3 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->centerFromEnd([II)F
    move-result p3
    float-to-int p3, p3
  .line 514
    aget v4, p1, v3
    invoke-direct { p0, p2, p3, v4, v1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->crossCheckVertical(IIII)F
    move-result p2
  .line 515
    invoke-static { p2 }, Ljava/lang/Float;->isNaN(F)Z
    move-result v4
    if-nez v4, :L4
    float-to-int v4, p2
  .line 517
    aget p1, p1, v3
    invoke-direct { p0, p3, v4, p1, v1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->crossCheckHorizontal(IIII)F
    move-result p1
  .line 518
    invoke-static { p1 }, Ljava/lang/Float;->isNaN(F)Z
    move-result p3
    if-nez p3, :L4
    float-to-int p3, p1
    invoke-direct { p0, v4, p3 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->crossCheckDiagonal(II)Z
    move-result p3
    if-eqz p3, :L4
    int-to-float p3, v1
    const/high16 v1, 16608
    div-float/2addr p3, v1
  :L0
  .line 521
    iget-object v1, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v0, v1, :L2
  .line 522
    iget-object v1, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/zxing/qrcode/detector/FinderPattern;
  .line 524
    invoke-virtual { v1, p3, p2, p1 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->aboutEquals(FFF)Z
    move-result v3
    if-eqz v3, :L1
  .line 525
    iget-object v3, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-virtual { v1, p2, p1, p3 }, Lcom/google/zxing/qrcode/detector/FinderPattern;->combineEstimate(FFF)Lcom/google/zxing/qrcode/detector/FinderPattern;
    move-result-object p1
    invoke-interface { v3, v0, p1 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    goto :L3
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 531
    new-instance v0, Lcom/google/zxing/qrcode/detector/FinderPattern;
    invoke-direct { v0, p1, p2, p3 }, Lcom/google/zxing/qrcode/detector/FinderPattern;-><init>(FFF)V
  .line 532
    iget-object p1, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->possibleCenters:Ljava/util/List;
    invoke-interface { p1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 533
    iget-object p1, p0, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->resultPointCallback:Lcom/google/zxing/ResultPointCallback;
    if-eqz p1, :L3
  .line 534
    invoke-interface { p1, v0 }, Lcom/google/zxing/ResultPointCallback;->foundPossibleResultPoint(Lcom/google/zxing/ResultPoint;)V
  :L3
    return v2
  :L4
    return v0
.end method

.method protected final handlePossibleCenter([IIIZ)Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 5
  .line 490
    invoke-virtual { p0, p1, p2, p3 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->handlePossibleCenter([III)Z
    move-result p1
    return p1
.end method

.method protected final shiftCounts2([I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 248
    invoke-static { p1 }, Lcom/google/zxing/qrcode/detector/FinderPatternFinder;->doShiftCounts2([I)V
    return-void
.end method
