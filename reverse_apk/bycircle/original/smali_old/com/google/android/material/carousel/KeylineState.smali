.class public final Lcom/google/android/material/carousel/KeylineState;
.super Ljava/lang/Object;
.source "KeylineState.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/carousel/KeylineState$Keyline;,
    Lcom/google/android/material/carousel/KeylineState$Builder;
  }
.end annotation

.field private final carouselSize:I

.field private final firstFocalKeylineIndex:I

.field private final itemSize:F

.field private final keylines:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/android/material/carousel/KeylineState$Keyline;",
      ">;"
    }
  .end annotation
.end field

.field private final lastFocalKeylineIndex:I

.field private totalVisibleFocalItems:I

.method private constructor <init>(FLjava/util/List;III)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(F",
      "Ljava/util/List<",
      "Lcom/google/android/material/carousel/KeylineState$Keyline;",
      ">;III)V"
    }
  .end annotation
  .registers 7
  .line 70
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 71
    iput p1, p0, Lcom/google/android/material/carousel/KeylineState;->itemSize:F
  .line 72
    invoke-static { p2 }, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/carousel/KeylineState;->keylines:Ljava/util/List;
  .line 73
    iput p3, p0, Lcom/google/android/material/carousel/KeylineState;->firstFocalKeylineIndex:I
  .line 74
    iput p4, p0, Lcom/google/android/material/carousel/KeylineState;->lastFocalKeylineIndex:I
  :L0
    if-gt p3, p4, :L2
  .line 76
    invoke-interface { p2, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/carousel/KeylineState$Keyline;
    iget p1, p1, Lcom/google/android/material/carousel/KeylineState$Keyline;->cutoff:F
    const/4 v0, 0
    cmpl-float p1, p1, v0
    if-nez p1, :L1
  .line 77
    iget p1, p0, Lcom/google/android/material/carousel/KeylineState;->totalVisibleFocalItems:I
    add-int/lit8 p1, p1, 1
    iput p1, p0, Lcom/google/android/material/carousel/KeylineState;->totalVisibleFocalItems:I
  :L1
    add-int/lit8 p3, p3, 1
    goto :L0
  :L2
  .line 80
    iput p5, p0, Lcom/google/android/material/carousel/KeylineState;->carouselSize:I
    return-void
.end method

.method synthetic constructor <init>(FLjava/util/List;IIILcom/google/android/material/carousel/KeylineState$1;)V
  .registers 7
  .line 55
    invoke-direct/range { p0 .. p5 }, Lcom/google/android/material/carousel/KeylineState;-><init>(FLjava/util/List;III)V
    return-void
.end method

.method static lerp(Lcom/google/android/material/carousel/KeylineState;Lcom/google/android/material/carousel/KeylineState;F)Lcom/google/android/material/carousel/KeylineState;
  .registers 13
  .line 186
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/KeylineState;->getItemSize()F
    move-result v0
    invoke-virtual { p1 }, Lcom/google/android/material/carousel/KeylineState;->getItemSize()F
    move-result v1
    cmpl-float v0, v0, v1
    if-nez v0, :L3
  .line 190
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/KeylineState;->getKeylines()Ljava/util/List;
    move-result-object v0
  .line 191
    invoke-virtual { p1 }, Lcom/google/android/material/carousel/KeylineState;->getKeylines()Ljava/util/List;
    move-result-object v1
  .line 192
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v2
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v3
    if-ne v2, v3, :L2
  .line 197
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6 }, Ljava/util/ArrayList;-><init>()V
    const/4 v2, 0
  :L0
  .line 198
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/KeylineState;->getKeylines()Ljava/util/List;
    move-result-object v3
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    if-ge v2, v3, :L1
  .line 199
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/android/material/carousel/KeylineState$Keyline;
    invoke-interface { v1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/google/android/material/carousel/KeylineState$Keyline;
    invoke-static { v3, v4, p2 }, Lcom/google/android/material/carousel/KeylineState$Keyline;->lerp(Lcom/google/android/material/carousel/KeylineState$Keyline;Lcom/google/android/material/carousel/KeylineState$Keyline;F)Lcom/google/android/material/carousel/KeylineState$Keyline;
    move-result-object v3
    invoke-interface { v6, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 204
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/KeylineState;->getFirstFocalKeylineIndex()I
    move-result v0
    invoke-virtual { p1 }, Lcom/google/android/material/carousel/KeylineState;->getFirstFocalKeylineIndex()I
    move-result v1
  .line 203
    invoke-static { v0, v1, p2 }, Lcom/google/android/material/animation/AnimationUtils;->lerp(IIF)I
    move-result v7
  .line 207
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/KeylineState;->getLastFocalKeylineIndex()I
    move-result v0
    invoke-virtual { p1 }, Lcom/google/android/material/carousel/KeylineState;->getLastFocalKeylineIndex()I
    move-result p1
  .line 206
    invoke-static { v0, p1, p2 }, Lcom/google/android/material/animation/AnimationUtils;->lerp(IIF)I
    move-result v8
  .line 209
    new-instance p1, Lcom/google/android/material/carousel/KeylineState;
  .line 210
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/KeylineState;->getItemSize()F
    move-result v5
    iget v9, p0, Lcom/google/android/material/carousel/KeylineState;->carouselSize:I
    move-object v4, p1
    invoke-direct/range { v4 .. v9 }, Lcom/google/android/material/carousel/KeylineState;-><init>(FLjava/util/List;III)V
    return-object p1
  :L2
  .line 193
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "Keylines being linearly interpolated must have the same number of keylines."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L3
  .line 187
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "Keylines being linearly interpolated must have the same item size."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method static reverse(Lcom/google/android/material/carousel/KeylineState;I)Lcom/google/android/material/carousel/KeylineState;
  .registers 13
  .line 228
    new-instance v6, Lcom/google/android/material/carousel/KeylineState$Builder;
  .line 229
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/KeylineState;->getItemSize()F
    move-result v0
    invoke-direct { v6, v0, p1 }, Lcom/google/android/material/carousel/KeylineState$Builder;-><init>(FI)V
    int-to-float p1, p1
  .line 235
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/KeylineState;->getLastKeyline()Lcom/google/android/material/carousel/KeylineState$Keyline;
    move-result-object v0
    iget v0, v0, Lcom/google/android/material/carousel/KeylineState$Keyline;->locOffset:F
    sub-float/2addr p1, v0
  .line 236
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/KeylineState;->getLastKeyline()Lcom/google/android/material/carousel/KeylineState$Keyline;
    move-result-object v0
    iget v0, v0, Lcom/google/android/material/carousel/KeylineState$Keyline;->maskedItemSize:F
    const/high16 v7, 16384
    div-float/2addr v0, v7
    sub-float/2addr p1, v0
  .line 237
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/KeylineState;->getKeylines()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/4 v8, 1
    sub-int/2addr v0, v8
    move v9, v0
  :L0
    if-ltz v9, :L3
  .line 238
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/KeylineState;->getKeylines()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, v9 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    move-object v10, v0
    check-cast v10, Lcom/google/android/material/carousel/KeylineState$Keyline;
  .line 239
    iget v0, v10, Lcom/google/android/material/carousel/KeylineState$Keyline;->maskedItemSize:F
    div-float/2addr v0, v7
    add-float v1, p1, v0
  .line 241
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/KeylineState;->getFirstFocalKeylineIndex()I
    move-result v0
    if-lt v9, v0, :L1
  .line 242
    invoke-virtual { p0 }, Lcom/google/android/material/carousel/KeylineState;->getLastFocalKeylineIndex()I
    move-result v0
    if-gt v9, v0, :L1
    move v4, v8
    goto :L2
  :L1
    const/4 v0, 0
    move v4, v0
  :L2
  .line 243
    iget v2, v10, Lcom/google/android/material/carousel/KeylineState$Keyline;->mask:F
    iget v3, v10, Lcom/google/android/material/carousel/KeylineState$Keyline;->maskedItemSize:F
    iget-boolean v5, v10, Lcom/google/android/material/carousel/KeylineState$Keyline;->isAnchor:Z
    move-object v0, v6
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/carousel/KeylineState$Builder;->addKeyline(FFFZZ)Lcom/google/android/material/carousel/KeylineState$Builder;
  .line 244
    iget v0, v10, Lcom/google/android/material/carousel/KeylineState$Keyline;->maskedItemSize:F
    add-float/2addr p1, v0
    add-int/lit8 v9, v9, -1
    goto :L0
  :L3
  .line 247
    invoke-virtual { v6 }, Lcom/google/android/material/carousel/KeylineState$Builder;->build()Lcom/google/android/material/carousel/KeylineState;
    move-result-object p0
    return-object p0
.end method

.method getCarouselSize()I
  .registers 2
  .line 174
    iget v0, p0, Lcom/google/android/material/carousel/KeylineState;->carouselSize:I
    return v0
.end method

.method getFirstFocalKeyline()Lcom/google/android/material/carousel/KeylineState$Keyline;
  .registers 3
  .line 104
    iget-object v0, p0, Lcom/google/android/material/carousel/KeylineState;->keylines:Ljava/util/List;
    iget v1, p0, Lcom/google/android/material/carousel/KeylineState;->firstFocalKeylineIndex:I
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/carousel/KeylineState$Keyline;
    return-object v0
.end method

.method getFirstFocalKeylineIndex()I
  .registers 2
  .line 109
    iget v0, p0, Lcom/google/android/material/carousel/KeylineState;->firstFocalKeylineIndex:I
    return v0
.end method

.method getFirstKeyline()Lcom/google/android/material/carousel/KeylineState$Keyline;
  .registers 3
  .line 129
    iget-object v0, p0, Lcom/google/android/material/carousel/KeylineState;->keylines:Ljava/util/List;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/carousel/KeylineState$Keyline;
    return-object v0
.end method

.method getFirstNonAnchorKeyline()Lcom/google/android/material/carousel/KeylineState$Keyline;
  .registers 4
    const/4 v0, 0
  :L0
  .line 140
    iget-object v1, p0, Lcom/google/android/material/carousel/KeylineState;->keylines:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    if-ge v0, v1, :L2
  .line 141
    iget-object v1, p0, Lcom/google/android/material/carousel/KeylineState;->keylines:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/carousel/KeylineState$Keyline;
  .line 142
    iget-boolean v2, v1, Lcom/google/android/material/carousel/KeylineState$Keyline;->isAnchor:Z
    if-nez v2, :L1
    return-object v1
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    const/4 v0, 0
    return-object v0
.end method

.method getFocalKeylines()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/google/android/material/carousel/KeylineState$Keyline;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 124
    iget-object v0, p0, Lcom/google/android/material/carousel/KeylineState;->keylines:Ljava/util/List;
    iget v1, p0, Lcom/google/android/material/carousel/KeylineState;->firstFocalKeylineIndex:I
    iget v2, p0, Lcom/google/android/material/carousel/KeylineState;->lastFocalKeylineIndex:I
    add-int/lit8 v2, v2, 1
    invoke-interface { v0, v1, v2 }, Ljava/util/List;->subList(II)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method getItemSize()F
  .registers 2
  .line 89
    iget v0, p0, Lcom/google/android/material/carousel/KeylineState;->itemSize:F
    return v0
.end method

.method getKeylines()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/google/android/material/carousel/KeylineState$Keyline;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 94
    iget-object v0, p0, Lcom/google/android/material/carousel/KeylineState;->keylines:Ljava/util/List;
    return-object v0
.end method

.method getLastFocalKeyline()Lcom/google/android/material/carousel/KeylineState$Keyline;
  .registers 3
  .line 114
    iget-object v0, p0, Lcom/google/android/material/carousel/KeylineState;->keylines:Ljava/util/List;
    iget v1, p0, Lcom/google/android/material/carousel/KeylineState;->lastFocalKeylineIndex:I
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/carousel/KeylineState$Keyline;
    return-object v0
.end method

.method getLastFocalKeylineIndex()I
  .registers 2
  .line 119
    iget v0, p0, Lcom/google/android/material/carousel/KeylineState;->lastFocalKeylineIndex:I
    return v0
.end method

.method getLastKeyline()Lcom/google/android/material/carousel/KeylineState$Keyline;
  .registers 3
  .line 134
    iget-object v0, p0, Lcom/google/android/material/carousel/KeylineState;->keylines:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/carousel/KeylineState$Keyline;
    return-object v0
.end method

.method getLastNonAnchorKeyline()Lcom/google/android/material/carousel/KeylineState$Keyline;
  .registers 4
  .line 152
    iget-object v0, p0, Lcom/google/android/material/carousel/KeylineState;->keylines:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L2
  .line 153
    iget-object v1, p0, Lcom/google/android/material/carousel/KeylineState;->keylines:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/carousel/KeylineState$Keyline;
  .line 154
    iget-boolean v2, v1, Lcom/google/android/material/carousel/KeylineState$Keyline;->isAnchor:Z
    if-nez v2, :L1
    return-object v1
  :L1
    add-int/lit8 v0, v0, -1
    goto :L0
  :L2
    const/4 v0, 0
    return-object v0
.end method

.method getNumberOfNonAnchorKeylines()I
  .registers 4
  .line 164
    iget-object v0, p0, Lcom/google/android/material/carousel/KeylineState;->keylines:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v1, 0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/carousel/KeylineState$Keyline;
  .line 165
    iget-boolean v2, v2, Lcom/google/android/material/carousel/KeylineState$Keyline;->isAnchor:Z
    if-eqz v2, :L0
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 169
    iget-object v0, p0, Lcom/google/android/material/carousel/KeylineState;->keylines:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    sub-int/2addr v0, v1
    return v0
.end method

.method getTotalVisibleFocalItems()I
  .registers 2
  .line 99
    iget v0, p0, Lcom/google/android/material/carousel/KeylineState;->totalVisibleFocalItems:I
    return v0
.end method
