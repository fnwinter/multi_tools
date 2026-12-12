.class public Lcom/luck/picture/lib/magical/MagicalView;
.super Landroid/widget/FrameLayout;
.source "MagicalView.java"

.field private final animationDuration:J

.field private final appInScreenHeight:I

.field private final backgroundView:Landroid/view/View;

.field private final contentLayout:Landroid/widget/FrameLayout;

.field private isAnimating:Z

.field private final isPreviewFullScreenMode:Z

.field private mAlpha:F

.field private mOriginHeight:I

.field private mOriginLeft:I

.field private mOriginTop:I

.field private mOriginWidth:I

.field private final magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;

.field private onMagicalViewCallback:Lcom/luck/picture/lib/magical/OnMagicalViewCallback;

.field private realHeight:I

.field private realWidth:I

.field private screenHeight:I

.field private screenWidth:I

.field private final selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;

.field private startX:I

.field private startY:I

.field private targetEndLeft:I

.field private targetImageHeight:I

.field private targetImageTop:I

.field private targetImageWidth:I

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 59
    invoke-direct { p0, p1, v0 }, Lcom/luck/picture/lib/magical/MagicalView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 63
    invoke-direct { p0, p1, p2, v0 }, Lcom/luck/picture/lib/magical/MagicalView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 5
  .line 67
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p2, 0
  .line 34
    iput p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->mAlpha:F
    const-wide/16 p2, 250
  .line 35
    iput-wide p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->animationDuration:J
    const/4 p2, 0
  .line 51
    iput-boolean p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->isAnimating:Z
  .line 68
    invoke-static { }, Lcom/luck/picture/lib/config/SelectorProviders;->getInstance()Lcom/luck/picture/lib/config/SelectorProviders;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/luck/picture/lib/config/SelectorProviders;->getSelectorConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object p2
    iput-object p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
  .line 69
    iget-boolean p2, p2, Lcom/luck/picture/lib/config/SelectorConfig;->isPreviewFullScreenMode:Z
    iput-boolean p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->isPreviewFullScreenMode:Z
  .line 70
    invoke-virtual { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->getContext()Landroid/content/Context;
    move-result-object p2
    invoke-static { p2 }, Lcom/luck/picture/lib/utils/DensityUtil;->getRealScreenHeight(Landroid/content/Context;)I
    move-result p2
    iput p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->appInScreenHeight:I
  .line 71
    invoke-direct { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->getScreenSize()V
  .line 72
    new-instance p2, Landroid/view/View;
    invoke-direct { p2, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    iput-object p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->backgroundView:Landroid/view/View;
  .line 73
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v0, -1
    invoke-direct { p3, v0, v0 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p2, p3 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 74
    iget p3, p0, Lcom/luck/picture/lib/magical/MagicalView;->mAlpha:F
    invoke-virtual { p2, p3 }, Landroid/view/View;->setAlpha(F)V
  .line 75
    invoke-virtual { p0, p2 }, Lcom/luck/picture/lib/magical/MagicalView;->addView(Landroid/view/View;)V
  .line 77
    new-instance p2, Landroid/widget/FrameLayout;
    invoke-direct { p2, p1 }, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->contentLayout:Landroid/widget/FrameLayout;
  .line 78
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;
    invoke-direct { p1, v0, v0 }, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V
    invoke-virtual { p2, p1 }, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  .line 79
    invoke-virtual { p0, p2 }, Lcom/luck/picture/lib/magical/MagicalView;->addView(Landroid/view/View;)V
  .line 81
    new-instance p1, Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    invoke-direct { p1, p2 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;-><init>(Landroid/view/View;)V
    iput-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    return-void
.end method

.method static synthetic access$000(Lcom/luck/picture/lib/magical/MagicalView;)I
  .registers 1
  .line 32
    iget p0, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginTop:I
    return p0
.end method

.method static synthetic access$100(Lcom/luck/picture/lib/magical/MagicalView;)I
  .registers 1
  .line 32
    iget p0, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageTop:I
    return p0
.end method

.method static synthetic access$1000(Lcom/luck/picture/lib/magical/MagicalView;)Landroid/widget/FrameLayout;
  .registers 1
  .line 32
    iget-object p0, p0, Lcom/luck/picture/lib/magical/MagicalView;->contentLayout:Landroid/widget/FrameLayout;
    return-object p0
.end method

.method static synthetic access$1100(Lcom/luck/picture/lib/magical/MagicalView;Z)V
  .registers 2
  .line 32
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/magical/MagicalView;->beginBackToMin(Z)V
    return-void
.end method

.method static synthetic access$1200(Lcom/luck/picture/lib/magical/MagicalView;)Lcom/luck/picture/lib/magical/MagicalViewWrapper;
  .registers 1
  .line 32
    iget-object p0, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    return-object p0
.end method

.method static synthetic access$1300(Lcom/luck/picture/lib/magical/MagicalView;Z)V
  .registers 2
  .line 32
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/magical/MagicalView;->changeBackgroundViewAlpha(Z)V
    return-void
.end method

.method static synthetic access$1400(Lcom/luck/picture/lib/magical/MagicalView;)Lcom/luck/picture/lib/magical/OnMagicalViewCallback;
  .registers 1
  .line 32
    iget-object p0, p0, Lcom/luck/picture/lib/magical/MagicalView;->onMagicalViewCallback:Lcom/luck/picture/lib/magical/OnMagicalViewCallback;
    return-object p0
.end method

.method static synthetic access$1502(Lcom/luck/picture/lib/magical/MagicalView;Z)Z
  .registers 2
  .line 32
    iput-boolean p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->isAnimating:Z
    return p1
.end method

.method static synthetic access$1600(Lcom/luck/picture/lib/magical/MagicalView;)F
  .registers 1
  .line 32
    iget p0, p0, Lcom/luck/picture/lib/magical/MagicalView;->mAlpha:F
    return p0
.end method

.method static synthetic access$1602(Lcom/luck/picture/lib/magical/MagicalView;F)F
  .registers 2
  .line 32
    iput p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mAlpha:F
    return p1
.end method

.method static synthetic access$1700(Lcom/luck/picture/lib/magical/MagicalView;)Landroid/view/View;
  .registers 1
  .line 32
    iget-object p0, p0, Lcom/luck/picture/lib/magical/MagicalView;->backgroundView:Landroid/view/View;
    return-object p0
.end method

.method static synthetic access$200(Lcom/luck/picture/lib/magical/MagicalView;)I
  .registers 1
  .line 32
    iget p0, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginLeft:I
    return p0
.end method

.method static synthetic access$300(Lcom/luck/picture/lib/magical/MagicalView;)I
  .registers 1
  .line 32
    iget p0, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetEndLeft:I
    return p0
.end method

.method static synthetic access$400(Lcom/luck/picture/lib/magical/MagicalView;)I
  .registers 1
  .line 32
    iget p0, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginWidth:I
    return p0
.end method

.method static synthetic access$500(Lcom/luck/picture/lib/magical/MagicalView;)I
  .registers 1
  .line 32
    iget p0, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageWidth:I
    return p0
.end method

.method static synthetic access$600(Lcom/luck/picture/lib/magical/MagicalView;)I
  .registers 1
  .line 32
    iget p0, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginHeight:I
    return p0
.end method

.method static synthetic access$700(Lcom/luck/picture/lib/magical/MagicalView;)I
  .registers 1
  .line 32
    iget p0, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageHeight:I
    return p0
.end method

.method static synthetic access$800(Lcom/luck/picture/lib/magical/MagicalView;FFFFFFFFF)V
  .registers 10
  .line 32
    invoke-direct/range { p0 .. p9 }, Lcom/luck/picture/lib/magical/MagicalView;->showNormalMin(FFFFFFFFF)V
    return-void
.end method

.method static synthetic access$900(Lcom/luck/picture/lib/magical/MagicalView;)V
  .registers 1
  .line 32
    invoke-direct { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->setShowEndParams()V
    return-void
.end method

.method private backToMinWithTransition()V
  .registers 3
  .line 288
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->contentLayout:Landroid/widget/FrameLayout;
    new-instance v1, Lcom/luck/picture/lib/magical/MagicalView$3;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/magical/MagicalView$3;-><init>(Lcom/luck/picture/lib/magical/MagicalView;)V
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method private backToMinWithoutView()V
  .registers 6
  .line 319
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->contentLayout:Landroid/widget/FrameLayout;
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v2, 250
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    new-instance v4, Lcom/luck/picture/lib/magical/MagicalView$4;
    invoke-direct { v4, p0 }, Lcom/luck/picture/lib/magical/MagicalView$4;-><init>(Lcom/luck/picture/lib/magical/MagicalView;)V
  .line 320
    invoke-virtual { v0, v4 }, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
  .line 327
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 328
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->backgroundView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0, v2, v3 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
    return-void
.end method

.method private beginBackToMin(Z)V
  .registers 3
    if-eqz p1, :L0
  .line 314
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->onMagicalViewCallback:Lcom/luck/picture/lib/magical/OnMagicalViewCallback;
    const/4 v0, 1
    invoke-interface { p1, v0 }, Lcom/luck/picture/lib/magical/OnMagicalViewCallback;->onBeginBackMinMagicalFinish(Z)V
  :L0
    return-void
.end method

.method private beginShow(Z)V
  .registers 5
    if-eqz p1, :L0
    const/high16 p1, 16256
  .line 203
    iput p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mAlpha:F
  .line 204
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->backgroundView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setAlpha(F)V
  .line 205
    iget p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageTop:I
    int-to-float p1, p1
    iget v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetEndLeft:I
    int-to-float v0, v0
    iget v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageWidth:I
    int-to-float v1, v1
    iget v2, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageHeight:I
    int-to-float v2, v2
    invoke-direct { p0, p1, v0, v1, v2 }, Lcom/luck/picture/lib/magical/MagicalView;->showNormalMin(FFFF)V
  .line 206
    invoke-direct { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->setShowEndParams()V
    goto :L2
  :L0
    const/4 p1, 2
  .line 208
    new-array p1, p1, [F
    fill-array-data p1, :L3
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 209
    new-instance v0, Lcom/luck/picture/lib/magical/MagicalView$1;
    invoke-direct { v0, p0 }, Lcom/luck/picture/lib/magical/MagicalView$1;-><init>(Lcom/luck/picture/lib/magical/MagicalView;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 217
    new-instance v0, Lcom/luck/picture/lib/magical/MagicalView$2;
    invoke-direct { v0, p0 }, Lcom/luck/picture/lib/magical/MagicalView$2;-><init>(Lcom/luck/picture/lib/magical/MagicalView;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 224
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->interpolatorFactory:Lcom/luck/picture/lib/basic/InterpolatorFactory;
    if-eqz v0, :L1
  .line 225
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->interpolatorFactory:Lcom/luck/picture/lib/basic/InterpolatorFactory;
    invoke-interface { v0 }, Lcom/luck/picture/lib/basic/InterpolatorFactory;->newInterpolator()Landroid/view/animation/Interpolator;
    move-result-object v0
    if-eqz v0, :L1
  .line 227
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  :L1
    const-wide/16 v0, 250
  .line 230
    invoke-virtual { p1, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/animation/ValueAnimator;->start()V
    const/4 p1, 0
  .line 231
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/magical/MagicalView;->changeBackgroundViewAlpha(Z)V
  :L2
    return-void
  :L3
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method

.method private changeBackgroundViewAlpha(Z)V
  .registers 6
    if-eqz p1, :L0
    const/4 v0, 0
    goto :L1
  :L0
    const/high16 v0, 16256
  :L1
  .line 336
    iget v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mAlpha:F
    const/4 v2, 2
    new-array v2, v2, [F
    const/4 v3, 0
    aput v1, v2, v3
    const/4 v1, 1
    aput v0, v2, v1
    invoke-static { v2 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 337
    new-instance v1, Lcom/luck/picture/lib/magical/MagicalView$5;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/magical/MagicalView$5;-><init>(Lcom/luck/picture/lib/magical/MagicalView;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 348
    new-instance v1, Lcom/luck/picture/lib/magical/MagicalView$6;
    invoke-direct { v1, p0, p1 }, Lcom/luck/picture/lib/magical/MagicalView$6;-><init>(Lcom/luck/picture/lib/magical/MagicalView;Z)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    const-wide/16 v1, 250
  .line 359
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 360
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method private changeContentViewToFullscreen()V
  .registers 4
  .line 368
    iget v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->screenHeight:I
    iput v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageHeight:I
  .line 369
    iget v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->screenWidth:I
    iput v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageWidth:I
    const/4 v1, 0
  .line 370
    iput v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageTop:I
  .line 371
    iget-object v2, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    int-to-float v0, v0
    invoke-virtual { v2, v0 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setHeight(F)V
  .line 372
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    iget v2, p0, Lcom/luck/picture/lib/magical/MagicalView;->screenWidth:I
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setWidth(F)V
  .line 373
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setMarginTop(I)V
  .line 374
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setMarginLeft(I)V
    return-void
.end method

.method private getScreenSize()V
  .registers 2
  .line 135
    invoke-virtual { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/DensityUtil;->getRealScreenWidth(Landroid/content/Context;)I
    move-result v0
    iput v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->screenWidth:I
  .line 136
    iget-boolean v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->isPreviewFullScreenMode:Z
    if-eqz v0, :L0
  .line 137
    invoke-virtual { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/DensityUtil;->getRealScreenHeight(Landroid/content/Context;)I
    move-result v0
    iput v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->screenHeight:I
    goto :L1
  :L0
  .line 139
    invoke-virtual { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/DensityUtil;->getScreenHeight(Landroid/content/Context;)I
    move-result v0
    iput v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->screenHeight:I
  :L1
    return-void
.end method

.method private setOriginParams()V
  .registers 10
    const/4 v0, 2
  .line 181
    new-array v1, v0, [I
  .line 182
    iget-object v2, p0, Lcom/luck/picture/lib/magical/MagicalView;->contentLayout:Landroid/widget/FrameLayout;
    invoke-virtual { v2, v1 }, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V
    const/4 v1, 0
  .line 183
    iput v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetEndLeft:I
  .line 184
    iget v2, p0, Lcom/luck/picture/lib/magical/MagicalView;->screenWidth:I
    int-to-float v3, v2
    iget v4, p0, Lcom/luck/picture/lib/magical/MagicalView;->screenHeight:I
    int-to-float v5, v4
    div-float/2addr v3, v5
    iget v5, p0, Lcom/luck/picture/lib/magical/MagicalView;->realWidth:I
    int-to-float v6, v5
    iget v7, p0, Lcom/luck/picture/lib/magical/MagicalView;->realHeight:I
    int-to-float v8, v7
    div-float/2addr v6, v8
    cmpg-float v3, v3, v6
    if-gez v3, :L0
  .line 185
    iput v2, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageWidth:I
    int-to-float v1, v2
    int-to-float v2, v7
    int-to-float v3, v5
    div-float/2addr v2, v3
    mul-float/2addr v1, v2
    float-to-int v1, v1
  .line 186
    iput v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageHeight:I
    sub-int/2addr v4, v1
  .line 187
    div-int/2addr v4, v0
    iput v4, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageTop:I
    goto :L1
  :L0
  .line 189
    iput v4, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageHeight:I
    int-to-float v3, v4
    int-to-float v4, v5
    int-to-float v5, v7
    div-float/2addr v4, v5
    mul-float/2addr v3, v4
    float-to-int v3, v3
  .line 190
    iput v3, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageWidth:I
  .line 191
    iput v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageTop:I
    sub-int/2addr v2, v3
  .line 192
    div-int/2addr v2, v0
    iput v2, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetEndLeft:I
  :L1
  .line 195
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    iget v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginWidth:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setWidth(F)V
  .line 196
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    iget v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginHeight:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setHeight(F)V
  .line 197
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    iget v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginLeft:I
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setMarginLeft(I)V
  .line 198
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    iget v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginTop:I
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setMarginTop(I)V
    return-void
.end method

.method private setShowEndParams()V
  .registers 3
    const/4 v0, 0
  .line 236
    iput-boolean v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->isAnimating:Z
  .line 237
    invoke-direct { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->changeContentViewToFullscreen()V
  .line 238
    iget-object v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->onMagicalViewCallback:Lcom/luck/picture/lib/magical/OnMagicalViewCallback;
    if-eqz v1, :L0
  .line 239
    invoke-interface { v1, p0, v0 }, Lcom/luck/picture/lib/magical/OnMagicalViewCallback;->onBeginMagicalAnimComplete(Lcom/luck/picture/lib/magical/MagicalView;Z)V
  :L0
    return-void
.end method

.method private showNormalMin(FFFF)V
  .registers 16
    const/4 v7, 0
    const/4 v9, 0
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, 0
    const/4 v5, 0
    move-object v0, p0
    move v4, p1
    move v6, p2
    move v8, p3
    move v10, p4
  .line 249
    invoke-direct/range { v0 .. v10 }, Lcom/luck/picture/lib/magical/MagicalView;->showNormalMin(ZFFFFFFFFF)V
    return-void
.end method

.method private showNormalMin(FFFFFFFFF)V
  .registers 21
    const/4 v1, 0
    move-object v0, p0
    move v2, p1
    move v3, p2
    move v4, p3
    move v5, p4
    move/from16 v6, p5
    move/from16 v7, p6
    move/from16 v8, p7
    move/from16 v9, p8
    move/from16 v10, p9
  .line 245
    invoke-direct/range { v0 .. v10 }, Lcom/luck/picture/lib/magical/MagicalView;->showNormalMin(ZFFFFFFFFF)V
    return-void
.end method

.method private showNormalMin(ZFFFFFFFFF)V
  .registers 11
    if-eqz p1, :L0
  .line 255
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    invoke-virtual { p1, p8 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setWidth(F)V
  .line 256
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    invoke-virtual { p1, p10 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setHeight(F)V
  .line 257
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    float-to-int p2, p6
    invoke-virtual { p1, p2 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setMarginLeft(I)V
  .line 258
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    float-to-int p2, p4
    invoke-virtual { p1, p2 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setMarginTop(I)V
    goto :L1
  :L0
    sub-float/2addr p6, p5
    mul-float/2addr p6, p2
    sub-float/2addr p8, p7
    mul-float/2addr p8, p2
    sub-float/2addr p10, p9
    mul-float/2addr p10, p2
    sub-float/2addr p4, p3
    mul-float/2addr p2, p4
  .line 264
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    add-float/2addr p7, p8
    invoke-virtual { p1, p7 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setWidth(F)V
  .line 265
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    add-float/2addr p9, p10
    invoke-virtual { p1, p9 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setHeight(F)V
  .line 266
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    add-float/2addr p5, p6
    float-to-int p4, p5
    invoke-virtual { p1, p4 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setMarginLeft(I)V
  .line 267
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    add-float/2addr p3, p2
    float-to-int p2, p3
    invoke-virtual { p1, p2 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setMarginTop(I)V
  :L1
    return-void
.end method

.method public backToMin()V
  .registers 2
  .line 272
    iget-boolean v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->isAnimating:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 275
    iget v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginWidth:I
    if-eqz v0, :L3
    iget v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginHeight:I
    if-nez v0, :L1
    goto :L3
  :L1
  .line 279
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->onMagicalViewCallback:Lcom/luck/picture/lib/magical/OnMagicalViewCallback;
    if-eqz v0, :L2
  .line 280
    invoke-interface { v0 }, Lcom/luck/picture/lib/magical/OnMagicalViewCallback;->onBeginBackMinAnim()V
  :L2
    const/4 v0, 0
  .line 282
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/magical/MagicalView;->beginBackToMin(Z)V
  .line 283
    invoke-direct { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->backToMinWithTransition()V
    return-void
  :L3
  .line 276
    invoke-direct { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->backToMinWithoutView()V
    return-void
.end method

.method public changeRealScreenHeight(IIZ)V
  .registers 6
  .line 150
    iget-boolean v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->isPreviewFullScreenMode:Z
    if-nez v0, :L1
    iget v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->screenWidth:I
    iget v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->screenHeight:I
    if-le v0, v1, :L0
    goto :L1
  :L0
    int-to-float p1, p1
    int-to-float p2, p2
    div-float/2addr p1, p2
    int-to-float p2, v0
    div-float/2addr p2, p1
    float-to-int p1, p2
    if-le p1, v1, :L1
  .line 156
    iget p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->appInScreenHeight:I
    iput p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->screenHeight:I
    if-eqz p3, :L1
  .line 158
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    int-to-float p2, v0
    invoke-virtual { p1, p2 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setWidth(F)V
  .line 159
    iget-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->magicalWrapper:Lcom/luck/picture/lib/magical/MagicalViewWrapper;
    iget p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->screenHeight:I
    int-to-float p2, p2
    invoke-virtual { p1, p2 }, Lcom/luck/picture/lib/magical/MagicalViewWrapper;->setHeight(F)V
  :L1
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 7
  .line 386
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->contentLayout:Landroid/widget/FrameLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
  .line 388
    instance-of v1, v0, Landroidx/viewpager2/widget/ViewPager2;
    if-eqz v1, :L0
  .line 390
    check-cast v0, Landroidx/viewpager2/widget/ViewPager2;
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 392
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v1
    const/4 v2, 1
    if-eqz v1, :L5
    if-eq v1, v2, :L4
    const/4 v3, 2
    if-eq v1, v3, :L2
    const/4 v3, 3
    if-eq v1, v3, :L4
    goto :L6
  :L2
  .line 401
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    float-to-int v1, v1
  .line 402
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v3
    float-to-int v3, v3
  .line 403
    iget v4, p0, Lcom/luck/picture/lib/magical/MagicalView;->startX:I
    sub-int/2addr v1, v4
    invoke-static { v1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
  .line 404
    iget v4, p0, Lcom/luck/picture/lib/magical/MagicalView;->startY:I
    sub-int v4, v3, v4
    invoke-static { v4 }, Ljava/lang/Math;->abs(I)I
    move-result v4
    if-le v1, v4, :L3
    if-eqz v0, :L6
  .line 407
    invoke-virtual { v0, v2 }, Landroidx/viewpager2/widget/ViewPager2;->setUserInputEnabled(Z)V
    goto :L6
  :L3
    if-eqz v0, :L6
  .line 411
    iget v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->startY:I
    sub-int/2addr v1, v3
    invoke-virtual { p0, v1 }, Lcom/luck/picture/lib/magical/MagicalView;->canScrollVertically(I)Z
    move-result v1
    invoke-virtual { v0, v1 }, Landroidx/viewpager2/widget/ViewPager2;->setUserInputEnabled(Z)V
    goto :L6
  :L4
    if-eqz v0, :L6
  .line 418
    invoke-virtual { v0, v2 }, Landroidx/viewpager2/widget/ViewPager2;->setUserInputEnabled(Z)V
    goto :L6
  :L5
  .line 394
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v1
    float-to-int v1, v1
    iput v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->startX:I
  .line 395
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v1
    float-to-int v1, v1
    iput v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->startY:I
    if-eqz v0, :L6
  .line 397
    invoke-virtual { v0, v2 }, Landroidx/viewpager2/widget/ViewPager2;->setUserInputEnabled(Z)V
  :L6
  .line 422
    invoke-super { p0, p1 }, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public resetStart()V
  .registers 2
  .line 127
    invoke-direct { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->getScreenSize()V
    const/4 v0, 1
  .line 128
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/magical/MagicalView;->start(Z)V
    return-void
.end method

.method public resetStartNormal(IIZ)V
  .registers 4
  .line 165
    invoke-direct { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->getScreenSize()V
  .line 166
    invoke-virtual { p0, p1, p2, p3 }, Lcom/luck/picture/lib/magical/MagicalView;->startNormal(IIZ)V
    return-void
.end method

.method public setBackgroundAlpha(F)V
  .registers 3
  .line 378
    iput p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mAlpha:F
  .line 379
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->backgroundView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setAlpha(F)V
    return-void
.end method

.method public setBackgroundColor(I)V
  .registers 3
  .line 90
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->backgroundView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setBackgroundColor(I)V
    return-void
.end method

.method public setMagicalContent(Landroid/view/View;)V
  .registers 3
  .line 364
    iget-object v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->contentLayout:Landroid/widget/FrameLayout;
    invoke-virtual { v0, p1 }, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V
    return-void
.end method

.method public setOnMojitoViewCallback(Lcom/luck/picture/lib/magical/OnMagicalViewCallback;)V
  .registers 2
  .line 428
    iput-object p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->onMagicalViewCallback:Lcom/luck/picture/lib/magical/OnMagicalViewCallback;
    return-void
.end method

.method public setViewParams(IIIIII)V
  .registers 7
  .line 171
    iput p5, p0, Lcom/luck/picture/lib/magical/MagicalView;->realWidth:I
  .line 172
    iput p6, p0, Lcom/luck/picture/lib/magical/MagicalView;->realHeight:I
  .line 174
    iput p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginLeft:I
  .line 175
    iput p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginTop:I
  .line 176
    iput p3, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginWidth:I
  .line 177
    iput p4, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginHeight:I
    return-void
.end method

.method public start(Z)V
  .registers 4
    if-eqz p1, :L0
    const/high16 v0, 16256
  .line 119
    iput v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->mAlpha:F
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    iput v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->mAlpha:F
  .line 120
    iget-object v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->backgroundView:Landroid/view/View;
    invoke-virtual { v1, v0 }, Landroid/view/View;->setAlpha(F)V
    const/4 v0, 0
  .line 121
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/magical/MagicalView;->setVisibility(I)V
  .line 122
    invoke-direct { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->setOriginParams()V
  .line 123
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/magical/MagicalView;->beginShow(Z)V
    return-void
.end method

.method public startNormal(IIZ)V
  .registers 6
  .line 94
    iput p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->realWidth:I
  .line 95
    iput p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->realHeight:I
    const/4 p1, 0
  .line 96
    iput p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginLeft:I
  .line 97
    iput p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginTop:I
  .line 98
    iput p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginWidth:I
  .line 99
    iput p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mOriginHeight:I
  .line 101
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/magical/MagicalView;->setVisibility(I)V
  .line 102
    invoke-direct { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->setOriginParams()V
  .line 103
    iget p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageTop:I
    int-to-float p1, p1
    iget p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetEndLeft:I
    int-to-float p2, p2
    iget v0, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageWidth:I
    int-to-float v0, v0
    iget v1, p0, Lcom/luck/picture/lib/magical/MagicalView;->targetImageHeight:I
    int-to-float v1, v1
    invoke-direct { p0, p1, p2, v0, v1 }, Lcom/luck/picture/lib/magical/MagicalView;->showNormalMin(FFFF)V
    const/high16 p1, 16256
    if-eqz p3, :L0
  .line 106
    iput p1, p0, Lcom/luck/picture/lib/magical/MagicalView;->mAlpha:F
  .line 107
    iget-object p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->backgroundView:Landroid/view/View;
    invoke-virtual { p2, p1 }, Landroid/view/View;->setAlpha(F)V
    goto :L1
  :L0
    const/4 p2, 0
  .line 109
    iput p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->mAlpha:F
  .line 110
    iget-object p3, p0, Lcom/luck/picture/lib/magical/MagicalView;->backgroundView:Landroid/view/View;
    invoke-virtual { p3, p2 }, Landroid/view/View;->setAlpha(F)V
  .line 111
    iget-object p3, p0, Lcom/luck/picture/lib/magical/MagicalView;->contentLayout:Landroid/widget/FrameLayout;
    invoke-virtual { p3, p2 }, Landroid/widget/FrameLayout;->setAlpha(F)V
  .line 112
    iget-object p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->contentLayout:Landroid/widget/FrameLayout;
    invoke-virtual { p2 }, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p2
    invoke-virtual { p2, p1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p2
    const-wide/16 v0, 250
    invoke-virtual { p2, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p2
    invoke-virtual { p2 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 113
    iget-object p2, p0, Lcom/luck/picture/lib/magical/MagicalView;->backgroundView:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p2
    invoke-virtual { p2, p1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    invoke-virtual { p1, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L1
  .line 115
    invoke-direct { p0 }, Lcom/luck/picture/lib/magical/MagicalView;->setShowEndParams()V
    return-void
.end method
