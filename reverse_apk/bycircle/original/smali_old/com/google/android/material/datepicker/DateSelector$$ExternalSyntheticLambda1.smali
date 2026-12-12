.class public final synthetic Lcom/google/android/material/datepicker/DateSelector$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Landroid/view/View;

.method public synthetic constructor <init>(Landroid/view/View;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/datepicker/DateSelector$$ExternalSyntheticLambda1;->f$0:Landroid/view/View;
    return-void
.end method

.method public final run()V
  .registers 2
  .line 0
    iget-object v0, p0, Lcom/google/android/material/datepicker/DateSelector$$ExternalSyntheticLambda1;->f$0:Landroid/view/View;
    invoke-static { v0 }, Lcom/google/android/material/datepicker/DateSelector;->lambda$showKeyboardWithAutoHideBehavior$1(Landroid/view/View;)V
    return-void
.end method
