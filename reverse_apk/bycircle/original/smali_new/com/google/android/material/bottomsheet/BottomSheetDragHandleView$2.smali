.class Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "BottomSheetDragHandleView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;

.method constructor <init>(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 101
    iput-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$2;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;
    invoke-direct { p0 }, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V
    return-void
.end method

.method public onDoubleTap(Landroid/view/MotionEvent;)Z
  .registers 3
  .line 115
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$2;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;
    invoke-static { v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->access$200(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    move-result-object v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$2;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;
    invoke-static { v0 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->access$200(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->isHideable()Z
    move-result v0
    if-eqz v0, :L0
  .line 116
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$2;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;
    invoke-static { p1 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->access$200(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;
    move-result-object p1
    const/4 v0, 5
    invoke-virtual { p1, v0 }, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V
    const/4 p1, 1
    return p1
  :L0
  .line 119
    invoke-super { p0, p1 }, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDoubleTap(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
  .registers 2
  .line 105
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$2;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;
    invoke-virtual { p1 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->isClickable()Z
    move-result p1
    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
  .registers 2
  .line 110
    iget-object p1, p0, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView$2;->this$0:Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;
    invoke-static { p1 }, Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;->access$100(Lcom/google/android/material/bottomsheet/BottomSheetDragHandleView;)Z
    move-result p1
    return p1
.end method
