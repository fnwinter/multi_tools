.class abstract Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;
.super Ljava/lang/Object;
.source "IndeterminateAnimatorDelegate.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Landroid/animation/Animator;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field protected final activeIndicators:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;",
      ">;"
    }
  .end annotation
.end field

.field protected drawable:Lcom/google/android/material/progressindicator/IndeterminateDrawable;

.method protected constructor <init>(I)V
  .registers 5
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 43
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;->activeIndicators:Ljava/util/List;
    const/4 v0, 0
  :L0
    if-ge v0, p1, :L1
  .line 45
    iget-object v1, p0, Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;->activeIndicators:Ljava/util/List;
    new-instance v2, Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;
    invoke-direct { v2 }, Lcom/google/android/material/progressindicator/DrawingDelegate$ActiveIndicator;-><init>()V
    invoke-interface { v1, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return-void
.end method

.method abstract cancelAnimatorImmediately()V
.end method

.method protected getFractionInRange(III)F
  .registers 4
    sub-int/2addr p1, p2
    int-to-float p1, p1
    int-to-float p2, p3
    div-float/2addr p1, p2
    const/4 p2, 0
    const/high16 p3, 16256
  .line 56
    invoke-static { p1, p2, p3 }, Landroidx/core/math/MathUtils;->clamp(FFF)F
    move-result p1
    return p1
.end method

.method public abstract invalidateSpecValues()V
.end method

.method public abstract registerAnimatorsCompleteCallback(Landroidx/vectordrawable/graphics/drawable/Animatable2Compat$AnimationCallback;)V
.end method

.method protected registerDrawable(Lcom/google/android/material/progressindicator/IndeterminateDrawable;)V
  .registers 2
  .line 51
    iput-object p1, p0, Lcom/google/android/material/progressindicator/IndeterminateAnimatorDelegate;->drawable:Lcom/google/android/material/progressindicator/IndeterminateDrawable;
    return-void
.end method

.method abstract requestCancelAnimatorAfterCurrentCycle()V
.end method

.method abstract resetPropertiesForNewStart()V
.end method

.method abstract setAnimationFraction(F)V
.end method

.method abstract startAnimator()V
.end method

.method public abstract unregisterAnimatorsCompleteCallback()V
.end method
