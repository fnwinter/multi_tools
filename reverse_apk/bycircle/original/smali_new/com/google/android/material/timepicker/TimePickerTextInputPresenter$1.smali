.class Lcom/google/android/material/timepicker/TimePickerTextInputPresenter$1;
.super Lcom/google/android/material/internal/TextWatcherAdapter;
.source "TimePickerTextInputPresenter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/timepicker/TimePickerTextInputPresenter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/google/android/material/timepicker/TimePickerTextInputPresenter;

.method constructor <init>(Lcom/google/android/material/timepicker/TimePickerTextInputPresenter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 50
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerTextInputPresenter$1;->this$0:Lcom/google/android/material/timepicker/TimePickerTextInputPresenter;
    invoke-direct { p0 }, Lcom/google/android/material/internal/TextWatcherAdapter;-><init>()V
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
  .catch Ljava/lang/NumberFormatException; { :L0 .. :L2 } :L2
  .registers 3
  :L0
  .line 54
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
  .line 55
    iget-object p1, p0, Lcom/google/android/material/timepicker/TimePickerTextInputPresenter$1;->this$0:Lcom/google/android/material/timepicker/TimePickerTextInputPresenter;
    invoke-static { p1 }, Lcom/google/android/material/timepicker/TimePickerTextInputPresenter;->access$000(Lcom/google/android/material/timepicker/TimePickerTextInputPresenter;)Lcom/google/android/material/timepicker/TimeModel;
    move-result-object p1
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/google/android/material/timepicker/TimeModel;->setMinute(I)V
    return-void
  :L1
  .line 58
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
  .line 59
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerTextInputPresenter$1;->this$0:Lcom/google/android/material/timepicker/TimePickerTextInputPresenter;
    invoke-static { v0 }, Lcom/google/android/material/timepicker/TimePickerTextInputPresenter;->access$000(Lcom/google/android/material/timepicker/TimePickerTextInputPresenter;)Lcom/google/android/material/timepicker/TimeModel;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/google/android/material/timepicker/TimeModel;->setMinute(I)V
  :L2
    return-void
.end method
