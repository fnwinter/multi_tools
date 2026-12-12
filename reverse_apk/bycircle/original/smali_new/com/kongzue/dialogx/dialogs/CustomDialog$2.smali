.class Lcom/kongzue/dialogx/dialogs/CustomDialog$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CustomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/CustomDialog;->refreshUI()V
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
  .line 554
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 557
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/CustomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/CustomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->refreshView()V
  :L0
    return-void
.end method
