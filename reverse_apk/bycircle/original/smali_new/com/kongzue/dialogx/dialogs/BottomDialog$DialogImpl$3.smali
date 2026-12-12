.class Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$3;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "BottomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 395
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$3;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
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
  .registers 4
  .line 398
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$3;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    if-eqz v0, :L1
  .line 399
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$3;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->otherButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$3;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-interface { v0, v1, p1 }, Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;->onClick(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;)Z
    move-result p1
    if-nez p1, :L0
  .line 400
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$3;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dismiss()V
  :L0
    return-void
  :L1
  .line 403
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$3;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dismiss()V
    return-void
.end method
