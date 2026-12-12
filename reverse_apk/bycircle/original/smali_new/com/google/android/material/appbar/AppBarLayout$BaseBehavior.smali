.class public Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;
.super Lcom/google/android/material/appbar/HeaderBehavior;
.source "AppBarLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/appbar/AppBarLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 12
  name = "BaseBehavior"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback;,
    Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Lcom/google/android/material/appbar/AppBarLayout;",
    ">",
    "Lcom/google/android/material/appbar/HeaderBehavior<",
    "TT;>;"
  }
.end annotation

.field private final static MAX_OFFSET_ANIMATION_DURATION:I = 600

.field private lastNestedScrollingChildRef:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field private lastStartedType:I

.field private offsetAnimator:Landroid/animation/ValueAnimator;

.field private offsetDelta:I

.field private onDragCallback:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback;

.field private savedState:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;

.method public constructor <init>()V
  .registers 1
  .line 1613
    invoke-direct { p0 }, Lcom/google/android/material/appbar/HeaderBehavior;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 1616
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/appbar/HeaderBehavior;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;Landroidx/coordinatorlayout/widget/CoordinatorLayout;)Landroid/view/View;
  .registers 2
  .line 1585
    invoke-direct { p0, p1 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getChildWithScrollingBehavior(Landroidx/coordinatorlayout/widget/CoordinatorLayout;)Landroid/view/View;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$100(Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;Lcom/google/android/material/appbar/AppBarLayout;)Z
  .registers 2
  .line 1585
    invoke-direct { p0, p1 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->childrenHaveScrollFlags(Lcom/google/android/material/appbar/AppBarLayout;)Z
    move-result p0
    return p0
.end method

.method static synthetic access$200(Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;)I
  .registers 1
  .line 1585
    iget p0, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetDelta:I
    return p0
.end method

.method private addAccessibilityDelegateIfNeeded(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;)V"
    }
  .end annotation
  .registers 4
  .line 1972
    invoke-static { p1 }, Landroidx/core/view/ViewCompat;->hasAccessibilityDelegate(Landroid/view/View;)Z
    move-result v0
    if-nez v0, :L0
  .line 1973
    new-instance v0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$2;
    invoke-direct { v0, p0, p2, p1 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$2;-><init>(Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;Lcom/google/android/material/appbar/AppBarLayout;Landroidx/coordinatorlayout/widget/CoordinatorLayout;)V
    invoke-static { p1, v0 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
  :L0
    return-void
.end method

.method private animateOffsetTo(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;IF)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;IF)V"
    }
  .end annotation
  .registers 7
  .line 1744
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getTopBottomOffsetForScrollingSibling()I
    move-result v0
    sub-int/2addr v0, p3
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v0
  .line 1747
    invoke-static { p4 }, Ljava/lang/Math;->abs(F)F
    move-result p4
    const/4 v1, 0
    cmpl-float v1, p4, v1
    if-lez v1, :L0
    int-to-float v0, v0
    div-float/2addr v0, p4
    const/high16 p4, 17530
    mul-float/2addr v0, p4
  .line 1749
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result p4
    mul-int/lit8 p4, p4, 3
    goto :L1
  :L0
    int-to-float p4, v0
  .line 1751
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getHeight()I
    move-result v0
    int-to-float v0, v0
    div-float/2addr p4, v0
    const/high16 v0, 16256
    add-float/2addr p4, v0
    const/high16 v0, 17174
    mul-float/2addr p4, v0
    float-to-int p4, p4
  :L1
  .line 1755
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->animateOffsetWithDuration(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;II)V
    return-void
.end method

.method private animateOffsetWithDuration(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;II)V"
    }
  .end annotation
  .registers 8
  .line 1763
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getTopBottomOffsetForScrollingSibling()I
    move-result v0
    if-ne v0, p3, :L1
  .line 1765
    iget-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetAnimator:Landroid/animation/ValueAnimator;
    if-eqz p1, :L0
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result p1
    if-eqz p1, :L0
  .line 1766
    iget-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->cancel()V
  :L0
    return-void
  :L1
  .line 1771
    iget-object v1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetAnimator:Landroid/animation/ValueAnimator;
    if-nez v1, :L2
  .line 1772
    new-instance v1, Landroid/animation/ValueAnimator;
    invoke-direct { v1 }, Landroid/animation/ValueAnimator;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetAnimator:Landroid/animation/ValueAnimator;
  .line 1773
    sget-object v2, Lcom/google/android/material/animation/AnimationUtils;->DECELERATE_INTERPOLATOR:Landroid/animation/TimeInterpolator;
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 1774
    iget-object v1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetAnimator:Landroid/animation/ValueAnimator;
    new-instance v2, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$1;
    invoke-direct { v2, p0, p1, p2 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$1;-><init>(Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    goto :L3
  :L2
  .line 1783
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->cancel()V
  :L3
  .line 1786
    iget-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetAnimator:Landroid/animation/ValueAnimator;
    const/16 p2, 600
    invoke-static { p4, p2 }, Ljava/lang/Math;->min(II)I
    move-result p2
    int-to-long v1, p2
    invoke-virtual { p1, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 1787
    iget-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetAnimator:Landroid/animation/ValueAnimator;
    filled-new-array { v0, p3 }, [I
    move-result-object p2
    invoke-virtual { p1, p2 }, Landroid/animation/ValueAnimator;->setIntValues([I)V
  .line 1788
    iget-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method private calculateSnapOffset(III)I
  .registers 5
    add-int v0, p2, p3
  .line 1867
    div-int/lit8 v0, v0, 2
    if-ge p1, v0, :L0
    return p2
  :L0
    return p3
.end method

.method private canScrollChildren(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;",
      "Landroid/view/View;",
      ")Z"
    }
  .end annotation
  .registers 5
  .line 1652
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->hasScrollableChildren()Z
    move-result v0
    if-eqz v0, :L0
  .line 1653
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getHeight()I
    move-result p1
    invoke-virtual { p3 }, Landroid/view/View;->getHeight()I
    move-result p3
    sub-int/2addr p1, p3
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getHeight()I
    move-result p2
    if-gt p1, p2, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method private static checkFlag(II)Z
  .registers 2
    and-int/2addr p0, p1
    if-ne p0, p1, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method private childrenHaveScrollFlags(Lcom/google/android/material/appbar/AppBarLayout;)Z
  .registers 6
  .line 2079
    invoke-virtual { p1 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildCount()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L2
  .line 2081
    invoke-virtual { p1, v2 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 2082
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    check-cast v3, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;
  .line 2083
    iget v3, v3, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
    if-eqz v3, :L1
    const/4 p1, 1
    return p1
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return v1
.end method

.method private findFirstScrollingChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;)Landroid/view/View;
  .registers 6
  .line 2338
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L3
  .line 2339
    invoke-virtual { p1, v1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 2340
    instance-of v3, v2, Landroidx/core/view/NestedScrollingChild;
    if-nez v3, :L2
    instance-of v3, v2, Landroid/widget/AbsListView;
    if-nez v3, :L2
    instance-of v3, v2, Landroid/widget/ScrollView;
    if-eqz v3, :L1
    goto :L2
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    return-object v2
  :L3
    const/4 p1, 0
    return-object p1
.end method

.method private static getAppBarChildOnOffset(Lcom/google/android/material/appbar/AppBarLayout;I)Landroid/view/View;
  .registers 6
  .line 2326
    invoke-static { p1 }, Ljava/lang/Math;->abs(I)I
    move-result p1
  .line 2327
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
  .line 2328
    invoke-virtual { p0, v1 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 2329
    invoke-virtual { v2 }, Landroid/view/View;->getTop()I
    move-result v3
    if-lt p1, v3, :L1
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v3
    if-gt p1, v3, :L1
    return-object v2
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    const/4 p0, 0
    return-object p0
.end method

.method private getChildIndexOnOffset(Lcom/google/android/material/appbar/AppBarLayout;I)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;I)I"
    }
  .end annotation
  .registers 10
  .line 1792
    invoke-virtual { p1 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L3
  .line 1793
    invoke-virtual { p1, v1 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 1794
    invoke-virtual { v2 }, Landroid/view/View;->getTop()I
    move-result v3
  .line 1795
    invoke-virtual { v2 }, Landroid/view/View;->getBottom()I
    move-result v4
  .line 1797
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;
  .line 1798
    invoke-virtual { v2 }, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->getScrollFlags()I
    move-result v5
    const/16 v6, 32
    invoke-static { v5, v6 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->checkFlag(II)Z
    move-result v5
    if-eqz v5, :L1
  .line 1800
    iget v5, v2, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->topMargin:I
    sub-int/2addr v3, v5
  .line 1801
    iget v2, v2, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->bottomMargin:I
    add-int/2addr v4, v2
  :L1
    neg-int v2, p2
    if-gt v3, v2, :L2
    if-lt v4, v2, :L2
    return v1
  :L2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
    const/4 p1, -1
    return p1
.end method

.method private getChildWithScrollingBehavior(Landroidx/coordinatorlayout/widget/CoordinatorLayout;)Landroid/view/View;
  .registers 6
  .line 2065
    invoke-virtual { p1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getChildCount()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
  .line 2067
    invoke-virtual { p1, v1 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 2070
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    check-cast v3, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
  .line 2071
    invoke-virtual { v3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->getBehavior()Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
    move-result-object v3
    instance-of v3, v3, Lcom/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior;
    if-eqz v3, :L1
    return-object v2
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    const/4 p1, 0
    return-object p1
.end method

.method private interpolateOffset(Lcom/google/android/material/appbar/AppBarLayout;I)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;I)I"
    }
  .end annotation
  .registers 11
  .line 2205
    invoke-static { p2 }, Ljava/lang/Math;->abs(I)I
    move-result v0
  .line 2207
    invoke-virtual { p1 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildCount()I
    move-result v1
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v1, :L4
  .line 2208
    invoke-virtual { p1, v3 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v4
  .line 2209
    invoke-virtual { v4 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v5
    check-cast v5, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;
  .line 2210
    invoke-virtual { v5 }, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->getScrollInterpolator()Landroid/view/animation/Interpolator;
    move-result-object v6
  .line 2212
    invoke-virtual { v4 }, Landroid/view/View;->getTop()I
    move-result v7
    if-lt v0, v7, :L3
    invoke-virtual { v4 }, Landroid/view/View;->getBottom()I
    move-result v7
    if-gt v0, v7, :L3
    if-eqz v6, :L4
  .line 2215
    invoke-virtual { v5 }, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->getScrollFlags()I
    move-result v1
    and-int/lit8 v3, v1, 1
    if-eqz v3, :L1
  .line 2218
    invoke-virtual { v4 }, Landroid/view/View;->getHeight()I
    move-result v2
    iget v3, v5, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->topMargin:I
    add-int/2addr v2, v3
    iget v3, v5, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->bottomMargin:I
    add-int/2addr v2, v3
    and-int/lit8 v1, v1, 2
    if-eqz v1, :L1
  .line 2223
    invoke-virtual { v4 }, Landroid/view/View;->getMinimumHeight()I
    move-result v1
    sub-int/2addr v2, v1
  :L1
  .line 2227
    invoke-virtual { v4 }, Landroid/view/View;->getFitsSystemWindows()Z
    move-result v1
    if-eqz v1, :L2
  .line 2228
    invoke-virtual { p1 }, Lcom/google/android/material/appbar/AppBarLayout;->getTopInset()I
    move-result p1
    sub-int/2addr v2, p1
  :L2
    if-lez v2, :L4
  .line 2232
    invoke-virtual { v4 }, Landroid/view/View;->getTop()I
    move-result p1
    sub-int/2addr v0, p1
    int-to-float p1, v2
    int-to-float v0, v0
    div-float/2addr v0, p1
  .line 2236
    invoke-interface { v6, v0 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v0
    mul-float/2addr p1, v0
  .line 2234
    invoke-static { p1 }, Ljava/lang/Math;->round(F)I
    move-result p1
  .line 2239
    invoke-static { p2 }, Ljava/lang/Integer;->signum(I)I
    move-result p2
    invoke-virtual { v4 }, Landroid/view/View;->getTop()I
    move-result v0
    add-int/2addr v0, p1
    mul-int/2addr p2, v0
    return p2
  :L3
    add-int/lit8 v3, v3, 1
    goto :L0
  :L4
    return p2
.end method

.method private shouldJumpElevationState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;)Z"
    }
  .end annotation
  .registers 7
  .line 2309
    invoke-virtual { p1, p2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->getDependents(Landroid/view/View;)Ljava/util/List;
    move-result-object p1
  .line 2310
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p2
    const/4 v0, 0
    move v1, v0
  :L0
    if-ge v1, p2, :L3
  .line 2311
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/view/View;
  .line 2313
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
  .line 2314
    invoke-virtual { v2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->getBehavior()Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
    move-result-object v2
  .line 2316
    instance-of v3, v2, Lcom/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior;
    if-eqz v3, :L2
  .line 2317
    check-cast v2, Lcom/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior;
    invoke-virtual { v2 }, Lcom/google/android/material/appbar/AppBarLayout$ScrollingViewBehavior;->getOverlayTop()I
    move-result p1
    if-eqz p1, :L1
    const/4 p1, 1
    return p1
  :L1
    return v0
  :L2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
    return v0
.end method

.method private snapToChildIfNeeded(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;)V"
    }
  .end annotation
  .registers 11
  .line 1812
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getTopInset()I
    move-result v0
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getPaddingTop()I
    move-result v1
    add-int/2addr v0, v1
  .line 1816
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getTopBottomOffsetForScrollingSibling()I
    move-result v1
    sub-int/2addr v1, v0
  .line 1817
    invoke-direct { p0, p2, v1 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getChildIndexOnOffset(Lcom/google/android/material/appbar/AppBarLayout;I)I
    move-result v2
    if-ltz v2, :L5
  .line 1819
    invoke-virtual { p2, v2 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 1820
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v4
    check-cast v4, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;
  .line 1821
    invoke-virtual { v4 }, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->getScrollFlags()I
    move-result v5
    and-int/lit8 v6, v5, 17
    const/16 v7, 17
    if-ne v6, v7, :L5
  .line 1825
    invoke-virtual { v3 }, Landroid/view/View;->getTop()I
    move-result v6
    neg-int v6, v6
  .line 1826
    invoke-virtual { v3 }, Landroid/view/View;->getBottom()I
    move-result v7
    neg-int v7, v7
    if-nez v2, :L0
  .line 1831
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getFitsSystemWindows()Z
    move-result v2
    if-eqz v2, :L0
  .line 1832
    invoke-virtual { v3 }, Landroid/view/View;->getFitsSystemWindows()Z
    move-result v2
    if-eqz v2, :L0
  .line 1833
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getTopInset()I
    move-result v2
    sub-int/2addr v6, v2
  :L0
    const/4 v2, 2
  .line 1836
    invoke-static { v5, v2 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->checkFlag(II)Z
    move-result v2
    if-eqz v2, :L1
  .line 1838
    invoke-virtual { v3 }, Landroid/view/View;->getMinimumHeight()I
    move-result v2
    add-int/2addr v7, v2
    goto :L3
  :L1
    const/4 v2, 5
  .line 1839
    invoke-static { v5, v2 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->checkFlag(II)Z
    move-result v2
    if-eqz v2, :L3
  .line 1843
    invoke-virtual { v3 }, Landroid/view/View;->getMinimumHeight()I
    move-result v2
    add-int/2addr v2, v7
    if-ge v1, v2, :L2
    move v6, v2
    goto :L3
  :L2
    move v7, v2
  :L3
    const/16 v2, 32
  .line 1851
    invoke-static { v5, v2 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->checkFlag(II)Z
    move-result v2
    if-eqz v2, :L4
  .line 1853
    iget v2, v4, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->topMargin:I
    add-int/2addr v6, v2
  .line 1854
    iget v2, v4, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->bottomMargin:I
    sub-int/2addr v7, v2
  :L4
  .line 1859
    invoke-direct { p0, v1, v7, v6 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->calculateSnapOffset(III)I
    move-result v1
    add-int/2addr v1, v0
  .line 1861
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange()I
    move-result v0
    neg-int v0, v0
    const/4 v2, 0
    invoke-static { v1, v0, v2 }, Landroidx/core/math/MathUtils;->clamp(III)I
    move-result v0
    const/4 v1, 0
  .line 1860
    invoke-direct { p0, p1, p2, v0, v1 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->animateOffsetTo(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;IF)V
  :L5
    return-void
.end method

.method private updateAppBarLayoutDrawableState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;IIZ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;IIZ)V"
    }
  .end annotation
  .registers 11
  .line 2258
    invoke-static { p2, p3 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getAppBarChildOnOffset(Lcom/google/android/material/appbar/AppBarLayout;I)Landroid/view/View;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L2
  .line 2261
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;
  .line 2262
    invoke-virtual { v2 }, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->getScrollFlags()I
    move-result v2
    and-int/lit8 v3, v2, 1
    if-eqz v3, :L2
  .line 2265
    invoke-virtual { v0 }, Landroid/view/View;->getMinimumHeight()I
    move-result v3
    const/4 v4, 1
    if-lez p4, :L1
    and-int/lit8 p4, v2, 12
    if-eqz p4, :L1
    neg-int p3, p3
  .line 2274
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result p4
    sub-int/2addr p4, v3
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getTopInset()I
    move-result v0
    sub-int/2addr p4, v0
    if-lt p3, p4, :L2
  :L0
    move v1, v4
    goto :L2
  :L1
    and-int/lit8 p4, v2, 2
    if-eqz p4, :L2
    neg-int p3, p3
  .line 2278
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result p4
    sub-int/2addr p4, v3
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getTopInset()I
    move-result v0
    sub-int/2addr p4, v0
    if-lt p3, p4, :L2
    goto :L0
  :L2
  .line 2283
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->isLiftOnScroll()Z
    move-result p3
    if-eqz p3, :L3
  .line 2286
    invoke-direct { p0, p1 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->findFirstScrollingChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;)Landroid/view/View;
    move-result-object p3
    invoke-virtual { p2, p3 }, Lcom/google/android/material/appbar/AppBarLayout;->shouldLift(Landroid/view/View;)Z
    move-result v1
  :L3
  .line 2289
    invoke-virtual { p2, v1 }, Lcom/google/android/material/appbar/AppBarLayout;->setLiftedState(Z)Z
    move-result p3
    if-nez p5, :L4
    if-eqz p3, :L7
  .line 2291
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->shouldJumpElevationState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)Z
    move-result p1
    if-eqz p1, :L7
  :L4
  .line 2294
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    if-eqz p1, :L5
  .line 2295
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V
  :L5
  .line 2297
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getForeground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    if-eqz p1, :L6
  .line 2298
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getForeground()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->jumpToCurrentState()V
  :L6
  .line 2300
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getStateListAnimator()Landroid/animation/StateListAnimator;
    move-result-object p1
    if-eqz p1, :L7
  .line 2301
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getStateListAnimator()Landroid/animation/StateListAnimator;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/animation/StateListAnimator;->jumpToCurrentState()V
  :L7
    return-void
.end method

.method bridge synthetic canDragView(Landroid/view/View;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 1585
    check-cast p1, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->canDragView(Lcom/google/android/material/appbar/AppBarLayout;)Z
    move-result p1
    return p1
.end method

.method canDragView(Lcom/google/android/material/appbar/AppBarLayout;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)Z"
    }
  .end annotation
  .registers 4
  .line 2094
    iget-object v0, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->onDragCallback:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback;
    if-eqz v0, :L0
  .line 2096
    invoke-virtual { v0, p1 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback;->canDrag(Lcom/google/android/material/appbar/AppBarLayout;)Z
    move-result p1
    return p1
  :L0
  .line 2100
    iget-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->lastNestedScrollingChildRef:Ljava/lang/ref/WeakReference;
    const/4 v0, 1
    if-eqz p1, :L2
  .line 2102
    invoke-virtual { p1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/view/View;
    if-eqz p1, :L1
  .line 2104
    invoke-virtual { p1 }, Landroid/view/View;->isShown()Z
    move-result v1
    if-eqz v1, :L1
    const/4 v1, -1
  .line 2105
    invoke-virtual { p1, v1 }, Landroid/view/View;->canScrollVertically(I)Z
    move-result p1
    if-nez p1, :L1
    return v0
  :L1
    const/4 p1, 0
    return p1
  :L2
    return v0
.end method

.method bridge synthetic getMaxDragOffset(Landroid/view/View;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 1585
    check-cast p1, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getMaxDragOffset(Lcom/google/android/material/appbar/AppBarLayout;)I
    move-result p1
    return p1
.end method

.method getMaxDragOffset(Lcom/google/android/material/appbar/AppBarLayout;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)I"
    }
  .end annotation
  .registers 3
  .line 2123
    invoke-virtual { p1 }, Lcom/google/android/material/appbar/AppBarLayout;->getDownNestedScrollRange()I
    move-result v0
    neg-int v0, v0
    invoke-virtual { p1 }, Lcom/google/android/material/appbar/AppBarLayout;->getTopInset()I
    move-result p1
    add-int/2addr v0, p1
    return v0
.end method

.method bridge synthetic getScrollRangeForDragFling(Landroid/view/View;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 1585
    check-cast p1, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getScrollRangeForDragFling(Lcom/google/android/material/appbar/AppBarLayout;)I
    move-result p1
    return p1
.end method

.method getScrollRangeForDragFling(Lcom/google/android/material/appbar/AppBarLayout;)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)I"
    }
  .end annotation
  .registers 2
  .line 2128
    invoke-virtual { p1 }, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange()I
    move-result p1
    return p1
.end method

.method getTopBottomOffsetForScrollingSibling()I
  .registers 3
  .line 2351
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getTopAndBottomOffset()I
    move-result v0
    iget v1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetDelta:I
    add-int/2addr v0, v1
    return v0
.end method

.method isOffsetAnimatorRunning()Z
  .registers 2
  .line 2201
    iget-object v0, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetAnimator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method bridge synthetic onFlingFinished(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)V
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
  .line 1585
    check-cast p2, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->onFlingFinished(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)V
    return-void
.end method

.method onFlingFinished(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;)V"
    }
  .end annotation
  .registers 4
  .line 2115
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->snapToChildIfNeeded(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)V
  .line 2116
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->isLiftOnScroll()Z
    move-result v0
    if-eqz v0, :L0
  .line 2117
    invoke-direct { p0, p1 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->findFirstScrollingChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;)Landroid/view/View;
    move-result-object p1
    invoke-virtual { p2, p1 }, Lcom/google/android/material/appbar/AppBarLayout;->shouldLift(Landroid/view/View;)Z
    move-result p1
    invoke-virtual { p2, p1 }, Lcom/google/android/material/appbar/AppBarLayout;->setLiftedState(Z)Z
  :L0
    return-void
.end method

.method public bridge synthetic onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null
    }
  .end annotation
  .registers 4
  .line 1585
    check-cast p2, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;I)Z
    move-result p1
    return p1
.end method

.method public onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;I)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;I)Z"
    }
  .end annotation
  .registers 11
  .line 1906
    invoke-super { p0, p1, p2, p3 }, Lcom/google/android/material/appbar/HeaderBehavior;->onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
    move-result p3
  .line 1912
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getPendingAction()I
    move-result v0
  .line 1913
    iget-object v1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->savedState:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
    const/4 v2, 0
    if-eqz v1, :L4
    and-int/lit8 v3, v0, 8
    if-nez v3, :L4
  .line 1914
    iget-boolean v0, v1, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->fullyScrolled:Z
    if-eqz v0, :L0
  .line 1916
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange()I
    move-result v0
    neg-int v0, v0
    invoke-virtual { p0, p1, p2, v0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->setHeaderTopBottomOffset(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)I
    goto/16 :L10
  :L0
  .line 1917
    iget-object v0, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->savedState:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
    iget-boolean v0, v0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->fullyExpanded:Z
    if-eqz v0, :L1
  .line 1919
    invoke-virtual { p0, p1, p2, v2 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->setHeaderTopBottomOffset(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)I
    goto :L10
  :L1
  .line 1922
    iget-object v0, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->savedState:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
    iget v0, v0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->firstVisibleChildIndex:I
    invoke-virtual { p2, v0 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 1923
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v1
    neg-int v1, v1
  .line 1924
    iget-object v3, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->savedState:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
    iget-boolean v3, v3, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->firstVisibleChildAtMinimumHeight:Z
    if-eqz v3, :L2
  .line 1925
    invoke-virtual { v0 }, Landroid/view/View;->getMinimumHeight()I
    move-result v0
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getTopInset()I
    move-result v3
    add-int/2addr v0, v3
    goto :L3
  :L2
  .line 1927
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
    int-to-float v0, v0
    iget-object v3, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->savedState:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
    iget v3, v3, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->firstVisibleChildPercentageShown:F
    mul-float/2addr v0, v3
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
  :L3
    add-int/2addr v1, v0
  .line 1929
    invoke-virtual { p0, p1, p2, v1 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->setHeaderTopBottomOffset(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)I
    goto :L10
  :L4
    if-eqz v0, :L10
    and-int/lit8 v1, v0, 4
    const/4 v3, 1
    if-eqz v1, :L5
    move v1, v3
    goto :L6
  :L5
    move v1, v2
  :L6
    and-int/lit8 v4, v0, 2
    const/4 v5, 0
    if-eqz v4, :L8
  .line 1934
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getUpNestedPreScrollRange()I
    move-result v0
    neg-int v0, v0
    if-eqz v1, :L7
  .line 1936
    invoke-direct { p0, p1, p2, v0, v5 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->animateOffsetTo(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;IF)V
    goto :L10
  :L7
  .line 1938
    invoke-virtual { p0, p1, p2, v0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->setHeaderTopBottomOffset(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)I
    goto :L10
  :L8
    and-int/2addr v0, v3
    if-eqz v0, :L10
    if-eqz v1, :L9
  .line 1942
    invoke-direct { p0, p1, p2, v2, v5 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->animateOffsetTo(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;IF)V
    goto :L10
  :L9
  .line 1944
    invoke-virtual { p0, p1, p2, v2 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->setHeaderTopBottomOffset(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)I
  :L10
  .line 1950
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->resetPendingAction()V
    const/4 v0, 0
  .line 1951
    iput-object v0, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->savedState:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
  .line 1955
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getTopAndBottomOffset()I
    move-result v0
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange()I
    move-result v1
    neg-int v1, v1
    invoke-static { v0, v1, v2 }, Landroidx/core/math/MathUtils;->clamp(III)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->setTopAndBottomOffset(I)Z
  .line 1961
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getTopAndBottomOffset()I
    move-result v4
    const/4 v5, 0
    const/4 v6, 1
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
  .line 1960
    invoke-direct/range { v1 .. v6 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->updateAppBarLayoutDrawableState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;IIZ)V
  .line 1964
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getTopAndBottomOffset()I
    move-result p1
    invoke-virtual { v3, p1 }, Lcom/google/android/material/appbar/AppBarLayout;->onOffsetChanged(I)V
  .line 1966
    invoke-direct { p0, v2, v3 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->addAccessibilityDelegateIfNeeded(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)V
    return p3
.end method

.method public bridge synthetic onMeasureChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;IIII)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096,
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null,
      null,
      null,
      null
    }
  .end annotation
  .registers 7
  .line 1585
    check-cast p2, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual/range { p0 .. p6 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->onMeasureChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;IIII)Z
    move-result p1
    return p1
.end method

.method public onMeasureChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;IIII)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;IIII)Z"
    }
  .end annotation
  .registers 14
  .line 1883
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
  .line 1884
    iget v0, v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->height:I
    const/4 v1, -2
    if-ne v0, v1, :L0
    const/4 p5, 0
  .line 1893
    invoke-static { p5, p5 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v4
    move-object v0, p1
    move-object v1, p2
    move v2, p3
    move v3, p4
    move v5, p6
  .line 1889
    invoke-virtual/range { v0 .. v5 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->onMeasureChild(Landroid/view/View;IIII)V
    const/4 p1, 1
    return p1
  :L0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v3, p3
    move v4, p4
    move v5, p5
    move v6, p6
  .line 1899
    invoke-super/range { v0 .. v6 }, Lcom/google/android/material/appbar/HeaderBehavior;->onMeasureChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;IIII)Z
    move-result p1
    return p1
.end method

.method public bridge synthetic onNestedPreScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;II[II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096,
      4096,
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null,
      null,
      null,
      null,
      null
    }
  .end annotation
  .registers 8
  .line 1585
    check-cast p2, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual/range { p0 .. p7 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->onNestedPreScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;II[II)V
    return-void
.end method

.method public onNestedPreScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;II[II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;",
      "Landroid/view/View;",
      "II[II)V"
    }
  .end annotation
  .registers 14
    if-eqz p5, :L2
    if-gez p5, :L0
  .line 1670
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange()I
    move-result p4
    neg-int p4, p4
  .line 1671
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getDownNestedPreScrollRange()I
    move-result p7
    add-int/2addr p7, p4
    goto :L1
  :L0
  .line 1674
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getUpNestedPreScrollRange()I
    move-result p4
    neg-int p4, p4
    const/4 p7, 0
  :L1
    move v4, p4
    move v5, p7
    if-eq v4, v5, :L2
    const/4 p4, 1
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v3, p5
  .line 1678
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->scroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)I
    move-result p1
    aput p1, p6, p4
    goto :L3
  :L2
    move-object v2, p2
  :L3
  .line 1681
    invoke-virtual { v2 }, Lcom/google/android/material/appbar/AppBarLayout;->isLiftOnScroll()Z
    move-result p1
    if-eqz p1, :L4
  .line 1682
    invoke-virtual { v2, p3 }, Lcom/google/android/material/appbar/AppBarLayout;->shouldLift(Landroid/view/View;)Z
    move-result p1
    invoke-virtual { v2, p1 }, Lcom/google/android/material/appbar/AppBarLayout;->setLiftedState(Z)Z
  :L4
    return-void
.end method

.method public bridge synthetic onNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;IIIII[I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096,
      4096,
      4096,
      4096,
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null,
      null,
      null,
      null,
      null,
      null,
      null
    }
  .end annotation
  .registers 10
  .line 1585
    check-cast p2, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual/range { p0 .. p9 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->onNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;IIIII[I)V
    return-void
.end method

.method public onNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;IIIII[I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;",
      "Landroid/view/View;",
      "IIIII[I)V"
    }
  .end annotation
  .registers 16
    if-gez p7, :L0
  .line 1701
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getDownNestedScrollRange()I
    move-result p3
    neg-int v4, p3
    const/4 v5, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move v3, p7
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->scroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)I
    move-result p1
    const/4 p2, 1
    aput p1, p9, p2
    goto :L1
  :L0
    move-object v1, p1
    move-object v2, p2
    move v3, p7
  :L1
    if-nez v3, :L2
  .line 1707
    invoke-direct { p0, v1, v2 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->addAccessibilityDelegateIfNeeded(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)V
  :L2
    return-void
.end method

.method public bridge synthetic onRestoreInstanceState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/os/Parcelable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null
    }
  .end annotation
  .registers 4
  .line 1585
    check-cast p2, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->onRestoreInstanceState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/os/Parcelable;)V
    return-void
.end method

.method public onRestoreInstanceState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/os/Parcelable;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;",
      "Landroid/os/Parcelable;",
      ")V"
    }
  .end annotation
  .registers 5
  .line 2364
    instance-of v0, p3, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
    if-eqz v0, :L0
  .line 2365
    check-cast p3, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
    const/4 v0, 1
    invoke-virtual { p0, p3, v0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->restoreScrollState(Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;Z)V
  .line 2366
    iget-object p3, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->savedState:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
    invoke-virtual { p3 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->getSuperState()Landroid/os/Parcelable;
    move-result-object p3
    invoke-super { p0, p1, p2, p3 }, Lcom/google/android/material/appbar/HeaderBehavior;->onRestoreInstanceState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/os/Parcelable;)V
    return-void
  :L0
  .line 2368
    invoke-super { p0, p1, p2, p3 }, Lcom/google/android/material/appbar/HeaderBehavior;->onRestoreInstanceState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/os/Parcelable;)V
    const/4 p1, 0
  .line 2369
    iput-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->savedState:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
    return-void
.end method

.method public bridge synthetic onSaveInstanceState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)Landroid/os/Parcelable;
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
  .line 1585
    check-cast p2, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->onSaveInstanceState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)Landroid/os/Parcelable;
    move-result-object p1
    return-object p1
.end method

.method public onSaveInstanceState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)Landroid/os/Parcelable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;)",
      "Landroid/os/Parcelable;"
    }
  .end annotation
  .registers 3
  .line 2356
    invoke-super { p0, p1, p2 }, Lcom/google/android/material/appbar/HeaderBehavior;->onSaveInstanceState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;)Landroid/os/Parcelable;
    move-result-object p1
  .line 2357
    invoke-virtual { p0, p1, p2 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->saveScrollState(Landroid/os/Parcelable;Lcom/google/android/material/appbar/AppBarLayout;)Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
    move-result-object p2
    if-nez p2, :L0
    return-object p1
  :L0
    return-object p2
.end method

.method public bridge synthetic onStartNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;II)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096,
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null,
      null,
      null,
      null
    }
  .end annotation
  .registers 7
  .line 1585
    check-cast p2, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual/range { p0 .. p6 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->onStartNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;Landroid/view/View;II)Z
    move-result p1
    return p1
.end method

.method public onStartNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;Landroid/view/View;II)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;",
      "Landroid/view/View;",
      "Landroid/view/View;",
      "II)Z"
    }
  .end annotation
  .registers 7
    and-int/lit8 p4, p5, 2
    if-eqz p4, :L1
  .line 1631
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->isLiftOnScroll()Z
    move-result p4
    if-nez p4, :L0
  .line 1632
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->isLifted()Z
    move-result p4
    if-nez p4, :L0
  .line 1633
    invoke-direct { p0, p1, p2, p3 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->canScrollChildren(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;)Z
    move-result p1
    if-eqz p1, :L1
  :L0
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    if-eqz p1, :L3
  .line 1635
    iget-object p2, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetAnimator:Landroid/animation/ValueAnimator;
    if-eqz p2, :L3
  .line 1637
    invoke-virtual { p2 }, Landroid/animation/ValueAnimator;->cancel()V
  :L3
    const/4 p2, 0
  .line 1641
    iput-object p2, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->lastNestedScrollingChildRef:Ljava/lang/ref/WeakReference;
  .line 1644
    iput p6, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->lastStartedType:I
    return p1
.end method

.method public bridge synthetic onStopNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null,
      null
    }
  .end annotation
  .registers 5
  .line 1585
    check-cast p2, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->onStopNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;I)V
    return-void
.end method

.method public onStopNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;",
      "Landroid/view/View;",
      "I)V"
    }
  .end annotation
  .registers 6
  .line 1718
    iget v0, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->lastStartedType:I
    if-eqz v0, :L0
    const/4 v0, 1
    if-ne p4, v0, :L1
  :L0
  .line 1720
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->snapToChildIfNeeded(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)V
  .line 1721
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->isLiftOnScroll()Z
    move-result p1
    if-eqz p1, :L1
  .line 1722
    invoke-virtual { p2, p3 }, Lcom/google/android/material/appbar/AppBarLayout;->shouldLift(Landroid/view/View;)Z
    move-result p1
    invoke-virtual { p2, p1 }, Lcom/google/android/material/appbar/AppBarLayout;->setLiftedState(Z)Z
  :L1
  .line 1727
    new-instance p1, Ljava/lang/ref/WeakReference;
    invoke-direct { p1, p3 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->lastNestedScrollingChildRef:Ljava/lang/ref/WeakReference;
    return-void
.end method

.method restoreScrollState(Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;Z)V
  .registers 4
  .line 2398
    iget-object v0, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->savedState:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
    if-eqz v0, :L1
    if-eqz p2, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 2399
    iput-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->savedState:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
    return-void
.end method

.method saveScrollState(Landroid/os/Parcelable;Lcom/google/android/material/appbar/AppBarLayout;)Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/os/Parcelable;",
      "TT;)",
      "Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;"
    }
  .end annotation
  .registers 10
  .line 2375
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getTopAndBottomOffset()I
    move-result v0
  .line 2378
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildCount()I
    move-result v1
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v1, :L8
  .line 2379
    invoke-virtual { p2, v3 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v4
  .line 2380
    invoke-virtual { v4 }, Landroid/view/View;->getBottom()I
    move-result v5
    add-int/2addr v5, v0
  .line 2382
    invoke-virtual { v4 }, Landroid/view/View;->getTop()I
    move-result v6
    add-int/2addr v6, v0
    if-gtz v6, :L7
    if-ltz v5, :L7
  .line 2383
    new-instance v1, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;
    if-nez p1, :L1
  .line 2384
    sget-object p1, Landroidx/customview/view/AbsSavedState;->EMPTY_STATE:Landroidx/customview/view/AbsSavedState;
  :L1
    invoke-direct { v1, p1 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;-><init>(Landroid/os/Parcelable;)V
    const/4 p1, 1
    if-nez v0, :L2
    move v6, p1
    goto :L3
  :L2
    move v6, v2
  :L3
  .line 2385
    iput-boolean v6, v1, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->fullyExpanded:Z
  .line 2386
    iget-boolean v6, v1, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->fullyExpanded:Z
    if-nez v6, :L4
    neg-int v0, v0
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getTotalScrollRange()I
    move-result v6
    if-lt v0, v6, :L4
    move v0, p1
    goto :L5
  :L4
    move v0, v2
  :L5
    iput-boolean v0, v1, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->fullyScrolled:Z
  .line 2387
    iput v3, v1, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->firstVisibleChildIndex:I
  .line 2389
    invoke-virtual { v4 }, Landroid/view/View;->getMinimumHeight()I
    move-result v0
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getTopInset()I
    move-result p2
    add-int/2addr v0, p2
    if-ne v5, v0, :L6
    move v2, p1
  :L6
    iput-boolean v2, v1, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->firstVisibleChildAtMinimumHeight:Z
    int-to-float p1, v5
  .line 2390
    invoke-virtual { v4 }, Landroid/view/View;->getHeight()I
    move-result p2
    int-to-float p2, p2
    div-float/2addr p1, p2
    iput p1, v1, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$SavedState;->firstVisibleChildPercentageShown:F
    return-object v1
  :L7
    add-int/lit8 v3, v3, 1
    goto :L0
  :L8
    const/4 p1, 0
    return-object p1
.end method

.method public setDragCallback(Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback;)V
  .registers 2
  .line 1736
    iput-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->onDragCallback:Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior$BaseDragCallback;
    return-void
.end method

.method bridge synthetic setHeaderTopBottomOffset(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;III)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096,
      4096,
      4096
    }
    names = {
      null,
      null,
      null,
      null,
      null
    }
  .end annotation
  .registers 6
  .line 1585
    check-cast p2, Lcom/google/android/material/appbar/AppBarLayout;
    invoke-virtual/range { p0 .. p5 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->setHeaderTopBottomOffset(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;III)I
    move-result p1
    return p1
.end method

.method setHeaderTopBottomOffset(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;III)I
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TT;III)I"
    }
  .end annotation
  .registers 14
  .line 2138
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getTopBottomOffsetForScrollingSibling()I
    move-result v0
    const/4 v1, 0
    if-eqz p4, :L8
    if-lt v0, p4, :L8
    if-gt v0, p5, :L8
  .line 2144
    invoke-static { p3, p4, p5 }, Landroidx/core/math/MathUtils;->clamp(III)I
    move-result v5
    if-eq v0, v5, :L7
  .line 2147
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->hasChildWithInterpolator()Z
    move-result p3
    if-eqz p3, :L0
  .line 2148
    invoke-direct { p0, p2, v5 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->interpolateOffset(Lcom/google/android/material/appbar/AppBarLayout;I)I
    move-result p3
    goto :L1
  :L0
    move p3, v5
  :L1
  .line 2151
    invoke-virtual { p0, p3 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->setTopAndBottomOffset(I)Z
    move-result p4
    sub-int p5, v0, v5
    sub-int p3, v5, p3
  .line 2156
    iput p3, p0, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetDelta:I
    const/4 p3, 1
    if-eqz p4, :L4
  :L2
  .line 2160
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildCount()I
    move-result v2
    if-ge v1, v2, :L4
  .line 2161
    invoke-virtual { p2, v1 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;
  .line 2162
    invoke-virtual { v2 }, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->getScrollEffect()Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;
    move-result-object v3
    if-eqz v3, :L3
  .line 2164
    invoke-virtual { v2 }, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->getScrollFlags()I
    move-result v2
    and-int/2addr v2, p3
    if-eqz v2, :L3
  .line 2166
    invoke-virtual { p2, v1 }, Lcom/google/android/material/appbar/AppBarLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getTopAndBottomOffset()I
    move-result v4
    int-to-float v4, v4
  .line 2165
    invoke-virtual { v3, p2, v2, v4 }, Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;->onOffsetChanged(Lcom/google/android/material/appbar/AppBarLayout;Landroid/view/View;F)V
  :L3
    add-int/lit8 v1, v1, 1
    goto :L2
  :L4
    if-nez p4, :L5
  .line 2171
    invoke-virtual { p2 }, Lcom/google/android/material/appbar/AppBarLayout;->hasChildWithInterpolator()Z
    move-result p4
    if-eqz p4, :L5
  .line 2176
    invoke-virtual { p1, p2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->dispatchDependentViewsChanged(Landroid/view/View;)V
  :L5
  .line 2180
    invoke-virtual { p0 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->getTopAndBottomOffset()I
    move-result p4
    invoke-virtual { p2, p4 }, Lcom/google/android/material/appbar/AppBarLayout;->onOffsetChanged(I)V
    if-ge v5, v0, :L6
    const/4 p3, -1
  :L6
    move v6, p3
    const/4 v7, 0
    move-object v2, p0
    move-object v3, p1
    move-object v4, p2
  .line 2183
    invoke-direct/range { v2 .. v7 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->updateAppBarLayoutDrawableState(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;IIZ)V
    move v1, p5
    goto :L9
  :L7
    move-object v2, p0
    move-object v3, p1
    move-object v4, p2
    goto :L9
  :L8
    move-object v2, p0
    move-object v3, p1
    move-object v4, p2
  .line 2192
    iput v1, v2, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->offsetDelta:I
  :L9
  .line 2195
    invoke-direct { p0, v3, v4 }, Lcom/google/android/material/appbar/AppBarLayout$BaseBehavior;->addAccessibilityDelegateIfNeeded(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Lcom/google/android/material/appbar/AppBarLayout;)V
    return v1
.end method
