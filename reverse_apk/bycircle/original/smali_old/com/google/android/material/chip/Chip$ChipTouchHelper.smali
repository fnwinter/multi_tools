.class Lcom/google/android/material/chip/Chip$ChipTouchHelper;
.super Landroidx/customview/widget/ExploreByTouchHelper;
.source "Chip.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/chip/Chip;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "ChipTouchHelper"
.end annotation

.field final synthetic this$0:Lcom/google/android/material/chip/Chip;

.method constructor <init>(Lcom/google/android/material/chip/Chip;Lcom/google/android/material/chip/Chip;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112,
      0
    }
    names = {
      null,
      null
    }
  .end annotation
  .registers 3
  .line 962
    iput-object p1, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
  .line 963
    invoke-direct { p0, p2 }, Landroidx/customview/widget/ExploreByTouchHelper;-><init>(Landroid/view/View;)V
    return-void
.end method

.method protected getVirtualViewAt(FF)I
  .registers 4
  .line 968
    iget-object v0, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-static { v0 }, Lcom/google/android/material/chip/Chip;->access$100(Lcom/google/android/material/chip/Chip;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-static { v0 }, Lcom/google/android/material/chip/Chip;->access$200(Lcom/google/android/material/chip/Chip;)Landroid/graphics/RectF;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Landroid/graphics/RectF;->contains(FF)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method protected getVisibleVirtualViews(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 975
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-interface { p1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 976
    iget-object v0, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-static { v0 }, Lcom/google/android/material/chip/Chip;->access$100(Lcom/google/android/material/chip/Chip;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-virtual { v0 }, Lcom/google/android/material/chip/Chip;->isCloseIconVisible()Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-static { v0 }, Lcom/google/android/material/chip/Chip;->access$300(Lcom/google/android/material/chip/Chip;)Landroid/view/View$OnClickListener;
    move-result-object v0
    if-eqz v0, :L0
    const/4 v0, 1
  .line 977
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-interface { p1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L0
    return-void
.end method

.method protected onPerformActionForVirtualView(IILandroid/os/Bundle;)Z
  .registers 4
    const/16 p3, 16
    if-ne p2, p3, :L1
    if-nez p1, :L0
  .line 1038
    iget-object p1, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-virtual { p1 }, Lcom/google/android/material/chip/Chip;->performClick()Z
    move-result p1
    return p1
  :L0
    const/4 p2, 1
    if-ne p1, p2, :L1
  .line 1040
    iget-object p1, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-virtual { p1 }, Lcom/google/android/material/chip/Chip;->performCloseIconClick()Z
    move-result p1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method

.method protected onPopulateNodeForHost(Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .registers 3
  .line 1020
    iget-object v0, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-virtual { v0 }, Lcom/google/android/material/chip/Chip;->isCheckable()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setCheckable(Z)V
  .line 1021
    iget-object v0, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-virtual { v0 }, Lcom/google/android/material/chip/Chip;->isClickable()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setClickable(Z)V
  .line 1022
    iget-object v0, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-virtual { v0 }, Lcom/google/android/material/chip/Chip;->getAccessibilityClassName()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setClassName(Ljava/lang/CharSequence;)V
  .line 1023
    iget-object v0, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-virtual { v0 }, Lcom/google/android/material/chip/Chip;->getText()Ljava/lang/CharSequence;
    move-result-object v0
  .line 1025
    invoke-virtual { p1, v0 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method protected onPopulateNodeForVirtualView(ILandroidx/core/view/accessibility/AccessibilityNodeInfoCompat;)V
  .registers 7
    const/4 v0, 1
  .line 994
    const-string v1, ""
    if-ne p1, v0, :L3
  .line 995
    iget-object p1, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-virtual { p1 }, Lcom/google/android/material/chip/Chip;->getCloseIconContentDescription()Ljava/lang/CharSequence;
    move-result-object p1
    if-eqz p1, :L0
  .line 997
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setContentDescription(Ljava/lang/CharSequence;)V
    goto :L2
  :L0
  .line 999
    iget-object p1, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-virtual { p1 }, Lcom/google/android/material/chip/Chip;->getText()Ljava/lang/CharSequence;
    move-result-object p1
  .line 1000
    iget-object v0, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
  .line 1001
    invoke-virtual { v0 }, Lcom/google/android/material/chip/Chip;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v2, Lcom/google/android/material/R$string;->mtrl_chip_close_icon_content_description:I
  .line 1004
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :L1
    move-object v1, p1
  :L1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object p1
  .line 1002
    invoke-virtual { v0, v2, p1 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
  .line 1005
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p1
  .line 1000
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setContentDescription(Ljava/lang/CharSequence;)V
  :L2
  .line 1007
    iget-object p1, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-static { p1 }, Lcom/google/android/material/chip/Chip;->access$500(Lcom/google/android/material/chip/Chip;)Landroid/graphics/Rect;
    move-result-object p1
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setBoundsInParent(Landroid/graphics/Rect;)V
  .line 1008
    sget-object p1, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;->ACTION_CLICK:Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->addAction(Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat$AccessibilityActionCompat;)V
  .line 1009
    iget-object p1, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-virtual { p1 }, Lcom/google/android/material/chip/Chip;->isEnabled()Z
    move-result p1
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setEnabled(Z)V
  .line 1011
    const-class p1, Landroid/widget/Button;
    invoke-virtual { p1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setClassName(Ljava/lang/CharSequence;)V
    goto :L4
  :L3
  .line 1013
    invoke-virtual { p2, v1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setContentDescription(Ljava/lang/CharSequence;)V
  .line 1014
    invoke-static { }, Lcom/google/android/material/chip/Chip;->access$600()Landroid/graphics/Rect;
    move-result-object p1
    invoke-virtual { p2, p1 }, Landroidx/core/view/accessibility/AccessibilityNodeInfoCompat;->setBoundsInParent(Landroid/graphics/Rect;)V
  :L4
    return-void
.end method

.method protected onVirtualViewKeyboardFocusChanged(IZ)V
  .registers 4
    const/4 v0, 1
    if-ne p1, v0, :L0
  .line 984
    iget-object p1, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-static { p1, p2 }, Lcom/google/android/material/chip/Chip;->access$402(Lcom/google/android/material/chip/Chip;Z)Z
  :L0
  .line 986
    iget-object p1, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-static { p1 }, Lcom/google/android/material/chip/Chip;->access$000(Lcom/google/android/material/chip/Chip;)Lcom/google/android/material/chip/ChipDrawable;
    move-result-object p1
    iget-object p2, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-static { p2 }, Lcom/google/android/material/chip/Chip;->access$400(Lcom/google/android/material/chip/Chip;)Z
    move-result p2
    invoke-virtual { p1, p2 }, Lcom/google/android/material/chip/ChipDrawable;->refreshCloseIconFocus(Z)Z
    move-result p1
    if-eqz p1, :L1
  .line 987
    iget-object p1, p0, Lcom/google/android/material/chip/Chip$ChipTouchHelper;->this$0:Lcom/google/android/material/chip/Chip;
    invoke-virtual { p1 }, Lcom/google/android/material/chip/Chip;->refreshDrawableState()V
  :L1
    return-void
.end method
