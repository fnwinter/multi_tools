.class public Landroidx/slidingpanelayout/widget/SlidingPaneLayout;
.super Landroid/view/ViewGroup;
.implements Landroidx/customview/widget/Openable;
.source "SlidingPaneLayout.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DisableLayerRunnable;,
    Landroidx/slidingpanelayout/widget/SlidingPaneLayout$TouchBlocker;,
    Landroidx/slidingpanelayout/widget/SlidingPaneLayout$AccessibilityDelegate;,
    Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;,
    Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;,
    Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;,
    Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SimplePanelSlideListener;,
    Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;
  }
.end annotation

.field private final static ACCESSIBILITY_CLASS_NAME:Ljava/lang/String; = "androidx.slidingpanelayout.widget.SlidingPaneLayout"

.field public final static LOCK_MODE_LOCKED:I = 3

.field public final static LOCK_MODE_LOCKED_CLOSED:I = 2

.field public final static LOCK_MODE_LOCKED_OPEN:I = 1

.field public final static LOCK_MODE_UNLOCKED:I = 0

.field private final static MIN_FLING_VELOCITY:I = 400

.field private final static TAG:Ljava/lang/String; = "SlidingPaneLayout"

.field private static sEdgeSizeUsingSystemGestureInsets:Z

.field private mCanSlide:Z

.field private mCoveredFadeColor:I

.field private mDisplayListReflectionLoaded:Z

.field final mDragHelper:Landroidx/customview/widget/ViewDragHelper;

.field private mFirstLayout:Z

.field mFoldingFeature:Landroidx/window/layout/FoldingFeature;

.field private mFoldingFeatureObserver:Landroidx/slidingpanelayout/widget/FoldingFeatureObserver;

.field private mGetDisplayList:Ljava/lang/reflect/Method;

.field private mInitialMotionX:F

.field private mInitialMotionY:F

.field mIsUnableToDrag:Z

.field private mLockMode:I

.field private mOnFoldingFeatureChangeListener:Landroidx/slidingpanelayout/widget/FoldingFeatureObserver$OnFoldingFeatureChangeListener;

.field private mPanelSlideListener:Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;

.field private final mPanelSlideListeners:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;",
      ">;"
    }
  .end annotation
.end field

.field private mParallaxBy:I

.field private mParallaxOffset:F

.field final mPostedRunnables:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DisableLayerRunnable;",
      ">;"
    }
  .end annotation
.end field

.field mPreservedOpenState:Z

.field private mRecreateDisplayList:Ljava/lang/reflect/Field;

.field private mShadowDrawableLeft:Landroid/graphics/drawable/Drawable;

.field private mShadowDrawableRight:Landroid/graphics/drawable/Drawable;

.field mSlideOffset:F

.field mSlideRange:I

.field mSlideableView:Landroid/view/View;

.field private mSliderFadeColor:I

.field private final mTmpRect:Landroid/graphics/Rect;

.method static constructor <clinit>()V
  .registers 2
  .line 232
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    sput-boolean v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->sEdgeSizeUsingSystemGestureInsets:Z
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 315
    invoke-direct { p0, p1, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 319
    invoke-direct { p0, p1, p2, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 5
  .line 324
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p2, 0
  .line 122
    iput p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSliderFadeColor:I
    const/high16 p3, 16256
  .line 154
    iput p3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
  .line 181
    new-instance p3, Ljava/util/concurrent/CopyOnWriteArrayList;
    invoke-direct { p3 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V
    iput-object p3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPanelSlideListeners:Ljava/util/List;
    const/4 p3, 1
  .line 192
    iput-boolean p3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFirstLayout:Z
  .line 194
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mTmpRect:Landroid/graphics/Rect;
  .line 196
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPostedRunnables:Ljava/util/ArrayList;
  .line 298
    new-instance v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$1;
    invoke-direct { v0, p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$1;-><init>(Landroidx/slidingpanelayout/widget/SlidingPaneLayout;)V
    iput-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mOnFoldingFeatureChangeListener:Landroidx/slidingpanelayout/widget/FoldingFeatureObserver$OnFoldingFeatureChangeListener;
  .line 326
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v0
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F
  .line 328
    invoke-virtual { p0, p2 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->setWillNotDraw(Z)V
  .line 330
    new-instance p2, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$AccessibilityDelegate;
    invoke-direct { p2, p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$AccessibilityDelegate;-><init>(Landroidx/slidingpanelayout/widget/SlidingPaneLayout;)V
    invoke-static { p0, p2 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
  .line 331
    invoke-static { p0, p3 }, Landroidx/core/view/ViewCompat;->setImportantForAccessibility(Landroid/view/View;I)V
  .line 333
    new-instance p2, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;
    invoke-direct { p2, p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DragHelperCallback;-><init>(Landroidx/slidingpanelayout/widget/SlidingPaneLayout;)V
    const/high16 p3, 16128
    invoke-static { p0, p3, p2 }, Landroidx/customview/widget/ViewDragHelper;->create(Landroid/view/ViewGroup;FLandroidx/customview/widget/ViewDragHelper$Callback;)Landroidx/customview/widget/ViewDragHelper;
    move-result-object p2
    iput-object p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    const/high16 p3, 17352
    mul-float/2addr v0, p3
  .line 334
    invoke-virtual { p2, v0 }, Landroidx/customview/widget/ViewDragHelper;->setMinVelocity(F)V
  .line 336
    invoke-static { p1 }, Landroidx/window/layout/WindowInfoTracker;->getOrCreate(Landroid/content/Context;)Landroidx/window/layout/WindowInfoTracker;
    move-result-object p2
  .line 337
    invoke-static { p1 }, Landroidx/core/content/ContextCompat;->getMainExecutor(Landroid/content/Context;)Ljava/util/concurrent/Executor;
    move-result-object p1
  .line 338
    new-instance p3, Landroidx/slidingpanelayout/widget/FoldingFeatureObserver;
    invoke-direct { p3, p2, p1 }, Landroidx/slidingpanelayout/widget/FoldingFeatureObserver;-><init>(Landroidx/window/layout/WindowInfoTracker;Ljava/util/concurrent/Executor;)V
  .line 340
    invoke-direct { p0, p3 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->setFoldingFeatureObserver(Landroidx/slidingpanelayout/widget/FoldingFeatureObserver;)V
    return-void
.end method

.method private closePane(I)Z
  .registers 4
  .line 1017
    iget-boolean v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    const/4 v1, 0
    if-nez v0, :L0
  .line 1018
    iput-boolean v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPreservedOpenState:Z
  :L0
  .line 1020
    iget-boolean v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFirstLayout:Z
    if-nez v0, :L2
    const/high16 v0, 16256
    invoke-virtual { p0, v0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->smoothSlideTo(FI)Z
    move-result p1
    if-eqz p1, :L1
    goto :L2
  :L1
    return v1
  :L2
  .line 1021
    iput-boolean v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPreservedOpenState:Z
    const/4 p1, 1
    return p1
.end method

.method private static getActivityOrNull(Landroid/content/Context;)Landroid/app/Activity;
  .registers 2
  :L0
  .line 1905
    instance-of v0, p0, Landroid/content/ContextWrapper;
    if-eqz v0, :L2
  .line 1906
    instance-of v0, p0, Landroid/app/Activity;
    if-eqz v0, :L1
  .line 1907
    check-cast p0, Landroid/app/Activity;
    return-object p0
  :L1
  .line 1909
    check-cast p0, Landroid/content/ContextWrapper;
    invoke-virtual { p0 }, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;
    move-result-object p0
    goto :L0
  :L2
    const/4 p0, 0
    return-object p0
.end method

.method private static getFoldBoundsInView(Landroidx/window/layout/FoldingFeature;Landroid/view/View;)Landroid/graphics/Rect;
  .registers 10
    const/4 v0, 2
  .line 1884
    new-array v0, v0, [I
  .line 1885
    invoke-virtual { p1, v0 }, Landroid/view/View;->getLocationInWindow([I)V
  .line 1887
    new-instance v1, Landroid/graphics/Rect;
    const/4 v2, 0
    aget v3, v0, v2
    const/4 v4, 1
    aget v5, v0, v4
  .line 1888
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v6
    add-int/2addr v6, v3
    aget v7, v0, v4
  .line 1889
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p1
    add-int/2addr v7, p1
    invoke-direct { v1, v3, v5, v6, v7 }, Landroid/graphics/Rect;-><init>(IIII)V
  .line 1890
    new-instance p1, Landroid/graphics/Rect;
    invoke-interface { p0 }, Landroidx/window/layout/FoldingFeature;->getBounds()Landroid/graphics/Rect;
    move-result-object p0
    invoke-direct { p1, p0 }, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V
  .line 1893
    invoke-virtual { p1, v1 }, Landroid/graphics/Rect;->intersect(Landroid/graphics/Rect;)Z
    move-result p0
  .line 1895
    invoke-virtual { p1 }, Landroid/graphics/Rect;->width()I
    move-result v1
    if-nez v1, :L0
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result v1
    if-eqz v1, :L1
  :L0
    if-nez p0, :L2
  :L1
    const/4 p0, 0
    return-object p0
  :L2
  .line 1898
    aget p0, v0, v2
    neg-int p0, p0
    aget v0, v0, v4
    neg-int v0, v0
    invoke-virtual { p1, p0, v0 }, Landroid/graphics/Rect;->offset(II)V
    return-object p1
.end method

.method private static getMinimumWidth(Landroid/view/View;)I
  .registers 2
  .line 796
    instance-of v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$TouchBlocker;
    if-eqz v0, :L0
  .line 797
    check-cast p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$TouchBlocker;
    const/4 v0, 0
    invoke-virtual { p0, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$TouchBlocker;->getChildAt(I)Landroid/view/View;
    move-result-object p0
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->getMinimumWidth(Landroid/view/View;)I
    move-result p0
    return p0
  :L0
  .line 799
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->getMinimumWidth(Landroid/view/View;)I
    move-result p0
    return p0
.end method

.method private getSystemGestureInsets()Landroidx/core/graphics/Insets;
  .registers 2
  .line 1196
    sget-boolean v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->sEdgeSizeUsingSystemGestureInsets:Z
    if-eqz v0, :L0
  .line 1197
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->getRootWindowInsets(Landroid/view/View;)Landroidx/core/view/WindowInsetsCompat;
    move-result-object v0
    if-eqz v0, :L0
  .line 1199
    invoke-virtual { v0 }, Landroidx/core/view/WindowInsetsCompat;->getSystemGestureInsets()Landroidx/core/graphics/Insets;
    move-result-object v0
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method private static measureChildHeight(Landroid/view/View;II)I
  .registers 6
  .line 804
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
  .line 806
    iget v1, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->width:I
    if-nez v1, :L0
    iget v1, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
    const/4 v2, 0
    cmpl-float v1, v1, v2
    if-lez v1, :L0
  .line 809
    iget p0, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->height:I
    invoke-static { p1, p2, p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildMeasureSpec(III)I
    move-result p0
    return p0
  :L0
  .line 813
    invoke-virtual { p0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result p0
    const/high16 p1, 16384
  .line 812
    invoke-static { p0, p1 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p0
    return p0
.end method

.method private openPane(I)Z
  .registers 4
  .line 1028
    iget-boolean v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    const/4 v1, 1
    if-nez v0, :L0
  .line 1029
    iput-boolean v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPreservedOpenState:Z
  :L0
  .line 1031
    iget-boolean v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFirstLayout:Z
    if-nez v0, :L2
    const/4 v0, 0
    invoke-virtual { p0, v0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->smoothSlideTo(FI)Z
    move-result p1
    if-eqz p1, :L1
    goto :L2
  :L1
    const/4 p1, 0
    return p1
  :L2
  .line 1032
    iput-boolean v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPreservedOpenState:Z
    return v1
.end method

.method private parallaxOtherViews(F)V
  .registers 10
  .line 1403
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isLayoutRtlSupport()Z
    move-result v0
  .line 1404
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildCount()I
    move-result v1
    const/4 v2, 0
  :L0
    if-ge v2, v1, :L4
  .line 1406
    invoke-virtual { p0, v2 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 1407
    iget-object v4, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    if-ne v3, v4, :L1
    goto :L3
  :L1
  .line 1409
    iget v4, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mParallaxOffset:F
    const/high16 v5, 16256
    sub-float v4, v5, v4
    iget v6, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mParallaxBy:I
    int-to-float v7, v6
    mul-float/2addr v4, v7
    float-to-int v4, v4
  .line 1410
    iput p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mParallaxOffset:F
    sub-float/2addr v5, p1
    int-to-float v6, v6
    mul-float/2addr v5, v6
    float-to-int v5, v5
    sub-int/2addr v4, v5
    if-eqz v0, :L2
    neg-int v4, v4
  :L2
  .line 1414
    invoke-virtual { v3, v4 }, Landroid/view/View;->offsetLeftAndRight(I)V
  :L3
    add-int/lit8 v2, v2, 1
    goto :L0
  :L4
    return-void
.end method

.method private setFoldingFeatureObserver(Landroidx/slidingpanelayout/widget/FoldingFeatureObserver;)V
  .registers 3
  .line 345
    iput-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFoldingFeatureObserver:Landroidx/slidingpanelayout/widget/FoldingFeatureObserver;
  .line 346
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mOnFoldingFeatureChangeListener:Landroidx/slidingpanelayout/widget/FoldingFeatureObserver$OnFoldingFeatureChangeListener;
    invoke-virtual { p1, v0 }, Landroidx/slidingpanelayout/widget/FoldingFeatureObserver;->setOnFoldingFeatureChangeListener(Landroidx/slidingpanelayout/widget/FoldingFeatureObserver$OnFoldingFeatureChangeListener;)V
    return-void
.end method

.method private splitViewPositions()Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/ArrayList<",
      "Landroid/graphics/Rect;",
      ">;"
    }
  .end annotation
  .registers 8
  .line 1858
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFoldingFeature:Landroidx/window/layout/FoldingFeature;
    const/4 v1, 0
    if-eqz v0, :L3
    invoke-interface { v0 }, Landroidx/window/layout/FoldingFeature;->isSeparating()Z
    move-result v0
    if-nez v0, :L0
    goto :L3
  :L0
  .line 1863
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFoldingFeature:Landroidx/window/layout/FoldingFeature;
    invoke-interface { v0 }, Landroidx/window/layout/FoldingFeature;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Rect;->left:I
    if-nez v0, :L1
    return-object v1
  :L1
  .line 1867
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFoldingFeature:Landroidx/window/layout/FoldingFeature;
    invoke-interface { v0 }, Landroidx/window/layout/FoldingFeature;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Rect;->top:I
    if-nez v0, :L3
  .line 1868
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFoldingFeature:Landroidx/window/layout/FoldingFeature;
    invoke-static { v0, p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getFoldBoundsInView(Landroidx/window/layout/FoldingFeature;Landroid/view/View;)Landroid/graphics/Rect;
    move-result-object v0
    if-nez v0, :L2
    return-object v1
  :L2
  .line 1872
    new-instance v1, Landroid/graphics/Rect;
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingLeft()I
    move-result v2
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingTop()I
    move-result v3
  .line 1873
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingLeft()I
    move-result v4
    iget v5, v0, Landroid/graphics/Rect;->left:I
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
  .line 1874
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getHeight()I
    move-result v5
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingBottom()I
    move-result v6
    sub-int/2addr v5, v6
    invoke-direct { v1, v2, v3, v4, v5 }, Landroid/graphics/Rect;-><init>(IIII)V
  .line 1875
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getWidth()I
    move-result v2
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingRight()I
    move-result v3
    sub-int/2addr v2, v3
  .line 1876
    new-instance v3, Landroid/graphics/Rect;
    iget v0, v0, Landroid/graphics/Rect;->right:I
    invoke-static { v2, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
  .line 1877
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingTop()I
    move-result v4
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getHeight()I
    move-result v5
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingBottom()I
    move-result v6
    sub-int/2addr v5, v6
    invoke-direct { v3, v0, v4, v2, v5 }, Landroid/graphics/Rect;-><init>(IIII)V
  .line 1878
    new-instance v0, Ljava/util/ArrayList;
    const/4 v2, 2
    new-array v2, v2, [Landroid/graphics/Rect;
    const/4 v4, 0
    aput-object v1, v2, v4
    const/4 v1, 1
    aput-object v3, v2, v1
    invoke-static { v2 }, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    return-object v0
  :L3
    return-object v1
.end method

.method private static viewIsOpaque(Landroid/view/View;)Z
  .registers 1
  .line 540
    invoke-virtual { p0 }, Landroid/view/View;->isOpaque()Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public addPanelSlideListener(Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;)V
  .registers 3
  .line 448
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPanelSlideListeners:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .registers 6
  .line 560
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildCount()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 562
    new-instance v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$TouchBlocker;
    invoke-direct { v0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$TouchBlocker;-><init>(Landroid/view/View;)V
  .line 563
    invoke-super { p0, v0, p2, p3 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    return-void
  :L0
  .line 566
    invoke-super { p0, p1, p2, p3 }, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method protected canScroll(Landroid/view/View;ZIII)Z
  .registers 17
  .line 1430
    instance-of v0, p1, Landroid/view/ViewGroup;
    const/4 v1, 1
    if-eqz v0, :L2
  .line 1431
    move-object v0, p1
    check-cast v0, Landroid/view/ViewGroup;
  .line 1432
    invoke-virtual { p1 }, Landroid/view/View;->getScrollX()I
    move-result v2
  .line 1433
    invoke-virtual { p1 }, Landroid/view/View;->getScrollY()I
    move-result v3
  .line 1434
    invoke-virtual { v0 }, Landroid/view/ViewGroup;->getChildCount()I
    move-result v4
    sub-int/2addr v4, v1
  :L0
    if-ltz v4, :L2
  .line 1439
    invoke-virtual { v0, v4 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    add-int v5, p4, v2
  .line 1440
    invoke-virtual { v6 }, Landroid/view/View;->getLeft()I
    move-result v7
    if-lt v5, v7, :L1
    invoke-virtual { v6 }, Landroid/view/View;->getRight()I
    move-result v7
    if-ge v5, v7, :L1
    add-int v7, p5, v3
  .line 1441
    invoke-virtual { v6 }, Landroid/view/View;->getTop()I
    move-result v8
    if-lt v7, v8, :L1
    invoke-virtual { v6 }, Landroid/view/View;->getBottom()I
    move-result v8
    if-ge v7, v8, :L1
  .line 1442
    invoke-virtual { v6 }, Landroid/view/View;->getLeft()I
    move-result v8
    sub-int v9, v5, v8
  .line 1443
    invoke-virtual { v6 }, Landroid/view/View;->getTop()I
    move-result v5
    sub-int v10, v7, v5
    const/4 v7, 1
    move-object v5, p0
    move v8, p3
  .line 1442
    invoke-virtual/range { v5 .. v10 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->canScroll(Landroid/view/View;ZIII)Z
    move-result v6
    if-eqz v6, :L1
    return v1
  :L1
    add-int/lit8 v4, v4, -1
    goto :L0
  :L2
    if-eqz p2, :L5
  .line 1449
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isLayoutRtlSupport()Z
    move-result p2
    if-eqz p2, :L3
    goto :L4
  :L3
    neg-int p3, p3
  :L4
    invoke-virtual { p1, p3 }, Landroid/view/View;->canScrollHorizontally(I)Z
    move-result p1
    if-eqz p1, :L5
    return v1
  :L5
    const/4 p1, 0
    return p1
.end method

.method public canSlide()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1109
    iget-boolean v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    return v0
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
  .registers 3
  .line 1474
    instance-of v0, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
    if-eqz v0, :L0
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public close()V
  .registers 1
  .line 1079
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->closePane()Z
    return-void
.end method

.method public closePane()Z
  .registers 2
    const/4 v0, 0
  .line 1089
    invoke-direct { p0, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->closePane(I)Z
    move-result v0
    return v0
.end method

.method public computeScroll()V
  .registers 3
  .line 1292
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroidx/customview/widget/ViewDragHelper;->continueSettling(Z)Z
    move-result v0
    if-eqz v0, :L1
  .line 1293
    iget-boolean v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    if-nez v0, :L0
  .line 1294
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v0 }, Landroidx/customview/widget/ViewDragHelper;->abort()V
    return-void
  :L0
  .line 1298
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
  :L1
    return-void
.end method

.method dispatchOnPanelClosed(Landroid/view/View;)V
  .registers 4
  .line 476
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPanelSlideListeners:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;
  .line 477
    invoke-interface { v1, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;->onPanelClosed(Landroid/view/View;)V
    goto :L0
  :L1
    const/16 p1, 32
  .line 479
    invoke-virtual { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->sendAccessibilityEvent(I)V
    return-void
.end method

.method dispatchOnPanelOpened(Landroid/view/View;)V
  .registers 4
  .line 469
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPanelSlideListeners:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;
  .line 470
    invoke-interface { v1, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;->onPanelOpened(Landroid/view/View;)V
    goto :L0
  :L1
    const/16 p1, 32
  .line 472
    invoke-virtual { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->sendAccessibilityEvent(I)V
    return-void
.end method

.method dispatchOnPanelSlide(Landroid/view/View;)V
  .registers 5
  .line 463
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPanelSlideListeners:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;
  .line 464
    iget v2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
    invoke-interface { v1, p1, v2 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;->onPanelSlide(Landroid/view/View;F)V
    goto :L0
  :L1
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 9
  .line 1369
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->draw(Landroid/graphics/Canvas;)V
  .line 1370
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isLayoutRtlSupport()Z
    move-result v0
    if-eqz v0, :L0
  .line 1373
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mShadowDrawableRight:Landroid/graphics/drawable/Drawable;
    goto :L1
  :L0
  .line 1375
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mShadowDrawableLeft:Landroid/graphics/drawable/Drawable;
  :L1
  .line 1378
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildCount()I
    move-result v1
    const/4 v2, 1
    if-le v1, v2, :L2
    invoke-virtual { p0, v2 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    goto :L3
  :L2
    const/4 v1, 0
  :L3
    if-eqz v1, :L7
    if-nez v0, :L4
    goto :L7
  :L4
  .line 1384
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v2
  .line 1385
    invoke-virtual { v1 }, Landroid/view/View;->getBottom()I
    move-result v3
  .line 1387
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v4
  .line 1390
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isLayoutRtlSupport()Z
    move-result v5
    if-eqz v5, :L5
  .line 1391
    invoke-virtual { v1 }, Landroid/view/View;->getRight()I
    move-result v1
    add-int/2addr v4, v1
    goto :L6
  :L5
  .line 1394
    invoke-virtual { v1 }, Landroid/view/View;->getLeft()I
    move-result v1
    sub-int v4, v1, v4
    move v6, v4
    move v4, v1
    move v1, v6
  :L6
  .line 1398
    invoke-virtual { v0, v1, v2, v4, v3 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 1399
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  :L7
    return-void
.end method

.method protected drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
  .registers 9
  .line 1152
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isLayoutRtlSupport()Z
    move-result v0
  .line 1153
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isOpen()Z
    move-result v1
    xor-int/2addr v0, v1
    if-eqz v0, :L0
  .line 1155
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroidx/customview/widget/ViewDragHelper;->setEdgeTrackingEnabled(I)V
  .line 1156
    invoke-direct { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getSystemGestureInsets()Landroidx/core/graphics/Insets;
    move-result-object v0
    if-eqz v0, :L1
  .line 1159
    iget-object v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v1 }, Landroidx/customview/widget/ViewDragHelper;->getDefaultEdgeSize()I
    move-result v2
    iget v0, v0, Landroidx/core/graphics/Insets;->left:I
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroidx/customview/widget/ViewDragHelper;->setEdgeSize(I)V
    goto :L1
  :L0
  .line 1163
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    const/4 v1, 2
    invoke-virtual { v0, v1 }, Landroidx/customview/widget/ViewDragHelper;->setEdgeTrackingEnabled(I)V
  .line 1164
    invoke-direct { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getSystemGestureInsets()Landroidx/core/graphics/Insets;
    move-result-object v0
    if-eqz v0, :L1
  .line 1167
    iget-object v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v1 }, Landroidx/customview/widget/ViewDragHelper;->getDefaultEdgeSize()I
    move-result v2
    iget v0, v0, Landroidx/core/graphics/Insets;->right:I
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    invoke-virtual { v1, v0 }, Landroidx/customview/widget/ViewDragHelper;->setEdgeSize(I)V
  :L1
  .line 1171
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
  .line 1173
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v1
  .line 1175
    iget-boolean v2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    if-eqz v2, :L4
    iget-boolean v0, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->slideable:Z
    if-nez v0, :L4
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    if-eqz v0, :L4
  .line 1177
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mTmpRect:Landroid/graphics/Rect;
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z
  .line 1178
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isLayoutRtlSupport()Z
    move-result v0
    if-eqz v0, :L2
  .line 1179
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mTmpRect:Landroid/graphics/Rect;
    iget v2, v0, Landroid/graphics/Rect;->left:I
    iget-object v3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getRight()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result v2
    iput v2, v0, Landroid/graphics/Rect;->left:I
    goto :L3
  :L2
  .line 1181
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mTmpRect:Landroid/graphics/Rect;
    iget v2, v0, Landroid/graphics/Rect;->right:I
    iget-object v3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getLeft()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    iput v2, v0, Landroid/graphics/Rect;->right:I
  :L3
  .line 1183
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mTmpRect:Landroid/graphics/Rect;
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z
  :L4
  .line 1186
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/view/ViewGroup;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    move-result p2
  .line 1188
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->restoreToCount(I)V
    return p2
.end method

.method protected generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
  .registers 2
  .line 1462
    new-instance v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
    invoke-direct { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;-><init>()V
    return-object v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
  .registers 4
  .line 1479
    new-instance v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
  .registers 3
  .line 1467
    instance-of v0, p1, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v0, :L0
  .line 1468
    new-instance v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;
    invoke-direct { v0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
    return-object v0
  :L0
  .line 1469
    new-instance v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
    invoke-direct { v0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
    return-object v0
.end method

.method public getCoveredFadeColor()I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 411
    iget v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCoveredFadeColor:I
    return v0
.end method

.method public final getLockMode()I
  .registers 2
  .line 250
    iget v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mLockMode:I
    return v0
.end method

.method public getParallaxDistance()I
  .registers 2
  .line 368
    iget v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mParallaxBy:I
    return v0
.end method

.method public getSliderFadeColor()I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 389
    iget v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSliderFadeColor:I
    return v0
.end method

.method invalidateChildRegion(Landroid/view/View;)V
  .registers 3
  .line 1211
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
    iget-object v0, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->dimPaint:Landroid/graphics/Paint;
    invoke-static { p1, v0 }, Landroidx/core/view/ViewCompat;->setLayerPaint(Landroid/view/View;Landroid/graphics/Paint;)V
    return-void
.end method

.method isDimmed(Landroid/view/View;)Z
  .registers 4
    const/4 v0, 0
    if-nez p1, :L0
    return v0
  :L0
  .line 1456
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
  .line 1457
    iget-boolean v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    if-eqz v1, :L1
    iget-boolean p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->dimWhenOffset:Z
    if-eqz p1, :L1
    iget p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
    const/4 v1, 0
    cmpl-float p1, p1, v1
    if-lez p1, :L1
    const/4 p1, 1
    return p1
  :L1
    return v0
.end method

.method isLayoutRtlSupport()Z
  .registers 3
  .line 1851
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->getLayoutDirection(Landroid/view/View;)I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
    return v1
  :L0
    const/4 v0, 0
    return v0
.end method

.method public isOpen()Z
  .registers 3
  .line 1100
    iget-boolean v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    if-eqz v0, :L1
    iget v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-nez v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    return v0
  :L1
    const/4 v0, 1
    return v0
.end method

.method public isSlideable()Z
  .registers 2
  .line 1122
    iget-boolean v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .line 580
    invoke-super { p0 }, Landroid/view/ViewGroup;->onAttachedToWindow()V
    const/4 v0, 1
  .line 581
    iput-boolean v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFirstLayout:Z
  .line 582
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFoldingFeatureObserver:Landroidx/slidingpanelayout/widget/FoldingFeatureObserver;
    if-eqz v0, :L0
  .line 583
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getActivityOrNull(Landroid/content/Context;)Landroid/app/Activity;
    move-result-object v0
    if-eqz v0, :L0
  .line 585
    iget-object v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFoldingFeatureObserver:Landroidx/slidingpanelayout/widget/FoldingFeatureObserver;
    invoke-virtual { v1, v0 }, Landroidx/slidingpanelayout/widget/FoldingFeatureObserver;->registerLayoutStateChangeCallback(Landroid/app/Activity;)V
  :L0
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 4
  .line 592
    invoke-super { p0 }, Landroid/view/ViewGroup;->onDetachedFromWindow()V
    const/4 v0, 1
  .line 593
    iput-boolean v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFirstLayout:Z
  .line 594
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFoldingFeatureObserver:Landroidx/slidingpanelayout/widget/FoldingFeatureObserver;
    if-eqz v0, :L0
  .line 595
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/FoldingFeatureObserver;->unregisterLayoutStateChangeCallback()V
  :L0
  .line 597
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPostedRunnables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L2
  .line 598
    iget-object v2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPostedRunnables:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DisableLayerRunnable;
  .line 599
    invoke-virtual { v2 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$DisableLayerRunnable;->run()V
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
  .line 601
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPostedRunnables:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .line 918
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
  .line 921
    iget-boolean v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    const/4 v2, 1
    if-nez v1, :L0
    if-nez v0, :L0
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildCount()I
    move-result v1
    if-le v1, v2, :L0
  .line 923
    invoke-virtual { p0, v2 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L0
  .line 925
    iget-object v3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
  .line 926
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v4
    float-to-int v4, v4
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v5
    float-to-int v5, v5
  .line 925
    invoke-virtual { v3, v1, v4, v5 }, Landroidx/customview/widget/ViewDragHelper;->isViewUnder(Landroid/view/View;II)Z
    move-result v1
    iput-boolean v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPreservedOpenState:Z
  :L0
  .line 930
    iget-boolean v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    if-eqz v1, :L10
    iget-boolean v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mIsUnableToDrag:Z
    if-eqz v1, :L1
    if-eqz v0, :L1
    goto/16 :L10
  :L1
    const/4 v1, 3
    const/4 v3, 0
    if-eq v0, v1, :L9
    if-ne v0, v2, :L2
    goto :L9
  :L2
    if-eqz v0, :L4
    const/4 v1, 2
    if-eq v0, v1, :L3
    goto :L5
  :L3
  .line 958
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  .line 959
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
  .line 960
    iget v4, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mInitialMotionX:F
    sub-float/2addr v0, v4
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 961
    iget v4, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mInitialMotionY:F
    sub-float/2addr v1, v4
    invoke-static { v1 }, Ljava/lang/Math;->abs(F)F
    move-result v1
  .line 962
    iget-object v4, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v4 }, Landroidx/customview/widget/ViewDragHelper;->getTouchSlop()I
    move-result v4
    int-to-float v4, v4
    cmpl-float v4, v0, v4
    if-lez v4, :L5
    cmpl-float v0, v1, v0
    if-lez v0, :L5
  .line 964
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { p1 }, Landroidx/customview/widget/ViewDragHelper;->cancel()V
  .line 965
    iput-boolean v2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mIsUnableToDrag:Z
    return v3
  :L4
  .line 944
    iput-boolean v3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mIsUnableToDrag:Z
  .line 945
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  .line 946
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
  .line 947
    iput v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mInitialMotionX:F
  .line 948
    iput v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mInitialMotionY:F
  .line 950
    iget-object v4, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    iget-object v5, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    float-to-int v0, v0
    float-to-int v1, v1
    invoke-virtual { v4, v5, v0, v1 }, Landroidx/customview/widget/ViewDragHelper;->isViewUnder(Landroid/view/View;II)Z
    move-result v0
    if-eqz v0, :L5
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
  .line 951
    invoke-virtual { p0, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isDimmed(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L5
    move v0, v2
    goto :L6
  :L5
    move v0, v3
  :L6
  .line 971
    iget-object v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v1, p1 }, Landroidx/customview/widget/ViewDragHelper;->shouldInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    if-nez p1, :L8
    if-eqz v0, :L7
    goto :L8
  :L7
    return v3
  :L8
    return v2
  :L9
  .line 936
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { p1 }, Landroidx/customview/widget/ViewDragHelper;->cancel()V
    return v3
  :L10
  .line 931
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v0 }, Landroidx/customview/widget/ViewDragHelper;->cancel()V
  .line 932
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method protected onLayout(ZIIII)V
  .registers 24
    move-object/from16 v0, p0
  .line 820
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isLayoutRtlSupport()Z
    move-result v1
    sub-int v2, p4, p2
    if-eqz v1, :L0
  .line 822
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingRight()I
    move-result v3
    goto :L1
  :L0
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingLeft()I
    move-result v3
  :L1
    if-eqz v1, :L2
  .line 823
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingLeft()I
    move-result v4
    goto :L3
  :L2
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingRight()I
    move-result v4
  :L3
  .line 824
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingTop()I
    move-result v5
  .line 826
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildCount()I
    move-result v6
  .line 830
    iget-boolean v7, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFirstLayout:Z
    if-eqz v7, :L6
  .line 831
    iget-boolean v7, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    if-eqz v7, :L4
    iget-boolean v7, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPreservedOpenState:Z
    if-eqz v7, :L4
    const/4 v7, 0
    goto :L5
  :L4
    const/high16 v7, 16256
  :L5
    iput v7, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
  :L6
    move v9, v3
    const/4 v10, 0
  :L7
    if-ge v10, v6, :L22
  .line 835
    invoke-virtual { v0, v10 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v11
  .line 837
    invoke-virtual { v11 }, Landroid/view/View;->getVisibility()I
    move-result v12
    const/16 v13, 8
    if-ne v12, v13, :L8
    const/high16 p1, 16256
    goto/16 :L21
  :L8
  .line 841
    invoke-virtual { v11 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v12
    check-cast v12, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
  .line 843
    invoke-virtual { v11 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v13
  .line 846
    iget-boolean v14, v12, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->slideable:Z
    if-eqz v14, :L13
  .line 847
    iget v14, v12, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->leftMargin:I
    iget v15, v12, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->rightMargin:I
    add-int/2addr v14, v15
    sub-int v15, v2, v4
  .line 848
    invoke-static { v3, v15 }, Ljava/lang/Math;->min(II)I
    move-result v16
    sub-int v16, v16, v9
    sub-int v14, v16, v14
  .line 849
    iput v14, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideRange:I
    const/high16 p1, 16256
    if-eqz v1, :L9
  .line 850
    iget v8, v12, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->rightMargin:I
    goto :L10
  :L9
    iget v8, v12, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->leftMargin:I
  :L10
    add-int v16, v9, v8
    add-int v16, v16, v14
  .line 851
    div-int/lit8 v17, v13, 2
    add-int v7, v16, v17
    if-le v7, v15, :L11
    const/4 v7, 1
    goto :L12
  :L11
    const/4 v7, 0
  :L12
    iput-boolean v7, v12, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->dimWhenOffset:Z
    int-to-float v7, v14
  .line 852
    iget v12, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
    mul-float/2addr v7, v12
    float-to-int v7, v7
    add-int/2addr v8, v7
    add-int/2addr v9, v8
    int-to-float v7, v7
  .line 854
    iget v8, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideRange:I
    int-to-float v8, v8
    div-float/2addr v7, v8
    iput v7, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
    goto :L15
  :L13
    const/high16 p1, 16256
  .line 855
    iget-boolean v7, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    if-eqz v7, :L14
    iget v7, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mParallaxBy:I
    if-eqz v7, :L14
  .line 856
    iget v8, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
    sub-float v8, p1, v8
    int-to-float v7, v7
    mul-float/2addr v8, v7
    float-to-int v7, v8
    move v9, v3
    goto :L16
  :L14
    move v9, v3
  :L15
    const/4 v7, 0
  :L16
    if-eqz v1, :L17
    sub-int v8, v2, v9
    add-int/2addr v8, v7
    sub-int v7, v8, v13
    goto :L18
  :L17
    sub-int v7, v9, v7
    add-int v8, v7, v13
  :L18
  .line 873
    invoke-virtual { v11 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v12
    add-int/2addr v12, v5
  .line 874
    invoke-virtual { v11, v7, v5, v8, v12 }, Landroid/view/View;->layout(IIII)V
  .line 879
    iget-object v7, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFoldingFeature:Landroidx/window/layout/FoldingFeature;
    if-eqz v7, :L19
  .line 880
    invoke-interface { v7 }, Landroidx/window/layout/FoldingFeature;->getOrientation()Landroidx/window/layout/FoldingFeature$Orientation;
    move-result-object v7
    sget-object v8, Landroidx/window/layout/FoldingFeature$Orientation;->VERTICAL:Landroidx/window/layout/FoldingFeature$Orientation;
    if-ne v7, v8, :L19
    iget-object v7, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFoldingFeature:Landroidx/window/layout/FoldingFeature;
  .line 881
    invoke-interface { v7 }, Landroidx/window/layout/FoldingFeature;->isSeparating()Z
    move-result v7
    if-eqz v7, :L19
  .line 882
    iget-object v7, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFoldingFeature:Landroidx/window/layout/FoldingFeature;
    invoke-interface { v7 }, Landroidx/window/layout/FoldingFeature;->getBounds()Landroid/graphics/Rect;
    move-result-object v7
    invoke-virtual { v7 }, Landroid/graphics/Rect;->width()I
    move-result v7
    goto :L20
  :L19
    const/4 v7, 0
  :L20
  .line 884
    invoke-virtual { v11 }, Landroid/view/View;->getWidth()I
    move-result v8
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v7
    add-int/2addr v8, v7
    add-int/2addr v3, v8
  :L21
    add-int/lit8 v10, v10, 1
    goto/16 :L7
  :L22
  .line 887
    iget-boolean v1, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFirstLayout:Z
    if-eqz v1, :L24
  .line 888
    iget-boolean v1, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    if-eqz v1, :L23
  .line 889
    iget v1, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mParallaxBy:I
    if-eqz v1, :L23
  .line 890
    iget v1, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
    invoke-direct { v0, v1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->parallaxOtherViews(F)V
  :L23
  .line 893
    iget-object v1, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->updateObscuredViewsVisibility(Landroid/view/View;)V
  :L24
    const/4 v1, 0
  .line 896
    iput-boolean v1, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFirstLayout:Z
    return-void
.end method

.method protected onMeasure(II)V
  .registers 22
    move-object/from16 v0, p0
    move/from16 v1, p2
  .line 606
    invoke-static/range { p1 .. p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v2
  .line 607
    invoke-static/range { p1 .. p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v3
  .line 608
    invoke-static { v1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v4
  .line 609
    invoke-static { v1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v5
    const/high16 v6, -32768
    const/high16 v7, 16384
    const/4 v8, 0
    if-eq v4, v6, :L2
    if-eq v4, v7, :L1
    move v5, v8
  :L0
    move v9, v5
    goto :L3
  :L1
  .line 615
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingTop()I
    move-result v9
    sub-int/2addr v5, v9
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingBottom()I
    move-result v9
    sub-int/2addr v5, v9
    goto :L0
  :L2
  .line 618
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingTop()I
    move-result v9
    sub-int/2addr v5, v9
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingBottom()I
    move-result v9
    sub-int/2addr v5, v9
    move v9, v5
    move v5, v8
  :L3
  .line 624
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingLeft()I
    move-result v10
    sub-int v10, v3, v10
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingRight()I
    move-result v11
    sub-int/2addr v10, v11
    invoke-static { v10, v8 }, Ljava/lang/Math;->max(II)I
    move-result v10
  .line 626
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildCount()I
    move-result v11
    const/4 v12, 2
    if-le v11, v12, :L4
  .line 629
    const-string v12, "SlidingPaneLayout"
    const-string v13, "onMeasure: More than two child views are not supported."
    invoke-static { v12, v13 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L4
    const/4 v12, 0
  .line 633
    iput-object v12, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    move v13, v8
    move v14, v13
    move v12, v10
    const/16 p1, 0
    const/4 v15, 0
  :L5
    const/16 v6, 8
    if-ge v13, v11, :L20
  .line 638
    invoke-virtual { v0, v13 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v7
  .line 639
    invoke-virtual { v7 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v16
    move-object/from16 v8, v16
    check-cast v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
    move/from16 v16, v10
  .line 641
    invoke-virtual { v7 }, Landroid/view/View;->getVisibility()I
    move-result v10
    if-ne v10, v6, :L7
    const/4 v6, 0
  .line 642
    iput-boolean v6, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->dimWhenOffset:Z
  :L6
    move/from16 v17, v13
    goto/16 :L19
  :L7
  .line 646
    iget v6, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
    cmpl-float v6, v6, p1
    if-lez v6, :L8
  .line 647
    iget v6, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
    add-float/2addr v15, v6
  .line 651
    iget v6, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->width:I
    if-nez v6, :L8
    goto :L6
  :L8
  .line 655
    iget v6, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->leftMargin:I
    iget v10, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->rightMargin:I
    add-int/2addr v6, v10
    sub-int v10, v16, v6
    const/4 v6, 0
  .line 657
    invoke-static { v10, v6 }, Ljava/lang/Math;->max(II)I
    move-result v10
  .line 660
    iget v6, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->width:I
    move/from16 v17, v13
    const/4 v13, -2
    if-ne v6, v13, :L11
    if-nez v2, :L9
    move v6, v2
    goto :L10
  :L9
    const/high16 v6, -32768
  :L10
  .line 661
    invoke-static { v10, v6 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v6
    goto :L13
  :L11
  .line 663
    iget v6, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->width:I
    const/4 v13, -1
    if-ne v6, v13, :L12
  .line 664
    invoke-static { v10, v2 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v6
    goto :L13
  :L12
  .line 666
    iget v6, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->width:I
    const/high16 v10, 16384
    invoke-static { v6, v10 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v6
  :L13
  .line 670
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingTop()I
    move-result v10
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingBottom()I
    move-result v13
    add-int/2addr v10, v13
    iget v13, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->height:I
  .line 669
    invoke-static { v1, v10, v13 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildMeasureSpec(III)I
    move-result v10
  .line 671
    invoke-virtual { v7, v6, v10 }, Landroid/view/View;->measure(II)V
  .line 672
    invoke-virtual { v7 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v6
  .line 673
    invoke-virtual { v7 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v10
    if-le v10, v5, :L15
    const/high16 v13, -32768
    if-ne v4, v13, :L14
  .line 677
    invoke-static { v10, v9 }, Ljava/lang/Math;->min(II)I
    move-result v5
    goto :L15
  :L14
    if-nez v4, :L15
    move v5, v10
  :L15
    sub-int/2addr v12, v6
    if-nez v17, :L16
    goto :L19
  :L16
    if-gez v12, :L17
    const/4 v6, 1
    goto :L18
  :L17
    const/4 v6, 0
  :L18
  .line 688
    iput-boolean v6, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->slideable:Z
    or-int/2addr v14, v6
  .line 689
    iget-boolean v6, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->slideable:Z
    if-eqz v6, :L19
  .line 690
    iput-object v7, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
  :L19
    add-int/lit8 v13, v17, 1
    move/from16 v10, v16
    const/high16 v7, 16384
    const/4 v8, 0
    goto/16 :L5
  :L20
    move/from16 v16, v10
    if-nez v14, :L21
    cmpl-float v2, v15, p1
    if-lez v2, :L31
  :L21
    const/4 v2, 0
  :L22
    if-ge v2, v11, :L31
  .line 699
    invoke-virtual { v0, v2 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v7
  .line 700
    invoke-virtual { v7 }, Landroid/view/View;->getVisibility()I
    move-result v8
    if-ne v8, v6, :L23
    goto/16 :L30
  :L23
  .line 704
    invoke-virtual { v7 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v8
    check-cast v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
  .line 705
    iget v10, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->width:I
    if-nez v10, :L24
    iget v10, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
    cmpl-float v10, v10, p1
    if-lez v10, :L24
    const/4 v10, 0
    goto :L25
  :L24
  .line 706
    invoke-virtual { v7 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v10
  :L25
    if-eqz v14, :L26
  .line 712
    iget v13, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->leftMargin:I
    iget v8, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->rightMargin:I
    add-int/2addr v13, v8
    sub-int v8, v16, v13
    const/high16 v13, 16384
  .line 714
    invoke-static { v8, v13 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v17
    move/from16 v6, v17
    const/4 v13, 0
    goto :L28
  :L26
  .line 717
    iget v13, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
    cmpl-float v13, v13, p1
    if-lez v13, :L27
    const/4 v13, 0
  .line 719
    invoke-static { v13, v12 }, Ljava/lang/Math;->max(II)I
    move-result v6
  .line 720
    iget v8, v8, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->weight:F
    int-to-float v6, v6
    mul-float/2addr v8, v6
    div-float/2addr v8, v15
    float-to-int v6, v8
    add-int v8, v10, v6
    const/high16 v6, 16384
  .line 722
    invoke-static { v8, v6 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v17
    move/from16 v6, v17
    goto :L28
  :L27
    const/4 v13, 0
    move v8, v10
    move v6, v13
  :L28
  .line 725
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingTop()I
    move-result v17
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingBottom()I
    move-result v18
    add-int v13, v17, v18
  .line 724
    invoke-static { v7, v1, v13 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->measureChildHeight(Landroid/view/View;II)I
    move-result v13
    if-eq v10, v8, :L30
  .line 727
    invoke-virtual { v7, v6, v13 }, Landroid/view/View;->measure(II)V
  .line 728
    invoke-virtual { v7 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v6
    if-le v6, v5, :L30
    const/high16 v13, -32768
    if-ne v4, v13, :L29
  .line 731
    invoke-static { v6, v9 }, Ljava/lang/Math;->min(II)I
    move-result v5
    goto :L30
  :L29
    if-nez v4, :L30
    move v5, v6
  :L30
    add-int/lit8 v2, v2, 1
    const/16 v6, 8
    goto :L22
  :L31
  .line 742
    invoke-direct { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->splitViewPositions()Ljava/util/ArrayList;
    move-result-object v1
    if-eqz v1, :L39
    if-nez v14, :L39
    const/4 v8, 0
  :L32
    if-ge v8, v11, :L39
  .line 746
    invoke-virtual { v0, v8 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v2
  .line 748
    invoke-virtual { v2 }, Landroid/view/View;->getVisibility()I
    move-result v4
    const/16 v6, 8
    if-ne v4, v6, :L33
    const/high16 v12, 16384
    const/high16 v13, -32768
    goto :L36
  :L33
  .line 752
    invoke-virtual { v1, v8 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/graphics/Rect;
  .line 753
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v7
    check-cast v7, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
  .line 757
    iget v9, v7, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->leftMargin:I
    iget v10, v7, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->rightMargin:I
    add-int/2addr v9, v10
  .line 758
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v10
    const/high16 v13, 16384
    invoke-static { v10, v13 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v10
  .line 760
    invoke-virtual { v4 }, Landroid/graphics/Rect;->width()I
    move-result v12
    const/high16 v13, -32768
    invoke-static { v12, v13 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v12
  .line 762
    invoke-virtual { v2, v12, v10 }, Landroid/view/View;->measure(II)V
  .line 763
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidthAndState()I
    move-result v12
    const/high16 v15, 256
    and-int/2addr v12, v15
    const/4 v15, 1
    if-eq v12, v15, :L35
  .line 764
    invoke-static { v2 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getMinimumWidth(Landroid/view/View;)I
    move-result v12
    if-eqz v12, :L34
  .line 765
    invoke-virtual { v4 }, Landroid/graphics/Rect;->width()I
    move-result v12
    invoke-static { v2 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getMinimumWidth(Landroid/view/View;)I
    move-result v15
    if-ge v12, v15, :L34
    goto :L35
  :L34
  .line 776
    invoke-virtual { v4 }, Landroid/graphics/Rect;->width()I
    move-result v4
    const/high16 v12, 16384
    invoke-static { v4, v12 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v4
  .line 778
    invoke-virtual { v2, v4, v10 }, Landroid/view/View;->measure(II)V
    goto :L36
  :L35
    const/high16 v12, 16384
    sub-int v4, v16, v9
  .line 766
    invoke-static { v4, v12 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v4
  .line 768
    invoke-virtual { v2, v4, v10 }, Landroid/view/View;->measure(II)V
    if-nez v8, :L37
  :L36
    const/4 v15, 1
    goto :L38
  :L37
    const/4 v15, 1
  .line 773
    iput-boolean v15, v7, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->slideable:Z
  .line 774
    iput-object v2, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    move v14, v15
  :L38
    add-int/lit8 v8, v8, 1
    goto :L32
  :L39
  .line 784
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingTop()I
    move-result v1
    add-int/2addr v5, v1
    invoke-virtual { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingBottom()I
    move-result v1
    add-int/2addr v5, v1
  .line 786
    invoke-virtual { v0, v3, v5 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->setMeasuredDimension(II)V
  .line 787
    iput-boolean v14, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
  .line 789
    iget-object v1, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v1 }, Landroidx/customview/widget/ViewDragHelper;->getViewDragState()I
    move-result v1
    if-eqz v1, :L40
    if-nez v14, :L40
  .line 791
    iget-object v1, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v1 }, Landroidx/customview/widget/ViewDragHelper;->abort()V
  :L40
    return-void
.end method

.method onPanelDragged(I)V
  .registers 6
  .line 1126
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    if-nez v0, :L0
    const/4 p1, 0
  .line 1128
    iput p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
    return-void
  :L0
  .line 1131
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isLayoutRtlSupport()Z
    move-result v0
  .line 1132
    iget-object v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
  .line 1134
    iget-object v2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getWidth()I
    move-result v2
    if-eqz v0, :L1
  .line 1135
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getWidth()I
    move-result v3
    sub-int/2addr v3, p1
    sub-int p1, v3, v2
  :L1
    if-eqz v0, :L2
  .line 1137
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingRight()I
    move-result v2
    goto :L3
  :L2
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingLeft()I
    move-result v2
  :L3
    if-eqz v0, :L4
  .line 1138
    iget v0, v1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->rightMargin:I
    goto :L5
  :L4
    iget v0, v1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->leftMargin:I
  :L5
    add-int/2addr v2, v0
    sub-int/2addr p1, v2
    int-to-float p1, p1
  .line 1141
    iget v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideRange:I
    int-to-float v0, v0
    div-float/2addr p1, v0
    iput p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideOffset:F
  .line 1143
    iget v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mParallaxBy:I
    if-eqz v0, :L6
  .line 1144
    invoke-direct { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->parallaxOtherViews(F)V
  :L6
  .line 1147
    iget-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->dispatchOnPanelSlide(Landroid/view/View;)V
    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
  .registers 3
  .line 1495
    instance-of v0, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
    if-nez v0, :L0
  .line 1496
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V
    return-void
  :L0
  .line 1500
    check-cast p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
  .line 1501
    invoke-virtual { p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;->getSuperState()Landroid/os/Parcelable;
    move-result-object v0
    invoke-super { p0, v0 }, Landroid/view/ViewGroup;->onRestoreInstanceState(Landroid/os/Parcelable;)V
  .line 1503
    iget-boolean v0, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;->isOpen:Z
    if-eqz v0, :L1
  .line 1504
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->openPane()Z
    goto :L2
  :L1
  .line 1506
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->closePane()Z
  :L2
  .line 1508
    iget-boolean v0, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;->isOpen:Z
    iput-boolean v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPreservedOpenState:Z
  .line 1510
    iget p1, p1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;->mLockMode:I
    invoke-virtual { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->setLockMode(I)V
    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
  .registers 3
  .line 1484
    invoke-super { p0 }, Landroid/view/ViewGroup;->onSaveInstanceState()Landroid/os/Parcelable;
    move-result-object v0
  .line 1486
    new-instance v1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;
    invoke-direct { v1, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;-><init>(Landroid/os/Parcelable;)V
  .line 1487
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isSlideable()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isOpen()Z
    move-result v0
    goto :L1
  :L0
    iget-boolean v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPreservedOpenState:Z
  :L1
    iput-boolean v0, v1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;->isOpen:Z
  .line 1488
    iget v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mLockMode:I
    iput v0, v1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$SavedState;->mLockMode:I
    return-object v1
.end method

.method protected onSizeChanged(IIII)V
  .registers 5
  .line 901
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/view/ViewGroup;->onSizeChanged(IIII)V
    if-eq p1, p3, :L0
    const/4 p1, 1
  .line 904
    iput-boolean p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mFirstLayout:Z
  :L0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 7
  .line 978
    iget-boolean v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    if-nez v0, :L0
  .line 979
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L0
  .line 982
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v0, p1 }, Landroidx/customview/widget/ViewDragHelper;->processTouchEvent(Landroid/view/MotionEvent;)V
  .line 986
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L3
    if-eq v0, v1, :L1
    goto :L2
  :L1
  .line 996
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { p0, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isDimmed(Landroid/view/View;)Z
    move-result v0
    if-eqz v0, :L2
  .line 997
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  .line 998
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
  .line 999
    iget v2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mInitialMotionX:F
    sub-float v2, v0, v2
  .line 1000
    iget v3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mInitialMotionY:F
    sub-float v3, p1, v3
  .line 1001
    iget-object v4, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    invoke-virtual { v4 }, Landroidx/customview/widget/ViewDragHelper;->getTouchSlop()I
    move-result v4
    mul-float/2addr v2, v2
    mul-float/2addr v3, v3
    add-float/2addr v2, v3
    mul-int/2addr v4, v4
    int-to-float v3, v4
    cmpg-float v2, v2, v3
    if-gez v2, :L2
  .line 1002
    iget-object v2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    iget-object v3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    float-to-int v0, v0
    float-to-int p1, p1
  .line 1003
    invoke-virtual { v2, v3, v0, p1 }, Landroidx/customview/widget/ViewDragHelper;->isViewUnder(Landroid/view/View;II)Z
    move-result p1
    if-eqz p1, :L2
    const/4 p1, 0
  .line 1005
    invoke-direct { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->closePane(I)Z
  :L2
    return v1
  :L3
  .line 988
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
  .line 989
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
  .line 990
    iput v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mInitialMotionX:F
  .line 991
    iput p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mInitialMotionY:F
    return v1
.end method

.method public open()V
  .registers 1
  .line 1052
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->openPane()Z
    return-void
.end method

.method public openPane()Z
  .registers 2
    const/4 v0, 0
  .line 1062
    invoke-direct { p0, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->openPane(I)Z
    move-result v0
    return v0
.end method

.method public removePanelSlideListener(Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;)V
  .registers 3
  .line 459
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPanelSlideListeners:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method public removeView(Landroid/view/View;)V
  .registers 3
  .line 571
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    instance-of v0, v0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$TouchBlocker;
    if-eqz v0, :L0
  .line 572
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p1
    check-cast p1, Landroid/view/View;
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    return-void
  :L0
  .line 575
    invoke-super { p0, p1 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    return-void
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .registers 3
  .line 910
    invoke-super { p0, p1, p2 }, Landroid/view/ViewGroup;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V
  .line 911
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isInTouchMode()Z
    move-result p2
    if-nez p2, :L2
    iget-boolean p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    if-nez p2, :L2
  .line 912
    iget-object p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    if-ne p1, p2, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    iput-boolean p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPreservedOpenState:Z
  :L2
    return-void
.end method

.method setAllChildrenVisible()V
  .registers 7
  .line 529
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildCount()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L2
  .line 530
    invoke-virtual { p0, v2 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v3
  .line 531
    invoke-virtual { v3 }, Landroid/view/View;->getVisibility()I
    move-result v4
    const/4 v5, 4
    if-ne v4, v5, :L1
  .line 532
    invoke-virtual { v3, v1 }, Landroid/view/View;->setVisibility(I)V
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return-void
.end method

.method public setCoveredFadeColor(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 401
    iput p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCoveredFadeColor:I
    return-void
.end method

.method public final setLockMode(I)V
  .registers 2
  .line 240
    iput p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mLockMode:I
    return-void
.end method

.method public setPanelSlideListener(Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 429
    iget-object v0, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPanelSlideListener:Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;
    if-eqz v0, :L0
  .line 430
    invoke-virtual { p0, v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->removePanelSlideListener(Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;)V
  :L0
    if-eqz p1, :L1
  .line 433
    invoke-virtual { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->addPanelSlideListener(Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;)V
  :L1
  .line 437
    iput-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mPanelSlideListener:Landroidx/slidingpanelayout/widget/SlidingPaneLayout$PanelSlideListener;
    return-void
.end method

.method public setParallaxDistance(I)V
  .registers 2
  .line 358
    iput p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mParallaxBy:I
  .line 359
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->requestLayout()V
    return-void
.end method

.method public setShadowDrawable(Landroid/graphics/drawable/Drawable;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 1310
    invoke-virtual { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->setShadowDrawableLeft(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setShadowDrawableLeft(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 1320
    iput-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mShadowDrawableLeft:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public setShadowDrawableRight(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 1330
    iput-object p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mShadowDrawableRight:Landroid/graphics/drawable/Drawable;
    return-void
.end method

.method public setShadowResource(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 1344
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->setShadowDrawableLeft(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setShadowResourceLeft(I)V
  .registers 3
  .line 1354
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->setShadowDrawableLeft(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setShadowResourceRight(I)V
  .registers 3
  .line 1364
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->setShadowDrawableRight(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setSliderFadeColor(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 379
    iput p1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSliderFadeColor:I
    return-void
.end method

.method public smoothSlideClosed()V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 1
  .line 1070
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->closePane()Z
    return-void
.end method

.method public smoothSlideOpen()V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 1
  .line 1043
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->openPane()Z
    return-void
.end method

.method smoothSlideTo(FI)Z
  .registers 7
  .line 1264
    iget-boolean p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mCanSlide:Z
    const/4 v0, 0
    if-nez p2, :L0
    return v0
  :L0
  .line 1269
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isLayoutRtlSupport()Z
    move-result p2
  .line 1270
    iget-object v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;
    if-eqz p2, :L1
  .line 1274
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingRight()I
    move-result p2
    iget v1, v1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->rightMargin:I
    add-int/2addr p2, v1
  .line 1275
    iget-object v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getWidth()I
    move-result v1
  .line 1276
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getWidth()I
    move-result v2
    int-to-float v2, v2
    int-to-float p2, p2
    iget v3, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideRange:I
    int-to-float v3, v3
    mul-float/2addr p1, v3
    add-float/2addr p2, p1
    int-to-float p1, v1
    add-float/2addr p2, p1
    sub-float/2addr v2, p2
    float-to-int p1, v2
    goto :L2
  :L1
  .line 1278
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingLeft()I
    move-result p2
    iget v1, v1, Landroidx/slidingpanelayout/widget/SlidingPaneLayout$LayoutParams;->leftMargin:I
    add-int/2addr p2, v1
    int-to-float p2, p2
  .line 1279
    iget v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideRange:I
    int-to-float v1, v1
    mul-float/2addr p1, v1
    add-float/2addr p2, p1
    float-to-int p1, p2
  :L2
  .line 1282
    iget-object p2, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mDragHelper:Landroidx/customview/widget/ViewDragHelper;
    iget-object v1, p0, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->mSlideableView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getTop()I
    move-result v2
    invoke-virtual { p2, v1, p1, v2 }, Landroidx/customview/widget/ViewDragHelper;->smoothSlideViewTo(Landroid/view/View;II)Z
    move-result p1
    if-eqz p1, :L3
  .line 1283
    invoke-virtual { p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->setAllChildrenVisible()V
  .line 1284
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V
    const/4 p1, 1
    return p1
  :L3
    return v0
.end method

.method updateObscuredViewsVisibility(Landroid/view/View;)V
  .registers 19
    move-object/from16 v0, p1
  .line 483
    invoke-virtual/range { p0 .. p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->isLayoutRtlSupport()Z
    move-result v1
    if-eqz v1, :L0
  .line 484
    invoke-virtual/range { p0 .. p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getWidth()I
    move-result v2
    invoke-virtual/range { p0 .. p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingRight()I
    move-result v3
    sub-int/2addr v2, v3
    goto :L1
  :L0
    invoke-virtual/range { p0 .. p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingLeft()I
    move-result v2
  :L1
    if-eqz v1, :L2
  .line 485
    invoke-virtual/range { p0 .. p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingLeft()I
    move-result v3
    goto :L3
  :L2
    invoke-virtual/range { p0 .. p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getWidth()I
    move-result v3
    invoke-virtual/range { p0 .. p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingRight()I
    move-result v4
    sub-int/2addr v3, v4
  :L3
  .line 486
    invoke-virtual/range { p0 .. p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingTop()I
    move-result v4
  .line 487
    invoke-virtual/range { p0 .. p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getHeight()I
    move-result v5
    invoke-virtual/range { p0 .. p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getPaddingBottom()I
    move-result v6
    sub-int/2addr v5, v6
    if-eqz v0, :L4
  .line 492
    invoke-static { v0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->viewIsOpaque(Landroid/view/View;)Z
    move-result v7
    if-eqz v7, :L4
  .line 493
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result v7
  .line 494
    invoke-virtual { v0 }, Landroid/view/View;->getRight()I
    move-result v8
  .line 495
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v9
  .line 496
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v10
    goto :L5
  :L4
    const/4 v7, 0
    const/4 v8, 0
    const/4 v9, 0
    const/4 v10, 0
  :L5
  .line 501
    invoke-virtual/range { p0 .. p0 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildCount()I
    move-result v11
    const/4 v12, 0
  :L6
    move-object/from16 v13, p0
    if-ge v12, v11, :L16
  .line 502
    invoke-virtual { v13, v12 }, Landroidx/slidingpanelayout/widget/SlidingPaneLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v14
    if-ne v14, v0, :L7
    goto :L16
  :L7
  .line 507
    invoke-virtual { v14 }, Landroid/view/View;->getVisibility()I
    move-result v15
    const/16 v6, 8
    if-ne v15, v6, :L8
    move/from16 v16, v1
    goto :L15
  :L8
    if-eqz v1, :L9
    move v6, v3
    goto :L10
  :L9
    move v6, v2
  :L10
  .line 512
    invoke-virtual { v14 }, Landroid/view/View;->getLeft()I
    move-result v15
  .line 511
    invoke-static { v6, v15 }, Ljava/lang/Math;->max(II)I
    move-result v6
  .line 513
    invoke-virtual { v14 }, Landroid/view/View;->getTop()I
    move-result v15
    invoke-static { v4, v15 }, Ljava/lang/Math;->max(II)I
    move-result v15
    if-eqz v1, :L11
    move v0, v2
    goto :L12
  :L11
    move v0, v3
  :L12
    move/from16 v16, v1
  .line 515
    invoke-virtual { v14 }, Landroid/view/View;->getRight()I
    move-result v1
  .line 514
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
  .line 516
    invoke-virtual { v14 }, Landroid/view/View;->getBottom()I
    move-result v1
    invoke-static { v5, v1 }, Ljava/lang/Math;->min(II)I
    move-result v1
    if-lt v6, v7, :L13
    if-lt v15, v9, :L13
    if-gt v0, v8, :L13
    if-gt v1, v10, :L13
    const/4 v0, 4
    goto :L14
  :L13
    const/4 v0, 0
  :L14
  .line 524
    invoke-virtual { v14, v0 }, Landroid/view/View;->setVisibility(I)V
  :L15
    add-int/lit8 v12, v12, 1
    move-object/from16 v0, p1
    move/from16 v1, v16
    goto :L6
  :L16
    return-void
.end method
