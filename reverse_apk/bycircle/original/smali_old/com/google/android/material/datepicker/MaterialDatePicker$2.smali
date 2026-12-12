.class Lcom/google/android/material/datepicker/MaterialDatePicker$2;
.super Lcom/google/android/material/datepicker/OnSelectionChangedListener;
.source "MaterialDatePicker.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/datepicker/MaterialDatePicker;->startPickerFragment()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/android/material/datepicker/OnSelectionChangedListener<",
    "TS;>;"
  }
.end annotation

.field final synthetic this$0:Lcom/google/android/material/datepicker/MaterialDatePicker;

.method constructor <init>(Lcom/google/android/material/datepicker/MaterialDatePicker;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 522
    iput-object p1, p0, Lcom/google/android/material/datepicker/MaterialDatePicker$2;->this$0:Lcom/google/android/material/datepicker/MaterialDatePicker;
    invoke-direct { p0 }, Lcom/google/android/material/datepicker/OnSelectionChangedListener;-><init>()V
    return-void
.end method

.method public onIncompleteSelectionChanged()V
  .registers 3
  .line 531
    iget-object v0, p0, Lcom/google/android/material/datepicker/MaterialDatePicker$2;->this$0:Lcom/google/android/material/datepicker/MaterialDatePicker;
    invoke-static { v0 }, Lcom/google/android/material/datepicker/MaterialDatePicker;->access$100(Lcom/google/android/material/datepicker/MaterialDatePicker;)Landroid/widget/Button;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/Button;->setEnabled(Z)V
    return-void
.end method

.method public onSelectionChanged(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TS;)V"
    }
  .end annotation
  .registers 3
  .line 525
    iget-object p1, p0, Lcom/google/android/material/datepicker/MaterialDatePicker$2;->this$0:Lcom/google/android/material/datepicker/MaterialDatePicker;
    invoke-virtual { p1 }, Lcom/google/android/material/datepicker/MaterialDatePicker;->getHeaderText()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/datepicker/MaterialDatePicker;->updateHeader(Ljava/lang/String;)V
  .line 526
    iget-object p1, p0, Lcom/google/android/material/datepicker/MaterialDatePicker$2;->this$0:Lcom/google/android/material/datepicker/MaterialDatePicker;
    invoke-static { p1 }, Lcom/google/android/material/datepicker/MaterialDatePicker;->access$100(Lcom/google/android/material/datepicker/MaterialDatePicker;)Landroid/widget/Button;
    move-result-object p1
    iget-object v0, p0, Lcom/google/android/material/datepicker/MaterialDatePicker$2;->this$0:Lcom/google/android/material/datepicker/MaterialDatePicker;
    invoke-static { v0 }, Lcom/google/android/material/datepicker/MaterialDatePicker;->access$000(Lcom/google/android/material/datepicker/MaterialDatePicker;)Lcom/google/android/material/datepicker/DateSelector;
    move-result-object v0
    invoke-interface { v0 }, Lcom/google/android/material/datepicker/DateSelector;->isSelectionComplete()Z
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/widget/Button;->setEnabled(Z)V
    return-void
.end method
