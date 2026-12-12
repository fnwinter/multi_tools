.class public final Lcom/google/android/material/carousel/KeylineState$Builder;
.super Ljava/lang/Object;
.source "KeylineState.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/carousel/KeylineState;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Builder"
.end annotation

.field private final static NO_INDEX:I = -1

.field private final static UNKNOWN_LOC:F = 1.4E-45F

.field private final carouselSize:I

.field private firstFocalKeylineIndex:I

.field private final itemSize:F

.field private lastFocalKeylineIndex:I

.field private lastKeylineMaskedSize:F

.field private latestAnchorKeylineIndex:I

.field private tmpFirstFocalKeyline:Lcom/google/android/material/carousel/KeylineState$Keyline;

.field private final tmpKeylines:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/android/material/carousel/KeylineState$Keyline;",
      ">;"
    }
  .end annotation
.end field

.field private tmpLastFocalKeyline:Lcom/google/android/material/carousel/KeylineState$Keyline;

.method public constructor <init>(FI)V
  .registers 5
  .line 298
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 281
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpKeylines:Ljava/util/List;
    const/4 v0, -1
  .line 284
    iput v0, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->firstFocalKeylineIndex:I
  .line 285
    iput v0, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->lastFocalKeylineIndex:I
    const/4 v1, 0
  .line 287
    iput v1, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->lastKeylineMaskedSize:F
  .line 289
    iput v0, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->latestAnchorKeylineIndex:I
  .line 299
    iput p1, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->itemSize:F
  .line 300
    iput p2, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->carouselSize:I
    return-void
.end method

.method private static calculateKeylineLocationForItemPosition(FFII)F
  .registers 4
    int-to-float p2, p2
    mul-float/2addr p2, p1
    sub-float/2addr p0, p2
    int-to-float p2, p3
    mul-float/2addr p2, p1
    add-float/2addr p0, p2
    return p0
.end method

.method public addAnchorKeyline(FFF)Lcom/google/android/material/carousel/KeylineState$Builder;
  .registers 10
    const/4 v4, 0
    const/4 v5, 1
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v3, p3
  .line 540
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addKeyline(FFFZZ)Lcom/google/android/material/carousel/KeylineState$Builder;
    move-result-object p1
    return-object p1
.end method

.method public addKeyline(FFF)Lcom/google/android/material/carousel/KeylineState$Builder;
  .registers 5
    const/4 v0, 0
  .line 341
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addKeyline(FFFZ)Lcom/google/android/material/carousel/KeylineState$Builder;
    move-result-object p1
    return-object p1
.end method

.method public addKeyline(FFFZ)Lcom/google/android/material/carousel/KeylineState$Builder;
  .registers 11
    const/4 v5, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
  .line 328
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addKeyline(FFFZZ)Lcom/google/android/material/carousel/KeylineState$Builder;
    move-result-object p1
    return-object p1
.end method

.method public addKeyline(FFFZZ)Lcom/google/android/material/carousel/KeylineState$Builder;
  .registers 14
    const/high16 v0, 16384
    div-float v0, p3, v0
    sub-float v1, p1, v0
    add-float/2addr v0, p1
  .line 508
    iget v2, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->carouselSize:I
    int-to-float v3, v2
    cmpl-float v3, v0, v3
    if-lez v3, :L0
    sub-float v1, v0, p3
    int-to-float v2, v2
  .line 509
    invoke-static { v1, v2 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    sub-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
    cmpg-float v2, v1, v0
    if-gez v2, :L1
    add-float v2, v1, p3
  .line 511
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
    sub-float/2addr v1, v0
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  :L1
    move v7, v0
    move-object v1, p0
    move v2, p1
    move v3, p2
    move v4, p3
    move v5, p4
    move v6, p5
  .line 514
    invoke-virtual/range { v1 .. v7 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addKeyline(FFFZZF)Lcom/google/android/material/carousel/KeylineState$Builder;
    move-result-object p1
    return-object p1
.end method

.method public addKeyline(FFFZZF)Lcom/google/android/material/carousel/KeylineState$Builder;
  .registers 16
    const/4 v7, 0
    const/4 v8, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
    move v5, p5
    move v6, p6
  .line 465
    invoke-virtual/range { v0 .. v8 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addKeyline(FFFZZFFF)Lcom/google/android/material/carousel/KeylineState$Builder;
    move-result-object p1
    return-object p1
.end method

.method public addKeyline(FFFZZFFF)Lcom/google/android/material/carousel/KeylineState$Builder;
  .registers 21
    move-object v0, p0
    const/4 v1, 0
    cmpg-float v1, p3, v1
    if-gtz v1, :L0
    return-object v0
  :L0
    const/4 v10, -1
    if-eqz p5, :L4
    if-nez p4, :L3
  .line 387
    iget v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->latestAnchorKeylineIndex:I
    if-eq v1, v10, :L2
    if-nez v1, :L1
    goto :L2
  :L1
  .line 388
    new-instance v1, Ljava/lang/IllegalArgumentException;
    const-string v2, "Anchor keylines must be either the first or last keyline."
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L2
  .line 391
    iget-object v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpKeylines:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    iput v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->latestAnchorKeylineIndex:I
    goto :L4
  :L3
  .line 385
    new-instance v1, Ljava/lang/IllegalArgumentException;
    const-string v2, "Anchor keylines cannot be focal."
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L4
  .line 394
    new-instance v11, Lcom/google/android/material/carousel/KeylineState$Keyline;
    const/4 v2, 1
    move-object v1, v11
    move v3, p1
    move v4, p2
    move v5, p3
    move/from16 v6, p5
    move/from16 v7, p6
    move/from16 v8, p7
    move/from16 v9, p8
    invoke-direct/range { v1 .. v9 }, Lcom/google/android/material/carousel/KeylineState$Keyline;-><init>(FFFFZFFF)V
    if-eqz p4, :L9
  .line 398
    iget-object v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpFirstFocalKeyline:Lcom/google/android/material/carousel/KeylineState$Keyline;
    if-nez v1, :L5
  .line 399
    iput-object v11, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpFirstFocalKeyline:Lcom/google/android/material/carousel/KeylineState$Keyline;
  .line 400
    iget-object v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpKeylines:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    iput v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->firstFocalKeylineIndex:I
  :L5
  .line 403
    iget v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->lastFocalKeylineIndex:I
    if-eq v1, v10, :L7
    iget-object v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpKeylines:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    iget v2, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->lastFocalKeylineIndex:I
    sub-int/2addr v1, v2
    const/4 v2, 1
    if-gt v1, v2, :L6
    goto :L7
  :L6
  .line 404
    new-instance v1, Ljava/lang/IllegalArgumentException;
    const-string v2, "Keylines marked as focal must be placed next to each other. There cannot be non-focal keylines between focal keylines."
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L7
  .line 408
    iget-object v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpFirstFocalKeyline:Lcom/google/android/material/carousel/KeylineState$Keyline;
    iget v1, v1, Lcom/google/android/material/carousel/KeylineState$Keyline;->maskedItemSize:F
    cmpl-float v1, p3, v1
    if-nez v1, :L8
  .line 412
    iput-object v11, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpLastFocalKeyline:Lcom/google/android/material/carousel/KeylineState$Keyline;
  .line 413
    iget-object v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpKeylines:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    iput v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->lastFocalKeylineIndex:I
    goto :L13
  :L8
  .line 409
    new-instance v1, Ljava/lang/IllegalArgumentException;
    const-string v2, "Keylines that are marked as focal must all have the same masked item size."
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L9
  .line 415
    iget-object v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpFirstFocalKeyline:Lcom/google/android/material/carousel/KeylineState$Keyline;
    if-nez v1, :L11
    iget v1, v11, Lcom/google/android/material/carousel/KeylineState$Keyline;->maskedItemSize:F
    iget v2, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->lastKeylineMaskedSize:F
    cmpg-float v1, v1, v2
    if-ltz v1, :L10
    goto :L11
  :L10
  .line 416
    new-instance v1, Ljava/lang/IllegalArgumentException;
    const-string v2, "Keylines before the first focal keyline must be ordered by incrementing masked item size."
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L11
  .line 419
    iget-object v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpLastFocalKeyline:Lcom/google/android/material/carousel/KeylineState$Keyline;
    if-eqz v1, :L13
    iget v1, v11, Lcom/google/android/material/carousel/KeylineState$Keyline;->maskedItemSize:F
    iget v2, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->lastKeylineMaskedSize:F
    cmpl-float v1, v1, v2
    if-gtz v1, :L12
    goto :L13
  :L12
  .line 421
    new-instance v1, Ljava/lang/IllegalArgumentException;
    const-string v2, "Keylines after the last focal keyline must be ordered by decreasing masked item size."
    invoke-direct { v1, v2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v1
  :L13
  .line 426
    iget v1, v11, Lcom/google/android/material/carousel/KeylineState$Keyline;->maskedItemSize:F
    iput v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->lastKeylineMaskedSize:F
  .line 427
    iget-object v1, v0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpKeylines:Ljava/util/List;
    invoke-interface { v1, v11 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object v0
.end method

.method public addKeylineRange(FFFI)Lcom/google/android/material/carousel/KeylineState$Builder;
  .registers 11
    const/4 v5, 0
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
  .line 558
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addKeylineRange(FFFIZ)Lcom/google/android/material/carousel/KeylineState$Builder;
    move-result-object p1
    return-object p1
.end method

.method public addKeylineRange(FFFIZ)Lcom/google/android/material/carousel/KeylineState$Builder;
  .registers 8
    if-lez p4, :L2
    const/4 v0, 0
    cmpg-float v0, p3, v0
    if-gtz v0, :L0
    goto :L2
  :L0
    const/4 v0, 0
  :L1
    if-ge v0, p4, :L2
    int-to-float v1, v0
    mul-float/2addr v1, p3
    add-float/2addr v1, p1
  .line 594
    invoke-virtual { p0, v1, p2, p3, p5 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addKeyline(FFFZ)Lcom/google/android/material/carousel/KeylineState$Builder;
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
    return-object p0
.end method

.method public build()Lcom/google/android/material/carousel/KeylineState;
  .registers 14
  .line 603
    iget-object v0, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpFirstFocalKeyline:Lcom/google/android/material/carousel/KeylineState$Keyline;
    if-eqz v0, :L2
  .line 607
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
    const/4 v0, 0
  :L0
  .line 608
    iget-object v1, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpKeylines:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v0, v1, :L1
  .line 609
    iget-object v1, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpKeylines:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/carousel/KeylineState$Keyline;
  .line 610
    new-instance v2, Lcom/google/android/material/carousel/KeylineState$Keyline;
    iget-object v4, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->tmpFirstFocalKeyline:Lcom/google/android/material/carousel/KeylineState$Keyline;
    iget v4, v4, Lcom/google/android/material/carousel/KeylineState$Keyline;->locOffset:F
    iget v5, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->itemSize:F
    iget v6, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->firstFocalKeylineIndex:I
  .line 612
    invoke-static { v4, v5, v6, v0 }, Lcom/google/android/material/carousel/KeylineState$Builder;->calculateKeylineLocationForItemPosition(FFII)F
    move-result v5
    iget v6, v1, Lcom/google/android/material/carousel/KeylineState$Keyline;->locOffset:F
    iget v7, v1, Lcom/google/android/material/carousel/KeylineState$Keyline;->mask:F
    iget v8, v1, Lcom/google/android/material/carousel/KeylineState$Keyline;->maskedItemSize:F
    iget-boolean v9, v1, Lcom/google/android/material/carousel/KeylineState$Keyline;->isAnchor:Z
    iget v10, v1, Lcom/google/android/material/carousel/KeylineState$Keyline;->cutoff:F
    iget v11, v1, Lcom/google/android/material/carousel/KeylineState$Keyline;->leftOrTopPaddingShift:F
    iget v12, v1, Lcom/google/android/material/carousel/KeylineState$Keyline;->rightOrBottomPaddingShift:F
    move-object v4, v2
    invoke-direct/range { v4 .. v12 }, Lcom/google/android/material/carousel/KeylineState$Keyline;-><init>(FFFFZFFF)V
  .line 621
    invoke-interface { v3, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 624
    new-instance v0, Lcom/google/android/material/carousel/KeylineState;
    iget v2, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->itemSize:F
    iget v4, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->firstFocalKeylineIndex:I
    iget v5, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->lastFocalKeylineIndex:I
    iget v6, p0, Lcom/google/android/material/carousel/KeylineState$Builder;->carouselSize:I
    const/4 v7, 0
    move-object v1, v0
    invoke-direct/range { v1 .. v7 }, Lcom/google/android/material/carousel/KeylineState;-><init>(FLjava/util/List;IIILcom/google/android/material/carousel/KeylineState$1;)V
    return-object v0
  :L2
  .line 604
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "There must be a keyline marked as focal."
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
