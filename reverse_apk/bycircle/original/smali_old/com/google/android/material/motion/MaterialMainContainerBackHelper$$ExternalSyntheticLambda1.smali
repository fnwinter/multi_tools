.class public final synthetic Lcom/google/android/material/motion/MaterialMainContainerBackHelper$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/internal/ClippableRoundedCornerLayout;

.method public synthetic constructor <init>(Lcom/google/android/material/internal/ClippableRoundedCornerLayout;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/motion/MaterialMainContainerBackHelper$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/material/internal/ClippableRoundedCornerLayout;
    return-void
.end method

.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 3
  .line 0
    iget-object v0, p0, Lcom/google/android/material/motion/MaterialMainContainerBackHelper$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/material/internal/ClippableRoundedCornerLayout;
    invoke-static { v0, p1 }, Lcom/google/android/material/motion/MaterialMainContainerBackHelper;->lambda$createCornerAnimator$1(Lcom/google/android/material/internal/ClippableRoundedCornerLayout;Landroid/animation/ValueAnimator;)V
    return-void
.end method
