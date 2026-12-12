.class public Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
.super Landroid/widget/FrameLayout;
.source "BottomNavigationBar.java"

.annotation runtime Landroidx/coordinatorlayout/widget/CoordinatorLayout$DefaultBehavior;
  value = Lcom/ashokvarma/bottomnavigation/behaviour/BottomVerticalScrollBehavior;
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$SimpleOnTabSelectedListener;,
    Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$OnTabSelectedListener;
  }
.end annotation

.field public final static BACKGROUND_STYLE_DEFAULT:I = 0

.field public final static BACKGROUND_STYLE_RIPPLE:I = 2

.field public final static BACKGROUND_STYLE_STATIC:I = 1

.field private final static DEFAULT_ANIMATION_DURATION:I = 200

.field private final static DEFAULT_SELECTED_POSITION:I = -1

.field private final static FAB_BEHAVIOUR_DISAPPEAR:I = 1

.field private final static FAB_BEHAVIOUR_TRANSLATE_AND_STICK:I = 0

.field private final static FAB_BEHAVIOUR_TRANSLATE_OUT:I = 2

.field private final static INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private final static MAX_SIZE:I = 5

.field private final static MIN_SIZE:I = 3

.field public final static MODE_DEFAULT:I = 0

.field public final static MODE_FIXED:I = 1

.field public final static MODE_FIXED_NO_TITLE:I = 3

.field public final static MODE_SHIFTING:I = 2

.field public final static MODE_SHIFTING_NO_TITLE:I = 4

.field private mActiveColor:I

.field private mAnimationDuration:I

.field private mAutoHideEnabled:Z

.field private mBackgroundColor:I

.field private mBackgroundOverlay:Landroid/widget/FrameLayout;

.field private mBackgroundStyle:I

.field mBottomNavigationItems:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;",
      ">;"
    }
  .end annotation
.end field

.field mBottomNavigationTabs:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;",
      ">;"
    }
  .end annotation
.end field

.field private mContainer:Landroid/widget/FrameLayout;

.field private mElevation:F

.field private mFirstSelectedPosition:I

.field private mInActiveColor:I

.field private mIsHidden:Z

.field private mMode:I

.field private mRippleAnimationDuration:I

.field private mScrollable:Z

.field private mSelectedPosition:I

.field private mTabContainer:Landroid/widget/LinearLayout;

.field private mTabSelectedListener:Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$OnTabSelectedListener;

.field private mTranslationAnimator:Landroidx/core/view/ViewPropertyAnimatorCompat;

.method static constructor <clinit>()V
  .registers 1
  .line 81
    new-instance v0, Landroidx/interpolator/view/animation/LinearOutSlowInInterpolator;
    invoke-direct { v0 }, Landroidx/interpolator/view/animation/LinearOutSlowInInterpolator;-><init>()V
    sput-object v0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->INTERPOLATOR:Landroid/view/animation/Interpolator;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 119
    invoke-direct { p0, p1, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 123
    invoke-direct { p0, p1, p2, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 5
  .line 127
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p3, 0
  .line 76
    iput p3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
  .line 78
    iput p3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundStyle:I
  .line 84
    iput-boolean p3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mScrollable:Z
  .line 89
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationItems:Ljava/util/ArrayList;
  .line 90
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationTabs:Ljava/util/ArrayList;
    const/4 v0, -1
  .line 93
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mSelectedPosition:I
  .line 94
    iput p3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mFirstSelectedPosition:I
    const/16 v0, 200
  .line 106
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mAnimationDuration:I
    const/16 v0, 500
  .line 107
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mRippleAnimationDuration:I
  .line 112
    iput-boolean p3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mIsHidden:Z
  .line 128
    invoke-direct { p0, p1, p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->parseAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 129
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->init()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
  .registers 5
  .line 134
    invoke-direct { p0, p1, p2, p3, p4 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    const/4 p3, 0
  .line 76
    iput p3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
  .line 78
    iput p3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundStyle:I
  .line 84
    iput-boolean p3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mScrollable:Z
  .line 89
    new-instance p4, Ljava/util/ArrayList;
    invoke-direct { p4 }, Ljava/util/ArrayList;-><init>()V
    iput-object p4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationItems:Ljava/util/ArrayList;
  .line 90
    new-instance p4, Ljava/util/ArrayList;
    invoke-direct { p4 }, Ljava/util/ArrayList;-><init>()V
    iput-object p4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationTabs:Ljava/util/ArrayList;
    const/4 p4, -1
  .line 93
    iput p4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mSelectedPosition:I
  .line 94
    iput p3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mFirstSelectedPosition:I
    const/16 p4, 200
  .line 106
    iput p4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mAnimationDuration:I
    const/16 p4, 500
  .line 107
    iput p4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mRippleAnimationDuration:I
  .line 112
    iput-boolean p3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mIsHidden:Z
  .line 135
    invoke-direct { p0, p1, p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->parseAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 136
    invoke-direct { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->init()V
    return-void
.end method

.method static synthetic access$000(Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;IZZZ)V
  .registers 5
  .line 44
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->selectTabInternal(IZZZ)V
    return-void
.end method

.method static synthetic access$100(Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;)Landroid/widget/FrameLayout;
  .registers 1
  .line 44
    iget-object p0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mContainer:Landroid/widget/FrameLayout;
    return-object p0
.end method

.method static synthetic access$200(Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;)Landroid/widget/FrameLayout;
  .registers 1
  .line 44
    iget-object p0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundOverlay:Landroid/widget/FrameLayout;
    return-object p0
.end method

.method static synthetic access$300(Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;)I
  .registers 1
  .line 44
    iget p0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mRippleAnimationDuration:I
    return p0
.end method

.method private animateOffset(I)V
  .registers 5
  .line 666
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mTranslationAnimator:Landroidx/core/view/ViewPropertyAnimatorCompat;
    if-nez v0, :L0
  .line 667
    invoke-static { p0 }, Landroidx/core/view/ViewCompat;->animate(Landroid/view/View;)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object v0
    iput-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mTranslationAnimator:Landroidx/core/view/ViewPropertyAnimatorCompat;
  .line 668
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mRippleAnimationDuration:I
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->setDuration(J)Landroidx/core/view/ViewPropertyAnimatorCompat;
  .line 669
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mTranslationAnimator:Landroidx/core/view/ViewPropertyAnimatorCompat;
    sget-object v1, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->INTERPOLATOR:Landroid/view/animation/Interpolator;
    invoke-virtual { v0, v1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->setInterpolator(Landroid/view/animation/Interpolator;)Landroidx/core/view/ViewPropertyAnimatorCompat;
    goto :L1
  :L0
  .line 671
    invoke-virtual { v0 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->cancel()V
  :L1
  .line 673
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mTranslationAnimator:Landroidx/core/view/ViewPropertyAnimatorCompat;
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->translationY(F)Landroidx/core/view/ViewPropertyAnimatorCompat;
    move-result-object p1
    invoke-virtual { p1 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->start()V
    return-void
.end method

.method private init()V
  .registers 5
  .line 213
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;
    const/4 v2, -1
    const/4 v3, -2
    invoke-direct { v1, v2, v3 }, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V
    invoke-direct { v0, v1 }, Landroid/view/ViewGroup$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 215
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
  .line 216
    sget v1, Lcom/ashokvarma/bottomnavigation/R$layout;->bottom_navigation_bar_container:I
    const/4 v2, 1
    invoke-virtual { v0, v1, p0, v2 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
  .line 217
    sget v1, Lcom/ashokvarma/bottomnavigation/R$id;->bottom_navigation_bar_overLay:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/FrameLayout;
    iput-object v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundOverlay:Landroid/widget/FrameLayout;
  .line 218
    sget v1, Lcom/ashokvarma/bottomnavigation/R$id;->bottom_navigation_bar_container:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/FrameLayout;
    iput-object v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mContainer:Landroid/widget/FrameLayout;
  .line 219
    sget v1, Lcom/ashokvarma/bottomnavigation/R$id;->bottom_navigation_bar_item_container:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mTabContainer:Landroid/widget/LinearLayout;
  .line 222
    sget-object v0, Landroid/view/ViewOutlineProvider;->BOUNDS:Landroid/view/ViewOutlineProvider;
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 227
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mElevation:F
    invoke-static { p0, v0 }, Landroidx/core/view/ViewCompat;->setElevation(Landroid/view/View;F)V
    const/4 v0, 0
  .line 228
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->setClipToPadding(Z)V
    return-void
.end method

.method private parseAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 8
    const/4 v0, -1
    const v1, -3355444
    if-eqz p2, :L8
  .line 148
    invoke-virtual { p1 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v2
    sget-object v3, Lcom/ashokvarma/bottomnavigation/R$styleable;->BottomNavigationBar:[I
    const/4 v4, 0
    invoke-virtual { v2, p2, v3, v4, v4 }, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 150
    sget v2, Lcom/ashokvarma/bottomnavigation/R$styleable;->BottomNavigationBar_bnbActiveColor:I
    sget v3, Lcom/ashokvarma/bottomnavigation/R$attr;->colorAccent:I
    invoke-static { p1, v3 }, Lcom/ashokvarma/bottomnavigation/utils/Utils;->fetchContextColor(Landroid/content/Context;I)I
    move-result p1
    invoke-virtual { p2, v2, p1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mActiveColor:I
  .line 151
    sget p1, Lcom/ashokvarma/bottomnavigation/R$styleable;->BottomNavigationBar_bnbInactiveColor:I
    invoke-virtual { p2, p1, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mInActiveColor:I
  .line 152
    sget p1, Lcom/ashokvarma/bottomnavigation/R$styleable;->BottomNavigationBar_bnbBackgroundColor:I
    invoke-virtual { p2, p1, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundColor:I
  .line 153
    sget p1, Lcom/ashokvarma/bottomnavigation/R$styleable;->BottomNavigationBar_bnbAutoHideEnabled:I
    const/4 v0, 1
    invoke-virtual { p2, p1, v0 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result p1
    iput-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mAutoHideEnabled:Z
  .line 154
    sget p1, Lcom/ashokvarma/bottomnavigation/R$styleable;->BottomNavigationBar_bnbElevation:I
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/ashokvarma/bottomnavigation/R$dimen;->bottom_navigation_elevation:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v1
    invoke-virtual { p2, p1, v1 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mElevation:F
  .line 156
    sget p1, Lcom/ashokvarma/bottomnavigation/R$styleable;->BottomNavigationBar_bnbAnimationDuration:I
    const/16 v1, 200
    invoke-virtual { p2, p1, v1 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p1
    invoke-virtual { p0, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->setAnimationDuration(I)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .line 158
    sget p1, Lcom/ashokvarma/bottomnavigation/R$styleable;->BottomNavigationBar_bnbMode:I
    invoke-virtual { p2, p1, v4 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p1
    const/4 v1, 2
    if-eq p1, v0, :L3
    if-eq p1, v1, :L2
    const/4 v2, 3
    if-eq p1, v2, :L1
    const/4 v2, 4
    if-eq p1, v2, :L0
  .line 177
    iput v4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
    goto :L4
  :L0
  .line 172
    iput v2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
    goto :L4
  :L1
  .line 168
    iput v2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
    goto :L4
  :L2
  .line 164
    iput v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
    goto :L4
  :L3
  .line 160
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
  :L4
  .line 181
    sget p1, Lcom/ashokvarma/bottomnavigation/R$styleable;->BottomNavigationBar_bnbBackgroundStyle:I
    invoke-virtual { p2, p1, v4 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p1
    if-eq p1, v0, :L6
    if-eq p1, v1, :L5
  .line 192
    iput v4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundStyle:I
    goto :L7
  :L5
  .line 187
    iput v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundStyle:I
    goto :L7
  :L6
  .line 183
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundStyle:I
  :L7
  .line 196
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
    goto :L9
  :L8
  .line 198
    sget p2, Lcom/ashokvarma/bottomnavigation/R$attr;->colorAccent:I
    invoke-static { p1, p2 }, Lcom/ashokvarma/bottomnavigation/utils/Utils;->fetchContextColor(Landroid/content/Context;I)I
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mActiveColor:I
  .line 199
    iput v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mInActiveColor:I
  .line 200
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundColor:I
  .line 201
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    sget p2, Lcom/ashokvarma/bottomnavigation/R$dimen;->bottom_navigation_elevation:I
    invoke-virtual { p1, p2 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mElevation:F
  :L9
    return-void
.end method

.method private selectTabInternal(IZZZ)V
  .registers 9
  .line 524
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mSelectedPosition:I
    if-eq v0, p1, :L5
  .line 526
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundStyle:I
    const/4 v2, -1
    const/4 v3, 1
    if-ne v1, v3, :L1
    if-eq v0, v2, :L0
  .line 528
    iget-object p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationTabs:Ljava/util/ArrayList;
    invoke-virtual { p2, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mAnimationDuration:I
    invoke-virtual { p2, v3, v1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->unSelect(ZI)V
  :L0
  .line 529
    iget-object p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationTabs:Ljava/util/ArrayList;
    invoke-virtual { p2, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mAnimationDuration:I
    invoke-virtual { p2, v3, v1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->select(ZI)V
    goto :L4
  :L1
    const/4 v3, 2
    if-ne v1, v3, :L4
    const/4 v1, 0
    if-eq v0, v2, :L2
  .line 532
    iget-object v2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationTabs:Ljava/util/ArrayList;
    invoke-virtual { v2, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
    iget v3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mAnimationDuration:I
    invoke-virtual { v2, v1, v3 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->unSelect(ZI)V
  :L2
  .line 533
    iget-object v2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationTabs:Ljava/util/ArrayList;
    invoke-virtual { v2, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
    iget v3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mAnimationDuration:I
    invoke-virtual { v2, v1, v3 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->select(ZI)V
  .line 535
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationTabs:Ljava/util/ArrayList;
    invoke-virtual { v1, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;
    if-eqz p2, :L3
  .line 538
    iget-object p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mContainer:Landroid/widget/FrameLayout;
    invoke-virtual { v1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->getActiveColor()I
    move-result v1
    invoke-virtual { p2, v1 }, Landroid/widget/FrameLayout;->setBackgroundColor(I)V
  .line 539
    iget-object p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundOverlay:Landroid/widget/FrameLayout;
    const/16 v1, 8
    invoke-virtual { p2, v1 }, Landroid/widget/FrameLayout;->setVisibility(I)V
    goto :L4
  :L3
  .line 541
    iget-object p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundOverlay:Landroid/widget/FrameLayout;
    new-instance v2, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$2;
    invoke-direct { v2, p0, v1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$2;-><init>(Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;)V
    invoke-virtual { p2, v2 }, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z
  :L4
  .line 554
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mSelectedPosition:I
  :L5
    if-eqz p3, :L6
  .line 558
    invoke-direct { p0, v0, p1, p4 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->sendListenerCall(IIZ)V
  :L6
    return-void
.end method

.method private sendListenerCall(IIZ)V
  .registers 5
  .line 570
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mTabSelectedListener:Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$OnTabSelectedListener;
    if-eqz v0, :L2
    if-eqz p3, :L0
  .line 573
    invoke-interface { v0, p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$OnTabSelectedListener;->onTabSelected(I)V
    goto :L2
  :L0
    if-ne p1, p2, :L1
  .line 576
    invoke-interface { v0, p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$OnTabSelectedListener;->onTabReselected(I)V
    goto :L2
  :L1
  .line 578
    invoke-interface { v0, p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$OnTabSelectedListener;->onTabSelected(I)V
    const/4 p2, -1
    if-eq p1, p2, :L2
  .line 580
    iget-object p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mTabSelectedListener:Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$OnTabSelectedListener;
    invoke-interface { p2, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$OnTabSelectedListener;->onTabUnselected(I)V
  :L2
    return-void
.end method

.method private setFab(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;I)V
  .registers 3
  .line 703
    invoke-virtual { p1 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    if-eqz p1, :L0
  .line 704
    instance-of p2, p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    if-eqz p2, :L0
  .line 705
    check-cast p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
  .line 706
    new-instance p2, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;
    invoke-direct { p2 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;-><init>()V
  .line 707
    invoke-virtual { p1, p2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->setBehavior(Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;)V
  :L0
    return-void
.end method

.method private setScrollable(Z)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 2
  .line 348
    iput-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mScrollable:Z
    return-object p0
.end method

.method private setTranslationY(IZ)V
  .registers 3
    if-eqz p2, :L0
  .line 647
    invoke-direct { p0, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->animateOffset(I)V
    goto :L2
  :L0
  .line 649
    iget-object p2, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mTranslationAnimator:Landroidx/core/view/ViewPropertyAnimatorCompat;
    if-eqz p2, :L1
  .line 650
    invoke-virtual { p2 }, Landroidx/core/view/ViewPropertyAnimatorCompat;->cancel()V
  :L1
    int-to-float p1, p1
  .line 652
    invoke-virtual { p0, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->setTranslationY(F)V
  :L2
    return-void
.end method

.method private setUpTab(ZLcom/ashokvarma/bottomnavigation/BottomNavigationTab;Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;II)V
  .registers 6
  .line 493
    invoke-virtual { p2, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setIsNoTitleMode(Z)V
  .line 494
    invoke-virtual { p2, p4 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setInactiveWidth(I)V
  .line 495
    invoke-virtual { p2, p5 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setActiveWidth(I)V
  .line 496
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationItems:Ljava/util/ArrayList;
    invoke-virtual { p1, p3 }, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I
    move-result p1
    invoke-virtual { p2, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setPosition(I)V
  .line 498
    new-instance p1, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$1;
    invoke-direct { p1, p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$1;-><init>(Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;)V
    invoke-virtual { p2, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 506
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationTabs:Ljava/util/ArrayList;
    invoke-virtual { p1, p2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 508
    invoke-static { p3, p2, p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper;->bindTabWithData(Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;)V
  .line 510
    iget p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundStyle:I
    const/4 p3, 1
    if-ne p1, p3, :L0
    goto :L1
  :L0
    const/4 p3, 0
  :L1
    invoke-virtual { p2, p3 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationTab;->initialise(Z)V
  .line 512
    iget-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mTabContainer:Landroid/widget/LinearLayout;
    invoke-virtual { p1, p2 }, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method public addItem(Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 3
  .line 247
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationItems:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    return-object p0
.end method

.method public clearAll()V
  .registers 3
  .line 448
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mTabContainer:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 449
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationTabs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 450
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationItems:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 451
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundOverlay:Landroid/widget/FrameLayout;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 452
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mContainer:Landroid/widget/FrameLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->setBackgroundColor(I)V
    const/4 v0, -1
  .line 453
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mSelectedPosition:I
    return-void
.end method

.method public getActiveColor()I
  .registers 2
  .line 720
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mActiveColor:I
    return v0
.end method

.method public getAnimationDuration()I
  .registers 2
  .line 748
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mAnimationDuration:I
    return v0
.end method

.method public getBackgroundColor()I
  .registers 2
  .line 734
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundColor:I
    return v0
.end method

.method public getCurrentSelectedPosition()I
  .registers 2
  .line 741
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mSelectedPosition:I
    return v0
.end method

.method public getInActiveColor()I
  .registers 2
  .line 727
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mInActiveColor:I
    return v0
.end method

.method public hide()V
  .registers 2
    const/4 v0, 1
  .line 615
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->hide(Z)V
    return-void
.end method

.method public hide(Z)V
  .registers 3
    const/4 v0, 1
  .line 622
    iput-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mIsHidden:Z
  .line 623
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getHeight()I
    move-result v0
    invoke-direct { p0, v0, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->setTranslationY(IZ)V
    return-void
.end method

.method public initialise()V
  .registers 13
    const/4 v0, -1
  .line 361
    iput v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mSelectedPosition:I
  .line 362
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationTabs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 364
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationItems:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L16
  .line 365
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mTabContainer:Landroid/widget/LinearLayout;
    invoke-virtual { v0 }, Landroid/widget/LinearLayout;->removeAllViews()V
  .line 366
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
    const/4 v1, 2
    const/4 v2, 3
    const/4 v3, 1
    if-nez v0, :L1
  .line 367
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationItems:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-gt v0, v2, :L0
  .line 368
    iput v3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
    goto :L1
  :L0
  .line 370
    iput v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
  :L1
  .line 373
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundStyle:I
    if-nez v0, :L3
  .line 374
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
    if-ne v0, v3, :L2
  .line 375
    iput v3, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundStyle:I
    goto :L3
  :L2
  .line 377
    iput v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundStyle:I
  :L3
  .line 381
    iget v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundStyle:I
    if-ne v0, v3, :L4
  .line 382
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundOverlay:Landroid/widget/FrameLayout;
    const/16 v4, 8
    invoke-virtual { v0, v4 }, Landroid/widget/FrameLayout;->setVisibility(I)V
  .line 383
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mContainer:Landroid/widget/FrameLayout;
    iget v4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundColor:I
    invoke-virtual { v0, v4 }, Landroid/widget/FrameLayout;->setBackgroundColor(I)V
  :L4
  .line 386
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/ashokvarma/bottomnavigation/utils/Utils;->getScreenWidth(Landroid/content/Context;)I
    move-result v0
  .line 388
    iget v4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
    const/4 v5, 0
    if-eq v4, v3, :L10
    if-ne v4, v2, :L5
    goto :L10
  :L5
    const/4 v2, 4
    if-eq v4, v1, :L6
    if-ne v4, v2, :L14
  :L6
  .line 400
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationItems:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    iget-boolean v6, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mScrollable:Z
    invoke-static { v1, v0, v4, v6 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper;->getMeasurementsForShiftingMode(Landroid/content/Context;IIZ)[I
    move-result-object v0
  .line 402
    aget v1, v0, v5
  .line 403
    aget v0, v0, v3
  .line 405
    iget-object v4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationItems:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L7
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v6
    if-eqz v6, :L14
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v6
    move-object v9, v6
    check-cast v9, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;
  .line 406
    new-instance v8, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getContext()Landroid/content/Context;
    move-result-object v6
    invoke-direct { v8, v6 }, Lcom/ashokvarma/bottomnavigation/ShiftingBottomNavigationTab;-><init>(Landroid/content/Context;)V
  .line 407
    iget v6, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
    if-ne v6, v2, :L8
    move v7, v3
    goto :L9
  :L8
    move v7, v5
  :L9
    move-object v6, p0
    move v10, v1
    move v11, v0
    invoke-direct/range { v6 .. v11 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->setUpTab(ZLcom/ashokvarma/bottomnavigation/BottomNavigationTab;Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;II)V
    goto :L7
  :L10
  .line 390
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationItems:Ljava/util/ArrayList;
    invoke-virtual { v4 }, Ljava/util/ArrayList;->size()I
    move-result v4
    iget-boolean v6, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mScrollable:Z
    invoke-static { v1, v0, v4, v6 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationHelper;->getMeasurementsForFixedMode(Landroid/content/Context;IIZ)[I
    move-result-object v0
  .line 391
    aget v0, v0, v5
  .line 393
    iget-object v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationItems:Ljava/util/ArrayList;
    invoke-virtual { v1 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L11
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L14
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    move-object v9, v4
    check-cast v9, Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;
  .line 394
    new-instance v8, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getContext()Landroid/content/Context;
    move-result-object v4
    invoke-direct { v8, v4 }, Lcom/ashokvarma/bottomnavigation/FixedBottomNavigationTab;-><init>(Landroid/content/Context;)V
  .line 395
    iget v4, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
    if-ne v4, v2, :L12
    move v7, v3
    goto :L13
  :L12
    move v7, v5
  :L13
    move-object v6, p0
    move v10, v0
    move v11, v0
    invoke-direct/range { v6 .. v11 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->setUpTab(ZLcom/ashokvarma/bottomnavigation/BottomNavigationTab;Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;II)V
    goto :L11
  :L14
  .line 411
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationTabs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    iget v1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mFirstSelectedPosition:I
    if-le v0, v1, :L15
  .line 412
    invoke-direct { p0, v1, v3, v5, v5 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->selectTabInternal(IZZZ)V
    goto :L16
  :L15
  .line 413
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationTabs:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-nez v0, :L16
  .line 414
    invoke-direct { p0, v5, v3, v5, v5 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->selectTabInternal(IZZZ)V
  :L16
    return-void
.end method

.method public isAutoHideEnabled()Z
  .registers 2
  .line 685
    iget-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mAutoHideEnabled:Z
    return v0
.end method

.method public isHidden()Z
  .registers 2
  .line 677
    iget-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mIsHidden:Z
    return v0
.end method

.method public removeItem(Lcom/ashokvarma/bottomnavigation/BottomNavigationItem;)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 3
  .line 259
    iget-object v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBottomNavigationItems:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    return-object p0
.end method

.method public selectTab(I)V
  .registers 3
    const/4 v0, 1
  .line 466
    invoke-virtual { p0, p1, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->selectTab(IZ)V
    return-void
.end method

.method public selectTab(IZ)V
  .registers 4
    const/4 v0, 0
  .line 476
    invoke-direct { p0, p1, v0, p2, p2 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->selectTabInternal(IZZZ)V
    return-void
.end method

.method public setActiveColor(I)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 3
  .line 286
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mActiveColor:I
    return-object p0
.end method

.method public setActiveColor(Ljava/lang/String;)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 2
  .line 295
    invoke-static { p1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mActiveColor:I
    return-object p0
.end method

.method public setAnimationDuration(I)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 6
  .line 439
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mAnimationDuration:I
    int-to-double v0, p1
    const-wide/high16 v2, 16388
    mul-double/2addr v0, v2
    double-to-int p1, v0
  .line 440
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mRippleAnimationDuration:I
    return-object p0
.end method

.method public setAutoHideEnabled(Z)V
  .registers 2
  .line 689
    iput-boolean p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mAutoHideEnabled:Z
    return-void
.end method

.method public setBackgroundStyle(I)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 2
  .line 277
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundStyle:I
    return-object p0
.end method

.method public setBarBackgroundColor(I)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 3
  .line 322
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundColor:I
    return-object p0
.end method

.method public setBarBackgroundColor(Ljava/lang/String;)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 2
  .line 331
    invoke-static { p1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mBackgroundColor:I
    return-object p0
.end method

.method public setFab(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;)V
  .registers 3
  .line 693
    invoke-virtual { p1 }, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    if-eqz p1, :L0
  .line 694
    instance-of v0, p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    if-eqz v0, :L0
  .line 695
    check-cast p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
  .line 696
    new-instance v0, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;
    invoke-direct { v0 }, Lcom/ashokvarma/bottomnavigation/behaviour/BottomNavBarFabBehaviour;-><init>()V
  .line 697
    invoke-virtual { p1, v0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->setBehavior(Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;)V
  :L0
    return-void
.end method

.method public setFirstSelectedPosition(I)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 2
  .line 340
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mFirstSelectedPosition:I
    return-object p0
.end method

.method public setInActiveColor(I)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 3
  .line 304
    invoke-virtual { p0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mInActiveColor:I
    return-object p0
.end method

.method public setInActiveColor(Ljava/lang/String;)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 2
  .line 313
    invoke-static { p1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result p1
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mInActiveColor:I
    return-object p0
.end method

.method public setMode(I)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 2
  .line 268
    iput p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mMode:I
    return-object p0
.end method

.method public setTabSelectedListener(Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$OnTabSelectedListener;)Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;
  .registers 2
  .line 428
    iput-object p1, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mTabSelectedListener:Lcom/ashokvarma/bottomnavigation/BottomNavigationBar$OnTabSelectedListener;
    return-object p0
.end method

.method public show()V
  .registers 2
    const/4 v0, 1
  .line 630
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->show(Z)V
    return-void
.end method

.method public show(Z)V
  .registers 3
    const/4 v0, 0
  .line 637
    iput-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mIsHidden:Z
  .line 638
    invoke-direct { p0, v0, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->setTranslationY(IZ)V
    return-void
.end method

.method public toggle()V
  .registers 2
    const/4 v0, 1
  .line 595
    invoke-virtual { p0, v0 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->toggle(Z)V
    return-void
.end method

.method public toggle(Z)V
  .registers 3
  .line 604
    iget-boolean v0, p0, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->mIsHidden:Z
    if-eqz v0, :L0
  .line 605
    invoke-virtual { p0, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->show(Z)V
    goto :L1
  :L0
  .line 607
    invoke-virtual { p0, p1 }, Lcom/ashokvarma/bottomnavigation/BottomNavigationBar;->hide(Z)V
  :L1
    return-void
.end method
