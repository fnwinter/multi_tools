.class Lcom/ltwoo/estep/view/TimeOutProgressDialog$2;
.super Ljava/util/TimerTask;
.source "TimeOutProgressDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/view/TimeOutProgressDialog;->onStart()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/view/TimeOutProgressDialog;

.method constructor <init>(Lcom/ltwoo/estep/view/TimeOutProgressDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 69
    iput-object p1, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog$2;->this$0:Lcom/ltwoo/estep/view/TimeOutProgressDialog;
    invoke-direct { p0 }, Ljava/util/TimerTask;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 72
    iget-object v0, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog$2;->this$0:Lcom/ltwoo/estep/view/TimeOutProgressDialog;
    invoke-static { v0 }, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->\u002d$$Nest$fgetmHandler(Lcom/ltwoo/estep/view/TimeOutProgressDialog;)Landroid/os/Handler;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;
    move-result-object v0
  .line 73
    iget-object v1, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog$2;->this$0:Lcom/ltwoo/estep/view/TimeOutProgressDialog;
    invoke-static { v1 }, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->\u002d$$Nest$fgetmHandler(Lcom/ltwoo/estep/view/TimeOutProgressDialog;)Landroid/os/Handler;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z
    return-void
.end method
