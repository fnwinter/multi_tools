.class Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$2;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout$PrivateBackPressedListener;
.source "CustomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 204
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onBackPressed()Z
  .registers 3
  .line 207
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
    if-eqz v0, :L0
  .line 208
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/CustomDialog;->me:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-interface { v0, v1 }, Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;->onBackPressed(Lcom/kongzue/dialogx/interfaces/BaseDialog;)Z
    move-result v0
    if-eqz v0, :L1
  .line 209
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
    goto :L1
  :L0
  .line 212
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->isCancelable()Z
    move-result v0
    if-eqz v0, :L1
  .line 213
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
  :L1
    const/4 v0, 1
    return v0
.end method
