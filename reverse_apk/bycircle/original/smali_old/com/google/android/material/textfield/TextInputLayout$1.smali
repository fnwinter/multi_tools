.class Lcom/google/android/material/textfield/TextInputLayout$1;
.super Ljava/lang/Object;
.implements Landroid/text/TextWatcher;
.source "TextInputLayout.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/android/material/textfield/TextInputLayout;->setEditText(Landroid/widget/EditText;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field previousLineCount:I

.field final synthetic this$0:Lcom/google/android/material/textfield/TextInputLayout;

.field final synthetic val$editText:Landroid/widget/EditText;

.method constructor <init>(Lcom/google/android/material/textfield/TextInputLayout;Landroid/widget/EditText;)V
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
  .line 1550
    iput-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->this$0:Lcom/google/android/material/textfield/TextInputLayout;
    iput-object p2, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->val$editText:Landroid/widget/EditText;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 1551
    invoke-virtual { p2 }, Landroid/widget/EditText;->getLineCount()I
    move-result p1
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->previousLineCount:I
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
  .registers 4
  .line 1555
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->this$0:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-static { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->access$000(Lcom/google/android/material/textfield/TextInputLayout;)Z
    move-result v1
    xor-int/lit8 v1, v1, 1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/textfield/TextInputLayout;->updateLabelState(Z)V
  .line 1556
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->this$0:Lcom/google/android/material/textfield/TextInputLayout;
    iget-boolean v0, v0, Lcom/google/android/material/textfield/TextInputLayout;->counterEnabled:Z
    if-eqz v0, :L0
  .line 1557
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->this$0:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->updateCounter(Landroid/text/Editable;)V
  :L0
  .line 1559
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->this$0:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-static { v0 }, Lcom/google/android/material/textfield/TextInputLayout;->access$100(Lcom/google/android/material/textfield/TextInputLayout;)Z
    move-result v0
    if-eqz v0, :L1
  .line 1560
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->this$0:Lcom/google/android/material/textfield/TextInputLayout;
    invoke-static { v0, p1 }, Lcom/google/android/material/textfield/TextInputLayout;->access$200(Lcom/google/android/material/textfield/TextInputLayout;Landroid/text/Editable;)V
  :L1
  .line 1562
    iget-object p1, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->val$editText:Landroid/widget/EditText;
    invoke-virtual { p1 }, Landroid/widget/EditText;->getLineCount()I
    move-result p1
  .line 1563
    iget v0, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->previousLineCount:I
    if-eq p1, v0, :L3
    if-ge p1, v0, :L2
  .line 1564
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->val$editText:Landroid/widget/EditText;
  .line 1565
    invoke-virtual { v0 }, Landroid/widget/EditText;->getMinimumHeight()I
    move-result v0
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->this$0:Lcom/google/android/material/textfield/TextInputLayout;
    iget v1, v1, Lcom/google/android/material/textfield/TextInputLayout;->originalEditTextMinimumHeight:I
    if-eq v0, v1, :L2
  .line 1566
    iget-object v0, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->val$editText:Landroid/widget/EditText;
    iget-object v1, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->this$0:Lcom/google/android/material/textfield/TextInputLayout;
    iget v1, v1, Lcom/google/android/material/textfield/TextInputLayout;->originalEditTextMinimumHeight:I
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setMinimumHeight(I)V
  :L2
  .line 1568
    iput p1, p0, Lcom/google/android/material/textfield/TextInputLayout$1;->previousLineCount:I
  :L3
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
    return-void
.end method
