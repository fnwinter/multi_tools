.class public Lcom/google/android/material/tabs/TabLayout;
.super Landroid/widget/HorizontalScrollView;
.source "TabLayout.java"

.annotation runtime Landroidx/viewpager/widget/ViewPager$DecorView;
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;,
    Lcom/google/android/material/tabs/TabLayout$Tab;,
    Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;,
    Lcom/google/android/material/tabs/TabLayout$TabView;,
    Lcom/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener;,
    Lcom/google/android/material/tabs/TabLayout$AdapterChangeListener;,
    Lcom/google/android/material/tabs/TabLayout$ViewPagerOnTabSelectedListener;,
    Lcom/google/android/material/tabs/TabLayout$PagerAdapterObserver;,
    Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;,
    Lcom/google/android/material/tabs/TabLayout$TabIndicatorAnimationMode;,
    Lcom/google/android/material/tabs/TabLayout$TabIndicatorGravity;,
    Lcom/google/android/material/tabs/TabLayout$TabGravity;,
    Lcom/google/android/material/tabs/TabLayout$LabelVisibility;,
    Lcom/google/android/material/tabs/TabLayout$Mode;
  }
.end annotation

.field private final static ANIMATION_DURATION:I = 300

.field final static DEFAULT_GAP_TEXT_ICON:I = 8

.field private final static DEFAULT_HEIGHT:I = 48

.field private final static DEFAULT_HEIGHT_WITH_TEXT_ICON:I = 72

.field private final static DEF_STYLE_RES:I = 0

.field final static FIXED_WRAP_GUTTER_MIN:I = 16

.field public final static GRAVITY_CENTER:I = 1

.field public final static GRAVITY_FILL:I = 0

.field public final static GRAVITY_START:I = 2

.field public final static INDICATOR_ANIMATION_MODE_ELASTIC:I = 1

.field public final static INDICATOR_ANIMATION_MODE_FADE:I = 2

.field public final static INDICATOR_ANIMATION_MODE_LINEAR:I = 0

.field public final static INDICATOR_GRAVITY_BOTTOM:I = 0

.field public final static INDICATOR_GRAVITY_CENTER:I = 1

.field public final static INDICATOR_GRAVITY_STRETCH:I = 3

.field public final static INDICATOR_GRAVITY_TOP:I = 2

.field private final static INVALID_WIDTH:I = -1

.field private final static LOG_TAG:Ljava/lang/String; = "TabLayout"

.field public final static MODE_AUTO:I = 2

.field public final static MODE_FIXED:I = 1

.field public final static MODE_SCROLLABLE:I = 0

.field private final static SELECTED_INDICATOR_HEIGHT_DEFAULT:I = -1

.field public final static TAB_LABEL_VISIBILITY_LABELED:I = 1

.field public final static TAB_LABEL_VISIBILITY_UNLABELED:I = 0

.field private final static TAB_MIN_WIDTH_MARGIN:I = 56

.field private final static tabPool:Landroidx/core/util/Pools$Pool;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/core/util/Pools$Pool<",
      "Lcom/google/android/material/tabs/TabLayout$Tab;",
      ">;"
    }
  .end annotation
.end field

.field private adapterChangeListener:Lcom/google/android/material/tabs/TabLayout$AdapterChangeListener;

.field private contentInsetStart:I

.field private currentVpSelectedListener:Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;

.field private final defaultTabTextAppearance:I

.field indicatorPosition:I

.field inlineLabel:Z

.field mode:I

.field private pageChangeListener:Lcom/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener;

.field private pagerAdapter:Landroidx/viewpager/widget/PagerAdapter;

.field private pagerAdapterObserver:Landroid/database/DataSetObserver;

.field private final requestedTabMaxWidth:I

.field private final requestedTabMinWidth:I

.field private scrollAnimator:Landroid/animation/ValueAnimator;

.field private final scrollableTabMinWidth:I

.field private selectedListener:Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;

.field private final selectedListeners:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;",
      ">;"
    }
  .end annotation
.end field

.field private selectedTab:Lcom/google/android/material/tabs/TabLayout$Tab;

.field private selectedTabTextAppearance:I

.field selectedTabTextSize:F

.field private setupViewPagerImplicitly:Z

.field final slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;

.field final tabBackgroundResId:I

.field tabGravity:I

.field tabIconTint:Landroid/content/res/ColorStateList;

.field tabIconTintMode:Landroid/graphics/PorterDuff$Mode;

.field tabIndicatorAnimationDuration:I

.field tabIndicatorAnimationMode:I

.field tabIndicatorFullWidth:Z

.field tabIndicatorGravity:I

.field tabIndicatorHeight:I

.field private tabIndicatorInterpolator:Lcom/google/android/material/tabs/TabIndicatorInterpolator;

.field private final tabIndicatorTimeInterpolator:Landroid/animation/TimeInterpolator;

.field tabMaxWidth:I

.field tabPaddingBottom:I

.field tabPaddingEnd:I

.field tabPaddingStart:I

.field tabPaddingTop:I

.field tabRippleColorStateList:Landroid/content/res/ColorStateList;

.field tabSelectedIndicator:Landroid/graphics/drawable/Drawable;

.field private tabSelectedIndicatorColor:I

.field private final tabTextAppearance:I

.field tabTextColors:Landroid/content/res/ColorStateList;

.field tabTextMultiLineSize:F

.field tabTextSize:F

.field private final tabViewPool:Landroidx/core/util/Pools$Pool;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/core/util/Pools$Pool<",
      "Lcom/google/android/material/tabs/TabLayout$TabView;",
      ">;"
    }
  .end annotation
.end field

.field private final tabs:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/google/android/material/tabs/TabLayout$Tab;",
      ">;"
    }
  .end annotation
.end field

.field unboundedRipple:Z

.field viewPager:Landroidx/viewpager/widget/ViewPager;

.field private viewPagerScrollState:I

.method static constructor <clinit>()V
  .registers 2
  .line 180
    sget v0, Lcom/google/android/material/R$style;->Widget_Design_TabLayout:I
    sput v0, Lcom/google/android/material/tabs/TabLayout;->DEF_STYLE_RES:I
  .line 203
    new-instance v0, Landroidx/core/util/Pools$SynchronizedPool;
    const/16 v1, 16
    invoke-direct { v0, v1 }, Landroidx/core/util/Pools$SynchronizedPool;-><init>(I)V
    sput-object v0, Lcom/google/android/material/tabs/TabLayout;->tabPool:Landroidx/core/util/Pools$Pool;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 511
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/tabs/TabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 515
    sget v0, Lcom/google/android/material/R$attr;->tabStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/tabs/TabLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .catchall { :L3 .. :L4 } :L12
  .catchall { :L6 .. :L7 } :L8
  .registers 12
  .line 519
    sget v4, Lcom/google/android/material/tabs/TabLayout;->DEF_STYLE_RES:I
    invoke-static { p1, p2, p3, v4 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, -1
  .line 299
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->indicatorPosition:I
  .line 446
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
  .line 458
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->selectedTabTextAppearance:I
    const/4 v6, 0
  .line 463
    iput v6, p0, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicatorColor:I
    const v0, 2147483647
  .line 472
    iput v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabMaxWidth:I
  .line 485
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorHeight:I
  .line 494
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedListeners:Ljava/util/ArrayList;
  .line 508
    new-instance v0, Landroidx/core/util/Pools$SimplePool;
    const/16 v1, 12
    invoke-direct { v0, v1 }, Landroidx/core/util/Pools$SimplePool;-><init>(I)V
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabViewPool:Landroidx/core/util/Pools$Pool;
  .line 521
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getContext()Landroid/content/Context;
    move-result-object v0
  .line 524
    invoke-virtual { p0, v6 }, Lcom/google/android/material/tabs/TabLayout;->setHorizontalScrollBarEnabled(Z)V
  .line 527
    new-instance v7, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-direct { v7, p0, v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;-><init>(Lcom/google/android/material/tabs/TabLayout;Landroid/content/Context;)V
    iput-object v7, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
  .line 528
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v2, -2
    invoke-direct { v1, v2, p1 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-super { p0, v7, v6, v1 }, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .line 534
    sget-object v2, Lcom/google/android/material/R$styleable;->TabLayout:[I
    sget v1, Lcom/google/android/material/R$styleable;->TabLayout_tabTextAppearance:I
    filled-new-array { v1 }, [I
    move-result-object v5
    move-object v1, p2
    move v3, p3
  .line 535
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 544
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object p3
    invoke-static { p3 }, Lcom/google/android/material/drawable/DrawableUtils;->getColorStateListOrNull(Landroid/graphics/drawable/Drawable;)Landroid/content/res/ColorStateList;
    move-result-object p3
    if-eqz p3, :L0
  .line 546
    new-instance v1, Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-direct { v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>()V
  .line 547
    invoke-virtual { v1, p3 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
  .line 548
    invoke-virtual { v1, v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->initializeElevationOverlay(Landroid/content/Context;)V
  .line 549
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getElevation()F
    move-result p3
    invoke-virtual { v1, p3 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setElevation(F)V
  .line 550
    invoke-virtual { p0, v1 }, Lcom/google/android/material/tabs/TabLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V
  :L0
  .line 553
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabIndicator:I
  .line 554
    invoke-static { v0, p2, p3 }, Lcom/google/android/material/resources/MaterialResources;->getDrawable(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/graphics/drawable/Drawable;
    move-result-object p3
  .line 553
    invoke-virtual { p0, p3 }, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicator(Landroid/graphics/drawable/Drawable;)V
  .line 555
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabIndicatorColor:I
  .line 556
    invoke-virtual { p2, p3, v6 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p3
  .line 555
    invoke-virtual { p0, p3 }, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorColor(I)V
  .line 557
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabIndicatorHeight:I
  .line 558
    invoke-virtual { p2, p3, p1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p3
  .line 557
    invoke-virtual { v7, p3 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->setSelectedIndicatorHeight(I)V
  .line 559
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabIndicatorGravity:I
  .line 560
    invoke-virtual { p2, p3, v6 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p3
  .line 559
    invoke-virtual { p0, p3 }, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicatorGravity(I)V
  .line 561
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabIndicatorAnimationMode:I
  .line 562
    invoke-virtual { p2, p3, v6 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p3
  .line 561
    invoke-virtual { p0, p3 }, Lcom/google/android/material/tabs/TabLayout;->setTabIndicatorAnimationMode(I)V
  .line 563
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabIndicatorFullWidth:I
    const/4 v1, 1
    invoke-virtual { p2, p3, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p3
    invoke-virtual { p0, p3 }, Lcom/google/android/material/tabs/TabLayout;->setTabIndicatorFullWidth(Z)V
  .line 565
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabPadding:I
  .line 568
    invoke-virtual { p2, p3, v6 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabPaddingBottom:I
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabPaddingEnd:I
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabPaddingTop:I
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabPaddingStart:I
  .line 569
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabPaddingStart:I
    iget v2, p0, Lcom/google/android/material/tabs/TabLayout;->tabPaddingStart:I
  .line 570
    invoke-virtual { p2, p3, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabPaddingStart:I
  .line 571
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabPaddingTop:I
    iget v2, p0, Lcom/google/android/material/tabs/TabLayout;->tabPaddingTop:I
    invoke-virtual { p2, p3, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabPaddingTop:I
  .line 572
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabPaddingEnd:I
    iget v2, p0, Lcom/google/android/material/tabs/TabLayout;->tabPaddingEnd:I
    invoke-virtual { p2, p3, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabPaddingEnd:I
  .line 573
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabPaddingBottom:I
    iget v2, p0, Lcom/google/android/material/tabs/TabLayout;->tabPaddingBottom:I
  .line 574
    invoke-virtual { p2, p3, v2 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabPaddingBottom:I
  .line 576
    invoke-static { v0 }, Lcom/google/android/material/internal/ThemeEnforcement;->isMaterial3Theme(Landroid/content/Context;)Z
    move-result p3
    if-eqz p3, :L1
  .line 577
    sget p3, Lcom/google/android/material/R$attr;->textAppearanceTitleSmall:I
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->defaultTabTextAppearance:I
    goto :L2
  :L1
  .line 579
    sget p3, Lcom/google/android/material/R$attr;->textAppearanceButton:I
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->defaultTabTextAppearance:I
  :L2
  .line 581
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabTextAppearance:I
    sget v2, Lcom/google/android/material/R$style;->TextAppearance_Design_Tab:I
  .line 582
    invoke-virtual { p2, p3, v2 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextAppearance:I
  .line 585
    sget-object v2, Landroidx/appcompat/R$styleable;->TextAppearance:[I
  .line 586
    invoke-virtual { v0, p3, v2 }, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;
    move-result-object v2
  :L3
  .line 589
    sget v3, Landroidx/appcompat/R$styleable;->TextAppearance_android_textSize:I
  .line 590
    invoke-virtual { v2, v3, v6 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v3
    int-to-float v3, v3
    iput v3, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextSize:F
  .line 592
    sget v3, Landroidx/appcompat/R$styleable;->TextAppearance_android_textColor:I
  .line 593
    invoke-static { v0, v2, v3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v3
    iput-object v3, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextColors:Landroid/content/res/ColorStateList;
  :L4
  .line 598
    invoke-virtual { v2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 601
    sget v2, Lcom/google/android/material/R$styleable;->TabLayout_tabSelectedTextAppearance:I
    invoke-virtual { p2, v2 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v2
    if-eqz v2, :L5
  .line 602
    sget v2, Lcom/google/android/material/R$styleable;->TabLayout_tabSelectedTextAppearance:I
  .line 603
    invoke-virtual { p2, v2, p3 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->selectedTabTextAppearance:I
  :L5
  .line 606
    iget p3, p0, Lcom/google/android/material/tabs/TabLayout;->selectedTabTextAppearance:I
    if-eq p3, p1, :L9
  .line 610
    sget-object v2, Landroidx/appcompat/R$styleable;->TextAppearance:[I
  .line 611
    invoke-virtual { v0, p3, v2 }, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;
    move-result-object p3
  :L6
  .line 615
    sget v2, Landroidx/appcompat/R$styleable;->TextAppearance_android_textSize:I
    iget v3, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextSize:F
    float-to-int v3, v3
  .line 616
    invoke-virtual { p3, v2, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v2
    int-to-float v2, v2
    iput v2, p0, Lcom/google/android/material/tabs/TabLayout;->selectedTabTextSize:F
  .line 619
    sget v2, Landroidx/appcompat/R$styleable;->TextAppearance_android_textColor:I
  .line 620
    invoke-static { v0, p3, v2 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v2
    if-eqz v2, :L7
  .line 626
    iget-object v3, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextColors:Landroid/content/res/ColorStateList;
  .line 628
    invoke-virtual { v3 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v3
    const v4, 16842913
    filled-new-array { v4 }, [I
    move-result-object v4
  .line 631
    invoke-virtual { v2 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v5
  .line 629
    invoke-virtual { v2, v4, v5 }, Landroid/content/res/ColorStateList;->getColorForState([II)I
    move-result v2
  .line 627
    invoke-static { v3, v2 }, Lcom/google/android/material/tabs/TabLayout;->createColorStateList(II)Landroid/content/res/ColorStateList;
    move-result-object v2
    iput-object v2, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextColors:Landroid/content/res/ColorStateList;
  :L7
  .line 634
    invoke-virtual { p3 }, Landroid/content/res/TypedArray;->recycle()V
    goto :L9
  :L8
    move-exception v0
    move-object p1, v0
    invoke-virtual { p3 }, Landroid/content/res/TypedArray;->recycle()V
  .line 635
    throw p1
  :L9
  .line 638
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabTextColor:I
    invoke-virtual { p2, p3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p3
    if-eqz p3, :L10
  .line 640
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabTextColor:I
  .line 641
    invoke-static { v0, p2, p3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextColors:Landroid/content/res/ColorStateList;
  :L10
  .line 644
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabSelectedTextColor:I
    invoke-virtual { p2, p3 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p3
    if-eqz p3, :L11
  .line 648
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabSelectedTextColor:I
    invoke-virtual { p2, p3, v6 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p3
  .line 649
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextColors:Landroid/content/res/ColorStateList;
    invoke-virtual { v2 }, Landroid/content/res/ColorStateList;->getDefaultColor()I
    move-result v2
    invoke-static { v2, p3 }, Lcom/google/android/material/tabs/TabLayout;->createColorStateList(II)Landroid/content/res/ColorStateList;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextColors:Landroid/content/res/ColorStateList;
  :L11
  .line 652
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabIconTint:I
  .line 653
    invoke-static { v0, p2, p3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabIconTint:Landroid/content/res/ColorStateList;
  .line 654
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabIconTintMode:I
  .line 655
    invoke-virtual { p2, p3, p1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p3
    const/4 v2, 0
    invoke-static { p3, v2 }, Lcom/google/android/material/internal/ViewUtils;->parseTintMode(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabIconTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 657
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabRippleColor:I
  .line 658
    invoke-static { v0, p2, p3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabRippleColorStateList:Landroid/content/res/ColorStateList;
  .line 660
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabIndicatorAnimationDuration:I
    const/16 v2, 300
  .line 661
    invoke-virtual { p2, p3, v2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorAnimationDuration:I
  .line 662
    sget p3, Lcom/google/android/material/R$attr;->motionEasingEmphasizedInterpolator:I
    sget-object v2, Lcom/google/android/material/animation/AnimationUtils;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 663
    invoke-static { v0, p3, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object p3
    iput-object p3, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorTimeInterpolator:Landroid/animation/TimeInterpolator;
  .line 666
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabMinWidth:I
  .line 667
    invoke-virtual { p2, p3, p1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p3
    iput p3, p0, Lcom/google/android/material/tabs/TabLayout;->requestedTabMinWidth:I
  .line 668
    sget p3, Lcom/google/android/material/R$styleable;->TabLayout_tabMaxWidth:I
  .line 669
    invoke-virtual { p2, p3, p1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->requestedTabMaxWidth:I
  .line 670
    sget p1, Lcom/google/android/material/R$styleable;->TabLayout_tabBackground:I
    invoke-virtual { p2, p1, v6 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabBackgroundResId:I
  .line 671
    sget p1, Lcom/google/android/material/R$styleable;->TabLayout_tabContentStart:I
    invoke-virtual { p2, p1, v6 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->contentInsetStart:I
  .line 673
    sget p1, Lcom/google/android/material/R$styleable;->TabLayout_tabMode:I
    invoke-virtual { p2, p1, v1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->mode:I
  .line 674
    sget p1, Lcom/google/android/material/R$styleable;->TabLayout_tabGravity:I
    invoke-virtual { p2, p1, v6 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabGravity:I
  .line 675
    sget p1, Lcom/google/android/material/R$styleable;->TabLayout_tabInlineLabel:I
    invoke-virtual { p2, p1, v6 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/google/android/material/tabs/TabLayout;->inlineLabel:Z
  .line 676
    sget p1, Lcom/google/android/material/R$styleable;->TabLayout_tabUnboundedRipple:I
    invoke-virtual { p2, p1, v6 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/google/android/material/tabs/TabLayout;->unboundedRipple:Z
  .line 677
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 680
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getResources()Landroid/content/res/Resources;
    move-result-object p1
  .line 681
    sget p2, Lcom/google/android/material/R$dimen;->design_tab_text_size_2line:I
    invoke-virtual { p1, p2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p2
    int-to-float p2, p2
    iput p2, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextMultiLineSize:F
  .line 682
    sget p2, Lcom/google/android/material/R$dimen;->design_tab_scrollable_min_width:I
    invoke-virtual { p1, p2 }, Landroid/content/res/Resources;->getDimensionPixelSize(I)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->scrollableTabMinWidth:I
  .line 685
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->applyModeAndGravity()V
    return-void
  :L12
    move-exception v0
    move-object p1, v0
  .line 598
    invoke-virtual { v2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 599
    throw p1
.end method

.method static synthetic access$1000(Lcom/google/android/material/tabs/TabLayout;)I
  .registers 1
  .line 178
    iget p0, p0, Lcom/google/android/material/tabs/TabLayout;->defaultTabTextAppearance:I
    return p0
.end method

.method static synthetic access$1100(Lcom/google/android/material/tabs/TabLayout;)I
  .registers 1
  .line 178
    iget p0, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextAppearance:I
    return p0
.end method

.method static synthetic access$1400(Lcom/google/android/material/tabs/TabLayout;)I
  .registers 1
  .line 178
    iget p0, p0, Lcom/google/android/material/tabs/TabLayout;->viewPagerScrollState:I
    return p0
.end method

.method static synthetic access$1500(Lcom/google/android/material/tabs/TabLayout;)Lcom/google/android/material/tabs/TabIndicatorInterpolator;
  .registers 1
  .line 178
    iget-object p0, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorInterpolator:Lcom/google/android/material/tabs/TabIndicatorInterpolator;
    return-object p0
.end method

.method static synthetic access$1700(Lcom/google/android/material/tabs/TabLayout;)Landroid/animation/TimeInterpolator;
  .registers 1
  .line 178
    iget-object p0, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorTimeInterpolator:Landroid/animation/TimeInterpolator;
    return-object p0
.end method

.method static synthetic access$900(Lcom/google/android/material/tabs/TabLayout;)I
  .registers 1
  .line 178
    iget p0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedTabTextAppearance:I
    return p0
.end method

.method private addTabFromItemView(Lcom/google/android/material/tabs/TabItem;)V
  .registers 4
  .line 876
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->newTab()Lcom/google/android/material/tabs/TabLayout$Tab;
    move-result-object v0
  .line 877
    iget-object v1, p1, Lcom/google/android/material/tabs/TabItem;->text:Ljava/lang/CharSequence;
    if-eqz v1, :L0
  .line 878
    iget-object v1, p1, Lcom/google/android/material/tabs/TabItem;->text:Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->setText(Ljava/lang/CharSequence;)Lcom/google/android/material/tabs/TabLayout$Tab;
  :L0
  .line 880
    iget-object v1, p1, Lcom/google/android/material/tabs/TabItem;->icon:Landroid/graphics/drawable/Drawable;
    if-eqz v1, :L1
  .line 881
    iget-object v1, p1, Lcom/google/android/material/tabs/TabItem;->icon:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->setIcon(Landroid/graphics/drawable/Drawable;)Lcom/google/android/material/tabs/TabLayout$Tab;
  :L1
  .line 883
    iget v1, p1, Lcom/google/android/material/tabs/TabItem;->customLayout:I
    if-eqz v1, :L2
  .line 884
    iget v1, p1, Lcom/google/android/material/tabs/TabItem;->customLayout:I
    invoke-virtual { v0, v1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->setCustomView(I)Lcom/google/android/material/tabs/TabLayout$Tab;
  :L2
  .line 886
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabItem;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-nez v1, :L3
  .line 887
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabItem;->getContentDescription()Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->setContentDescription(Ljava/lang/CharSequence;)Lcom/google/android/material/tabs/TabLayout$Tab;
  :L3
  .line 889
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    return-void
.end method

.method private addTabView(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 5
  .line 1754
    iget-object v0, p1, Lcom/google/android/material/tabs/TabLayout$Tab;->view:Lcom/google/android/material/tabs/TabLayout$TabView;
    const/4 v1, 0
  .line 1755
    invoke-virtual { v0, v1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setSelected(Z)V
  .line 1756
    invoke-virtual { v0, v1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setActivated(Z)V
  .line 1757
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I
    move-result p1
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->createLayoutParamsForTabs()Landroid/widget/LinearLayout$LayoutParams;
    move-result-object v2
    invoke-virtual { v1, v0, p1, v2 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    return-void
.end method

.method private addViewInternal(Landroid/view/View;)V
  .registers 3
  .line 1781
    instance-of v0, p1, Lcom/google/android/material/tabs/TabItem;
    if-eqz v0, :L0
  .line 1782
    check-cast p1, Lcom/google/android/material/tabs/TabItem;
    invoke-direct { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->addTabFromItemView(Lcom/google/android/material/tabs/TabItem;)V
    return-void
  :L0
  .line 1784
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Only TabItem instances can be added to TabLayout"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private animateToTab(I)V
  .registers 5
    const/4 v0, -1
    if-ne p1, v0, :L0
    return-void
  :L0
  .line 1920
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getWindowToken()Landroid/os/IBinder;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L3
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->isLaidOut()Z
    move-result v0
    if-eqz v0, :L3
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->childrenNeedLayout()Z
    move-result v0
    if-eqz v0, :L1
    goto :L3
  :L1
  .line 1927
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getScrollX()I
    move-result v0
  .line 1928
    invoke-direct { p0, p1, v1 }, Lcom/google/android/material/tabs/TabLayout;->calculateScrollXForTab(IF)I
    move-result v1
    if-eq v0, v1, :L2
  .line 1931
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->ensureScrollAnimator()V
  .line 1933
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout;->scrollAnimator:Landroid/animation/ValueAnimator;
    filled-new-array { v0, v1 }, [I
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/animation/ValueAnimator;->setIntValues([I)V
  .line 1934
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->scrollAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
  :L2
  .line 1938
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    iget v1, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorAnimationDuration:I
    invoke-virtual { v0, p1, v1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->animateIndicatorToPosition(II)V
    return-void
  :L3
    const/4 v0, 1
  .line 1923
    invoke-virtual { p0, p1, v1, v0 }, Lcom/google/android/material/tabs/TabLayout;->setScrollPosition(IFZ)V
    return-void
.end method

.method private applyGravityForModeScrollable(I)V
  .registers 3
    if-eqz p1, :L1
    const/4 v0, 1
    if-eq p1, v0, :L0
    const/4 v0, 2
    if-eq p1, v0, :L2
    return-void
  :L0
  .line 2113
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->setGravity(I)V
    return-void
  :L1
  .line 2116
    const-string p1, "TabLayout"
    const-string v0, "MODE_SCROLLABLE + GRAVITY_FILL is not supported, GRAVITY_START will be used instead"
    invoke-static { p1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L2
  .line 2122
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    const v0, 8388611
    invoke-virtual { p1, v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->setGravity(I)V
    return-void
.end method

.method private applyModeAndGravity()V
  .registers 5
  .line 2085
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->mode:I
    const/4 v1, 2
    const/4 v2, 0
    if-eqz v0, :L1
    if-ne v0, v1, :L0
    goto :L1
  :L0
    move v0, v2
    goto :L2
  :L1
  .line 2087
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->contentInsetStart:I
    iget v3, p0, Lcom/google/android/material/tabs/TabLayout;->tabPaddingStart:I
    sub-int/2addr v0, v3
    invoke-static { v2, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  :L2
  .line 2089
    iget-object v3, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v3, v0, v2, v2, v2 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->setPaddingRelative(IIII)V
  .line 2091
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->mode:I
    const/4 v2, 1
    if-eqz v0, :L5
    if-eq v0, v2, :L3
    if-eq v0, v1, :L3
    goto :L6
  :L3
  .line 2094
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabGravity:I
    if-ne v0, v1, :L4
  .line 2095
    const-string v0, "TabLayout"
    const-string v1, "GRAVITY_START is not supported with the current tab mode, GRAVITY_CENTER will be used instead"
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L4
  .line 2100
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0, v2 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->setGravity(I)V
    goto :L6
  :L5
  .line 2103
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabGravity:I
    invoke-direct { p0, v0 }, Lcom/google/android/material/tabs/TabLayout;->applyGravityForModeScrollable(I)V
  :L6
  .line 2107
    invoke-virtual { p0, v2 }, Lcom/google/android/material/tabs/TabLayout;->updateTabViews(Z)V
    return-void
.end method

.method private calculateScrollXForTab(IF)I
  .registers 7
  .line 2059
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->mode:I
    const/4 v1, 0
    const/4 v2, 2
    if-eqz v0, :L1
    if-ne v0, v2, :L0
    goto :L1
  :L0
    return v1
  :L1
  .line 2060
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    if-nez v0, :L2
    return v1
  :L2
    add-int/lit8 p1, p1, 1
  .line 2065
    iget-object v3, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v3 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildCount()I
    move-result v3
    if-ge p1, v3, :L3
  .line 2066
    iget-object v3, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v3, p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object p1
    goto :L4
  :L3
    const/4 p1, 0
  :L4
  .line 2068
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v3
    if-eqz p1, :L5
  .line 2069
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v1
  :L5
  .line 2072
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result p1
    div-int/lit8 v0, v3, 2
    add-int/2addr p1, v0
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getWidth()I
    move-result v0
    div-int/2addr v0, v2
    sub-int/2addr p1, v0
    add-int/2addr v3, v1
    int-to-float v0, v3
    const/high16 v1, 16128
    mul-float/2addr v0, v1
    mul-float/2addr v0, p2
    float-to-int p2, v0
  .line 2076
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getLayoutDirection()I
    move-result v0
    if-nez v0, :L6
    add-int/2addr p1, p2
    return p1
  :L6
    sub-int/2addr p1, p2
    return p1
.end method

.method private configureTab(Lcom/google/android/material/tabs/TabLayout$Tab;I)V
  .registers 6
  .line 1737
    invoke-virtual { p1, p2 }, Lcom/google/android/material/tabs/TabLayout$Tab;->setPosition(I)V
  .line 1738
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v0, p2, p1 }, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
  .line 1740
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    add-int/lit8 p2, p2, 1
    const/4 v0, -1
  :L0
    if-ge p2, p1, :L2
  .line 1745
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v1, p2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/tabs/TabLayout$Tab;
    invoke-virtual { v1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I
    move-result v1
    iget v2, p0, Lcom/google/android/material/tabs/TabLayout;->indicatorPosition:I
    if-ne v1, v2, :L1
    move v0, p2
  :L1
  .line 1748
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v1, p2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/tabs/TabLayout$Tab;
    invoke-virtual { v1, p2 }, Lcom/google/android/material/tabs/TabLayout$Tab;->setPosition(I)V
    add-int/lit8 p2, p2, 1
    goto :L0
  :L2
  .line 1750
    iput v0, p0, Lcom/google/android/material/tabs/TabLayout;->indicatorPosition:I
    return-void
.end method

.method private static createColorStateList(II)Landroid/content/res/ColorStateList;
  .registers 6
    const/4 v0, 2
  .line 3436
    new-array v1, v0, [[I
  .line 3437
    new-array v0, v0, [I
  .line 3440
    sget-object v2, Lcom/google/android/material/tabs/TabLayout;->SELECTED_STATE_SET:[I
    const/4 v3, 0
    aput-object v2, v1, v3
  .line 3441
    aput p1, v0, v3
  .line 3445
    sget-object p1, Lcom/google/android/material/tabs/TabLayout;->EMPTY_STATE_SET:[I
    const/4 v2, 1
    aput-object p1, v1, v2
  .line 3446
    aput p0, v0, v2
  .line 3449
    new-instance p0, Landroid/content/res/ColorStateList;
    invoke-direct { p0, v1, v0 }, Landroid/content/res/ColorStateList;-><init>([[I[I)V
    return-object p0
.end method

.method private createLayoutParamsForTabs()Landroid/widget/LinearLayout$LayoutParams;
  .registers 4
  .line 1790
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v1, -2
    const/4 v2, -1
    invoke-direct { v0, v1, v2 }, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V
  .line 1792
    invoke-direct { p0, v0 }, Lcom/google/android/material/tabs/TabLayout;->updateTabViewLayoutParams(Landroid/widget/LinearLayout$LayoutParams;)V
    return-object v0
.end method

.method private createTabView(Lcom/google/android/material/tabs/TabLayout$Tab;)Lcom/google/android/material/tabs/TabLayout$TabView;
  .registers 4
  .line 1721
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabViewPool:Landroidx/core/util/Pools$Pool;
    if-eqz v0, :L0
    invoke-interface { v0 }, Landroidx/core/util/Pools$Pool;->acquire()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/tabs/TabLayout$TabView;
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    if-nez v0, :L2
  .line 1723
    new-instance v0, Lcom/google/android/material/tabs/TabLayout$TabView;
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, p0, v1 }, Lcom/google/android/material/tabs/TabLayout$TabView;-><init>(Lcom/google/android/material/tabs/TabLayout;Landroid/content/Context;)V
  :L2
  .line 1725
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    const/4 v1, 1
  .line 1726
    invoke-virtual { v0, v1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setFocusable(Z)V
  .line 1727
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->getTabMinWidth()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setMinimumWidth(I)V
  .line 1728
    invoke-static { p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->access$300(Lcom/google/android/material/tabs/TabLayout$Tab;)Ljava/lang/CharSequence;
    move-result-object v1
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L3
  .line 1729
    invoke-static { p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->access$400(Lcom/google/android/material/tabs/TabLayout$Tab;)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setContentDescription(Ljava/lang/CharSequence;)V
    return-object v0
  :L3
  .line 1731
    invoke-static { p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->access$300(Lcom/google/android/material/tabs/TabLayout$Tab;)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setContentDescription(Ljava/lang/CharSequence;)V
    return-object v0
.end method

.method private dispatchTabReselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 4
  .line 2053
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedListeners:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L1
  .line 2054
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->selectedListeners:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;
    invoke-interface { v1, p1 }, Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;->onTabReselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
    return-void
.end method

.method private dispatchTabSelected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 4
  .line 2041
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedListeners:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L1
  .line 2042
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->selectedListeners:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;
    invoke-interface { v1, p1 }, Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;->onTabSelected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
    return-void
.end method

.method private dispatchTabUnselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 4
  .line 2047
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedListeners:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L1
  .line 2048
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->selectedListeners:Ljava/util/ArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;
    invoke-interface { v1, p1 }, Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;->onTabUnselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
    return-void
.end method

.method private ensureScrollAnimator()V
  .registers 4
  .line 1942
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->scrollAnimator:Landroid/animation/ValueAnimator;
    if-nez v0, :L0
  .line 1943
    new-instance v0, Landroid/animation/ValueAnimator;
    invoke-direct { v0 }, Landroid/animation/ValueAnimator;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->scrollAnimator:Landroid/animation/ValueAnimator;
  .line 1944
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorTimeInterpolator:Landroid/animation/TimeInterpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 1945
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->scrollAnimator:Landroid/animation/ValueAnimator;
    iget v1, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorAnimationDuration:I
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 1946
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->scrollAnimator:Landroid/animation/ValueAnimator;
    new-instance v1, Lcom/google/android/material/tabs/TabLayout$1;
    invoke-direct { v1, p0 }, Lcom/google/android/material/tabs/TabLayout$1;-><init>(Lcom/google/android/material/tabs/TabLayout;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  :L0
    return-void
.end method

.method private getDefaultHeight()I
  .registers 5
  .line 3455
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L2
  .line 3456
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/tabs/TabLayout$Tab;
    if-eqz v2, :L1
  .line 3457
    invoke-virtual { v2 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v3
    if-eqz v3, :L1
    invoke-virtual { v2 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getText()Ljava/lang/CharSequence;
    move-result-object v2
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L1
  .line 3462
    iget-boolean v0, p0, Lcom/google/android/material/tabs/TabLayout;->inlineLabel:Z
    if-nez v0, :L2
    const/16 v0, 72
    return v0
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    const/16 v0, 48
    return v0
.end method

.method private getTabMinWidth()I
  .registers 3
  .line 3466
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->requestedTabMinWidth:I
    const/4 v1, -1
    if-eq v0, v1, :L0
    return v0
  :L0
  .line 3471
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->mode:I
    if-eqz v0, :L2
    const/4 v1, 2
    if-ne v0, v1, :L1
    goto :L2
  :L1
    const/4 v0, 0
    return v0
  :L2
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->scrollableTabMinWidth:I
    return v0
.end method

.method private getTabScrollRange()I
  .registers 3
  .line 1670
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
  .line 1671
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getWidth()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getPaddingLeft()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getPaddingRight()I
    move-result v1
    sub-int/2addr v0, v1
    const/4 v1, 0
  .line 1670
    invoke-static { v1, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
    return v0
.end method

.method private isScrollingEnabled()Z
  .registers 3
  .line 893
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getTabMode()I
    move-result v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getTabMode()I
    move-result v0
    const/4 v1, 2
    if-ne v0, v1, :L0
    goto :L1
  :L0
    const/4 v0, 0
    return v0
  :L1
    const/4 v0, 1
    return v0
.end method

.method private removeTabViewAt(I)V
  .registers 4
  .line 1906
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/tabs/TabLayout$TabView;
  .line 1907
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v1, p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->removeViewAt(I)V
    if-eqz v0, :L0
  .line 1909
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->reset()V
  .line 1910
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabViewPool:Landroidx/core/util/Pools$Pool;
    invoke-interface { p1, v0 }, Landroidx/core/util/Pools$Pool;->release(Ljava/lang/Object;)Z
  :L0
  .line 1912
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->requestLayout()V
    return-void
.end method

.method private setSelectedTabView(I)V
  .registers 8
  .line 1967
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildCount()I
    move-result v0
    if-ge p1, v0, :L13
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L13
  .line 1970
    iget-object v3, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v3, v2 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v3
    const/4 v4, 1
    if-ne v2, p1, :L1
  .line 1973
    invoke-virtual { v3 }, Landroid/view/View;->isSelected()Z
    move-result v5
    if-eqz v5, :L2
  :L1
    if-eq v2, p1, :L7
    invoke-virtual { v3 }, Landroid/view/View;->isSelected()Z
    move-result v5
    if-eqz v5, :L7
  :L2
    if-ne v2, p1, :L3
    move v5, v4
    goto :L4
  :L3
    move v5, v1
  :L4
  .line 1974
    invoke-virtual { v3, v5 }, Landroid/view/View;->setSelected(Z)V
    if-ne v2, p1, :L5
    goto :L6
  :L5
    move v4, v1
  :L6
  .line 1975
    invoke-virtual { v3, v4 }, Landroid/view/View;->setActivated(Z)V
  .line 1976
    instance-of v4, v3, Lcom/google/android/material/tabs/TabLayout$TabView;
    if-eqz v4, :L12
  .line 1977
    check-cast v3, Lcom/google/android/material/tabs/TabLayout$TabView;
    invoke-virtual { v3 }, Lcom/google/android/material/tabs/TabLayout$TabView;->updateTab()V
    goto :L12
  :L7
    if-ne v2, p1, :L8
    move v5, v4
    goto :L9
  :L8
    move v5, v1
  :L9
  .line 1981
    invoke-virtual { v3, v5 }, Landroid/view/View;->setSelected(Z)V
    if-ne v2, p1, :L10
    goto :L11
  :L10
    move v4, v1
  :L11
  .line 1982
    invoke-virtual { v3, v4 }, Landroid/view/View;->setActivated(Z)V
  :L12
    add-int/lit8 v2, v2, 1
    goto :L0
  :L13
    return-void
.end method

.method private setupWithViewPager(Landroidx/viewpager/widget/ViewPager;ZZ)V
  .registers 6
  .line 1564
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->viewPager:Landroidx/viewpager/widget/ViewPager;
    if-eqz v0, :L1
  .line 1566
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->pageChangeListener:Lcom/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener;
    if-eqz v1, :L0
  .line 1567
    invoke-virtual { v0, v1 }, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V
  :L0
  .line 1569
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->adapterChangeListener:Lcom/google/android/material/tabs/TabLayout$AdapterChangeListener;
    if-eqz v0, :L1
  .line 1570
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->viewPager:Landroidx/viewpager/widget/ViewPager;
    invoke-virtual { v1, v0 }, Landroidx/viewpager/widget/ViewPager;->removeOnAdapterChangeListener(Landroidx/viewpager/widget/ViewPager$OnAdapterChangeListener;)V
  :L1
  .line 1574
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->currentVpSelectedListener:Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;
    const/4 v1, 0
    if-eqz v0, :L2
  .line 1576
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout;->removeOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;)V
  .line 1577
    iput-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->currentVpSelectedListener:Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;
  :L2
    if-eqz p1, :L6
  .line 1581
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->viewPager:Landroidx/viewpager/widget/ViewPager;
  .line 1584
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->pageChangeListener:Lcom/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener;
    if-nez v0, :L3
  .line 1585
    new-instance v0, Lcom/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener;
    invoke-direct { v0, p0 }, Lcom/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener;-><init>(Lcom/google/android/material/tabs/TabLayout;)V
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->pageChangeListener:Lcom/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener;
  :L3
  .line 1587
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->pageChangeListener:Lcom/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener;->reset()V
  .line 1588
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->pageChangeListener:Lcom/google/android/material/tabs/TabLayout$TabLayoutOnPageChangeListener;
    invoke-virtual { p1, v0 }, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V
  .line 1591
    new-instance v0, Lcom/google/android/material/tabs/TabLayout$ViewPagerOnTabSelectedListener;
    invoke-direct { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$ViewPagerOnTabSelectedListener;-><init>(Landroidx/viewpager/widget/ViewPager;)V
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->currentVpSelectedListener:Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;
  .line 1592
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout;->addOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;)V
  .line 1594
    invoke-virtual { p1 }, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;
    move-result-object v0
    if-eqz v0, :L4
  .line 1598
    invoke-virtual { p0, v0, p2 }, Lcom/google/android/material/tabs/TabLayout;->setPagerAdapter(Landroidx/viewpager/widget/PagerAdapter;Z)V
  :L4
  .line 1602
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->adapterChangeListener:Lcom/google/android/material/tabs/TabLayout$AdapterChangeListener;
    if-nez v0, :L5
  .line 1603
    new-instance v0, Lcom/google/android/material/tabs/TabLayout$AdapterChangeListener;
    invoke-direct { v0, p0 }, Lcom/google/android/material/tabs/TabLayout$AdapterChangeListener;-><init>(Lcom/google/android/material/tabs/TabLayout;)V
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->adapterChangeListener:Lcom/google/android/material/tabs/TabLayout$AdapterChangeListener;
  :L5
  .line 1605
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->adapterChangeListener:Lcom/google/android/material/tabs/TabLayout$AdapterChangeListener;
    invoke-virtual { v0, p2 }, Lcom/google/android/material/tabs/TabLayout$AdapterChangeListener;->setAutoRefresh(Z)V
  .line 1606
    iget-object p2, p0, Lcom/google/android/material/tabs/TabLayout;->adapterChangeListener:Lcom/google/android/material/tabs/TabLayout$AdapterChangeListener;
    invoke-virtual { p1, p2 }, Landroidx/viewpager/widget/ViewPager;->addOnAdapterChangeListener(Landroidx/viewpager/widget/ViewPager$OnAdapterChangeListener;)V
  .line 1609
    invoke-virtual { p1 }, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I
    move-result p1
    const/4 p2, 0
    const/4 v0, 1
    invoke-virtual { p0, p1, p2, v0 }, Lcom/google/android/material/tabs/TabLayout;->setScrollPosition(IFZ)V
    goto :L7
  :L6
  .line 1613
    iput-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->viewPager:Landroidx/viewpager/widget/ViewPager;
    const/4 p1, 0
  .line 1614
    invoke-virtual { p0, v1, p1 }, Lcom/google/android/material/tabs/TabLayout;->setPagerAdapter(Landroidx/viewpager/widget/PagerAdapter;Z)V
  :L7
  .line 1617
    iput-boolean p3, p0, Lcom/google/android/material/tabs/TabLayout;->setupViewPagerImplicitly:Z
    return-void
.end method

.method private updateAllTabs()V
  .registers 4
  .line 1714
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 1715
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/tabs/TabLayout$Tab;
    invoke-virtual { v2 }, Lcom/google/android/material/tabs/TabLayout$Tab;->updateView()V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method private updateTabViewLayoutParams(Landroid/widget/LinearLayout$LayoutParams;)V
  .registers 4
  .line 1797
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->mode:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabGravity:I
    if-nez v0, :L0
    const/4 v0, 0
  .line 1798
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->width:I
    const/high16 v0, 16256
  .line 1799
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    return-void
  :L0
    const/4 v0, -2
  .line 1801
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->width:I
    const/4 v0, 0
  .line 1802
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    return-void
.end method

.method public addOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 965
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedListeners:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 966
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedListeners:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L0
    return-void
.end method

.method public addOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;)V
  .registers 2
  .line 950
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->addOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;)V
    return-void
.end method

.method public addTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 3
  .line 832
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;Z)V
    return-void
.end method

.method public addTab(Lcom/google/android/material/tabs/TabLayout$Tab;I)V
  .registers 4
  .line 843
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    invoke-virtual { p0, p1, p2, v0 }, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;IZ)V
    return-void
.end method

.method public addTab(Lcom/google/android/material/tabs/TabLayout$Tab;IZ)V
  .registers 5
  .line 864
    iget-object v0, p1, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    if-ne v0, p0, :L1
  .line 867
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/tabs/TabLayout;->configureTab(Lcom/google/android/material/tabs/TabLayout$Tab;I)V
  .line 868
    invoke-direct { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->addTabView(Lcom/google/android/material/tabs/TabLayout$Tab;)V
    if-eqz p3, :L0
  .line 871
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->select()V
  :L0
    return-void
  :L1
  .line 865
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Tab belongs to a different TabLayout."
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public addTab(Lcom/google/android/material/tabs/TabLayout$Tab;Z)V
  .registers 4
  .line 853
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    invoke-virtual { p0, p1, v0, p2 }, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;IZ)V
    return-void
.end method

.method public addView(Landroid/view/View;)V
  .registers 2
  .line 1762
    invoke-direct { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->addViewInternal(Landroid/view/View;)V
    return-void
.end method

.method public addView(Landroid/view/View;I)V
  .registers 3
  .line 1767
    invoke-direct { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->addViewInternal(Landroid/view/View;)V
    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
  .registers 4
  .line 1777
    invoke-direct { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->addViewInternal(Landroid/view/View;)V
    return-void
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
  .registers 3
  .line 1772
    invoke-direct { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->addViewInternal(Landroid/view/View;)V
    return-void
.end method

.method public clearOnTabSelectedListeners()V
  .registers 2
  .line 994
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedListeners:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
    return-void
.end method

.method protected createTabFromPool()Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 2
  .line 1018
    sget-object v0, Lcom/google/android/material/tabs/TabLayout;->tabPool:Landroidx/core/util/Pools$Pool;
    invoke-interface { v0 }, Landroidx/core/util/Pools$Pool;->acquire()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/tabs/TabLayout$Tab;
    if-nez v0, :L0
  .line 1020
    new-instance v0, Lcom/google/android/material/tabs/TabLayout$Tab;
    invoke-direct { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;-><init>()V
  :L0
    return-object v0
.end method

.method public bridge synthetic generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 177
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;
    move-result-object p1
    return-object p1
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/widget/FrameLayout$LayoutParams;
  .registers 2
  .line 3480
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->generateDefaultLayoutParams()Landroid/widget/FrameLayout$LayoutParams;
    move-result-object p1
    return-object p1
.end method

.method public getSelectedTabPosition()I
  .registers 2
  .line 1051
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedTab:Lcom/google/android/material/tabs/TabLayout$Tab;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I
    move-result v0
    return v0
  :L0
    const/4 v0, -1
    return v0
.end method

.method public getTabAt(I)Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 3
    if-ltz p1, :L1
  .line 1042
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getTabCount()I
    move-result v0
    if-lt p1, v0, :L0
    goto :L1
  :L0
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/tabs/TabLayout$Tab;
    return-object p1
  :L1
    const/4 p1, 0
    return-object p1
.end method

.method public getTabCount()I
  .registers 2
  .line 1036
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    return v0
.end method

.method public getTabGravity()I
  .registers 2
  .line 1171
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabGravity:I
    return v0
.end method

.method public getTabIconTint()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1424
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabIconTint:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getTabIndicatorAnimationMode()I
  .registers 2
  .line 1248
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorAnimationMode:I
    return v0
.end method

.method public getTabIndicatorGravity()I
  .registers 2
  .line 1204
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorGravity:I
    return v0
.end method

.method getTabMaxWidth()I
  .registers 2
  .line 3484
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabMaxWidth:I
    return v0
.end method

.method public getTabMode()I
  .registers 2
  .line 1148
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->mode:I
    return v0
.end method

.method public getTabRippleColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1435
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabRippleColorStateList:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public getTabSelectedIndicator()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 1482
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getTabTextColors()Landroid/content/res/ColorStateList;
  .registers 2
  .line 1386
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextColors:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method public hasUnboundedRipple()Z
  .registers 2
  .line 1368
    iget-boolean v0, p0, Lcom/google/android/material/tabs/TabLayout;->unboundedRipple:Z
    return v0
.end method

.method public isInlineLabel()Z
  .registers 2
  .line 1324
    iget-boolean v0, p0, Lcom/google/android/material/tabs/TabLayout;->inlineLabel:Z
    return v0
.end method

.method public isTabIndicatorFullWidth()Z
  .registers 2
  .line 1281
    iget-boolean v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorFullWidth:Z
    return v0
.end method

.method public newTab()Lcom/google/android/material/tabs/TabLayout$Tab;
  .registers 4
  .line 1006
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->createTabFromPool()Lcom/google/android/material/tabs/TabLayout$Tab;
    move-result-object v0
  .line 1007
    iput-object p0, v0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
  .line 1008
    invoke-direct { p0, v0 }, Lcom/google/android/material/tabs/TabLayout;->createTabView(Lcom/google/android/material/tabs/TabLayout$Tab;)Lcom/google/android/material/tabs/TabLayout$TabView;
    move-result-object v1
    iput-object v1, v0, Lcom/google/android/material/tabs/TabLayout$Tab;->view:Lcom/google/android/material/tabs/TabLayout$TabView;
  .line 1009
    invoke-static { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->access$000(Lcom/google/android/material/tabs/TabLayout$Tab;)I
    move-result v1
    const/4 v2, -1
    if-eq v1, v2, :L0
  .line 1010
    iget-object v1, v0, Lcom/google/android/material/tabs/TabLayout$Tab;->view:Lcom/google/android/material/tabs/TabLayout$TabView;
    invoke-static { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->access$000(Lcom/google/android/material/tabs/TabLayout$Tab;)I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/google/android/material/tabs/TabLayout$TabView;->setId(I)V
  :L0
    return-object v0
.end method

.method protected onAttachedToWindow()V
  .registers 3
  .line 1642
    invoke-super { p0 }, Landroid/widget/HorizontalScrollView;->onAttachedToWindow()V
  .line 1644
    invoke-static { p0 }, Lcom/google/android/material/shape/MaterialShapeUtils;->setParentAbsoluteElevation(Landroid/view/View;)V
  .line 1646
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->viewPager:Landroidx/viewpager/widget/ViewPager;
    if-nez v0, :L0
  .line 1649
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getParent()Landroid/view/ViewParent;
    move-result-object v0
  .line 1650
    instance-of v1, v0, Landroidx/viewpager/widget/ViewPager;
    if-eqz v1, :L0
  .line 1653
    check-cast v0, Landroidx/viewpager/widget/ViewPager;
    const/4 v1, 1
    invoke-direct { p0, v0, v1, v1 }, Lcom/google/android/material/tabs/TabLayout;->setupWithViewPager(Landroidx/viewpager/widget/ViewPager;ZZ)V
  :L0
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .line 1660
    invoke-super { p0 }, Landroid/widget/HorizontalScrollView;->onDetachedFromWindow()V
  .line 1662
    iget-boolean v0, p0, Lcom/google/android/material/tabs/TabLayout;->setupViewPagerImplicitly:Z
    if-eqz v0, :L0
    const/4 v0, 0
  .line 1664
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout;->setupWithViewPager(Landroidx/viewpager/widget/ViewPager;)V
    const/4 v0, 0
  .line 1665
    iput-boolean v0, p0, Lcom/google/android/material/tabs/TabLayout;->setupViewPagerImplicitly:Z
  :L0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 5
    const/4 v0, 0
  :L0
  .line 1828
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L2
  .line 1829
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v1, v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 1830
    instance-of v2, v1, Lcom/google/android/material/tabs/TabLayout$TabView;
    if-eqz v2, :L1
  .line 1831
    check-cast v1, Lcom/google/android/material/tabs/TabLayout$TabView;
    invoke-static { v1, p1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->access$500(Lcom/google/android/material/tabs/TabLayout$TabView;Landroid/graphics/Canvas;)V
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 1835
    invoke-super { p0, p1 }, Landroid/widget/HorizontalScrollView;->onDraw(Landroid/graphics/Canvas;)V
    return-void
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .registers 5
  .line 1815
    invoke-super { p0, p1 }, Landroid/widget/HorizontalScrollView;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
  .line 1816
    invoke-static { p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->wrap(Landroid/view/accessibility/AccessibilityNodeInfo;)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;
    move-result-object p1
  .line 1820
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getTabCount()I
    move-result v0
    const/4 v1, 0
    const/4 v2, 1
  .line 1818
    invoke-static { v2, v0, v1, v2 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionInfoCompat;->obtain(IIZI)Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$CollectionInfoCompat;
    move-result-object v0
  .line 1817
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setCollectionInfo(Ljava/lang/Object;)V
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 3
  .line 901
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->isScrollingEnabled()Z
    move-result v0
    if-eqz v0, :L0
    invoke-super { p0, p1 }, Landroid/widget/HorizontalScrollView;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method protected onMeasure(II)V
  .registers 9
  .line 1842
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->getDefaultHeight()I
    move-result v1
    invoke-static { v0, v1 }, Lcom/google/android/material/internal/ViewUtils;->dpToPx(Landroid/content/Context;I)F
    move-result v0
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
  .line 1843
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
    const/high16 v2, -32768
    const/4 v3, 0
    const/high16 v4, 16384
    const/4 v5, 1
    if-eq v1, v2, :L1
    if-eqz v1, :L0
    goto :L2
  :L0
  .line 1852
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getPaddingTop()I
    move-result p2
    add-int/2addr v0, p2
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getPaddingBottom()I
    move-result p2
    add-int/2addr v0, p2
  .line 1851
    invoke-static { v0, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result p2
    goto :L2
  :L1
  .line 1845
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getChildCount()I
    move-result v1
    if-ne v1, v5, :L2
    invoke-static { p2 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v1
    if-lt v1, v0, :L2
  .line 1846
    invoke-virtual { p0, v3 }, Lcom/google/android/material/tabs/TabLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/view/View;->setMinimumHeight(I)V
  :L2
  .line 1858
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getSize(I)I
    move-result v0
  .line 1859
    invoke-static { p1 }, Landroid/view/View$MeasureSpec;->getMode(I)I
    move-result v1
    if-eqz v1, :L5
  .line 1863
    iget v1, p0, Lcom/google/android/material/tabs/TabLayout;->requestedTabMaxWidth:I
    if-lez v1, :L3
    goto :L4
  :L3
    int-to-float v0, v0
  .line 1865
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    const/16 v2, 56
    invoke-static { v1, v2 }, Lcom/google/android/material/internal/ViewUtils;->dpToPx(Landroid/content/Context;I)F
    move-result v1
    sub-float/2addr v0, v1
    float-to-int v1, v0
  :L4
    iput v1, p0, Lcom/google/android/material/tabs/TabLayout;->tabMaxWidth:I
  :L5
  .line 1869
    invoke-super { p0, p1, p2 }, Landroid/widget/HorizontalScrollView;->onMeasure(II)V
  .line 1871
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getChildCount()I
    move-result p1
    if-ne p1, v5, :L10
  .line 1874
    invoke-virtual { p0, v3 }, Lcom/google/android/material/tabs/TabLayout;->getChildAt(I)Landroid/view/View;
    move-result-object p1
  .line 1877
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->mode:I
    if-eqz v0, :L8
    if-eq v0, v5, :L6
    const/4 v1, 2
    if-eq v0, v1, :L8
    goto :L10
  :L6
  .line 1886
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getMeasuredWidth()I
    move-result v1
    if-eq v0, v1, :L7
    goto :L9
  :L7
    return-void
  :L8
  .line 1882
    invoke-virtual { p1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getMeasuredWidth()I
    move-result v1
    if-ge v0, v1, :L10
  :L9
  .line 1895
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getPaddingTop()I
    move-result v0
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getPaddingBottom()I
    move-result v1
    add-int/2addr v0, v1
  .line 1896
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 1893
    invoke-static { p2, v0, v1 }, Lcom/google/android/material/tabs/TabLayout;->getChildMeasureSpec(III)I
    move-result p2
  .line 1899
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getMeasuredWidth()I
    move-result v0
    invoke-static { v0, v4 }, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I
    move-result v0
  .line 1900
    invoke-virtual { p1, v0, p2 }, Landroid/view/View;->measure(II)V
  :L10
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 4
  .line 907
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getActionMasked()I
    move-result v0
    const/16 v1, 8
    if-ne v0, v1, :L0
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->isScrollingEnabled()Z
    move-result v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 910
    invoke-super { p0, p1 }, Landroid/widget/HorizontalScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method populateFromPagerAdapter()V
  .registers 6
  .line 1695
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->removeAllTabs()V
  .line 1697
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->pagerAdapter:Landroidx/viewpager/widget/PagerAdapter;
    if-eqz v0, :L2
  .line 1698
    invoke-virtual { v0 }, Landroidx/viewpager/widget/PagerAdapter;->getCount()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L0
    if-ge v2, v0, :L1
  .line 1700
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->newTab()Lcom/google/android/material/tabs/TabLayout$Tab;
    move-result-object v3
    iget-object v4, p0, Lcom/google/android/material/tabs/TabLayout;->pagerAdapter:Landroidx/viewpager/widget/PagerAdapter;
    invoke-virtual { v4, v2 }, Landroidx/viewpager/widget/PagerAdapter;->getPageTitle(I)Ljava/lang/CharSequence;
    move-result-object v4
    invoke-virtual { v3, v4 }, Lcom/google/android/material/tabs/TabLayout$Tab;->setText(Ljava/lang/CharSequence;)Lcom/google/android/material/tabs/TabLayout$Tab;
    move-result-object v3
    invoke-virtual { p0, v3, v1 }, Lcom/google/android/material/tabs/TabLayout;->addTab(Lcom/google/android/material/tabs/TabLayout$Tab;Z)V
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
  .line 1704
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->viewPager:Landroidx/viewpager/widget/ViewPager;
    if-eqz v1, :L2
    if-lez v0, :L2
  .line 1705
    invoke-virtual { v1 }, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I
    move-result v0
  .line 1706
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I
    move-result v1
    if-eq v0, v1, :L2
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getTabCount()I
    move-result v1
    if-ge v0, v1, :L2
  .line 1707
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout;->getTabAt(I)Lcom/google/android/material/tabs/TabLayout$Tab;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout;->selectTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  :L2
    return-void
.end method

.method protected releaseFromTabPool(Lcom/google/android/material/tabs/TabLayout$Tab;)Z
  .registers 3
  .line 1027
    sget-object v0, Lcom/google/android/material/tabs/TabLayout;->tabPool:Landroidx/core/util/Pools$Pool;
    invoke-interface { v0, p1 }, Landroidx/core/util/Pools$Pool;->release(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method public removeAllTabs()V
  .registers 3
  .line 1105
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildCount()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L1
  .line 1106
    invoke-direct { p0, v0 }, Lcom/google/android/material/tabs/TabLayout;->removeTabViewAt(I)V
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
  .line 1109
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
  .line 1110
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/tabs/TabLayout$Tab;
  .line 1111
    invoke-interface { v0 }, Ljava/util/Iterator;->remove()V
  .line 1112
    invoke-virtual { v1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->reset()V
  .line 1113
    invoke-virtual { p0, v1 }, Lcom/google/android/material/tabs/TabLayout;->releaseFromTabPool(Lcom/google/android/material/tabs/TabLayout$Tab;)Z
    goto :L2
  :L3
    const/4 v0, 0
  .line 1116
    iput-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedTab:Lcom/google/android/material/tabs/TabLayout$Tab;
    return-void
.end method

.method public removeOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 989
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedListeners:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method public removeOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;)V
  .registers 2
  .line 977
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->removeOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;)V
    return-void
.end method

.method public removeTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 3
  .line 1061
    iget-object v0, p1, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    if-ne v0, p0, :L0
  .line 1065
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->removeTabAt(I)V
    return-void
  :L0
  .line 1062
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Tab does not belong to this TabLayout."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public removeTabAt(I)V
  .registers 9
  .line 1075
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedTab:Lcom/google/android/material/tabs/TabLayout$Tab;
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I
    move-result v0
    goto :L1
  :L0
    move v0, v1
  :L1
  .line 1076
    invoke-direct { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->removeTabViewAt(I)V
  .line 1078
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v2, p1 }, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/tabs/TabLayout$Tab;
    if-eqz v2, :L2
  .line 1080
    invoke-virtual { v2 }, Lcom/google/android/material/tabs/TabLayout$Tab;->reset()V
  .line 1081
    invoke-virtual { p0, v2 }, Lcom/google/android/material/tabs/TabLayout;->releaseFromTabPool(Lcom/google/android/material/tabs/TabLayout$Tab;)Z
  :L2
  .line 1084
    iget-object v2, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v2
    const/4 v3, -1
    move v4, p1
  :L3
    if-ge v4, v2, :L5
  .line 1089
    iget-object v5, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v5, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/google/android/material/tabs/TabLayout$Tab;
    invoke-virtual { v5 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I
    move-result v5
    iget v6, p0, Lcom/google/android/material/tabs/TabLayout;->indicatorPosition:I
    if-ne v5, v6, :L4
    move v3, v4
  :L4
  .line 1092
    iget-object v5, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v5, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/google/android/material/tabs/TabLayout$Tab;
    invoke-virtual { v5, v4 }, Lcom/google/android/material/tabs/TabLayout$Tab;->setPosition(I)V
    add-int/lit8 v4, v4, 1
    goto :L3
  :L5
  .line 1095
    iput v3, p0, Lcom/google/android/material/tabs/TabLayout;->indicatorPosition:I
    if-ne v0, p1, :L8
  .line 1098
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L6
    const/4 p1, 0
    goto :L7
  :L6
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabs:Ljava/util/ArrayList;
    add-int/lit8 p1, p1, -1
    invoke-static { v1, p1 }, Ljava/lang/Math;->max(II)I
    move-result p1
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/tabs/TabLayout$Tab;
  :L7
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->selectTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  :L8
    return-void
.end method

.method public selectTab(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .registers 3
    const/4 v0, 1
  .line 1994
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/tabs/TabLayout;->selectTab(Lcom/google/android/material/tabs/TabLayout$Tab;Z)V
    return-void
.end method

.method public selectTab(Lcom/google/android/material/tabs/TabLayout$Tab;Z)V
  .registers 7
  .line 2006
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedTab:Lcom/google/android/material/tabs/TabLayout$Tab;
    if-ne v0, p1, :L0
    if-eqz v0, :L8
  .line 2010
    invoke-direct { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->dispatchTabReselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  .line 2011
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I
    move-result p1
    invoke-direct { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->animateToTab(I)V
    return-void
  :L0
    const/4 v1, -1
    if-eqz p1, :L1
  .line 2014
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I
    move-result v2
    goto :L2
  :L1
    move v2, v1
  :L2
    if-eqz p2, :L6
    if-eqz v0, :L3
  .line 2016
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$Tab;->getPosition()I
    move-result p2
    if-ne p2, v1, :L4
  :L3
    if-eq v2, v1, :L4
    const/4 p2, 0
    const/4 v3, 1
  .line 2019
    invoke-virtual { p0, v2, p2, v3 }, Lcom/google/android/material/tabs/TabLayout;->setScrollPosition(IFZ)V
    goto :L5
  :L4
  .line 2021
    invoke-direct { p0, v2 }, Lcom/google/android/material/tabs/TabLayout;->animateToTab(I)V
  :L5
    if-eq v2, v1, :L6
  .line 2024
    invoke-direct { p0, v2 }, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabView(I)V
  :L6
  .line 2029
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->selectedTab:Lcom/google/android/material/tabs/TabLayout$Tab;
    if-eqz v0, :L7
  .line 2031
    iget-object p2, v0, Lcom/google/android/material/tabs/TabLayout$Tab;->parent:Lcom/google/android/material/tabs/TabLayout;
    if-eqz p2, :L7
  .line 2032
    invoke-direct { p0, v0 }, Lcom/google/android/material/tabs/TabLayout;->dispatchTabUnselected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  :L7
    if-eqz p1, :L8
  .line 2035
    invoke-direct { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->dispatchTabSelected(Lcom/google/android/material/tabs/TabLayout$Tab;)V
  :L8
    return-void
.end method

.method public setElevation(F)V
  .registers 2
  .line 1808
    invoke-super { p0, p1 }, Landroid/widget/HorizontalScrollView;->setElevation(F)V
  .line 1810
    invoke-static { p0, p1 }, Lcom/google/android/material/shape/MaterialShapeUtils;->setElevation(Landroid/view/View;F)V
    return-void
.end method

.method public setInlineLabel(Z)V
  .registers 4
  .line 1292
    iget-boolean v0, p0, Lcom/google/android/material/tabs/TabLayout;->inlineLabel:Z
    if-eq v0, p1, :L3
  .line 1293
    iput-boolean p1, p0, Lcom/google/android/material/tabs/TabLayout;->inlineLabel:Z
    const/4 p1, 0
  :L0
  .line 1294
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildCount()I
    move-result v0
    if-ge p1, v0, :L2
  .line 1295
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 1296
    instance-of v1, v0, Lcom/google/android/material/tabs/TabLayout$TabView;
    if-eqz v1, :L1
  .line 1297
    check-cast v0, Lcom/google/android/material/tabs/TabLayout$TabView;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$TabView;->updateOrientation()V
  :L1
    add-int/lit8 p1, p1, 1
    goto :L0
  :L2
  .line 1300
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->applyModeAndGravity()V
  :L3
    return-void
.end method

.method public setInlineLabelResource(I)V
  .registers 3
  .line 1313
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->setInlineLabel(Z)V
    return-void
.end method

.method public setOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 930
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->selectedListener:Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;
    if-eqz v0, :L0
  .line 931
    invoke-virtual { p0, v0 }, Lcom/google/android/material/tabs/TabLayout;->removeOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;)V
  :L0
  .line 935
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->selectedListener:Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;
    if-eqz p1, :L1
  .line 937
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->addOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;)V
  :L1
    return-void
.end method

.method public setOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$OnTabSelectedListener;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 919
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->setOnTabSelectedListener(Lcom/google/android/material/tabs/TabLayout$BaseOnTabSelectedListener;)V
    return-void
.end method

.method setPagerAdapter(Landroidx/viewpager/widget/PagerAdapter;Z)V
  .registers 5
  .line 1675
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->pagerAdapter:Landroidx/viewpager/widget/PagerAdapter;
    if-eqz v0, :L0
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->pagerAdapterObserver:Landroid/database/DataSetObserver;
    if-eqz v1, :L0
  .line 1677
    invoke-virtual { v0, v1 }, Landroidx/viewpager/widget/PagerAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V
  :L0
  .line 1680
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->pagerAdapter:Landroidx/viewpager/widget/PagerAdapter;
    if-eqz p2, :L2
    if-eqz p1, :L2
  .line 1684
    iget-object p2, p0, Lcom/google/android/material/tabs/TabLayout;->pagerAdapterObserver:Landroid/database/DataSetObserver;
    if-nez p2, :L1
  .line 1685
    new-instance p2, Lcom/google/android/material/tabs/TabLayout$PagerAdapterObserver;
    invoke-direct { p2, p0 }, Lcom/google/android/material/tabs/TabLayout$PagerAdapterObserver;-><init>(Lcom/google/android/material/tabs/TabLayout;)V
    iput-object p2, p0, Lcom/google/android/material/tabs/TabLayout;->pagerAdapterObserver:Landroid/database/DataSetObserver;
  :L1
  .line 1687
    iget-object p2, p0, Lcom/google/android/material/tabs/TabLayout;->pagerAdapterObserver:Landroid/database/DataSetObserver;
    invoke-virtual { p1, p2 }, Landroidx/viewpager/widget/PagerAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V
  :L2
  .line 1691
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->populateFromPagerAdapter()V
    return-void
.end method

.method setScrollAnimatorListener(Landroid/animation/Animator$AnimatorListener;)V
  .registers 3
  .line 1957
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->ensureScrollAnimator()V
  .line 1958
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->scrollAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0, p1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    return-void
.end method

.method public setScrollPosition(IFZ)V
  .registers 5
    const/4 v0, 1
  .line 733
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/google/android/material/tabs/TabLayout;->setScrollPosition(IFZZ)V
    return-void
.end method

.method public setScrollPosition(IFZZ)V
  .registers 11
    const/4 v5, 1
    move-object v0, p0
    move v1, p1
    move v2, p2
    move v3, p3
    move v4, p4
  .line 760
    invoke-virtual/range { v0 .. v5 }, Lcom/google/android/material/tabs/TabLayout;->setScrollPosition(IFZZZ)V
    return-void
.end method

.method setScrollPosition(IFZZZ)V
  .registers 11
    int-to-float v0, p1
    add-float/2addr v0, p2
  .line 774
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result v0
    if-ltz v0, :L16
  .line 775
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildCount()I
    move-result v1
    if-lt v0, v1, :L0
    goto/16 :L16
  :L0
    if-eqz p4, :L1
  .line 781
    iget-object p4, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { p4, p1, p2 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->setIndicatorPositionFromTabPosition(IF)V
  :L1
  .line 785
    iget-object p4, p0, Lcom/google/android/material/tabs/TabLayout;->scrollAnimator:Landroid/animation/ValueAnimator;
    if-eqz p4, :L2
    invoke-virtual { p4 }, Landroid/animation/ValueAnimator;->isRunning()Z
    move-result p4
    if-eqz p4, :L2
  .line 786
    iget-object p4, p0, Lcom/google/android/material/tabs/TabLayout;->scrollAnimator:Landroid/animation/ValueAnimator;
    invoke-virtual { p4 }, Landroid/animation/ValueAnimator;->cancel()V
  :L2
  .line 788
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/tabs/TabLayout;->calculateScrollXForTab(IF)I
    move-result p2
  .line 789
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getScrollX()I
    move-result p4
  .line 801
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I
    move-result v1
    const/4 v2, 0
    const/4 v3, 1
    if-ge p1, v1, :L3
    if-ge p2, p4, :L5
  :L3
  .line 802
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I
    move-result v1
    if-le p1, v1, :L4
    if-le p2, p4, :L5
  :L4
  .line 803
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I
    move-result v1
    if-ne p1, v1, :L6
  :L5
    move v1, v3
    goto :L7
  :L6
    move v1, v2
  :L7
  .line 806
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getLayoutDirection()I
    move-result v4
    if-ne v4, v3, :L12
  .line 808
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I
    move-result v1
    if-ge p1, v1, :L8
    if-le p2, p4, :L10
  :L8
  .line 809
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I
    move-result v1
    if-le p1, v1, :L9
    if-ge p2, p4, :L10
  :L9
  .line 811
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I
    move-result p4
    if-ne p1, p4, :L11
  :L10
    move v1, v3
    goto :L12
  :L11
    move v1, v2
  :L12
    if-nez v1, :L13
  .line 815
    iget p4, p0, Lcom/google/android/material/tabs/TabLayout;->viewPagerScrollState:I
    if-eq p4, v3, :L13
    if-eqz p5, :L15
  :L13
    if-gez p1, :L14
    move p2, v2
  :L14
  .line 816
    invoke-virtual { p0, p2, v2 }, Lcom/google/android/material/tabs/TabLayout;->scrollTo(II)V
  :L15
    if-eqz p3, :L16
  .line 821
    invoke-direct { p0, v0 }, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabView(I)V
  :L16
    return-void
.end method

.method public setSelectedTabIndicator(I)V
  .registers 3
    if-eqz p1, :L0
  .line 1524
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
  .line 1523
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicator(Landroid/graphics/drawable/Drawable;)V
    return-void
  :L0
    const/4 p1, 0
  .line 1526
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->setSelectedTabIndicator(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setSelectedTabIndicator(Landroid/graphics/drawable/Drawable;)V
  .registers 3
    if-nez p1, :L0
  .line 1500
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { p1 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
  :L0
  .line 1502
    invoke-static { p1 }, Landroidx/core/graphics/drawable/DrawableCompat;->wrap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
  .line 1503
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicatorColor:I
    invoke-static { p1, v0 }, Lcom/google/android/material/drawable/DrawableUtils;->setTint(Landroid/graphics/drawable/Drawable;I)V
  .line 1505
    iget p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorHeight:I
    const/4 v0, -1
    if-ne p1, v0, :L1
  .line 1506
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result p1
  :L1
  .line 1508
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->setSelectedIndicatorHeight(I)V
    return-void
.end method

.method public setSelectedTabIndicatorColor(I)V
  .registers 3
  .line 700
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicatorColor:I
  .line 701
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabSelectedIndicator:Landroid/graphics/drawable/Drawable;
    invoke-static { v0, p1 }, Lcom/google/android/material/drawable/DrawableUtils;->setTint(Landroid/graphics/drawable/Drawable;I)V
    const/4 p1, 0
  .line 702
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->updateTabViews(Z)V
    return-void
.end method

.method public setSelectedTabIndicatorGravity(I)V
  .registers 3
  .line 1189
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorGravity:I
    if-eq v0, p1, :L0
  .line 1190
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorGravity:I
  .line 1191
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->postInvalidateOnAnimation()V
  :L0
    return-void
.end method

.method public setSelectedTabIndicatorHeight(I)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 715
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorHeight:I
  .line 716
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->setSelectedIndicatorHeight(I)V
    return-void
.end method

.method public setTabGravity(I)V
  .registers 3
  .line 1158
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabGravity:I
    if-eq v0, p1, :L0
  .line 1159
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabGravity:I
  .line 1160
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->applyModeAndGravity()V
  :L0
    return-void
.end method

.method public setTabIconTint(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1405
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabIconTint:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L0
  .line 1406
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabIconTint:Landroid/content/res/ColorStateList;
  .line 1407
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->updateAllTabs()V
  :L0
    return-void
.end method

.method public setTabIconTintResource(I)V
  .registers 3
  .line 1418
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->setTabIconTint(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setTabIndicatorAnimationMode(I)V
  .registers 4
  .line 1220
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorAnimationMode:I
    if-eqz p1, :L2
    const/4 v0, 1
    if-eq p1, v0, :L1
    const/4 v0, 2
    if-ne p1, v0, :L0
  .line 1229
    new-instance p1, Lcom/google/android/material/tabs/FadeTabIndicatorInterpolator;
    invoke-direct { p1 }, Lcom/google/android/material/tabs/FadeTabIndicatorInterpolator;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorInterpolator:Lcom/google/android/material/tabs/TabIndicatorInterpolator;
    return-void
  :L0
  .line 1232
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " is not a valid TabIndicatorAnimationMode"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 1226
    new-instance p1, Lcom/google/android/material/tabs/ElasticTabIndicatorInterpolator;
    invoke-direct { p1 }, Lcom/google/android/material/tabs/ElasticTabIndicatorInterpolator;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorInterpolator:Lcom/google/android/material/tabs/TabIndicatorInterpolator;
    return-void
  :L2
  .line 1223
    new-instance p1, Lcom/google/android/material/tabs/TabIndicatorInterpolator;
    invoke-direct { p1 }, Lcom/google/android/material/tabs/TabIndicatorInterpolator;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorInterpolator:Lcom/google/android/material/tabs/TabIndicatorInterpolator;
    return-void
.end method

.method public setTabIndicatorFullWidth(Z)V
  .registers 2
  .line 1267
    iput-boolean p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabIndicatorFullWidth:Z
  .line 1268
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-static { p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->access$100(Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;)V
  .line 1269
    iget-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->postInvalidateOnAnimation()V
    return-void
.end method

.method public setTabMode(I)V
  .registers 3
  .line 1135
    iget v0, p0, Lcom/google/android/material/tabs/TabLayout;->mode:I
    if-eq p1, v0, :L0
  .line 1136
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->mode:I
  .line 1137
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->applyModeAndGravity()V
  :L0
    return-void
.end method

.method public setTabRippleColor(Landroid/content/res/ColorStateList;)V
  .registers 4
  .line 1449
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabRippleColorStateList:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L2
  .line 1450
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabRippleColorStateList:Landroid/content/res/ColorStateList;
    const/4 p1, 0
  :L0
  .line 1451
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildCount()I
    move-result v0
    if-ge p1, v0, :L2
  .line 1452
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 1453
    instance-of v1, v0, Lcom/google/android/material/tabs/TabLayout$TabView;
    if-eqz v1, :L1
  .line 1454
    check-cast v0, Lcom/google/android/material/tabs/TabLayout$TabView;
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->access$200(Lcom/google/android/material/tabs/TabLayout$TabView;Landroid/content/Context;)V
  :L1
    add-int/lit8 p1, p1, 1
    goto :L0
  :L2
    return-void
.end method

.method public setTabRippleColorResource(I)V
  .registers 3
  .line 1470
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/appcompat/content/res/AppCompatResources;->getColorStateList(Landroid/content/Context;I)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->setTabRippleColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setTabTextColors(II)V
  .registers 3
  .line 1396
    invoke-static { p1, p2 }, Lcom/google/android/material/tabs/TabLayout;->createColorStateList(II)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->setTabTextColors(Landroid/content/res/ColorStateList;)V
    return-void
.end method

.method public setTabTextColors(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 1377
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextColors:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L0
  .line 1378
    iput-object p1, p0, Lcom/google/android/material/tabs/TabLayout;->tabTextColors:Landroid/content/res/ColorStateList;
  .line 1379
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->updateAllTabs()V
  :L0
    return-void
.end method

.method public setTabsFromPagerAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 1627
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/tabs/TabLayout;->setPagerAdapter(Landroidx/viewpager/widget/PagerAdapter;Z)V
    return-void
.end method

.method public setUnboundedRipple(Z)V
  .registers 4
  .line 1337
    iget-boolean v0, p0, Lcom/google/android/material/tabs/TabLayout;->unboundedRipple:Z
    if-eq v0, p1, :L2
  .line 1338
    iput-boolean p1, p0, Lcom/google/android/material/tabs/TabLayout;->unboundedRipple:Z
    const/4 p1, 0
  :L0
  .line 1339
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildCount()I
    move-result v0
    if-ge p1, v0, :L2
  .line 1340
    iget-object v0, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 1341
    instance-of v1, v0, Lcom/google/android/material/tabs/TabLayout$TabView;
    if-eqz v1, :L1
  .line 1342
    check-cast v0, Lcom/google/android/material/tabs/TabLayout$TabView;
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/google/android/material/tabs/TabLayout$TabView;->access$200(Lcom/google/android/material/tabs/TabLayout$TabView;Landroid/content/Context;)V
  :L1
    add-int/lit8 p1, p1, 1
    goto :L0
  :L2
    return-void
.end method

.method public setUnboundedRippleResource(I)V
  .registers 3
  .line 1357
    invoke-virtual { p0 }, Lcom/google/android/material/tabs/TabLayout;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/content/res/Resources;->getBoolean(I)Z
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/tabs/TabLayout;->setUnboundedRipple(Z)V
    return-void
.end method

.method public setupWithViewPager(Landroidx/viewpager/widget/ViewPager;)V
  .registers 3
    const/4 v0, 1
  .line 1539
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/tabs/TabLayout;->setupWithViewPager(Landroidx/viewpager/widget/ViewPager;Z)V
    return-void
.end method

.method public setupWithViewPager(Landroidx/viewpager/widget/ViewPager;Z)V
  .registers 4
    const/4 v0, 0
  .line 1559
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/tabs/TabLayout;->setupWithViewPager(Landroidx/viewpager/widget/ViewPager;ZZ)V
    return-void
.end method

.method public shouldDelayChildPressedState()Z
  .registers 2
  .line 1637
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->getTabScrollRange()I
    move-result v0
    if-lez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method updateTabViews(Z)V
  .registers 5
    const/4 v0, 0
  :L0
  .line 2130
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v1 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildCount()I
    move-result v1
    if-ge v0, v1, :L2
  .line 2131
    iget-object v1, p0, Lcom/google/android/material/tabs/TabLayout;->slidingTabIndicator:Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;
    invoke-virtual { v1, v0 }, Lcom/google/android/material/tabs/TabLayout$SlidingTabIndicator;->getChildAt(I)Landroid/view/View;
    move-result-object v1
  .line 2132
    invoke-direct { p0 }, Lcom/google/android/material/tabs/TabLayout;->getTabMinWidth()I
    move-result v2
    invoke-virtual { v1, v2 }, Landroid/view/View;->setMinimumWidth(I)V
  .line 2133
    invoke-virtual { v1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;
    invoke-direct { p0, v2 }, Lcom/google/android/material/tabs/TabLayout;->updateTabViewLayoutParams(Landroid/widget/LinearLayout$LayoutParams;)V
    if-eqz p1, :L1
  .line 2135
    invoke-virtual { v1 }, Landroid/view/View;->requestLayout()V
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
    return-void
.end method

.method updateViewPagerScrollState(I)V
  .registers 2
  .line 1631
    iput p1, p0, Lcom/google/android/material/tabs/TabLayout;->viewPagerScrollState:I
    return-void
.end method
