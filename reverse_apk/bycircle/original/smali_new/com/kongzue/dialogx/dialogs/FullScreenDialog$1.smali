.class Lcom/kongzue/dialogx/dialogs/FullScreenDialog$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "FullScreenDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->refreshUI()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/FullScreenDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 443
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 446
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/FullScreenDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/FullScreenDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/FullScreenDialog$DialogImpl;->refreshView()V
  :L0
    return-void
.end method
