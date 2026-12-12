.class public final synthetic Lcom/google/android/material/progressindicator/DeterminateDrawable$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/progressindicator/DeterminateDrawable;

.method public synthetic constructor <init>(Lcom/google/android/material/progressindicator/DeterminateDrawable;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/progressindicator/DeterminateDrawable;
    return-void
.end method

.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 3
  .line 0
    iget-object v0, p0, Lcom/google/android/material/progressindicator/DeterminateDrawable$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/progressindicator/DeterminateDrawable;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/progressindicator/DeterminateDrawable;->lambda$maybeInitializeAmplitudeAnimator$1$com\u002dgoogle\u002dandroid\u002dmaterial\u002dprogressindicator\u002dDeterminateDrawable(Landroid/animation/ValueAnimator;)V
    return-void
.end method
