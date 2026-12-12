.class public Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;
.super Landroid/widget/LinearLayout$LayoutParams;
.source "AppBarLayout.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/appbar/AppBarLayout;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "LayoutParams"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/appbar/AppBarLayout$LayoutParams$ScrollEffect;,
    Lcom/google/android/material/appbar/AppBarLayout$LayoutParams$ScrollFlags;
  }
.end annotation

.field final static COLLAPSIBLE_FLAGS:I = 10

.field final static FLAG_QUICK_RETURN:I = 5

.field final static FLAG_SNAP:I = 17

.field public final static SCROLL_EFFECT_COMPRESS:I = 1

.field public final static SCROLL_EFFECT_NONE:I = 0

.field public final static SCROLL_FLAG_ENTER_ALWAYS:I = 4

.field public final static SCROLL_FLAG_ENTER_ALWAYS_COLLAPSED:I = 8

.field public final static SCROLL_FLAG_EXIT_UNTIL_COLLAPSED:I = 2

.field public final static SCROLL_FLAG_NO_SCROLL:I = 0

.field public final static SCROLL_FLAG_SCROLL:I = 1

.field public final static SCROLL_FLAG_SNAP:I = 16

.field public final static SCROLL_FLAG_SNAP_MARGINS:I = 32

.field private scrollEffect:Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;

.field scrollFlags:I

.field scrollInterpolator:Landroid/view/animation/Interpolator;

.method public constructor <init>(II)V
  .registers 3
  .line 1439
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
    const/4 p1, 1
  .line 1393
    iput p1, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
    return-void
.end method

.method public constructor <init>(IIF)V
  .registers 4
  .line 1443
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    const/4 p1, 1
  .line 1393
    iput p1, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .line 1423
    invoke-direct { p0, p1, p2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 v0, 1
  .line 1393
    iput v0, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
  .line 1424
    sget-object v0, Lcom/google/android/material/R$styleable;->AppBarLayout_Layout:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 1425
    sget v0, Lcom/google/android/material/R$styleable;->AppBarLayout_Layout_layout_scrollFlags:I
    const/4 v1, 0
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
  .line 1427
    sget v0, Lcom/google/android/material/R$styleable;->AppBarLayout_Layout_layout_scrollEffect:I
  .line 1428
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
  .line 1429
    invoke-virtual { p0, v0 }, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->setScrollEffect(I)V
  .line 1431
    sget v0, Lcom/google/android/material/R$styleable;->AppBarLayout_Layout_layout_scrollInterpolator:I
    invoke-virtual { p2, v0 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 1432
    sget v0, Lcom/google/android/material/R$styleable;->AppBarLayout_Layout_layout_scrollInterpolator:I
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v0
  .line 1433
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollInterpolator:Landroid/view/animation/Interpolator;
  :L0
  .line 1435
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
  .registers 2
  .line 1447
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
    const/4 p1, 1
  .line 1393
    iput p1, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
  .registers 2
  .line 1451
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V
    const/4 p1, 1
  .line 1393
    iput p1, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
    return-void
.end method

.method public constructor <init>(Landroid/widget/LinearLayout$LayoutParams;)V
  .registers 2
  .line 1456
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/widget/LinearLayout$LayoutParams;)V
    const/4 p1, 1
  .line 1393
    iput p1, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
    return-void
.end method

.method public constructor <init>(Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;)V
  .registers 3
  .line 1461
    invoke-direct { p0, p1 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(Landroid/widget/LinearLayout$LayoutParams;)V
    const/4 v0, 1
  .line 1393
    iput v0, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
  .line 1462
    iget v0, p1, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
    iput v0, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
  .line 1463
    iget-object v0, p1, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollEffect:Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;
    iput-object v0, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollEffect:Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;
  .line 1464
    iget-object p1, p1, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollInterpolator:Landroid/view/animation/Interpolator;
    iput-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollInterpolator:Landroid/view/animation/Interpolator;
    return-void
.end method

.method private createScrollEffectFromInt(I)Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;
  .registers 3
    const/4 v0, 1
    if-eq p1, v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 1497
    new-instance p1, Lcom/google/android/material/appbar/AppBarLayout$CompressChildScrollEffect;
    invoke-direct { p1 }, Lcom/google/android/material/appbar/AppBarLayout$CompressChildScrollEffect;-><init>()V
    return-object p1
.end method

.method public getScrollEffect()Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;
  .registers 2
  .line 1506
    iget-object v0, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollEffect:Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;
    return-object v0
.end method

.method public getScrollFlags()I
  .registers 2
  .line 1490
    iget v0, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
    return v0
.end method

.method public getScrollInterpolator()Landroid/view/animation/Interpolator;
  .registers 2
  .line 1551
    iget-object v0, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollInterpolator:Landroid/view/animation/Interpolator;
    return-object v0
.end method

.method isCollapsible()Z
  .registers 4
  .line 1556
    iget v0, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
    and-int/lit8 v1, v0, 1
    const/4 v2, 1
    if-ne v1, v2, :L0
    and-int/lit8 v0, v0, 10
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v2, 0
  :L1
    return v2
.end method

.method public setScrollEffect(I)V
  .registers 2
  .line 1527
    invoke-direct { p0, p1 }, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->createScrollEffectFromInt(I)Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollEffect:Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;
    return-void
.end method

.method public setScrollEffect(Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;)V
  .registers 2
  .line 1516
    iput-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollEffect:Lcom/google/android/material/appbar/AppBarLayout$ChildScrollEffect;
    return-void
.end method

.method public setScrollFlags(I)V
  .registers 2
  .line 1479
    iput p1, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollFlags:I
    return-void
.end method

.method public setScrollInterpolator(Landroid/view/animation/Interpolator;)V
  .registers 2
  .line 1539
    iput-object p1, p0, Lcom/google/android/material/appbar/AppBarLayout$LayoutParams;->scrollInterpolator:Landroid/view/animation/Interpolator;
    return-void
.end method
