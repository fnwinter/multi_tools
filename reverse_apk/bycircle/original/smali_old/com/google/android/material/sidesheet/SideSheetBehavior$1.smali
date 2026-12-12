.class Lcom/google/android/material/sidesheet/SideSheetBehavior$1;
.super Landroidx/customview/widget/ViewDragHelper$Callback;
.source "SideSheetBehavior.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/sidesheet/SideSheetBehavior;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;

.method constructor <init>(Lcom/google/android/material/sidesheet/SideSheetBehavior;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 791
    iput-object p1, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
    invoke-direct { p0 }, Landroidx/customview/widget/ViewDragHelper$Callback;-><init>()V
    return-void
.end method

.method public clampViewPositionHorizontal(Landroid/view/View;II)I
  .registers 4
  .line 839
    iget-object p1, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
  .line 841
    invoke-static { p1 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->access$200(Lcom/google/android/material/sidesheet/SideSheetBehavior;)Lcom/google/android/material/sidesheet/SheetDelegate;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/android/material/sidesheet/SheetDelegate;->getMinViewPositionHorizontal()I
    move-result p1
    iget-object p3, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
  .line 842
    invoke-static { p3 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->access$200(Lcom/google/android/material/sidesheet/SideSheetBehavior;)Lcom/google/android/material/sidesheet/SheetDelegate;
    move-result-object p3
    invoke-virtual { p3 }, Lcom/google/android/material/sidesheet/SheetDelegate;->getMaxViewPositionHorizontal()I
    move-result p3
  .line 839
    invoke-static { p2, p1, p3 }, Landroidx/core/math/MathUtils;->clamp(III)I
    move-result p1
    return p1
.end method

.method public clampViewPositionVertical(Landroid/view/View;II)I
  .registers 4
  .line 834
    invoke-virtual { p1 }, Landroid/view/View;->getTop()I
    move-result p1
    return p1
.end method

.method public getViewHorizontalDragRange(Landroid/view/View;)I
  .registers 3
  .line 847
    iget-object p1, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
    invoke-static { p1 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->access$700(Lcom/google/android/material/sidesheet/SideSheetBehavior;)I
    move-result p1
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
    invoke-virtual { v0 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->getInnerMargin()I
    move-result v0
    add-int/2addr p1, v0
    return p1
.end method

.method public onViewDragStateChanged(I)V
  .registers 3
    const/4 v0, 1
    if-ne p1, v0, :L0
  .line 820
    iget-object p1, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
    invoke-static { p1 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->access$400(Lcom/google/android/material/sidesheet/SideSheetBehavior;)Z
    move-result p1
    if-eqz p1, :L0
  .line 821
    iget-object p1, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->setStateInternal(I)V
  :L0
    return-void
.end method

.method public onViewPositionChanged(Landroid/view/View;IIII)V
  .registers 8
  .line 804
    iget-object p3, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
    invoke-virtual { p3 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->getCoplanarSiblingView()Landroid/view/View;
    move-result-object p3
    if-eqz p3, :L0
  .line 807
    invoke-virtual { p3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p4
    check-cast p4, Landroid/view/ViewGroup$MarginLayoutParams;
    if-eqz p4, :L0
  .line 809
    iget-object p5, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
    invoke-static { p5 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->access$200(Lcom/google/android/material/sidesheet/SideSheetBehavior;)Lcom/google/android/material/sidesheet/SheetDelegate;
    move-result-object p5
  .line 810
    invoke-virtual { p1 }, Landroid/view/View;->getLeft()I
    move-result v0
    invoke-virtual { p1 }, Landroid/view/View;->getRight()I
    move-result v1
  .line 809
    invoke-virtual { p5, p4, v0, v1 }, Lcom/google/android/material/sidesheet/SheetDelegate;->updateCoplanarSiblingLayoutParams(Landroid/view/ViewGroup$MarginLayoutParams;II)V
  .line 811
    invoke-virtual { p3, p4 }, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L0
  .line 815
    iget-object p3, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
    invoke-static { p3, p1, p2 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->access$300(Lcom/google/android/material/sidesheet/SideSheetBehavior;Landroid/view/View;I)V
    return-void
.end method

.method public onViewReleased(Landroid/view/View;FF)V
  .registers 5
  .line 828
    iget-object v0, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
    invoke-static { v0, p1, p2, p3 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->access$500(Lcom/google/android/material/sidesheet/SideSheetBehavior;Landroid/view/View;FF)I
    move-result p2
  .line 829
    iget-object p3, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
    invoke-virtual { p3 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->shouldSkipSmoothAnimation()Z
    move-result v0
    invoke-static { p3, p1, p2, v0 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->access$600(Lcom/google/android/material/sidesheet/SideSheetBehavior;Landroid/view/View;IZ)V
    return-void
.end method

.method public tryCaptureView(Landroid/view/View;I)Z
  .registers 5
  .line 795
    iget-object p2, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
    invoke-static { p2 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->access$000(Lcom/google/android/material/sidesheet/SideSheetBehavior;)I
    move-result p2
    const/4 v0, 0
    const/4 v1, 1
    if-ne p2, v1, :L0
    return v0
  :L0
  .line 798
    iget-object p2, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
    invoke-static { p2 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->access$100(Lcom/google/android/material/sidesheet/SideSheetBehavior;)Ljava/lang/ref/WeakReference;
    move-result-object p2
    if-eqz p2, :L1
    iget-object p2, p0, Lcom/google/android/material/sidesheet/SideSheetBehavior$1;->this$0:Lcom/google/android/material/sidesheet/SideSheetBehavior;
    invoke-static { p2 }, Lcom/google/android/material/sidesheet/SideSheetBehavior;->access$100(Lcom/google/android/material/sidesheet/SideSheetBehavior;)Ljava/lang/ref/WeakReference;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object p2
    if-ne p2, p1, :L1
    move v0, v1
  :L1
    return v0
.end method
