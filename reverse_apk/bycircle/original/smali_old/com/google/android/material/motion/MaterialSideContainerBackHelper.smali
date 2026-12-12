.class public Lcom/google/android/material/motion/MaterialSideContainerBackHelper;
.super Lcom/google/android/material/motion/MaterialBackAnimationHelper;
.source "MaterialSideContainerBackHelper.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/android/material/motion/MaterialBackAnimationHelper<",
    "Landroid/view/View;",
    ">;"
  }
.end annotation

.field private final maxScaleXDistanceGrow:F

.field private final maxScaleXDistanceShrink:F

.field private final maxScaleYDistance:F

.method public constructor <init>(Landroid/view/View;)V
  .registers 3
  .line 57
    invoke-direct { p0, p1 }, Lcom/google/android/material/motion/MaterialBackAnimationHelper;-><init>(Landroid/view/View;)V
  .line 59
    invoke-virtual { p1 }, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object p1
  .line 60
    sget v0, Lcom/google/android/material/R$dimen;->m3_back_progress_side_container_max_scale_x_distance_shrink:I
  .line 61
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
    iput v0, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->maxScaleXDistanceShrink:F
  .line 62
    sget v0, Lcom/google/android/material/R$dimen;->m3_back_progress_side_container_max_scale_x_distance_grow:I
  .line 63
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v0
    iput v0, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->maxScaleXDistanceGrow:F
  .line 64
    sget v0, Lcom/google/android/material/R$dimen;->m3_back_progress_side_container_max_scale_y_distance:I
  .line 65
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result p1
    iput p1, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->maxScaleYDistance:F
    return-void
.end method

.method private checkAbsoluteGravity(II)Z
  .registers 4
  .line 190
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutDirection()I
    move-result v0
    invoke-static { p1, v0 }, Landroid/view/Gravity;->getAbsoluteGravity(II)I
    move-result p1
    and-int/2addr p1, p2
    if-ne p1, p2, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private getEdgeMargin(Z)I
  .registers 4
  .line 195
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 196
    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v1, :L2
  .line 197
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz p1, :L0
  .line 198
    iget p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    goto :L1
  :L0
    iget p1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
  :L1
    return p1
  :L2
    const/4 p1, 0
    return p1
.end method

.method public cancelBackProgress()V
  .registers 11
  .line 168
    invoke-super { p0 }, Lcom/google/android/material/motion/MaterialBackAnimationHelper;->onCancelBackProgress()Landroidx/activity/BackEventCompat;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 172
    new-instance v0, Landroid/animation/AnimatorSet;
    invoke-direct { v0 }, Landroid/animation/AnimatorSet;-><init>()V
    const/4 v1, 2
  .line 173
    new-array v1, v1, [Landroid/animation/Animator;
    iget-object v2, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    sget-object v3, Landroid/view/View;->SCALE_X:Landroid/util/Property;
    const/4 v4, 1
    new-array v5, v4, [F
    const/4 v6, 0
    const/high16 v7, 16256
    aput v7, v5, v6
  .line 174
    invoke-static { v2, v3, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v2
    aput-object v2, v1, v6
    iget-object v2, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    sget-object v3, Landroid/view/View;->SCALE_Y:Landroid/util/Property;
    new-array v5, v4, [F
    aput v7, v5, v6
  .line 175
    invoke-static { v2, v3, v5 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v2
    aput-object v2, v1, v4
  .line 173
    invoke-virtual { v0, v1 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 177
    iget-object v1, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    instance-of v1, v1, Landroid/view/ViewGroup;
    if-eqz v1, :L2
  .line 178
    iget-object v1, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    check-cast v1, Landroid/view/ViewGroup;
    move v2, v6
  :L1
  .line 179
    invoke-virtual { v1 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v3
    if-ge v2, v3, :L2
  .line 180
    invoke-virtual { v1, v2 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 181
    new-array v5, v4, [Landroid/animation/Animator;
    sget-object v8, Landroid/view/View;->SCALE_Y:Landroid/util/Property;
    new-array v9, v4, [F
    aput v7, v9, v6
    invoke-static { v3, v8, v9 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v3
    aput-object v3, v5, v6
    invoke-virtual { v0, v5 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
  .line 185
    iget v1, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->cancelDuration:I
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 186
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->start()V
    return-void
.end method

.method public finishBackProgress(Landroidx/activity/BackEventCompat;ILandroid/animation/Animator$AnimatorListener;Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .registers 12
  .line 142
    invoke-virtual { p1 }, Landroidx/activity/BackEventCompat;->getSwipeEdge()I
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    if-nez v0, :L0
    move v0, v1
    goto :L1
  :L0
    move v0, v2
  :L1
    const/4 v3, 3
  .line 143
    invoke-direct { p0, p2, v3 }, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->checkAbsoluteGravity(II)Z
    move-result v3
  .line 144
    iget-object v4, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    invoke-virtual { v4 }, Landroid/view/View;->getWidth()I
    move-result v4
    int-to-float v4, v4
    iget-object v5, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    invoke-virtual { v5 }, Landroid/view/View;->getScaleX()F
    move-result v5
    mul-float/2addr v4, v5
    invoke-direct { p0, v3 }, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->getEdgeMargin(Z)I
    move-result v5
    int-to-float v5, v5
    add-float/2addr v4, v5
  .line 145
    iget-object v5, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    sget-object v6, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;
    if-eqz v3, :L2
    neg-float v4, v4
  :L2
  .line 146
    new-array v1, v1, [F
    aput v4, v1, v2
    invoke-static { v5, v6, v1 }, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;
    move-result-object v1
    if-eqz p4, :L3
  .line 148
    invoke-virtual { v1, p4 }, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  :L3
  .line 150
    new-instance p4, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;
    invoke-direct { p4 }, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V
    invoke-virtual { v1, p4 }, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 151
    iget p4, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->hideDurationMax:I
    iget v2, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->hideDurationMin:I
  .line 152
    invoke-virtual { p1 }, Landroidx/activity/BackEventCompat;->getProgress()F
    move-result p1
    invoke-static { p4, v2, p1 }, Lcom/google/android/material/animation/AnimationUtils;->lerp(IIF)I
    move-result p1
    int-to-long v2, p1
  .line 151
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;
  .line 153
    new-instance p1, Lcom/google/android/material/motion/MaterialSideContainerBackHelper$1;
    invoke-direct { p1, p0, v0, p2 }, Lcom/google/android/material/motion/MaterialSideContainerBackHelper$1;-><init>(Lcom/google/android/material/motion/MaterialSideContainerBackHelper;ZI)V
    invoke-virtual { v1, p1 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    if-eqz p3, :L4
  .line 162
    invoke-virtual { v1, p3 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  :L4
  .line 164
    invoke-virtual { v1 }, Landroid/animation/ObjectAnimator;->start()V
    return-void
.end method

.method public startBackProgress(Landroidx/activity/BackEventCompat;)V
  .registers 2
  .line 69
    invoke-super { p0, p1 }, Lcom/google/android/material/motion/MaterialBackAnimationHelper;->onStartBackProgress(Landroidx/activity/BackEventCompat;)V
    return-void
.end method

.method public updateBackProgress(FZI)V
  .registers 15
  .line 83
    invoke-virtual { p0, p1 }, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->interpolateProgress(F)F
    move-result p1
    const/4 v0, 3
  .line 84
    invoke-direct { p0, p3, v0 }, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->checkAbsoluteGravity(II)Z
    move-result p3
    const/4 v0, 0
    if-ne p2, p3, :L0
    const/4 p2, 1
    goto :L1
  :L0
    move p2, v0
  :L1
  .line 88
    iget-object v1, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
  .line 89
    iget-object v2, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getHeight()I
    move-result v2
    int-to-float v3, v1
    const/4 v4, 0
    cmpg-float v5, v3, v4
    if-lez v5, :L16
    int-to-float v2, v2
    cmpg-float v5, v2, v4
    if-gtz v5, :L2
    goto/16 :L16
  :L2
  .line 95
    iget v5, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->maxScaleXDistanceShrink:F
    div-float/2addr v5, v3
  .line 96
    iget v6, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->maxScaleXDistanceGrow:F
    div-float/2addr v6, v3
  .line 97
    iget v7, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->maxScaleYDistance:F
    div-float/2addr v7, v2
  .line 99
    iget-object v2, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    if-eqz p3, :L3
    move v3, v4
  :L3
    invoke-virtual { v2, v3 }, Landroid/view/View;->setPivotX(F)V
    if-eqz p2, :L4
    goto :L5
  :L4
    neg-float v6, v5
  :L5
  .line 101
    invoke-static { v4, v6, p1 }, Lcom/google/android/material/animation/AnimationUtils;->lerp(FFF)F
    move-result v2
    const/high16 v3, 16256
    add-float v5, v2, v3
  .line 103
    invoke-static { v4, v7, p1 }, Lcom/google/android/material/animation/AnimationUtils;->lerp(FFF)F
    move-result p1
    sub-float p1, v3, p1
  .line 106
    invoke-static { v5 }, Ljava/lang/Float;->isNaN(F)Z
    move-result v6
    if-nez v6, :L16
    invoke-static { p1 }, Ljava/lang/Float;->isNaN(F)Z
    move-result v6
    if-eqz v6, :L6
    goto :L16
  :L6
  .line 110
    iget-object v6, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    invoke-virtual { v6, v5 }, Landroid/view/View;->setScaleX(F)V
  .line 111
    iget-object v6, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    invoke-virtual { v6, p1 }, Landroid/view/View;->setScaleY(F)V
  .line 113
    iget-object v6, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    instance-of v6, v6, Landroid/view/ViewGroup;
    if-eqz v6, :L16
  .line 114
    iget-object v6, p0, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->view:Landroid/view/View;
    check-cast v6, Landroid/view/ViewGroup;
  :L7
  .line 115
    invoke-virtual { v6 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v7
    if-ge v0, v7, :L16
  .line 116
    invoke-virtual { v6, v0 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v7
    if-eqz p3, :L8
  .line 121
    invoke-virtual { v7 }, Landroid/view/View;->getRight()I
    move-result v8
    sub-int v8, v1, v8
    invoke-virtual { v7 }, Landroid/view/View;->getWidth()I
    move-result v9
    add-int/2addr v8, v9
    goto :L9
  :L8
  .line 122
    invoke-virtual { v7 }, Landroid/view/View;->getLeft()I
    move-result v8
    neg-int v8, v8
  :L9
    int-to-float v8, v8
  .line 119
    invoke-virtual { v7, v8 }, Landroid/view/View;->setPivotX(F)V
  .line 123
    invoke-virtual { v7 }, Landroid/view/View;->getTop()I
    move-result v8
    neg-int v8, v8
    int-to-float v8, v8
    invoke-virtual { v7, v8 }, Landroid/view/View;->setPivotY(F)V
    if-eqz p2, :L10
    sub-float v8, v3, v2
    goto :L11
  :L10
    move v8, v3
  :L11
    cmpl-float v9, p1, v4
    if-eqz v9, :L12
    div-float v9, v5, p1
    mul-float/2addr v9, v8
    goto :L13
  :L12
    move v9, v3
  :L13
  .line 127
    invoke-static { v8 }, Ljava/lang/Float;->isNaN(F)Z
    move-result v10
    if-nez v10, :L15
    invoke-static { v9 }, Ljava/lang/Float;->isNaN(F)Z
    move-result v10
    if-eqz v10, :L14
    goto :L15
  :L14
  .line 131
    invoke-virtual { v7, v8 }, Landroid/view/View;->setScaleX(F)V
  .line 132
    invoke-virtual { v7, v9 }, Landroid/view/View;->setScaleY(F)V
  :L15
    add-int/lit8 v0, v0, 1
    goto :L7
  :L16
    return-void
.end method

.method public updateBackProgress(Landroidx/activity/BackEventCompat;I)V
  .registers 4
  .line 73
    invoke-super { p0, p1 }, Lcom/google/android/material/motion/MaterialBackAnimationHelper;->onUpdateBackProgress(Landroidx/activity/BackEventCompat;)Landroidx/activity/BackEventCompat;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 77
    invoke-virtual { p1 }, Landroidx/activity/BackEventCompat;->getSwipeEdge()I
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
  .line 78
    invoke-virtual { p1 }, Landroidx/activity/BackEventCompat;->getProgress()F
    move-result p1
    invoke-virtual { p0, p1, v0, p2 }, Lcom/google/android/material/motion/MaterialSideContainerBackHelper;->updateBackProgress(FZI)V
    return-void
.end method
