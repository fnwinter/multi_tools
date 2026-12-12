.class public abstract Lcom/google/android/material/transformation/ExpandableTransformationBehavior;
.super Lcom/google/android/material/transformation/ExpandableBehavior;
.source "ExpandableTransformationBehavior.java"

.annotation runtime Ljava/lang/Deprecated;
.end annotation

.field private currentAnimation:Landroid/animation/AnimatorSet;

.method public constructor <init>()V
  .registers 1
  .line 46
    invoke-direct { p0 }, Lcom/google/android/material/transformation/ExpandableBehavior;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 49
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/transformation/ExpandableBehavior;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method static synthetic access$002(Lcom/google/android/material/transformation/ExpandableTransformationBehavior;Landroid/animation/AnimatorSet;)Landroid/animation/AnimatorSet;
  .registers 2
  .line 42
    iput-object p1, p0, Lcom/google/android/material/transformation/ExpandableTransformationBehavior;->currentAnimation:Landroid/animation/AnimatorSet;
    return-object p1
.end method

.method protected abstract onCreateExpandedStateChangeAnimation(Landroid/view/View;Landroid/view/View;ZZ)Landroid/animation/AnimatorSet;
.end method

.method protected onExpandedStateChange(Landroid/view/View;Landroid/view/View;ZZ)Z
  .registers 8
  .line 75
    iget-object v0, p0, Lcom/google/android/material/transformation/ExpandableTransformationBehavior;->currentAnimation:Landroid/animation/AnimatorSet;
    const/4 v1, 1
    if-eqz v0, :L0
    move v2, v1
    goto :L1
  :L0
    const/4 v2, 0
  :L1
    if-eqz v2, :L2
  .line 77
    invoke-virtual { v0 }, Landroid/animation/AnimatorSet;->cancel()V
  :L2
  .line 81
    invoke-virtual { p0, p1, p2, p3, v2 }, Lcom/google/android/material/transformation/ExpandableTransformationBehavior;->onCreateExpandedStateChangeAnimation(Landroid/view/View;Landroid/view/View;ZZ)Landroid/animation/AnimatorSet;
    move-result-object p1
    iput-object p1, p0, Lcom/google/android/material/transformation/ExpandableTransformationBehavior;->currentAnimation:Landroid/animation/AnimatorSet;
  .line 82
    new-instance p2, Lcom/google/android/material/transformation/ExpandableTransformationBehavior$1;
    invoke-direct { p2, p0 }, Lcom/google/android/material/transformation/ExpandableTransformationBehavior$1;-><init>(Lcom/google/android/material/transformation/ExpandableTransformationBehavior;)V
    invoke-virtual { p1, p2 }, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 90
    iget-object p1, p0, Lcom/google/android/material/transformation/ExpandableTransformationBehavior;->currentAnimation:Landroid/animation/AnimatorSet;
    invoke-virtual { p1 }, Landroid/animation/AnimatorSet;->start()V
    if-nez p4, :L3
  .line 94
    iget-object p1, p0, Lcom/google/android/material/transformation/ExpandableTransformationBehavior;->currentAnimation:Landroid/animation/AnimatorSet;
    invoke-virtual { p1 }, Landroid/animation/AnimatorSet;->end()V
  :L3
    return v1
.end method
