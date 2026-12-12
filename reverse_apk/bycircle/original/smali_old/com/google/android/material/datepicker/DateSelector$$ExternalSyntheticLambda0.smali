.class public final synthetic Lcom/google/android/material/datepicker/DateSelector$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnFocusChangeListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:[Landroid/widget/EditText;

.method public synthetic constructor <init>([Landroid/widget/EditText;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/datepicker/DateSelector$$ExternalSyntheticLambda0;->f$0:[Landroid/widget/EditText;
    return-void
.end method

.method public final onFocusChange(Landroid/view/View;Z)V
  .registers 4
  .line 0
    iget-object v0, p0, Lcom/google/android/material/datepicker/DateSelector$$ExternalSyntheticLambda0;->f$0:[Landroid/widget/EditText;
    invoke-static { v0, p1, p2 }, Lcom/google/android/material/datepicker/DateSelector;->lambda$showKeyboardWithAutoHideBehavior$0([Landroid/widget/EditText;Landroid/view/View;Z)V
    return-void
.end method
