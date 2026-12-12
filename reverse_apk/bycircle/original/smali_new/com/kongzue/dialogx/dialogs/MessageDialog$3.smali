.class Lcom/kongzue/dialogx/dialogs/MessageDialog$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MessageDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/MessageDialog;->dismiss()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/MessageDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 824
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$3;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 827
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$3;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    if-nez v0, :L0
    return-void
  :L0
  .line 828
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$3;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/MessageDialog$3;->this$0:Lcom/kongzue/dialogx/dialogs/MessageDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->bkg:Lcom/kongzue/dialogx/util/views/MaxRelativeLayout;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/MessageDialog$DialogImpl;->doDismiss(Landroid/view/View;)V
    return-void
.end method
