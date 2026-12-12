.class public final synthetic Lcom/google/android/material/slider/BaseSlider$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/slider/BaseSlider;

.method public synthetic constructor <init>(Lcom/google/android/material/slider/BaseSlider;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/slider/BaseSlider$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/slider/BaseSlider;
    return-void
.end method

.method public final onAnimationUpdate(Landroid/animation/ValueAnimator;)V
  .registers 3
  .line 0
    iget-object v0, p0, Lcom/google/android/material/slider/BaseSlider$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/slider/BaseSlider;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/slider/BaseSlider;->lambda$createLabelAnimator$1$com\u002dgoogle\u002dandroid\u002dmaterial\u002dslider\u002dBaseSlider(Landroid/animation/ValueAnimator;)V
    return-void
.end method
