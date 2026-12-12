.class Lcom/kongzue/dialogx/dialogs/CustomDialog$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CustomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/CustomDialog;->dismiss()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/CustomDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 563
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$3;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 566
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$3;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    if-nez v0, :L0
    return-void
  :L0
  .line 567
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$3;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->doDismiss(Landroid/view/View;)V
    return-void
.end method
