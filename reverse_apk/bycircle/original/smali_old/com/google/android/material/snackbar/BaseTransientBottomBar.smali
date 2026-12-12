.class public abstract Lcom/google/android/material/snackbar/BaseTransientBottomBar;
.super Ljava/lang/Object;
.source "BaseTransientBottomBar.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;,
    Lcom/google/android/material/snackbar/BaseTransientBottomBar$Anchor;,
    Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;,
    Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback;,
    Lcom/google/android/material/snackbar/BaseTransientBottomBar$BehaviorDelegate;,
    Lcom/google/android/material/snackbar/BaseTransientBottomBar$Duration;,
    Lcom/google/android/material/snackbar/BaseTransientBottomBar$ContentViewCallback;,
    Lcom/google/android/material/snackbar/BaseTransientBottomBar$AnimationMode;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<B:",
    "Lcom/google/android/material/snackbar/BaseTransientBottomBar<",
    "TB;>;>",
    "Ljava/lang/Object;"
  }
.end annotation

.field public final static ANIMATION_MODE_FADE:I = 1

.field public final static ANIMATION_MODE_SLIDE:I = 0

.field private final static ANIMATION_SCALE_FROM_VALUE:F = 0.8F

.field final static DEFAULT_ANIMATION_FADE_DURATION:I = 180

.field private final static DEFAULT_ANIMATION_FADE_INTERPOLATOR:Landroid/animation/TimeInterpolator;

.field private final static DEFAULT_ANIMATION_FADE_IN_DURATION:I = 150

.field private final static DEFAULT_ANIMATION_FADE_OUT_DURATION:I = 75

.field private final static DEFAULT_ANIMATION_SCALE_INTERPOLATOR:Landroid/animation/TimeInterpolator;

.field private final static DEFAULT_ANIMATION_SLIDE_INTERPOLATOR:Landroid/animation/TimeInterpolator;

.field final static DEFAULT_SLIDE_ANIMATION_DURATION:I = 250

.field public final static LENGTH_INDEFINITE:I = -2

.field public final static LENGTH_LONG:I = 0

.field public final static LENGTH_SHORT:I = -1

.field final static MSG_DISMISS:I = 1

.field final static MSG_SHOW:I

.field private final static SNACKBAR_STYLE_ATTR:[I

.field private final static TAG:Ljava/lang/String;

.field final static handler:Landroid/os/Handler;

.field private final accessibilityManager:Landroid/view/accessibility/AccessibilityManager;

.field private anchor:Lcom/google/android/material/snackbar/BaseTransientBottomBar$Anchor;

.field private anchorViewLayoutListenerEnabled:Z

.field private final animationFadeInDuration:I

.field private final animationFadeInterpolator:Landroid/animation/TimeInterpolator;

.field private final animationFadeOutDuration:I

.field private final animationScaleInterpolator:Landroid/animation/TimeInterpolator;

.field private final animationSlideDuration:I

.field private final animationSlideInterpolator:Landroid/animation/TimeInterpolator;

.field private appliedBottomMarginGestureInset:I

.field private behavior:Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;

.field private final bottomMarginGestureInsetRunnable:Ljava/lang/Runnable;

.field private callbacks:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback<",
      "TB;>;>;"
    }
  .end annotation
.end field

.field private final contentViewCallback:Lcom/google/android/material/snackbar/ContentViewCallback;

.field private final context:Landroid/content/Context;

.field private duration:I

.field private extraBottomMarginAnchorView:I

.field private extraBottomMarginGestureInset:I

.field private extraBottomMarginWindowInset:I

.field private extraLeftMarginWindowInset:I

.field private extraRightMarginWindowInset:I

.field private gestureInsetBottomIgnored:Z

.field managerCallback:Lcom/google/android/material/snackbar/SnackbarManager$Callback;

.field private pendingShowingView:Z

.field private final targetParent:Landroid/view/ViewGroup;

.field protected final view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;

.method static constructor <clinit>()V
  .registers 3
  .line 219
    sget-object v0, Lcom/google/android/material/animation/AnimationUtils;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
    sput-object v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->DEFAULT_ANIMATION_SLIDE_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 225
    sget-object v0, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_INTERPOLATOR:Landroid/animation/TimeInterpolator;
    sput-object v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->DEFAULT_ANIMATION_FADE_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 226
    sget-object v0, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_OUT_SLOW_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
    sput-object v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->DEFAULT_ANIMATION_SCALE_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 241
    sget v0, Lcom/google/android/material/R$attr;->snackbarStyle:I
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->SNACKBAR_STYLE_ATTR:[I
  .line 243
    const-string v0, "BaseTransientBottomBar"
    sput-object v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->TAG:Ljava/lang/String;
  .line 246
    new-instance v0, Landroid/os/Handler;
  .line 248
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    new-instance v2, Lcom/google/android/material/snackbar/BaseTransientBottomBar$1;
    invoke-direct { v2 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$1;-><init>()V
    invoke-direct { v0, v1, v2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V
    sput-object v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->handler:Landroid/os/Handler;
    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View;Lcom/google/android/material/snackbar/ContentViewCallback;)V
  .registers 7
  .line 353
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 279
    iput-boolean v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->anchorViewLayoutListenerEnabled:Z
  .line 281
    new-instance v1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$2;
    invoke-direct { v1, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$2;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    iput-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->bottomMarginGestureInsetRunnable:Ljava/lang/Runnable;
  .line 747
    new-instance v1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$5;
    invoke-direct { v1, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$5;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    iput-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->managerCallback:Lcom/google/android/material/snackbar/SnackbarManager$Callback;
    if-eqz p2, :L3
    if-eqz p3, :L2
    if-eqz p4, :L1
  .line 364
    iput-object p2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->targetParent:Landroid/view/ViewGroup;
  .line 365
    iput-object p4, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->contentViewCallback:Lcom/google/android/material/snackbar/ContentViewCallback;
  .line 366
    iput-object p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->context:Landroid/content/Context;
  .line 368
    invoke-static { p1 }, Lcom/google/android/material/internal/ThemeEnforcement;->checkAppCompatTheme(Landroid/content/Context;)V
  .line 370
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p4
  .line 374
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->getSnackbarBaseLayoutResId()I
    move-result v1
    invoke-virtual { p4, v1, p2, v0 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p2
    check-cast p2, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    iput-object p2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
  .line 375
    invoke-static { p2, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->access$500(Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
  .line 376
    instance-of p4, p3, Lcom/google/android/material/snackbar/SnackbarContentLayout;
    if-eqz p4, :L0
  .line 377
    move-object p4, p3
    check-cast p4, Lcom/google/android/material/snackbar/SnackbarContentLayout;
  .line 378
    invoke-virtual { p2 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getActionTextColorAlpha()F
    move-result v0
    invoke-virtual { p4, v0 }, Lcom/google/android/material/snackbar/SnackbarContentLayout;->updateActionTextColorAlphaIfNeeded(F)V
  .line 379
    invoke-virtual { p2 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getMaxInlineActionWidth()I
    move-result v0
    invoke-virtual { p4, v0 }, Lcom/google/android/material/snackbar/SnackbarContentLayout;->setMaxInlineActionWidth(I)V
  :L0
  .line 381
    invoke-virtual { p2, p3 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->addView(Landroid/view/View;)V
    const/4 p3, 1
  .line 383
    invoke-virtual { p2, p3 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setAccessibilityLiveRegion(I)V
  .line 384
    invoke-virtual { p2, p3 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setImportantForAccessibility(I)V
  .line 387
    invoke-virtual { p2, p3 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setFitsSystemWindows(Z)V
  .line 388
    new-instance p3, Lcom/google/android/material/snackbar/BaseTransientBottomBar$3;
    invoke-direct { p3, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$3;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    invoke-static { p2, p3 }, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V
  .line 405
    new-instance p3, Lcom/google/android/material/snackbar/BaseTransientBottomBar$4;
    invoke-direct { p3, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$4;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    invoke-static { p2, p3 }, Landroidx/core/view/ViewCompat;->setAccessibilityDelegate(Landroid/view/View;Landroidx/core/view/AccessibilityDelegateCompat;)V
  .line 426
    const-string p2, "accessibility"
  .line 427
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Landroid/view/accessibility/AccessibilityManager;
    iput-object p2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
  .line 429
    sget p2, Lcom/google/android/material/R$attr;->motionDurationLong2:I
    const/16 p3, 250
    invoke-static { p1, p2, p3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result p2
    iput p2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationSlideDuration:I
  .line 431
    sget p2, Lcom/google/android/material/R$attr;->motionDurationLong2:I
    const/16 p3, 150
    invoke-static { p1, p2, p3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result p2
    iput p2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationFadeInDuration:I
  .line 433
    sget p2, Lcom/google/android/material/R$attr;->motionDurationMedium1:I
    const/16 p3, 75
  .line 434
    invoke-static { p1, p2, p3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result p2
    iput p2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationFadeOutDuration:I
  .line 436
    sget p2, Lcom/google/android/material/R$attr;->motionEasingEmphasizedInterpolator:I
    sget-object p3, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->DEFAULT_ANIMATION_FADE_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 437
    invoke-static { p1, p2, p3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object p2
    iput-object p2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationFadeInterpolator:Landroid/animation/TimeInterpolator;
  .line 441
    sget p2, Lcom/google/android/material/R$attr;->motionEasingEmphasizedInterpolator:I
    sget-object p3, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->DEFAULT_ANIMATION_SCALE_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 442
    invoke-static { p1, p2, p3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object p2
    iput-object p2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationScaleInterpolator:Landroid/animation/TimeInterpolator;
  .line 446
    sget p2, Lcom/google/android/material/R$attr;->motionEasingEmphasizedInterpolator:I
    sget-object p3, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->DEFAULT_ANIMATION_SLIDE_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 447
    invoke-static { p1, p2, p3 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationSlideInterpolator:Landroid/animation/TimeInterpolator;
    return-void
  :L1
  .line 361
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Transient bottom bar must have non-null callback"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
  .line 358
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Transient bottom bar must have non-null content"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
  .line 355
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Transient bottom bar must have non-null parent"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method protected constructor <init>(Landroid/view/ViewGroup;Landroid/view/View;Lcom/google/android/material/snackbar/ContentViewCallback;)V
  .registers 5
  .line 346
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p0, v0, p1, p2, p3 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Landroid/view/View;Lcom/google/android/material/snackbar/ContentViewCallback;)V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)Landroid/content/Context;
  .registers 1
  .line 100
    iget-object p0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->context:Landroid/content/Context;
    return-object p0
.end method

.method static synthetic access$100(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)I
  .registers 1
  .line 100
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->getViewAbsoluteBottom()I
    move-result p0
    return p0
.end method

.method static synthetic access$1200(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
  .registers 1
  .line 100
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->startFadeInAnimation()V
    return-void
.end method

.method static synthetic access$1300(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
  .registers 1
  .line 100
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->startSlideInAnimation()V
    return-void
.end method

.method static synthetic access$1400(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)I
  .registers 1
  .line 100
    iget p0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationSlideDuration:I
    return p0
.end method

.method static synthetic access$1500(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)I
  .registers 1
  .line 100
    iget p0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationFadeInDuration:I
    return p0
.end method

.method static synthetic access$1600(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)Lcom/google/android/material/snackbar/ContentViewCallback;
  .registers 1
  .line 100
    iget-object p0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->contentViewCallback:Lcom/google/android/material/snackbar/ContentViewCallback;
    return-object p0
.end method

.method static synthetic access$1700(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)I
  .registers 1
  .line 100
    iget p0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationFadeOutDuration:I
    return p0
.end method

.method static synthetic access$1800(ILcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/MaterialShapeDrawable;
  .registers 2
  .line 100
    invoke-static { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->createMaterialShapeDrawableBackground(ILcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$1900(ILandroid/content/res/Resources;)Landroid/graphics/drawable/GradientDrawable;
  .registers 2
  .line 100
    invoke-static { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->createGradientDrawableBackground(ILandroid/content/res/Resources;)Landroid/graphics/drawable/GradientDrawable;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$200(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)I
  .registers 1
  .line 100
    iget p0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->extraBottomMarginGestureInset:I
    return p0
.end method

.method static synthetic access$2000(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)Z
  .registers 1
  .line 100
    iget-boolean p0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->anchorViewLayoutListenerEnabled:Z
    return p0
.end method

.method static synthetic access$2100(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
  .registers 1
  .line 100
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->recalculateAndUpdateMargins()V
    return-void
.end method

.method static synthetic access$302(Lcom/google/android/material/snackbar/BaseTransientBottomBar;I)I
  .registers 2
  .line 100
    iput p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->appliedBottomMarginGestureInset:I
    return p1
.end method

.method static synthetic access$400()Ljava/lang/String;
  .registers 1
  .line 100
    sget-object v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->TAG:Ljava/lang/String;
    return-object v0
.end method

.method static synthetic access$602(Lcom/google/android/material/snackbar/BaseTransientBottomBar;I)I
  .registers 2
  .line 100
    iput p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->extraBottomMarginWindowInset:I
    return p1
.end method

.method static synthetic access$702(Lcom/google/android/material/snackbar/BaseTransientBottomBar;I)I
  .registers 2
  .line 100
    iput p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->extraLeftMarginWindowInset:I
    return p1
.end method

.method static synthetic access$802(Lcom/google/android/material/snackbar/BaseTransientBottomBar;I)I
  .registers 2
  .line 100
    iput p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->extraRightMarginWindowInset:I
    return p1
.end method

.method static synthetic access$900(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
  .registers 1
  .line 100
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->updateMargins()V
    return-void
.end method

.method private animateViewOut(I)V
  .registers 4
  .line 934
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getAnimationMode()I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 935
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->startFadeOutAnimation(I)V
    goto :L1
  :L0
  .line 937
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->startSlideOutAnimation(I)V
  :L1
    return-void
.end method

.method private calculateBottomMarginForAnchorView()I
  .registers 5
  .line 896
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->getAnchorView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, 0
    return v0
  :L0
    const/4 v0, 2
  .line 900
    new-array v1, v0, [I
  .line 901
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->getAnchorView()Landroid/view/View;
    move-result-object v2
    invoke-virtual { v2, v1 }, Landroid/view/View;->getLocationOnScreen([I)V
    const/4 v2, 1
  .line 902
    aget v1, v1, v2
  .line 904
    new-array v0, v0, [I
  .line 905
    iget-object v3, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->targetParent:Landroid/view/ViewGroup;
    invoke-virtual { v3, v0 }, Landroid/view/ViewGroup;->getLocationOnScreen([I)V
  .line 906
    aget v0, v0, v2
    iget-object v2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->targetParent:Landroid/view/ViewGroup;
    invoke-virtual { v2 }, Landroid/view/ViewGroup;->getHeight()I
    move-result v2
    add-int/2addr v0, v2
    sub-int/2addr v0, v1
    return v0
.end method

.method private static createGradientDrawableBackground(ILandroid/content/res/Resources;)Landroid/graphics/drawable/GradientDrawable;
  .registers 4
  .line 1358
    sget v0, Lcom/google/android/material/R$dimen;->mtrl_snackbar_background_corner_radius:I
    invoke-virtual { p1, v0 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result p1
  .line 1359
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;
    invoke-direct { v0 }, Landroid/graphics/drawable/GradientDrawable;-><init>()V
    const/4 v1, 0
  .line 1360
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V
  .line 1361
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V
  .line 1362
    invoke-virtual { v0, p0 }, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V
    return-object v0
.end method

.method private static createMaterialShapeDrawableBackground(ILcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/MaterialShapeDrawable;
  .registers 3
  .line 1350
    new-instance v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-direct { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .line 1351
    invoke-static { p0 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object p0
    invoke-virtual { v0, p0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
    return-object v0
.end method

.method private varargs getAlphaAnimator([F)Landroid/animation/ValueAnimator;
  .registers 3
  .line 972
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 973
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationFadeInterpolator:Landroid/animation/TimeInterpolator;
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 974
    new-instance v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$11;
    invoke-direct { v0, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$11;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    return-object p1
.end method

.method private varargs getScaleAnimator([F)Landroid/animation/ValueAnimator;
  .registers 3
  .line 985
    invoke-static { p1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object p1
  .line 986
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationScaleInterpolator:Landroid/animation/TimeInterpolator;
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 987
    new-instance v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$12;
    invoke-direct { v0, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$12;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    invoke-virtual { p1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
    return-object p1
.end method

.method private getTranslationYBottom()I
  .registers 4
  .line 1063
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getHeight()I
    move-result v0
  .line 1064
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
  .line 1065
    instance-of v2, v1, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz v2, :L0
  .line 1066
    check-cast v1, Landroid/view/ViewGroup$MarginLayoutParams;
    iget v1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    add-int/2addr v0, v1
  :L0
    return v0
.end method

.method private getViewAbsoluteBottom()I
  .registers 3
    const/4 v0, 2
  .line 839
    new-array v0, v0, [I
  .line 840
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v1, v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getLocationInWindow([I)V
    const/4 v1, 1
  .line 841
    aget v0, v0, v1
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getHeight()I
    move-result v1
    add-int/2addr v0, v1
    return v0
.end method

.method private isSwipeDismissable()Z
  .registers 3
  .line 507
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 508
    instance-of v1, v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    if-eqz v1, :L0
    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
  .line 509
    invoke-virtual { v0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->getBehavior()Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
    move-result-object v0
    instance-of v0, v0, Lcom/google/android/material/behavior/SwipeDismissBehavior;
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private recalculateAndUpdateMargins()V
  .registers 2
  .line 891
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->calculateBottomMarginForAnchorView()I
    move-result v0
    iput v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->extraBottomMarginAnchorView:I
  .line 892
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->updateMargins()V
    return-void
.end method

.method private setUpBehavior(Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;)V
  .registers 4
  .line 849
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->behavior:Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;
    if-nez v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->getNewBehavior()Lcom/google/android/material/behavior/SwipeDismissBehavior;
    move-result-object v0
  :L0
  .line 851
    instance-of v1, v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;
    if-eqz v1, :L1
  .line 852
    move-object v1, v0
    check-cast v1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;
    invoke-static { v1, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;->access$1100(Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
  :L1
  .line 855
    new-instance v1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$7;
    invoke-direct { v1, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$7;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    invoke-virtual { v0, v1 }, Lcom/google/android/material/behavior/SwipeDismissBehavior;->setListener(Lcom/google/android/material/behavior/SwipeDismissBehavior$OnDismissListener;)V
  .line 882
    invoke-virtual { p1, v0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->setBehavior(Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;)V
  .line 885
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->getAnchorView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L2
    const/16 v0, 80
  .line 886
    iput v0, p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->insetEdge:I
  :L2
    return-void
.end method

.method private shouldUpdateGestureInset()Z
  .registers 2
  .line 503
    iget v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->extraBottomMarginGestureInset:I
    if-lez v0, :L0
    iget-boolean v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->gestureInsetBottomIgnored:Z
    if-nez v0, :L0
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->isSwipeDismissable()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private showViewImpl()V
  .registers 3
  .line 826
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->shouldAnimate()Z
    move-result v0
    if-eqz v0, :L0
  .line 828
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animateViewIn()V
    goto :L2
  :L0
  .line 831
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L1
  .line 832
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setVisibility(I)V
  :L1
  .line 834
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->onViewShown()V
  :L2
    return-void
.end method

.method private startFadeInAnimation()V
  .registers 6
    const/4 v0, 2
  .line 942
    new-array v1, v0, [F
    fill-array-data v1, :L0
    invoke-direct { p0, v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->getAlphaAnimator([F)Landroid/animation/ValueAnimator;
    move-result-object v1
  .line 943
    new-array v2, v0, [F
    fill-array-data v2, :L1
    invoke-direct { p0, v2 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->getScaleAnimator([F)Landroid/animation/ValueAnimator;
    move-result-object v2
  .line 945
    new-instance v3, Landroid/animation/AnimatorSet;
    invoke-direct { v3 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 946
    new-array v0, v0, [Landroid/animation/Animator;
    const/4 v4, 0
    aput-object v1, v0, v4
    const/4 v1, 1
    aput-object v2, v0, v1
    invoke-virtual { v3, v0 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 947
    iget v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationFadeInDuration:I
    int-to-long v0, v0
    invoke-virtual { v3, v0, v1 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 948
    new-instance v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$9;
    invoke-direct { v0, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$9;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    invoke-virtual { v3, v0 }, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 955
    invoke-virtual { v3 }, Landroid/animation/AnimatorSet;->start()V
    return-void
  :L0
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
  :L1
  .array-data 4
    -51t -52t 76t 63t
    0t 0t -128t 63t
  .end array-data
.end method

.method private startFadeOutAnimation(I)V
  .registers 5
    const/4 v0, 2
  .line 959
    new-array v0, v0, [F
    fill-array-data v0, :L0
    invoke-direct { p0, v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->getAlphaAnimator([F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 960
    iget v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationFadeOutDuration:I
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 961
    new-instance v1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$10;
    invoke-direct { v1, p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$10;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;I)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 968
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L0
  .array-data 4
    0t 0t -128t 63t
    0t 0t 0t 0t
  .end array-data
.end method

.method private startSlideInAnimation()V
  .registers 5
  .line 1000
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->getTranslationYBottom()I
    move-result v0
  .line 1001
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    int-to-float v2, v0
    invoke-virtual { v1, v2 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setTranslationY(F)V
  .line 1003
    new-instance v1, Landroid/animation/ValueAnimator;
    invoke-direct { v1 }, Landroid/animation/ValueAnimator;-><init>()V
    const/4 v2, 0
  .line 1004
    filled-new-array { v0, v2 }, [I
    move-result-object v0
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->setIntValues([I)V
  .line 1005
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationSlideInterpolator:Landroid/animation/TimeInterpolator;
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 1006
    iget v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationSlideDuration:I
    int-to-long v2, v0
    invoke-virtual { v1, v2, v3 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 1007
    new-instance v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$13;
    invoke-direct { v0, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$13;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 1021
    new-instance v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$14;
    invoke-direct { v0, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$14;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    invoke-virtual { v1, v0 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 1030
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method private startSlideOutAnimation(I)V
  .registers 5
  .line 1034
    new-instance v0, Landroid/animation/ValueAnimator;
    invoke-direct { v0 }, Landroid/animation/ValueAnimator;-><init>()V
    const/4 v1, 0
  .line 1035
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->getTranslationYBottom()I
    move-result v2
    filled-new-array { v1, v2 }, [I
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setIntValues([I)V
  .line 1036
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationSlideInterpolator:Landroid/animation/TimeInterpolator;
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 1037
    iget v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animationSlideDuration:I
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 1038
    new-instance v1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$15;
    invoke-direct { v1, p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$15;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;I)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 1050
    new-instance p1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$16;
    invoke-direct { p1, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$16;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    invoke-virtual { v0, p1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 1059
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method private updateMargins()V
  .registers 7
  .line 454
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 455
    instance-of v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;
    if-nez v1, :L0
  .line 456
    sget-object v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->TAG:Ljava/lang/String;
    const-string v1, "Unable to update margins because layout params are not MarginLayoutParams"
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 460
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-static { v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->access$1000(Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;)Landroid/graphics/Rect;
    move-result-object v1
    if-nez v1, :L1
  .line 461
    sget-object v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->TAG:Ljava/lang/String;
    const-string v1, "Unable to update margins because original view margins are not set"
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L1
  .line 465
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    if-nez v1, :L2
    return-void
  :L2
  .line 472
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->getAnchorView()Landroid/view/View;
    move-result-object v1
    if-eqz v1, :L3
    iget v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->extraBottomMarginAnchorView:I
    goto :L4
  :L3
    iget v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->extraBottomMarginWindowInset:I
  :L4
  .line 474
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 475
    iget-object v2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-static { v2 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->access$1000(Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;)Landroid/graphics/Rect;
    move-result-object v2
    iget v2, v2, Landroid/graphics/Rect;->bottom:I
    add-int/2addr v2, v1
  .line 476
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-static { v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->access$1000(Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;)Landroid/graphics/Rect;
    move-result-object v1
    iget v1, v1, Landroid/graphics/Rect;->left:I
    iget v3, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->extraLeftMarginWindowInset:I
    add-int/2addr v1, v3
  .line 477
    iget-object v3, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-static { v3 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->access$1000(Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;)Landroid/graphics/Rect;
    move-result-object v3
    iget v3, v3, Landroid/graphics/Rect;->right:I
    iget v4, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->extraRightMarginWindowInset:I
    add-int/2addr v3, v4
  .line 478
    iget-object v4, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-static { v4 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->access$1000(Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;)Landroid/graphics/Rect;
    move-result-object v4
    iget v4, v4, Landroid/graphics/Rect;->top:I
  .line 480
    iget v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
    if-ne v5, v2, :L6
    iget v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
    if-ne v5, v1, :L6
    iget v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
    if-ne v5, v3, :L6
    iget v5, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
    if-eq v5, v4, :L5
    goto :L6
  :L5
    const/4 v5, 0
    goto :L7
  :L6
    const/4 v5, 1
  :L7
    if-eqz v5, :L8
  .line 486
    iput v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I
  .line 487
    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I
  .line 488
    iput v3, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I
  .line 489
    iput v4, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I
  .line 490
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->requestLayout()V
  :L8
    if-nez v5, :L9
  .line 493
    iget v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->appliedBottomMarginGestureInset:I
    iget v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->extraBottomMarginGestureInset:I
    if-eq v0, v1, :L10
  :L9
  .line 494
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L10
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->shouldUpdateGestureInset()Z
    move-result v0
    if-eqz v0, :L10
  .line 496
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->bottomMarginGestureInsetRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 497
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->bottomMarginGestureInsetRunnable:Ljava/lang/Runnable;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->post(Ljava/lang/Runnable;)Z
  :L10
    return-void
.end method

.method public addCallback(Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback;)Lcom/google/android/material/snackbar/BaseTransientBottomBar;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback<",
      "TB;>;)TB;"
    }
  .end annotation
  .registers 3
    if-nez p1, :L0
    return-object p0
  :L0
  .line 707
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->callbacks:Ljava/util/List;
    if-nez v0, :L1
  .line 708
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->callbacks:Ljava/util/List;
  :L1
  .line 710
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->callbacks:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object p0
.end method

.method animateViewIn()V
  .registers 3
  .line 913
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    new-instance v1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$8;
    invoke-direct { v1, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$8;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    invoke-virtual { v0, v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public dismiss()V
  .registers 2
    const/4 v0, 3
  .line 688
    invoke-virtual { p0, v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->dispatchDismiss(I)V
    return-void
.end method

.method protected dispatchDismiss(I)V
  .registers 4
  .line 692
    invoke-static { }, Lcom/google/android/material/snackbar/SnackbarManager;->getInstance()Lcom/google/android/material/snackbar/SnackbarManager;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->managerCallback:Lcom/google/android/material/snackbar/SnackbarManager$Callback;
    invoke-virtual { v0, v1, p1 }, Lcom/google/android/material/snackbar/SnackbarManager;->dismiss(Lcom/google/android/material/snackbar/SnackbarManager$Callback;I)V
    return-void
.end method

.method public getAnchorView()Landroid/view/View;
  .registers 2
  .line 603
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->anchor:Lcom/google/android/material/snackbar/BaseTransientBottomBar$Anchor;
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Anchor;->getAnchorView()Landroid/view/View;
    move-result-object v0
  :L1
    return-object v0
.end method

.method public getAnimationMode()I
  .registers 2
  .line 581
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getAnimationMode()I
    move-result v0
    return v0
.end method

.method public getBehavior()Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;
  .registers 2
  .line 666
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->behavior:Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;
    return-object v0
.end method

.method public getContext()Landroid/content/Context;
  .registers 2
  .line 672
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->context:Landroid/content/Context;
    return-object v0
.end method

.method public getDuration()I
  .registers 2
  .line 549
    iget v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->duration:I
    return v0
.end method

.method protected getNewBehavior()Lcom/google/android/material/behavior/SwipeDismissBehavior;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/android/material/behavior/SwipeDismissBehavior<",
      "+",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 764
    new-instance v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;
    invoke-direct { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;-><init>()V
    return-object v0
.end method

.method protected getSnackbarBaseLayoutResId()I
  .registers 2
  .line 515
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->hasSnackbarStyleAttr()Z
    move-result v0
    if-eqz v0, :L0
    sget v0, Lcom/google/android/material/R$layout;->mtrl_layout_snackbar:I
    goto :L1
  :L0
    sget v0, Lcom/google/android/material/R$layout;->design_layout_snackbar:I
  :L1
    return v0
.end method

.method public getView()Landroid/view/View;
  .registers 2
  .line 678
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    return-object v0
.end method

.method protected hasSnackbarStyleAttr()Z
  .registers 5
  .line 524
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->context:Landroid/content/Context;
    sget-object v1, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->SNACKBAR_STYLE_ATTR:[I
    invoke-virtual { v0, v1 }, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;
    move-result-object v0
    const/4 v1, 0
    const/4 v2, -1
  .line 525
    invoke-virtual { v0, v1, v2 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v3
  .line 526
    invoke-virtual { v0 }, Landroid/content/res/TypedArray;->recycle()V
    if-eq v3, v2, :L0
    const/4 v1, 1
  :L0
    return v1
.end method

.method final hideView(I)V
  .registers 3
  .line 1072
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->shouldAnimate()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getVisibility()I
    move-result v0
    if-nez v0, :L0
  .line 1073
    invoke-direct { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->animateViewOut(I)V
    goto :L1
  :L0
  .line 1076
    invoke-virtual { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->onViewHidden(I)V
  :L1
    return-void
.end method

.method public isAnchorViewLayoutListenerEnabled()Z
  .registers 2
  .line 636
    iget-boolean v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->anchorViewLayoutListenerEnabled:Z
    return v0
.end method

.method public isGestureInsetBottomIgnored()Z
  .registers 2
  .line 571
    iget-boolean v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->gestureInsetBottomIgnored:Z
    return v0
.end method

.method public isShown()Z
  .registers 3
  .line 736
    invoke-static { }, Lcom/google/android/material/snackbar/SnackbarManager;->getInstance()Lcom/google/android/material/snackbar/SnackbarManager;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->managerCallback:Lcom/google/android/material/snackbar/SnackbarManager$Callback;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/snackbar/SnackbarManager;->isCurrent(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result v0
    return v0
.end method

.method public isShownOrQueued()Z
  .registers 3
  .line 744
    invoke-static { }, Lcom/google/android/material/snackbar/SnackbarManager;->getInstance()Lcom/google/android/material/snackbar/SnackbarManager;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->managerCallback:Lcom/google/android/material/snackbar/SnackbarManager$Callback;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/snackbar/SnackbarManager;->isCurrentOrNext(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)Z
    move-result v0
    return v0
.end method

.method onAttachedToWindow()V
  .registers 3
  .line 793
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L0
  .line 794
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getRootWindowInsets()Landroid/view/WindowInsets;
    move-result-object v0
    if-eqz v0, :L0
  .line 796
    invoke-virtual { v0 }, Landroid/view/WindowInsets;->getMandatorySystemGestureInsets()Landroid/graphics/Insets;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Insets;->bottom:I
    iput v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->extraBottomMarginGestureInset:I
  .line 797
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->updateMargins()V
  :L0
    return-void
.end method

.method onDetachedFromWindow()V
  .registers 3
  .line 803
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->isShownOrQueued()Z
    move-result v0
    if-eqz v0, :L0
  .line 808
    sget-object v0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->handler:Landroid/os/Handler;
    new-instance v1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$6;
    invoke-direct { v1, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$6;-><init>(Lcom/google/android/material/snackbar/BaseTransientBottomBar;)V
    invoke-virtual { v0, v1 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
  :L0
    return-void
.end method

.method onLayoutChange()V
  .registers 2
  .line 819
    iget-boolean v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->pendingShowingView:Z
    if-eqz v0, :L0
  .line 820
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->showViewImpl()V
    const/4 v0, 0
  .line 821
    iput-boolean v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->pendingShowingView:Z
  :L0
    return-void
.end method

.method onViewHidden(I)V
  .registers 4
  .line 1094
    invoke-static { }, Lcom/google/android/material/snackbar/SnackbarManager;->getInstance()Lcom/google/android/material/snackbar/SnackbarManager;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->managerCallback:Lcom/google/android/material/snackbar/SnackbarManager$Callback;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/snackbar/SnackbarManager;->onDismissed(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)V
  .line 1095
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->callbacks:Ljava/util/List;
    if-eqz v0, :L1
  .line 1098
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L1
  .line 1100
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->callbacks:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback;
    invoke-virtual { v1, p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback;->onDismissed(Ljava/lang/Object;I)V
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
  .line 1105
    iget-object p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getParent()Landroid/view/ViewParent;
    move-result-object p1
  .line 1106
    instance-of v0, p1, Landroid/view/ViewGroup;
    if-eqz v0, :L2
  .line 1107
    check-cast p1, Landroid/view/ViewGroup;
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { p1, v0 }, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
  :L2
    return-void
.end method

.method onViewShown()V
  .registers 3
  .line 1081
    invoke-static { }, Lcom/google/android/material/snackbar/SnackbarManager;->getInstance()Lcom/google/android/material/snackbar/SnackbarManager;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->managerCallback:Lcom/google/android/material/snackbar/SnackbarManager$Callback;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/snackbar/SnackbarManager;->onShown(Lcom/google/android/material/snackbar/SnackbarManager$Callback;)V
  .line 1082
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->callbacks:Ljava/util/List;
    if-eqz v0, :L1
  .line 1085
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L1
  .line 1087
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->callbacks:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback;
    invoke-virtual { v1, p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback;->onShown(Ljava/lang/Object;)V
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
    return-void
.end method

.method public removeCallback(Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback;)Lcom/google/android/material/snackbar/BaseTransientBottomBar;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/snackbar/BaseTransientBottomBar$BaseCallback<",
      "TB;>;)TB;"
    }
  .end annotation
  .registers 3
    if-nez p1, :L0
    return-object p0
  :L0
  .line 726
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->callbacks:Ljava/util/List;
    if-nez v0, :L1
    return-object p0
  :L1
  .line 730
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    return-object p0
.end method

.method public setAnchorView(I)Lcom/google/android/material/snackbar/BaseTransientBottomBar;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TB;"
    }
  .end annotation
  .registers 5
  .line 623
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->targetParent:Landroid/view/ViewGroup;
    invoke-virtual { v0, p1 }, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 627
    invoke-virtual { p0, v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->setAnchorView(Landroid/view/View;)Lcom/google/android/material/snackbar/BaseTransientBottomBar;
    move-result-object p1
    return-object p1
  :L0
  .line 625
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unable to find anchor view with id: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public setAnchorView(Landroid/view/View;)Lcom/google/android/material/snackbar/BaseTransientBottomBar;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/View;",
      ")TB;"
    }
  .end annotation
  .registers 3
  .line 609
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->anchor:Lcom/google/android/material/snackbar/BaseTransientBottomBar$Anchor;
    if-eqz v0, :L0
  .line 610
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Anchor;->unanchor()V
  :L0
    if-nez p1, :L1
    const/4 p1, 0
    goto :L2
  :L1
  .line 612
    invoke-static { p0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$Anchor;->anchor(Lcom/google/android/material/snackbar/BaseTransientBottomBar;Landroid/view/View;)Lcom/google/android/material/snackbar/BaseTransientBottomBar$Anchor;
    move-result-object p1
  :L2
    iput-object p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->anchor:Lcom/google/android/material/snackbar/BaseTransientBottomBar$Anchor;
    return-object p0
.end method

.method public setAnchorViewLayoutListenerEnabled(Z)V
  .registers 2
  .line 645
    iput-boolean p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->anchorViewLayoutListenerEnabled:Z
    return-void
.end method

.method public setAnimationMode(I)Lcom/google/android/material/snackbar/BaseTransientBottomBar;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TB;"
    }
  .end annotation
  .registers 3
  .line 592
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setAnimationMode(I)V
    return-object p0
.end method

.method public setBehavior(Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;)Lcom/google/android/material/snackbar/BaseTransientBottomBar;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;",
      ")TB;"
    }
  .end annotation
  .registers 2
  .line 656
    iput-object p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->behavior:Lcom/google/android/material/snackbar/BaseTransientBottomBar$Behavior;
    return-object p0
.end method

.method public setDuration(I)Lcom/google/android/material/snackbar/BaseTransientBottomBar;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TB;"
    }
  .end annotation
  .registers 2
  .line 538
    iput p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->duration:I
    return-object p0
.end method

.method public setGestureInsetBottomIgnored(Z)Lcom/google/android/material/snackbar/BaseTransientBottomBar;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)TB;"
    }
  .end annotation
  .registers 2
  .line 562
    iput-boolean p1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->gestureInsetBottomIgnored:Z
    return-object p0
.end method

.method shouldAnimate()Z
  .registers 3
  .line 1113
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    const/4 v1, 1
    if-nez v0, :L0
    return v1
  :L0
  .line 1118
    invoke-virtual { v0, v1 }, Landroid/view/accessibility/AccessibilityManager;->getEnabledAccessibilityServiceList(I)Ljava/util/List;
    move-result-object v0
    if-eqz v0, :L1
  .line 1119
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
    goto :L2
  :L1
    const/4 v1, 0
  :L2
    return v1
.end method

.method public show()V
  .registers 4
  .line 683
    invoke-static { }, Lcom/google/android/material/snackbar/SnackbarManager;->getInstance()Lcom/google/android/material/snackbar/SnackbarManager;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->getDuration()I
    move-result v1
    iget-object v2, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->managerCallback:Lcom/google/android/material/snackbar/SnackbarManager$Callback;
    invoke-virtual { v0, v1, v2 }, Lcom/google/android/material/snackbar/SnackbarManager;->show(ILcom/google/android/material/snackbar/SnackbarManager$Callback;)V
    return-void
.end method

.method final showView()V
  .registers 3
  .line 768
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-nez v0, :L1
  .line 769
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 771
    instance-of v1, v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    if-eqz v1, :L0
  .line 772
    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    invoke-direct { p0, v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->setUpBehavior(Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;)V
  :L0
  .line 775
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    iget-object v1, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->targetParent:Landroid/view/ViewGroup;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->addToTargetParent(Landroid/view/ViewGroup;)V
  .line 776
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->recalculateAndUpdateMargins()V
  .line 780
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    const/4 v1, 4
    invoke-virtual { v0, v1 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->setVisibility(I)V
  :L1
  .line 783
    iget-object v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->view:Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;
    invoke-virtual { v0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar$SnackbarBaseLayout;->isLaidOut()Z
    move-result v0
    if-eqz v0, :L2
  .line 784
    invoke-direct { p0 }, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->showViewImpl()V
    return-void
  :L2
    const/4 v0, 1
  .line 789
    iput-boolean v0, p0, Lcom/google/android/material/snackbar/BaseTransientBottomBar;->pendingShowingView:Z
    return-void
.end method
