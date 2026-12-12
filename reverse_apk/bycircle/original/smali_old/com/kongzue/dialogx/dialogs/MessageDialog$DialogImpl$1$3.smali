.class Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MessageDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->onShow()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$2"
    }
  .end annotation
  .registers 2
  .line 366
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$3;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 369
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$3;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    if-nez v0, :L0
    return-void
  :L0
  .line 370
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$3;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->requestFocus()Z
  .line 371
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$3;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V
  .line 372
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$3;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$3;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    invoke-static { v0, v2, v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$1400(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/EditText;Z)V
  .line 373
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$3;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$3;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-interface { v1 }, Landroid/text/Editable;->length()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setSelection(I)V
  .line 374
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$3;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$3;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->inputInfo:Lcom/kongzue/dialogx/util/InputInfo;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/InputInfo;->isSelectAllText()Z
    move-result v0
    if-eqz v0, :L1
  .line 375
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1$3;->this$2:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->selectAll()V
  :L1
    return-void
.end method
