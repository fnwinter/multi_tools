.class Lcom/kongzue/dialogx/dialogs/BottomDialog$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BottomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/BottomDialog;->refreshUI()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 725
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 728
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->refreshView()V
  :L0
    return-void
.end method
