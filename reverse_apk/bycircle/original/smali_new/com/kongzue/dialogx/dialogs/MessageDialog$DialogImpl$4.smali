.class Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "MessageDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 437
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 5
  .line 440
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    if-eqz v0, :L0
  .line 441
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    const/4 v2, 0
    invoke-static { v0, v1, v2 }, Lcom/kongzue/dialogx/dialogs/MessageDialog;->access$1800(Lcom/kongzue/dialogx/dialogs/MessageDialog;Landroid/widget/EditText;Z)V
  :L0
  .line 443
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    if-eqz v0, :L5
  .line 444
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    instance-of v0, v0, Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;
    if-eqz v0, :L3
  .line 445
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    if-nez v0, :L1
    const-string v0, ""
    goto :L2
  :L1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->txtInput:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  :L2
  .line 446
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-interface { v1, v2, p1, v0 }, Lcom/kongzue/dialogx/interfaces/OnInputDialogButtonClickListener;->onClick(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L4
  .line 447
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->doDismiss(Landroid/view/View;)V
    return-void
  :L3
  .line 450
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->cancelButtonClickListener:Lcom/kongzue/dialogx/interfaces/BaseOnDialogClickCallback;
    check-cast v0, Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->me:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-interface { v0, v1, p1 }, Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;->onClick(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;)Z
    move-result v0
    if-nez v0, :L4
  .line 451
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->doDismiss(Landroid/view/View;)V
  :L4
    return-void
  :L5
  .line 455
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->doDismiss(Landroid/view/View;)V
    return-void
.end method
