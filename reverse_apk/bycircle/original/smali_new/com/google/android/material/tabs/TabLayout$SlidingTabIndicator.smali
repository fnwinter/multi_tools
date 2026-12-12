.class Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
.super Landroid/widget/LinearLayout;
.source "TabLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/tabs/TabLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "SlidingTabIndicator"
.end annotation

.field indicatorAnimator:Landroid/animation/ValueAnimator;

.field private layoutDirection:I

.field final synthetic this$0:Lcom/google/android/material/tabs/TabLayout;

.method constructor <init>(Lcom/google/android/material/tabs/TabLayout;Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      0
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 3
  .line 3124
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
  .line 3125
    invoke-direct { p0, p2 }, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 p1, -1
  .line 3122
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->layoutDirection:I
    const/4 p1, 0
  .line 3126
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->setWillNotDraw(Z)V
    return-void
.end method

.method static synthetic access$100(Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;)V
  .registers 1
  .line 3119
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->jumpIndicatorToSelectedPosition()V
    return-void
.end method

.method static synthetic access$1600(Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;Landroid/view/View;Landroid/view/View;F)V
  .registers 4
  .line 3119
    invoke-direct { p0, p1, p2, p3 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->tweenIndicatorPosition(Landroid/view/View;Landroid/view/View;F)V
    return-void
.end method

.method private jumpIndicatorToIndicatorPosition()V
  .registers 3
  .line 3285
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget v0, v0, Lcom/google/android/material/tabs/TabLayout;->indicatorPosition:I
    const/4 v1, -1
    if-ne v0, v1, :L0
  .line 3286
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I
    move-result v1
    iput v1, v0, Lcom/google/android/material/tabs/TabLayout;->indicatorPosition:I
  :L0
  .line 3288
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget v0, v0, Lcom/google/android/material/tabs/TabLayout;->indicatorPosition:I
    invoke-direct { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->jumpIndicatorToPosition(I)V
    return-void
.end method

.method private jumpIndicatorToPosition(I)V
  .registers 6
  .line 3266
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-static { v0 }, Lcom/google/android/material/tabs/TabLayout;->access$1400(Lcom/google/android/material/tabs/TabLayout;)I
    move-result v0
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
  .line 3267
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->getTabSelectedIndicator()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Rect;->left:I
    const/4 v1, -1
    if-ne v0, v1, :L0
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
  .line 3268
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->getTabSelectedIndicator()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Rect;->right:I
    if-eq v0, v1, :L1
  :L0
    return-void
  :L1
  .line 3271
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 3272
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-static { v1 }, Lcom/google/android/material/tabs/TabLayout;->access$1500(Lcom/google/android/material/tabs/TabLayout;)Lcom/google/android/material/tabs/TabIndicatorInterpolator;
    move-result-object v1
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v3, v2, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1, v2, v0, v3 }, Lcom/google/android/material/tabs/TabIndicatorInterpolator;->setIndicatorBoundsForTab(Lcom/google/android/material/tabs/TabLayout;Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
  .line 3274
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iput p1, v0, Lcom/google/android/material/tabs/TabLayout;->indicatorPosition:I
    return-void
.end method

.method private jumpIndicatorToSelectedPosition()V
  .registers 2
  .line 3279
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I
    move-result v0
    invoke-direct { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->jumpIndicatorToPosition(I)V
    return-void
.end method

.method private tweenIndicatorPosition(Landroid/view/View;Landroid/view/View;F)V
  .registers 11
    if-eqz p1, :L0
  .line 3307
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v0
    if-lez v0, :L0
  .line 3309
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-static { v0 }, Lcom/google/android/material/tabs/TabLayout;->access$1500(Lcom/google/android/material/tabs/TabLayout;)Lcom/google/android/material/tabs/TabIndicatorInterpolator;
    move-result-object v1
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v6, v2, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    move-object v3, p1
    move-object v4, p2
    move v5, p3
    invoke-virtual/range { v1 .. v6 }, Lcom/google/android/material/tabs/TabIndicatorInterpolator;->updateIndicatorForOffset(Lcom/google/android/material/tabs/TabLayout;Landroid/view/View;Landroid/view/View;FLandroid/graphics/drawable/Drawable;)V
    goto :L1
  :L0
  .line 3313
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object p1, p1, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    iget-object p2, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object p2, p2, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
  .line 3314
    invoke-virtual { p2 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object p2
    iget p2, p2, Landroid/graphics/Rect;->top:I
    iget-object p3, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object p3, p3, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p3 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object p3
    iget p3, p3, Landroid/graphics/Rect;->bottom:I
    const/4 v0, -1
  .line 3313
    invoke-virtual { p1, v0, p2, v0, p3 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L1
  .line 3317
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->postInvalidateOnAnimation()V
    return-void
.end method

.method private updateOrRecreateIndicatorAnimation(ZII)V
  .registers 7
  .line 3351
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget v0, v0, Lcom/google/android/material/tabs/TabLayout;->indicatorPosition:I
    if-ne v0, p2, :L0
    return-void
  :L0
  .line 3354
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 3355
    invoke-virtual { p0, p2 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    if-nez v1, :L1
  .line 3358
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->jumpIndicatorToSelectedPosition()V
    return-void
  :L1
  .line 3361
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iput p2, v2, Lcom/google/android/material/tabs/TabLayout;->indicatorPosition:I
  .line 3365
    new-instance p2, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator$1;
    invoke-direct { p2, p0, v0, v1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator$1;-><init>(Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;Landroid/view/View;Landroid/view/View;)V
    if-eqz p1, :L2
  .line 3375
    new-instance p1, Landroid/animation/ValueAnimator;
    invoke-direct { p1 }, Landroid/animation/ValueAnimator;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->indicatorAnimator:Landroid/animation/ValueAnimator;
  .line 3376
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-static { v0 }, Lcom/google/android/material/tabs/TabLayout;->access$1700(Lcom/google/android/material/tabs/TabLayout;)Landroid/animation/TimeInterpolator;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
    int-to-long v0, p3
  .line 3377
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    const/4 p3, 2
  .line 3378
    new-array p3, p3, [F
    fill-array-data p3, :L3
    invoke-virtual { p1, p3 }, Landroid/animation/ValueAnimator;->setFloatValues([F)V
  .line 3379
    invoke-virtual { p1, p2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 3380
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L2
  .line 3383
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->indicatorAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V
  .line 3384
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->indicatorAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1, p2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    return-void
  :L3
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method

.method animateIndicatorToPosition(II)V
  .registers 4
  .line 3330
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->indicatorAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
  .line 3331
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget v0, v0, Lcom/google/android/material/tabs/TabLayout;->indicatorPosition:I
    if-eq v0, p1, :L0
  .line 3333
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->indicatorAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
    const/4 v0, 1
  .line 3336
    invoke-direct { p0, v0, p1, p2 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->updateOrRecreateIndicatorAnimation(ZII)V
    return-void
.end method

.method childrenNeedLayout()Z
  .registers 5
  .line 3136
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildCount()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L2
  .line 3137
    invoke-virtual { p0, v2 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 3138
    invoke-virtual { v3 }, Landroid/view/View;->getWidth()I
    move-result v3
    if-gtz v3, :L1
    const/4 v0, 1
    return v0
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return v1
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 7
  .line 3390
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v0, v0, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/Rect;->height()I
    move-result v0
    if-gez v0, :L0
  .line 3392
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v0, v0, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
  :L0
  .line 3398
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget v1, v1, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorGravity:I
    if-eqz v1, :L3
    const/4 v2, 1
    const/4 v3, 2
    if-eq v1, v2, :L2
    const/4 v2, 0
    if-eq v1, v3, :L4
    const/4 v0, 3
    if-eq v1, v0, :L1
    move v0, v2
    goto :L4
  :L1
  .line 3413
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getHeight()I
    move-result v0
    goto :L4
  :L2
  .line 3404
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getHeight()I
    move-result v1
    sub-int/2addr v1, v0
    div-int/lit8 v2, v1, 2
  .line 3405
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getHeight()I
    move-result v1
    add-int/2addr v1, v0
    div-int/lit8 v0, v1, 2
    goto :L4
  :L3
  .line 3400
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getHeight()I
    move-result v1
    sub-int v2, v1, v0
  .line 3401
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getHeight()I
    move-result v0
  :L4
  .line 3420
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v1, v1, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/graphics/Rect;->width()I
    move-result v1
    if-lez v1, :L5
  .line 3423
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v1, v1, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v1
  .line 3424
    iget-object v3, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v3, v3, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    iget v4, v1, Landroid/graphics/Rect;->left:I
    iget v1, v1, Landroid/graphics/Rect;->right:I
    invoke-virtual { v3, v4, v2, v1, v0 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 3426
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v0, v0, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L5
  .line 3430
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->draw(Landroid/graphics/Canvas;)V
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 6
  .line 3244
    invoke-super/range { p0 .. p5 }, Landroid/widget/LinearLayout;->onLayout(ZIIII)V
    move-object p1, p0
  .line 3246
    iget-object p2, p1, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->indicatorAnimator:Landroid/animation/ValueAnimator;
    if-eqz p2, :L0
    invoke-virtual { p2 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result p2
    if-eqz p2, :L0
  .line 3251
    iget-object p2, p1, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
  .line 3252
    invoke-virtual { p2 }, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I
    move-result p2
    const/4 p3, -1
    const/4 p4, 0
  .line 3251
    invoke-direct { p0, p4, p2, p3 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->updateOrRecreateIndicatorAnimation(ZII)V
    return-void
  :L0
  .line 3255
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->jumpIndicatorToIndicatorPosition()V
    return-void
.end method

.method protected onMeasure(II)V
  .registers 11
  .line 3184
    invoke-super { p0, p1, p2 }, Landroid/widget/LinearLayout;->onMeasure(II)V
  .line 3186
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v0
    const/high16 v1, 16384
    if-eq v0, v1, :L0
    goto/16 :L12
  :L0
  .line 3195
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget v0, v0, Lcom/google/android/material/tabs/TabLayout;->tabGravity:I
    const/4 v1, 2
    const/4 v2, 1
    if-eq v0, v2, :L1
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget v0, v0, Lcom/google/android/material/tabs/TabLayout;->mode:I
    if-ne v0, v1, :L12
  :L1
  .line 3196
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildCount()I
    move-result v0
    const/4 v3, 0
    move v4, v3
    move v5, v4
  :L2
    if-ge v4, v0, :L4
  .line 3201
    invoke-virtual { p0, v4 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v6
  .line 3202
    invoke-virtual { v6 }, Landroid/view/View;->getVisibility()I
    move-result v7
    if-nez v7, :L3
  .line 3203
    invoke-virtual { v6 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v6
    invoke-static { v5, v6 }, Ljava/lang/Math;->max(II)I
    move-result v5
  :L3
    add-int/lit8 v4, v4, 1
    goto :L2
  :L4
    if-gtz v5, :L5
    goto :L12
  :L5
  .line 3212
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getContext()Landroid/content/Context;
    move-result-object v4
    const/16 v6, 16
    invoke-static { v4, v6 }, Lcom/google/android/material/internal/ViewUtils;->dpToPx(Landroid/content/Context;I)F
    move-result v4
    float-to-int v4, v4
    mul-int v6, v5, v0
  .line 3215
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getMeasuredWidth()I
    move-result v7
    mul-int/2addr v4, v1
    sub-int/2addr v7, v4
    if-gt v6, v7, :L10
    move v1, v3
  :L6
    if-ge v3, v0, :L9
  .line 3219
    invoke-virtual { p0, v3 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;
  .line 3220
    iget v6, v4, Landroid/widget/LinearLayout$LayoutParams;->width:I
    const/4 v7, 0
    if-ne v6, v5, :L7
    iget v6, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    cmpl-float v6, v6, v7
    if-eqz v6, :L8
  :L7
  .line 3221
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->width:I
  .line 3222
    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    move v1, v2
  :L8
    add-int/lit8 v3, v3, 1
    goto :L6
  :L9
    move v2, v1
    goto :L11
  :L10
  .line 3230
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iput v3, v0, Lcom/google/android/material/tabs/TabLayout;->tabGravity:I
  .line 3231
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    invoke-virtual { v0, v3 }, Lcom/google/android/material/tabs/TabLayout;->updateTabViews(Z)V
  :L11
    if-eqz v2, :L12
  .line 3237
    invoke-super { p0, p1, p2 }, Landroid/widget/LinearLayout;->onMeasure(II)V
  :L12
    return-void
.end method

.method public onRtlPropertiesChanged(I)V
  .registers 2
  .line 3170
    invoke-super { p0, p1 }, Landroid/widget/LinearLayout;->onRtlPropertiesChanged(I)V
    return-void
.end method

.method setIndicatorPositionFromTabPosition(IF)V
  .registers 5
  .line 3155
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    int-to-float v1, p1
    add-float/2addr v1, p2
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
    iput v1, v0, Lcom/google/android/material/tabs/TabLayout;->indicatorPosition:I
  .line 3156
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->indicatorAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L0
  .line 3157
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->indicatorAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
  .line 3161
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    add-int/lit8 p1, p1, 1
  .line 3163
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object p1
  .line 3165
    invoke-direct { p0, v0, p1, p2 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->tweenIndicatorPosition(Landroid/view/View;Landroid/view/View;F)V
    return-void
.end method

.method setSelectedIndicatorHeight(I)V
  .registers 6
  .line 3130
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v0, v0, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
  .line 3131
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->this$0:Lcom/google/android/material/tabs/TabLayout;
    iget-object v1, v1, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    iget v2, v0, Landroid/graphics/Rect;->left:I
    const/4 v3, 0
    iget v0, v0, Landroid/graphics/Rect;->right:I
    invoke-virtual { v1, v2, v3, v0, p1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 3132
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->requestLayout()V
    return-void
.end method
