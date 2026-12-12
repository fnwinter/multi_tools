.class Lcom/google/android/material/timepicker/TimePickerView$3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "TimePickerView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/timepicker/TimePickerView;->setupDoubleTap()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/timepicker/TimePickerView;

.field final synthetic val$gestureDetector:Landroid/view/GestureDetector;

.method constructor <init>(Lcom/google/android/material/timepicker/TimePickerView;Landroid/view/GestureDetector;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      null,
      null
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 149
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView$3;->this$0:Lcom/google/android/material/timepicker/TimePickerView;
    iput-object p2, p0, Lcom/google/android/material/timepicker/TimePickerView$3;->val$gestureDetector:Landroid/view/GestureDetector;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 3
  .line 152
    check-cast p1, Landroid/widget/Checkable;
    invoke-interface { p1 }, Landroid/widget/Checkable;->isChecked()Z
    move-result p1
    if-eqz p1, :L0
  .line 153
    iget-object p1, p0, Lcom/google/android/material/timepicker/TimePickerView$3;->val$gestureDetector:Landroid/view/GestureDetector;
    invoke-virtual { p1, p2 }, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method
