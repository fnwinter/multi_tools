.class Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;
.super Ljava/lang/Object;
.implements Landroid/widget/TextView$OnEditorActionListener;
.implements Landroid/view/View$OnKeyListener;
.source "TimePickerTextInputKeyController.java"

.field private final hourLayoutComboView:Lcom/google/android/material/timepicker/ChipTextInputComboView;

.field private keyListenerRunning:Z

.field private final minuteLayoutComboView:Lcom/google/android/material/timepicker/ChipTextInputComboView;

.field private final time:Lcom/google/android/material/timepicker/TimeModel;

.method constructor <init>(Lcom/google/android/material/timepicker/ChipTextInputComboView;Lcom/google/android/material/timepicker/ChipTextInputComboView;Lcom/google/android/material/timepicker/TimeModel;)V
  .registers 5
  .line 52
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 47
    iput-boolean v0, p0, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->keyListenerRunning:Z
  .line 53
    iput-object p1, p0, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->hourLayoutComboView:Lcom/google/android/material/timepicker/ChipTextInputComboView;
  .line 54
    iput-object p2, p0, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->minuteLayoutComboView:Lcom/google/android/material/timepicker/ChipTextInputComboView;
  .line 55
    iput-object p3, p0, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->time:Lcom/google/android/material/timepicker/TimeModel;
    return-void
.end method

.method private clearPrefilledText(Landroid/widget/EditText;)V
  .registers 4
  .line 149
    invoke-virtual { p1 }, Landroid/widget/EditText;->getSelectionStart()I
    move-result v0
    if-nez v0, :L0
    invoke-virtual { p1 }, Landroid/widget/EditText;->length()I
    move-result v0
    const/4 v1, 2
    if-ne v0, v1, :L0
  .line 150
    invoke-virtual { p1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p1
    invoke-interface { p1 }, Landroid/text/Editable;->clear()V
  :L0
    return-void
.end method

.method private moveSelection(I)V
  .registers 6
  .line 74
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->minuteLayoutComboView:Lcom/google/android/material/timepicker/ChipTextInputComboView;
    const/16 v1, 12
    const/4 v2, 1
    const/4 v3, 0
    if-ne p1, v1, :L0
    move v1, v2
    goto :L1
  :L0
    move v1, v3
  :L1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/timepicker/ChipTextInputComboView;->setChecked(Z)V
  .line 75
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->hourLayoutComboView:Lcom/google/android/material/timepicker/ChipTextInputComboView;
    const/16 v1, 10
    if-ne p1, v1, :L2
    goto :L3
  :L2
    move v2, v3
  :L3
    invoke-virtual { v0, v2 }, Lcom/google/android/material/timepicker/ChipTextInputComboView;->setChecked(Z)V
  .line 76
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->time:Lcom/google/android/material/timepicker/TimeModel;
    iput p1, v0, Lcom/google/android/material/timepicker/TimeModel;->selection:I
    return-void
.end method

.method private onHourKeyPress(ILandroid/view/KeyEvent;Landroid/widget/EditText;)Z
  .registers 10
  .line 123
    invoke-virtual { p3 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
    const/16 v2, 16
    const/4 v3, 7
    if-lt p1, v3, :L1
    if-gt p1, v2, :L1
  .line 132
    invoke-virtual { p2 }, Landroid/view/KeyEvent;->getAction()I
    move-result p2
    const/4 v4, 1
    if-ne p2, v4, :L1
  .line 133
    invoke-virtual { p3 }, Landroid/widget/EditText;->getSelectionStart()I
    move-result p2
    const/4 v5, 2
    if-ne p2, v5, :L1
  .line 134
    invoke-interface { v0 }, Landroid/text/Editable;->length()I
    move-result p2
    if-ne p2, v5, :L1
    const/16 p1, 12
  .line 136
    invoke-direct { p0, p1 }, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->moveSelection(I)V
    return v4
  :L1
    if-lt p1, v3, :L2
    if-gt p1, v2, :L2
  .line 141
    invoke-direct { p0, p3 }, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->clearPrefilledText(Landroid/widget/EditText;)V
  :L2
    return v1
.end method

.method private onMinuteKeyPress(ILandroid/view/KeyEvent;Landroid/widget/EditText;)Z
  .registers 5
    const/16 v0, 67
    if-ne p1, v0, :L0
  .line 108
    invoke-virtual { p2 }, Landroid/view/KeyEvent;->getAction()I
    move-result p2
    if-nez p2, :L0
  .line 109
    invoke-virtual { p3 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object p2
    invoke-static { p2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result p2
    if-eqz p2, :L0
    const/16 p1, 10
  .line 111
    invoke-direct { p0, p1 }, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->moveSelection(I)V
    const/4 p1, 1
    return p1
  :L0
    const/4 p2, 7
    if-lt p1, p2, :L1
    const/16 p2, 16
    if-gt p1, p2, :L1
  .line 116
    invoke-direct { p0, p3 }, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->clearPrefilledText(Landroid/widget/EditText;)V
  :L1
    const/4 p1, 0
    return p1
.end method

.method public bind()V
  .registers 4
  .line 60
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->hourLayoutComboView:Lcom/google/android/material/timepicker/ChipTextInputComboView;
    invoke-virtual { v0 }, Lcom/google/android/material/timepicker/ChipTextInputComboView;->getTextInput()Lcom/google/android/material/textfield/TextInputLayout;
    move-result-object v0
  .line 61
    iget-object v1, p0, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->minuteLayoutComboView:Lcom/google/android/material/timepicker/ChipTextInputComboView;
    invoke-virtual { v1 }, Lcom/google/android/material/timepicker/ChipTextInputComboView;->getTextInput()Lcom/google/android/material/textfield/TextInputLayout;
    move-result-object v1
  .line 62
    invoke-virtual { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;
    move-result-object v0
  .line 63
    invoke-virtual { v1 }, Lcom/google/android/material/textfield/TextInputLayout;->getEditText()Landroid/widget/EditText;
    move-result-object v1
    const v2, 268435461
  .line 65
    invoke-virtual { v0, v2 }, Landroid/widget/EditText;->setImeOptions(I)V
    const v2, 268435462
  .line 66
    invoke-virtual { v1, v2 }, Landroid/widget/EditText;->setImeOptions(I)V
  .line 68
    invoke-virtual { v0, p0 }, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V
  .line 69
    invoke-virtual { v0, p0 }, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V
  .line 70
    invoke-virtual { v1, p0 }, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V
    return-void
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
  .registers 4
    const/4 p1, 5
    if-ne p2, p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    if-eqz p1, :L2
    const/16 p2, 12
  .line 83
    invoke-direct { p0, p2 }, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->moveSelection(I)V
  :L2
    return p1
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
  .registers 7
  .line 91
    iget-boolean v0, p0, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->keyListenerRunning:Z
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
    const/4 v0, 1
  .line 95
    iput-boolean v0, p0, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->keyListenerRunning:Z
  .line 96
    check-cast p1, Landroid/widget/EditText;
  .line 98
    iget-object v0, p0, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->time:Lcom/google/android/material/timepicker/TimeModel;
    iget v0, v0, Lcom/google/android/material/timepicker/TimeModel;->selection:I
    const/16 v2, 12
    if-ne v0, v2, :L1
  .line 99
    invoke-direct { p0, p2, p3, p1 }, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->onMinuteKeyPress(ILandroid/view/KeyEvent;Landroid/widget/EditText;)Z
    move-result p1
    goto :L2
  :L1
  .line 100
    invoke-direct { p0, p2, p3, p1 }, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->onHourKeyPress(ILandroid/view/KeyEvent;Landroid/widget/EditText;)Z
    move-result p1
  :L2
  .line 101
    iput-boolean v1, p0, Lcom/google/android/material/timepicker/TimePickerTextInputKeyController;->keyListenerRunning:Z
    return p1
.end method
