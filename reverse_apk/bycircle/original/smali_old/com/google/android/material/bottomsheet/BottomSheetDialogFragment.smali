.class public Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;
.super Landroidx/appcompat/app/AppCompatDialogFragment;
.source "BottomSheetDialogFragment.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment$BottomSheetDismissCallback;
  }
.end annotation

.field private waitingForDismissAllowingStateLoss:Z

.method public constructor <init>()V
  .registers 1
  .line 45
    invoke-direct { p0 }, Landroidx/appcompat/app/AppCompatDialogFragment;-><init>()V
    return-void
.end method

.method public constructor <init>(I)V
  .registers 2
  .line 49
    invoke-direct { p0, p1 }, Landroidx/appcompat/app/AppCompatDialogFragment;-><init>(I)V
    return-void
.end method

.method static synthetic access$100(Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;)V
  .registers 1
  .line 37
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->dismissAfterAnimation()V
    return-void
.end method

.method private dismissAfterAnimation()V
  .registers 2
  .line 106
    iget-boolean v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->waitingForDismissAllowingStateLoss:Z
    if-eqz v0, :L0
  .line 107
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatDialogFragment;->dismissAllowingStateLoss()V
    goto :L1
  :L0
  .line 109
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatDialogFragment;->dismiss()V
  :L1
    return-void
.end method

.method private dismissWithAnimation(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/android/material/bottomsheet/BottomSheetBehavior<",
      "*>;Z)V"
    }
  .end annotation
  .registers 5
  .line 92
    iput-boolean p2, p0, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->waitingForDismissAllowingStateLoss:Z
  .line 94
    invoke-virtual { p1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getState()I
    move-result p2
    const/4 v0, 5
    if-ne p2, v0, :L0
  .line 95
    invoke-direct { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->dismissAfterAnimation()V
    goto :L2
  :L0
  .line 97
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->getDialog()Landroid/app/Dialog;
    move-result-object p2
    instance-of p2, p2, Lcom/google/android/material/bottomsheet/BottomSheetDialog;
    if-eqz p2, :L1
  .line 98
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->getDialog()Landroid/app/Dialog;
    move-result-object p2
    check-cast p2, Lcom/google/android/material/bottomsheet/BottomSheetDialog;
    invoke-virtual { p2 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->removeDefaultCallback()V
  :L1
  .line 100
    new-instance p2, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment$BottomSheetDismissCallback;
    const/4 v1, 0
    invoke-direct { p2, p0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment$BottomSheetDismissCallback;-><init>(Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment$1;)V
    invoke-virtual { p1, p2 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->addBottomSheetCallback(Lcom/google/android/material/bottomsheet/BottomSheetBehavior$BottomSheetCallback;)V
  .line 101
    invoke-virtual { p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V
  :L2
    return-void
.end method

.method private tryDismissWithAnimation(Z)Z
  .registers 5
  .line 77
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->getDialog()Landroid/app/Dialog;
    move-result-object v0
  .line 78
    instance-of v1, v0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;
    if-eqz v1, :L0
  .line 79
    check-cast v0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;
  .line 80
    invoke-virtual { v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getBehavior()Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    move-result-object v1
  .line 81
    invoke-virtual { v1 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isHideable()Z
    move-result v2
    if-eqz v2, :L0
    invoke-virtual { v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->getDismissWithAnimation()Z
    move-result v0
    if-eqz v0, :L0
  .line 82
    invoke-direct { p0, v1, p1 }, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->dismissWithAnimation(Lcom/google/android/material/bottomsheet/BottomSheetBehavior;Z)V
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public dismiss()V
  .registers 2
    const/4 v0, 0
  .line 60
    invoke-direct { p0, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->tryDismissWithAnimation(Z)Z
    move-result v0
    if-nez v0, :L0
  .line 61
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatDialogFragment;->dismiss()V
  :L0
    return-void
.end method

.method public dismissAllowingStateLoss()V
  .registers 2
    const/4 v0, 1
  .line 67
    invoke-direct { p0, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->tryDismissWithAnimation(Z)Z
    move-result v0
    if-nez v0, :L0
  .line 68
    invoke-super { p0 }, Landroidx/appcompat/app/AppCompatDialogFragment;->dismissAllowingStateLoss()V
  :L0
    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
  .registers 4
  .line 55
    new-instance p1, Lcom/google/android/material/bottomsheet/BottomSheetDialog;
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/google/android/material/bottomsheet/BottomSheetDialogFragment;->getTheme()I
    move-result v1
    invoke-direct { p1, v0, v1 }, Lcom/google/android/material/bottomsheet/BottomSheetDialog;-><init>(Landroid/content/Context;I)V
    return-object p1
.end method
