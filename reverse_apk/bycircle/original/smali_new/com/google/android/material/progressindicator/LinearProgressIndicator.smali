.class public Lcom/google/android/material/progressindicator/LinearProgressIndicator;
.super Lcom/google/android/material/progressindicator/BaseProgressIndicator;
.source "LinearProgressIndicator.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/progressindicator/LinearProgressIndicator$IndicatorDirection;,
    Lcom/google/android/material/progressindicator/LinearProgressIndicator$IndeterminateAnimationType;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/android/material/progressindicator/BaseProgressIndicator<",
    "Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;",
    ">;"
  }
.end annotation

.field public final static DEF_STYLE_RES:I = 0

.field public final static INDETERMINATE_ANIMATION_TYPE_CONTIGUOUS:I = 0

.field public final static INDETERMINATE_ANIMATION_TYPE_DISJOINT:I = 1

.field public final static INDICATOR_DIRECTION_END_TO_START:I = 3

.field public final static INDICATOR_DIRECTION_LEFT_TO_RIGHT:I = 0

.field public final static INDICATOR_DIRECTION_RIGHT_TO_LEFT:I = 1

.field public final static INDICATOR_DIRECTION_START_TO_END:I = 2

.method static constructor <clinit>()V
  .registers 1
  .line 63
    sget v0, Lcom/google/android/material/R$style;->Widget_MaterialComponents_LinearProgressIndicator:I
    sput v0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->DEF_STYLE_RES:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 85
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 89
    sget v0, Lcom/google/android/material/R$attr;->linearProgressIndicatorStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 5
  .line 94
    sget v0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->DEF_STYLE_RES:I
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .line 96
    invoke-direct { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->initializeDrawables()V
    const/4 p1, 1
  .line 97
    iput-boolean p1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->initialized:Z
    return-void
.end method

.method private initializeDrawables()V
  .registers 4
  .line 137
    new-instance v0, Lcom/google/android/material/progressindicator/LinearDrawingDelegate;
    iget-object v1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    invoke-direct { v0, v1 }, Lcom/google/android/material/progressindicator/LinearDrawingDelegate;-><init>(Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;)V
  .line 139
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v2, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    invoke-static { v1, v2, v0 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->createLinearDrawable(Landroid/content/Context;Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;Lcom/google/android/material/progressindicator/LinearDrawingDelegate;)Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object v1
  .line 138
    invoke-virtual { p0, v1 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->setIndeterminateDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 141
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v2, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    invoke-static { v1, v2, v0 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->createLinearDrawable(Landroid/content/Context;Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;Lcom/google/android/material/progressindicator/LinearDrawingDelegate;)Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object v0
  .line 140
    invoke-virtual { p0, v0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method bridge synthetic createSpec(Landroid/content/Context;Landroid/util/AttributeSet;)Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 3
  .line 61
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->createSpec(Landroid/content/Context;Landroid/util/AttributeSet;)Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    move-result-object p1
    return-object p1
.end method

.method createSpec(Landroid/content/Context;Landroid/util/AttributeSet;)Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
  .registers 4
  .line 104
    new-instance v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    invoke-direct { v0, p1, p2 }, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-object v0
.end method

.method public getIndeterminateAnimationType()I
  .registers 2
  .line 290
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->indeterminateAnimationType:I
    return v0
.end method

.method public getIndicatorDirection()I
  .registers 2
  .line 333
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->indicatorDirection:I
    return v0
.end method

.method public getTrackInnerCornerRadius()I
  .registers 2
  .line 183
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->trackInnerCornerRadius:I
    return v0
.end method

.method public getTrackStopIndicatorPadding()Ljava/lang/Integer;
  .registers 2
  .line 263
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget-object v0, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->trackStopIndicatorPadding:Ljava/lang/Integer;
    return-object v0
.end method

.method public getTrackStopIndicatorSize()I
  .registers 2
  .line 235
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->trackStopIndicatorSize:I
    return v0
.end method

.method protected onLayout(ZIIII)V
  .registers 6
  .line 109
    invoke-super/range { p0 .. p5 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->onLayout(ZIIII)V
    move-object p1, p0
  .line 112
    iget-object p2, p1, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast p2, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget-object p3, p1, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast p3, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget p3, p3, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->indicatorDirection:I
    const/4 p4, 1
    if-eq p3, p4, :L2
  .line 114
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getLayoutDirection()I
    move-result p3
    if-ne p3, p4, :L0
    iget-object p3, p1, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast p3, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget p3, p3, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->indicatorDirection:I
    const/4 p5, 2
    if-eq p3, p5, :L2
  :L0
  .line 116
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getLayoutDirection()I
    move-result p3
    if-nez p3, :L1
    iget-object p3, p1, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast p3, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget p3, p3, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->indicatorDirection:I
    const/4 p5, 3
    if-ne p3, p5, :L1
    goto :L2
  :L1
    const/4 p4, 0
  :L2
    iput-boolean p4, p2, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->drawHorizontallyInverse:Z
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .registers 5
  .line 122
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getPaddingLeft()I
    move-result p3
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getPaddingRight()I
    move-result p4
    add-int/2addr p3, p4
    sub-int/2addr p1, p3
  .line 123
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getPaddingTop()I
    move-result p3
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getPaddingBottom()I
    move-result p4
    add-int/2addr p3, p4
    sub-int/2addr p2, p3
  .line 124
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object p3
    const/4 p4, 0
    if-eqz p3, :L0
  .line 126
    invoke-virtual { p3, p4, p4, p1, p2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L0
  .line 128
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getProgressDrawable()Lcom/google/android/material/progressindicator/DeterminateDrawable;
    move-result-object p3
    if-eqz p3, :L1
  .line 130
    invoke-virtual { p3, p4, p4, p1, p2 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L1
    return-void
.end method

.method public setIndeterminateAnimationType(I)V
  .registers 5
  .line 303
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->indeterminateAnimationType:I
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 306
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->visibleToUser()Z
    move-result v0
    if-eqz v0, :L2
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->isIndeterminate()Z
    move-result v0
    if-nez v0, :L1
    goto :L2
  :L1
  .line 307
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "Cannot change indeterminate animation type while the progress indicator is show in indeterminate mode."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
  .line 311
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iput p1, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->indeterminateAnimationType:I
  .line 312
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    invoke-virtual { v0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->validateSpec()V
    if-nez p1, :L3
  .line 314
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object p1
    new-instance v0, Lcom/google/android/material/progressindicator/LinearIndeterminateContiguousAnimatorDelegate;
    iget-object v1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    invoke-direct { v0, v1 }, Lcom/google/android/material/progressindicator/LinearIndeterminateContiguousAnimatorDelegate;-><init>(Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;)V
  .line 315
    invoke-virtual { p1, v0 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->setAnimatorDelegate(Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;)V
    goto :L4
  :L3
  .line 317
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getIndeterminateDrawable()Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    move-result-object p1
    new-instance v0, Lcom/google/android/material/progressindicator/LinearIndeterminateDisjointAnimatorDelegate;
  .line 318
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v2, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/progressindicator/LinearIndeterminateDisjointAnimatorDelegate;-><init>(Landroid/content/Context;Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;)V
    invoke-virtual { p1, v0 }, Lcom/google/android/material/progressindicator/IndeterminateDrawable;->setAnimatorDelegate(Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;)V
  :L4
  .line 320
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->registerSwitchIndeterminateModeCallback()V
  .line 321
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->invalidate()V
    return-void
.end method

.method public varargs setIndicatorColor([I)V
  .registers 2
  .line 155
    invoke-super { p0, p1 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setIndicatorColor([I)V
  .line 156
    iget-object p1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast p1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->validateSpec()V
    return-void
.end method

.method public setIndicatorDirection(I)V
  .registers 6
  .line 345
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iput p1, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->indicatorDirection:I
  .line 346
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    const/4 v1, 1
    if-eq p1, v1, :L2
  .line 348
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getLayoutDirection()I
    move-result v2
    if-ne v2, v1, :L0
    iget-object v2, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v2, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget v2, v2, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->indicatorDirection:I
    const/4 v3, 2
    if-eq v2, v3, :L2
  :L0
  .line 350
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->getLayoutDirection()I
    move-result v2
    if-nez v2, :L1
    const/4 v2, 3
    if-ne p1, v2, :L1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
    iput-boolean v1, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->drawHorizontallyInverse:Z
  .line 352
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->invalidate()V
    return-void
.end method

.method public setProgressCompat(IZ)V
  .registers 4
  .line 368
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->indeterminateAnimationType:I
    if-nez v0, :L0
  .line 370
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->isIndeterminate()Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 373
    invoke-super { p0, p1, p2 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setProgressCompat(IZ)V
    return-void
.end method

.method public setTrackCornerRadius(I)V
  .registers 2
  .line 168
    invoke-super { p0, p1 }, Lcom/google/android/material/progressindicator/BaseProgressIndicator;->setTrackCornerRadius(I)V
  .line 169
    iget-object p1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast p1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->validateSpec()V
  .line 170
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->invalidate()V
    return-void
.end method

.method public setTrackInnerCornerRadius(I)V
  .registers 5
  .line 196
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->trackInnerCornerRadius:I
    if-eq v0, p1, :L0
  .line 197
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    int-to-float p1, p1
    iget-object v1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget v1, v1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->trackThickness:I
    int-to-float v1, v1
    const/high16 v2, 16384
    div-float/2addr v1, v2
  .line 198
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    invoke-static { p1 }, Ljava/lang/Math;->round(F)I
    move-result p1
    iput p1, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->trackInnerCornerRadius:I
  .line 199
    iget-object p1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast p1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    const/4 v0, 0
    iput-boolean v0, p1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->useRelativeTrackInnerCornerRadius:Z
  .line 200
    iget-object p1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast p1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    const/4 v0, 1
    iput-boolean v0, p1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->hasInnerCornerRadius:Z
  .line 201
    iget-object p1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast p1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->validateSpec()V
  .line 202
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->invalidate()V
  :L0
    return-void
.end method

.method public setTrackInnerCornerRadiusFraction(F)V
  .registers 4
  .line 217
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->trackInnerCornerRadiusFraction:F
    cmpl-float v0, v0, p1
    if-eqz v0, :L0
  .line 218
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    const/high16 v1, 16128
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    iput p1, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->trackInnerCornerRadiusFraction:F
  .line 219
    iget-object p1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast p1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    const/4 v0, 1
    iput-boolean v0, p1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->useRelativeTrackInnerCornerRadius:Z
  .line 220
    iget-object p1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast p1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iput-boolean v0, p1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->hasInnerCornerRadius:Z
  .line 221
    iget-object p1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast p1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->validateSpec()V
  .line 222
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->invalidate()V
  :L0
    return-void
.end method

.method public setTrackStopIndicatorPadding(Ljava/lang/Integer;)V
  .registers 3
  .line 275
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget-object v0, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->trackStopIndicatorPadding:Ljava/lang/Integer;
    invoke-static { v0, p1 }, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 276
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iput-object p1, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->trackStopIndicatorPadding:Ljava/lang/Integer;
  .line 277
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->invalidate()V
  :L0
    return-void
.end method

.method public setTrackStopIndicatorSize(I)V
  .registers 4
  .line 247
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget v0, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->trackStopIndicatorSize:I
    if-eq v0, p1, :L0
  .line 248
    iget-object v0, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget-object v1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast v1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    iget v1, v1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->trackThickness:I
    invoke-static { p1, v1 }, Ljava/lang/Math;->min(II)I
    move-result p1
    iput p1, v0, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->trackStopIndicatorSize:I
  .line 249
    iget-object p1, p0, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->spec:Lcom/google/android/material/progressindicator/BaseProgressIndicatorSpec;
    check-cast p1, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;
    invoke-virtual { p1 }, Lcom/google/android/material/progressindicator/LinearProgressIndicatorSpec;->validateSpec()V
  .line 250
    invoke-virtual { p0 }, Lcom/google/android/material/progressindicator/LinearProgressIndicator;->invalidate()V
  :L0
    return-void
.end method
