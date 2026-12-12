.class public Lcom/google/android/material/behavior/HideViewOnScrollBehavior;
.super Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
.source "HideViewOnScrollBehavior.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/behavior/HideViewOnScrollBehavior$OnScrollStateChangedListener;,
    Lcom/google/android/material/behavior/HideViewOnScrollBehavior$ScrollState;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<V:",
    "Landroid/view/View;",
    ">",
    "Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior<",
    "TV;>;"
  }
.end annotation

.field private final static DEFAULT_ENTER_ANIMATION_DURATION_MS:I = 225

.field private final static DEFAULT_EXIT_ANIMATION_DURATION_MS:I = 175

.field public final static EDGE_BOTTOM:I = 1

.field public final static EDGE_LEFT:I = 2

.field public final static EDGE_RIGHT:I = 0

.field private final static ENTER_ANIM_DURATION_ATTR:I = 0

.field private final static ENTER_EXIT_ANIM_EASING_ATTR:I = 0

.field private final static EXIT_ANIM_DURATION_ATTR:I = 0

.field public final static STATE_SCROLLED_IN:I = 2

.field public final static STATE_SCROLLED_OUT:I = 1

.field private accessibilityManager:Landroid/view/accessibility/AccessibilityManager;

.field private additionalHiddenOffset:I

.field private currentAnimator:Landroid/view/ViewPropertyAnimator;

.field private currentState:I

.field private disableOnTouchExploration:Z

.field private enterAnimDuration:I

.field private enterAnimInterpolator:Landroid/animation/TimeInterpolator;

.field private exitAnimDuration:I

.field private exitAnimInterpolator:Landroid/animation/TimeInterpolator;

.field private hideOnScrollViewDelegate:Lcom/google/android/material/behavior/HideViewOnScrollDelegate;

.field private final onScrollStateChangedListeners:Ljava/util/LinkedHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashSet<",
      "Lcom/google/android/material/behavior/HideViewOnScrollBehavior$OnScrollStateChangedListener;",
      ">;"
    }
  .end annotation
.end field

.field private size:I

.field private touchExplorationListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;

.field private viewEdgeOverride:Z

.method static constructor <clinit>()V
  .registers 1
  .line 91
    sget v0, Lcom/google/android/material/R$attr;->motionDurationLong2:I
    sput v0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->ENTER_ANIM_DURATION_ATTR:I
  .line 92
    sget v0, Lcom/google/android/material/R$attr;->motionDurationMedium4:I
    sput v0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->EXIT_ANIM_DURATION_ATTR:I
  .line 93
    sget v0, Lcom/google/android/material/R$attr;->motionEasingEmphasizedInterpolator:I
    sput v0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->ENTER_EXIT_ANIM_EASING_ATTR:I
    return-void
.end method

.method public constructor <init>()V
  .registers 3
  .line 143
    invoke-direct { p0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;-><init>()V
    const/4 v0, 1
  .line 68
    iput-boolean v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->disableOnTouchExploration:Z
  .line 85
    new-instance v0, Ljava/util/LinkedHashSet;
    invoke-direct { v0 }, Ljava/util/LinkedHashSet;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->onScrollStateChangedListeners:Ljava/util/LinkedHashSet;
    const/4 v0, 0
  .line 125
    iput v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->size:I
    const/4 v1, 2
  .line 137
    iput v1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->currentState:I
  .line 138
    iput v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->additionalHiddenOffset:I
  .line 141
    iput-boolean v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->viewEdgeOverride:Z
    return-void
.end method

.method public constructor <init>(I)V
  .registers 2
  .line 146
    invoke-direct { p0 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;-><init>()V
  .line 148
    invoke-virtual { p0, p1 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->setViewEdge(I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 152
    invoke-direct { p0, p1, p2 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p1, 1
  .line 68
    iput-boolean p1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->disableOnTouchExploration:Z
  .line 85
    new-instance p1, Ljava/util/LinkedHashSet;
    invoke-direct { p1 }, Ljava/util/LinkedHashSet;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->onScrollStateChangedListeners:Ljava/util/LinkedHashSet;
    const/4 p1, 0
  .line 125
    iput p1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->size:I
    const/4 p2, 2
  .line 137
    iput p2, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->currentState:I
  .line 138
    iput p1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->additionalHiddenOffset:I
  .line 141
    iput-boolean p1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->viewEdgeOverride:Z
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/behavior/HideViewOnScrollBehavior;)Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;
  .registers 1
  .line 62
    iget-object p0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->touchExplorationListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;
    return-object p0
.end method

.method static synthetic access$002(Lcom/google/android/material/behavior/HideViewOnScrollBehavior;Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;)Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;
  .registers 2
  .line 62
    iput-object p1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->touchExplorationListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;
    return-object p1
.end method

.method static synthetic access$100(Lcom/google/android/material/behavior/HideViewOnScrollBehavior;)Landroid/view/accessibility/AccessibilityManager;
  .registers 1
  .line 62
    iget-object p0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    return-object p0
.end method

.method static synthetic access$202(Lcom/google/android/material/behavior/HideViewOnScrollBehavior;Landroid/view/ViewPropertyAnimator;)Landroid/view/ViewPropertyAnimator;
  .registers 2
  .line 62
    iput-object p1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->currentAnimator:Landroid/view/ViewPropertyAnimator;
    return-object p1
.end method

.method private animateChildTo(Landroid/view/View;IJLandroid/animation/TimeInterpolator;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;IJ",
      "Landroid/animation/TimeInterpolator;",
      ")V"
    }
  .end annotation
  .registers 7
  .line 409
    iget-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->hideOnScrollViewDelegate:Lcom/google/android/material/behavior/HideViewOnScrollDelegate;
  .line 411
    invoke-virtual { v0, p1, p2 }, Lcom/google/android/material/behavior/HideViewOnScrollDelegate;->getViewTranslationAnimator(Landroid/view/View;I)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
  .line 412
    invoke-virtual { p1, p5 }, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
  .line 413
    invoke-virtual { p1, p3, p4 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    new-instance p2, Lcom/google/android/material/behavior/HideViewOnScrollBehavior$2;
    invoke-direct { p2, p0 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior$2;-><init>(Lcom/google/android/material/behavior/HideViewOnScrollBehavior;)V
  .line 414
    invoke-virtual { p1, p2 }, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->currentAnimator:Landroid/view/ViewPropertyAnimator;
    return-void
.end method

.method private disableIfTouchExplorationEnabled(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;)V"
    }
  .end annotation
  .registers 4
  .line 212
    iget-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    if-nez v0, :L0
  .line 213
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const-class v1, Landroid/view/accessibility/AccessibilityManager;
    invoke-static { v0, v1 }, Landroidx/core/content/ContextCompat;->getSystemService(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/accessibility/AccessibilityManager;
    iput-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
  :L0
  .line 216
    iget-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->touchExplorationListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;
    if-nez v0, :L1
  .line 217
    new-instance v0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0, p1 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/behavior/HideViewOnScrollBehavior;Landroid/view/View;)V
    iput-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->touchExplorationListener:Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;
  .line 223
    iget-object v1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    invoke-virtual { v1, v0 }, Landroid/view/accessibility/AccessibilityManager;->addTouchExplorationStateChangeListener(Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;)Z
  .line 224
    new-instance v0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior$1;
    invoke-direct { v0, p0 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior$1;-><init>(Lcom/google/android/material/behavior/HideViewOnScrollBehavior;)V
    invoke-virtual { p1, v0 }, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V
  :L1
    return-void
.end method

.method public static from(Landroid/view/View;)Lcom/google/android/material/behavior/HideViewOnScrollBehavior;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<V:",
      "Landroid/view/View;",
      ">(TV;)",
      "Lcom/google/android/material/behavior/HideViewOnScrollBehavior<",
      "TV;>;"
    }
  .end annotation
  .registers 2
  .line 470
    invoke-virtual { p0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p0
  .line 471
    instance-of v0, p0, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    if-eqz v0, :L1
  .line 474
    check-cast p0, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
    invoke-virtual { p0 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->getBehavior()Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
    move-result-object p0
  .line 475
    instance-of v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;
    if-eqz v0, :L0
  .line 479
    check-cast p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;
    return-object p0
  :L0
  .line 476
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "The view is not associated with HideViewOnScrollBehavior"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L1
  .line 472
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "The view is not a child of CoordinatorLayout"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private isGravityBottom(I)Z
  .registers 3
    const/16 v0, 80
    if-eq p1, v0, :L1
    const/16 v0, 81
    if-ne p1, v0, :L0
    goto :L1
  :L0
    const/4 p1, 0
    return p1
  :L1
    const/4 p1, 1
    return p1
.end method

.method private isGravityLeft(I)Z
  .registers 3
    const/4 v0, 3
    if-eq p1, v0, :L1
    const/16 v0, 19
    if-ne p1, v0, :L0
    goto :L1
  :L0
    const/4 p1, 0
    return p1
  :L1
    const/4 p1, 1
    return p1
.end method

.method private setViewEdge(Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;I)V"
    }
  .end annotation
  .registers 4
  .line 156
    iget-boolean v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->viewEdgeOverride:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 160
    invoke-virtual { p1 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;
  .line 161
    iget p1, p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout$LayoutParams;->gravity:I
  .line 163
    invoke-direct { p0, p1 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->isGravityBottom(I)Z
    move-result v0
    if-eqz v0, :L1
    const/4 p1, 1
  .line 164
    invoke-direct { p0, p1 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->setViewEdgeInternal(I)V
    return-void
  :L1
  .line 166
    invoke-static { p1, p2 }, Landroid/view/Gravity;->getAbsoluteGravity(II)I
    move-result p1
  .line 167
    invoke-direct { p0, p1 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->isGravityLeft(I)Z
    move-result p1
    if-eqz p1, :L2
    const/4 p1, 2
    goto :L3
  :L2
    const/4 p1, 0
  :L3
    invoke-direct { p0, p1 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->setViewEdgeInternal(I)V
    return-void
.end method

.method private setViewEdgeInternal(I)V
  .registers 5
  .line 177
    iget-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->hideOnScrollViewDelegate:Lcom/google/android/material/behavior/HideViewOnScrollDelegate;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Lcom/google/android/material/behavior/HideViewOnScrollDelegate;->getViewEdge()I
    move-result v0
    if-eq v0, p1, :L0
    goto :L1
  :L0
    return-void
  :L1
    if-eqz p1, :L4
    const/4 v0, 1
    if-eq p1, v0, :L3
    const/4 v0, 2
    if-ne p1, v0, :L2
  .line 186
    new-instance p1, Lcom/google/android/material/behavior/HideLeftViewOnScrollDelegate;
    invoke-direct { p1 }, Lcom/google/android/material/behavior/HideLeftViewOnScrollDelegate;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->hideOnScrollViewDelegate:Lcom/google/android/material/behavior/HideViewOnScrollDelegate;
    return-void
  :L2
  .line 189
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Invalid view edge position value: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ". Must be 0, 1 or 2."
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L3
  .line 183
    new-instance p1, Lcom/google/android/material/behavior/HideBottomViewOnScrollDelegate;
    invoke-direct { p1 }, Lcom/google/android/material/behavior/HideBottomViewOnScrollDelegate;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->hideOnScrollViewDelegate:Lcom/google/android/material/behavior/HideViewOnScrollDelegate;
    return-void
  :L4
  .line 180
    new-instance p1, Lcom/google/android/material/behavior/HideRightViewOnScrollDelegate;
    invoke-direct { p1 }, Lcom/google/android/material/behavior/HideRightViewOnScrollDelegate;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->hideOnScrollViewDelegate:Lcom/google/android/material/behavior/HideViewOnScrollDelegate;
    return-void
.end method

.method private updateCurrentState(Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;I)V"
    }
  .end annotation
  .registers 5
  .line 398
    iput p2, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->currentState:I
  .line 399
    iget-object p2, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->onScrollStateChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { p2 }, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L0
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior$OnScrollStateChangedListener;
  .line 400
    iget v1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->currentState:I
    invoke-interface { v0, p1, v1 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior$OnScrollStateChangedListener;->onStateChanged(Landroid/view/View;I)V
    goto :L0
  :L1
    return-void
.end method

.method public addOnScrollStateChangedListener(Lcom/google/android/material/behavior/HideViewOnScrollBehavior$OnScrollStateChangedListener;)V
  .registers 3
  .line 429
    iget-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->onScrollStateChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public clearOnScrollStateChangedListeners()V
  .registers 2
  .line 443
    iget-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->onScrollStateChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0 }, Ljava/util/LinkedHashSet;->clear()V
    return-void
.end method

.method public disableOnTouchExploration(Z)V
  .registers 2
  .line 450
    iput-boolean p1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->disableOnTouchExploration:Z
    return-void
.end method

.method public isDisabledOnTouchExploration()Z
  .registers 2
  .line 457
    iget-boolean v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->disableOnTouchExploration:Z
    return v0
.end method

.method public isScrolledIn()Z
  .registers 3
  .line 317
    iget v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->currentState:I
    const/4 v1, 2
    if-ne v0, v1, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public isScrolledOut()Z
  .registers 3
  .line 355
    iget v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->currentState:I
    const/4 v1, 1
    if-ne v0, v1, :L0
    return v1
  :L0
    const/4 v0, 0
    return v0
.end method

.method synthetic lambda$disableIfTouchExplorationEnabled$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dbehavior\u002dHideViewOnScrollBehavior(Landroid/view/View;Z)V
  .registers 4
  .line 219
    iget-boolean v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->disableOnTouchExploration:Z
    if-eqz v0, :L0
    if-eqz p2, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->isScrolledOut()Z
    move-result p2
    if-eqz p2, :L0
  .line 220
    invoke-virtual { p0, p1 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->slideIn(Landroid/view/View;)V
  :L0
    return-void
.end method

.method public onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;I)Z"
    }
  .end annotation
  .registers 7
  .line 245
    invoke-direct { p0, p2 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->disableIfTouchExplorationEnabled(Landroid/view/View;)V
  .line 248
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;
  .line 249
    invoke-direct { p0, p2, p3 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->setViewEdge(Landroid/view/View;I)V
  .line 251
    iget-object v1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->hideOnScrollViewDelegate:Lcom/google/android/material/behavior/HideViewOnScrollDelegate;
    invoke-virtual { v1, p2, v0 }, Lcom/google/android/material/behavior/HideViewOnScrollDelegate;->getSize(Landroid/view/View;Landroid/view/ViewGroup$MarginLayoutParams;)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->size:I
  .line 255
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->ENTER_ANIM_DURATION_ATTR:I
    const/16 v2, 225
  .line 254
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->enterAnimDuration:I
  .line 258
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->EXIT_ANIM_DURATION_ATTR:I
    const/16 v2, 175
  .line 257
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeDuration(Landroid/content/Context;II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->exitAnimDuration:I
  .line 261
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v1, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->ENTER_EXIT_ANIM_EASING_ATTR:I
    sget-object v2, Lcom/google/android/material/animation/AnimationUtils;->LINEAR_OUT_SLOW_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 260
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->enterAnimInterpolator:Landroid/animation/TimeInterpolator;
  .line 266
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    sget-object v2, Lcom/google/android/material/animation/AnimationUtils;->FAST_OUT_LINEAR_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
  .line 265
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/motion/MotionUtils;->resolveThemeInterpolator(Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Landroid/animation/TimeInterpolator;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->exitAnimInterpolator:Landroid/animation/TimeInterpolator;
  .line 269
    invoke-super { p0, p1, p2, p3 }, Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;->onLayoutChild(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;I)Z
    move-result p1
    return p1
.end method

.method public onNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;IIIII[I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "IIIII[I)V"
    }
  .end annotation
  .registers 10
    if-lez p5, :L0
  .line 309
    invoke-virtual { p0, p2 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->slideOut(Landroid/view/View;)V
    return-void
  :L0
    if-gez p5, :L1
  .line 311
    invoke-virtual { p0, p2 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->slideIn(Landroid/view/View;)V
  :L1
    return-void
.end method

.method public onStartNestedScroll(Landroidx/coordinatorlayout/widget/CoordinatorLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;II)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout;",
      "TV;",
      "Landroid/view/View;",
      "Landroid/view/View;",
      "II)Z"
    }
  .end annotation
  .registers 7
    const/4 p1, 2
    if-ne p5, p1, :L0
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public removeOnScrollStateChangedListener(Lcom/google/android/material/behavior/HideViewOnScrollBehavior$OnScrollStateChangedListener;)V
  .registers 3
  .line 438
    iget-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->onScrollStateChangedListeners:Ljava/util/LinkedHashSet;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashSet;->remove(Ljava/lang/Object;)Z
    return-void
.end method

.method public setAdditionalHiddenOffset(Landroid/view/View;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;I)V"
    }
  .end annotation
  .registers 5
  .line 279
    iput p2, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->additionalHiddenOffset:I
  .line 281
    iget v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->currentState:I
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 282
    iget-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->hideOnScrollViewDelegate:Lcom/google/android/material/behavior/HideViewOnScrollDelegate;
    iget v1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->size:I
    invoke-virtual { v0, p1, v1, p2 }, Lcom/google/android/material/behavior/HideViewOnScrollDelegate;->setAdditionalHiddenOffset(Landroid/view/View;II)V
  :L0
    return-void
.end method

.method public setViewEdge(I)V
  .registers 3
    const/4 v0, 1
  .line 172
    iput-boolean v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->viewEdgeOverride:Z
  .line 173
    invoke-direct { p0, p1 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->setViewEdgeInternal(I)V
    return-void
.end method

.method public slideIn(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;)V"
    }
  .end annotation
  .registers 3
    const/4 v0, 1
  .line 325
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->slideIn(Landroid/view/View;Z)V
    return-void
.end method

.method public slideIn(Landroid/view/View;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;Z)V"
    }
  .end annotation
  .registers 10
  .line 335
    invoke-virtual { p0 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->isScrolledIn()Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 339
    iget-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->currentAnimator:Landroid/view/ViewPropertyAnimator;
    if-eqz v0, :L1
  .line 340
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 341
    invoke-virtual { p1 }, Landroid/view/View;->clearAnimation()V
  :L1
    const/4 v0, 2
  .line 343
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->updateCurrentState(Landroid/view/View;I)V
  .line 344
    iget-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->hideOnScrollViewDelegate:Lcom/google/android/material/behavior/HideViewOnScrollDelegate;
    invoke-virtual { v0 }, Lcom/google/android/material/behavior/HideViewOnScrollDelegate;->getTargetTranslation()I
    move-result v3
    if-eqz p2, :L2
  .line 347
    iget p2, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->enterAnimDuration:I
    int-to-long v4, p2
    iget-object v6, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->enterAnimInterpolator:Landroid/animation/TimeInterpolator;
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v1 .. v6 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->animateChildTo(Landroid/view/View;IJLandroid/animation/TimeInterpolator;)V
    return-void
  :L2
    move-object v1, p0
    move-object v2, p1
  .line 349
    iget-object p1, v1, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->hideOnScrollViewDelegate:Lcom/google/android/material/behavior/HideViewOnScrollDelegate;
    invoke-virtual { p1, v2, v3 }, Lcom/google/android/material/behavior/HideViewOnScrollDelegate;->setViewTranslation(Landroid/view/View;I)V
    return-void
.end method

.method public slideOut(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;)V"
    }
  .end annotation
  .registers 3
    const/4 v0, 1
  .line 363
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->slideOut(Landroid/view/View;Z)V
    return-void
.end method

.method public slideOut(Landroid/view/View;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TV;Z)V"
    }
  .end annotation
  .registers 11
  .line 373
    invoke-virtual { p0 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->isScrolledOut()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 378
    iget-boolean v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->disableOnTouchExploration:Z
    if-eqz v0, :L2
    iget-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->accessibilityManager:Landroid/view/accessibility/AccessibilityManager;
    if-eqz v0, :L2
  .line 380
    invoke-virtual { v0 }, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z
    move-result v0
    if-eqz v0, :L2
  :L1
    return-void
  :L2
  .line 384
    iget-object v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->currentAnimator:Landroid/view/ViewPropertyAnimator;
    if-eqz v0, :L3
  .line 385
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->cancel()V
  .line 386
    invoke-virtual { p1 }, Landroid/view/View;->clearAnimation()V
  :L3
    const/4 v0, 1
  .line 388
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->updateCurrentState(Landroid/view/View;I)V
  .line 389
    iget v0, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->size:I
    iget v1, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->additionalHiddenOffset:I
    add-int v4, v0, v1
    if-eqz p2, :L4
  .line 391
    iget p2, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->exitAnimDuration:I
    int-to-long v5, p2
    iget-object v7, p0, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->exitAnimInterpolator:Landroid/animation/TimeInterpolator;
    move-object v2, p0
    move-object v3, p1
    invoke-direct/range { v2 .. v7 }, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->animateChildTo(Landroid/view/View;IJLandroid/animation/TimeInterpolator;)V
    return-void
  :L4
    move-object v2, p0
    move-object v3, p1
  .line 393
    iget-object p1, v2, Lcom/google/android/material/behavior/HideViewOnScrollBehavior;->hideOnScrollViewDelegate:Lcom/google/android/material/behavior/HideViewOnScrollDelegate;
    invoke-virtual { p1, v3, v4 }, Lcom/google/android/material/behavior/HideViewOnScrollDelegate;->setViewTranslation(Landroid/view/View;I)V
    return-void
.end method
