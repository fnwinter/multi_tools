.class Lcom/google/android/material/timepicker/ClockHandView$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "ClockHandView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/timepicker/ClockHandView;->initRotationAnimator()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/timepicker/ClockHandView;

.method constructor <init>(Lcom/google/android/material/timepicker/ClockHandView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 148
    iput-object p1, p0, Lcom/google/android/material/timepicker/ClockHandView$1;->this$0:Lcom/google/android/material/timepicker/ClockHandView;
    invoke-direct { p0 }, Landroid/animation/AnimatorListenerAdapter;-><init>()V
    return-void
.end method

.method public onAnimationCancel(Landroid/animation/Animator;)V
  .registers 2
  .line 151
    invoke-virtual { p1 }, Landroid/animation/Animator;->end()V
    return-void
.end method
