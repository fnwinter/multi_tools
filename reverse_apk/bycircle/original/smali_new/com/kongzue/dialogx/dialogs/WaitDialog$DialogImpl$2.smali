.class Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 376
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 379
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$2;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v1, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;->readyTipType:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->showTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
    return-void
.end method
