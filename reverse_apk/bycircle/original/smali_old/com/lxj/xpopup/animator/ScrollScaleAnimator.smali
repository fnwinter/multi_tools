.class public Lcom/lxj/xpopup/animator/ScrollScaleAnimator;
.super Lcom/lxj/xpopup/animator/PopupAnimator;
.source "ScrollScaleAnimator.java"

.field private intEvaluator:Landroid/animation/IntEvaluator;

.field private startAlpha:F

.field private startScale:F

.field private startScrollX:I

.field private startScrollY:I

.method public constructor <init>(Landroid/view/View;ILcom/lxj/xpopup/enums/PopupAnimation;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "target",
      "animationDuration",
      "popupAnimation"
    }
  .end annotation
  .registers 4
  .line 21
    invoke-direct { p0, p1, p2, p3 }, Lcom/lxj/xpopup/animator/PopupAnimator;-><init>(Landroid/view/View;ILcom/lxj/xpopup/enums/PopupAnimation;)V
  .line 15
    new-instance p1, Landroid/animation/IntEvaluator;
    invoke-direct { p1 }, Landroid/animation/IntEvaluator;-><init>()V
    iput-object p1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->intEvaluator:Landroid/animation/IntEvaluator;
    const/4 p1, 0
  .line 17
    iput p1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startAlpha:F
  .line 18
    iput p1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScale:F
    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;)V
  .registers 1
  .line 13
    invoke-direct { p0 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->applyPivot()V
    return-void
.end method

.method static synthetic access$100(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;)I
  .registers 1
  .line 13
    iget p0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollX:I
    return p0
.end method

.method static synthetic access$200(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;)I
  .registers 1
  .line 13
    iget p0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollY:I
    return p0
.end method

.method static synthetic access$300(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;)Landroid/animation/IntEvaluator;
  .registers 1
  .line 13
    iget-object p0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->intEvaluator:Landroid/animation/IntEvaluator;
    return-object p0
.end method

.method static synthetic access$400(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;F)V
  .registers 2
  .line 13
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->doScaleAnimation(F)V
    return-void
.end method

.method private applyPivot()V
  .registers 4
  .line 39
    sget-object v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$4;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 0
    packed-switch v0, :L9
    goto/16 :L8
  :L0
  .line 90
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 91
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotY(F)V
  .line 92
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollX:I
  .line 93
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    neg-int v0, v0
    iput v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollY:I
  .line 94
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleX(F)V
  .line 95
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleY(F)V
    goto/16 :L8
  :L1
  .line 84
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 85
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotY(F)V
  .line 86
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    neg-int v0, v0
    iput v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollY:I
  .line 87
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleY(F)V
    goto/16 :L8
  :L2
  .line 76
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 77
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotY(F)V
  .line 78
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    neg-int v0, v0
    iput v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollX:I
  .line 79
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    neg-int v0, v0
    iput v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollY:I
  .line 80
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleX(F)V
  .line 81
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleY(F)V
    goto/16 :L8
  :L3
  .line 70
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 71
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotY(F)V
  .line 72
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    neg-int v0, v0
    iput v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollX:I
  .line 73
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleX(F)V
    goto/16 :L8
  :L4
  .line 62
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget-object v2, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Landroid/view/View;->setPivotX(F)V
  .line 63
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotY(F)V
  .line 64
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    neg-int v0, v0
    iput v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollX:I
  .line 65
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollY:I
  .line 66
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleX(F)V
  .line 67
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleY(F)V
    goto :L8
  :L5
  .line 56
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget-object v2, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v2
    div-int/lit8 v2, v2, 2
    int-to-float v2, v2
    invoke-virtual { v0, v2 }, Landroid/view/View;->setPivotX(F)V
  .line 57
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotY(F)V
  .line 58
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollY:I
  .line 59
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleY(F)V
    goto :L8
  :L6
  .line 48
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 49
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotY(F)V
  .line 50
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollX:I
  .line 51
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollY:I
  .line 52
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleX(F)V
  .line 53
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleY(F)V
    goto :L8
  :L7
  .line 41
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotX(F)V
  .line 42
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v1 }, Landroid/view/View;->getMeasuredHeight()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPivotY(F)V
  .line 43
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getMeasuredWidth()I
    move-result v0
    iput v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollX:I
    const/4 v0, 0
  .line 44
    iput v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScrollY:I
  .line 45
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startScale:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setScaleX(F)V
  :L8
    return-void
  :L9
  .packed-switch 1
    :L7
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method

.method private doScaleAnimation(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fraction"
    }
  .end annotation
  .registers 4
  .line 124
    sget-object v0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$4;->$SwitchMap$com$lxj$xpopup$enums$PopupAnimation:[I
    iget-object v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->popupAnimation:Lcom/lxj/xpopup/enums/PopupAnimation;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/enums/PopupAnimation;->ordinal()I
    move-result v1
    aget v0, v0, v1
    packed-switch v0, :L4
    goto :L3
  :L0
  .line 131
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setScaleY(F)V
    goto :L3
  :L1
  .line 137
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setScaleX(F)V
  .line 138
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setScaleY(F)V
    goto :L3
  :L2
  .line 127
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    invoke-virtual { v0, p1 }, Landroid/view/View;->setScaleX(F)V
  :L3
    return-void
  :L4
  .packed-switch 1
    :L2
    :L1
    :L0
    :L1
    :L2
    :L1
    :L0
    :L1
  .end packed-switch
.end method

.method public animateDismiss()V
  .registers 4
  .line 145
    iget-boolean v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->animating:Z
    if-eqz v0, :L0
    return-void
  :L0
    const/4 v0, 2
  .line 146
    new-array v0, v0, [F
    fill-array-data v0, :L1
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 147
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->observerAnimator(Landroid/animation/ValueAnimator;)Landroid/animation/ValueAnimator;
  .line 148
    new-instance v1, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$3;
    invoke-direct { v1, p0 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$3;-><init>(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;)V
    invoke-virtual { v0, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 158
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->animationDuration:I
    int-to-long v1, v1
    invoke-virtual { v0, v1, v2 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
    move-result-object v1
    new-instance v2, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;
    invoke-direct { v2 }, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V
  .line 159
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 160
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->start()V
    return-void
  :L1
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method

.method public animateShow()V
  .registers 3
  .line 102
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    new-instance v1, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$2;
    invoke-direct { v1, p0 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$2;-><init>(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public initAnimator()V
  .registers 3
  .line 26
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    iget v1, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->startAlpha:F
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 28
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ScrollScaleAnimator;->targetView:Landroid/view/View;
    new-instance v1, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$1;
    invoke-direct { v1, p0 }, Lcom/lxj/xpopup/animator/ScrollScaleAnimator$1;-><init>(Lcom/lxj/xpopup/animator/ScrollScaleAnimator;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    return-void
.end method
