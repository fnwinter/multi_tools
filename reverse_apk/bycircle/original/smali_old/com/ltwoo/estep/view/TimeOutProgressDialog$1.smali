.class Lcom/ltwoo/estep/view/TimeOutProgressDialog$1;
.super Landroid/os/Handler;
.source "TimeOutProgressDialog.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/view/TimeOutProgressDialog;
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
  .line 25
    iput-object p1, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog$1;->this$0:Lcom/ltwoo/estep/view/TimeOutProgressDialog;
    invoke-direct { p0 }, Landroid/os/Handler;-><init>()V
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "msg"
    }
  .end annotation
  .registers 3
  .line 29
    iget-object p1, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog$1;->this$0:Lcom/ltwoo/estep/view/TimeOutProgressDialog;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->\u002d$$Nest$fgetmTimeOutListener(Lcom/ltwoo/estep/view/TimeOutProgressDialog;)Lcom/ltwoo/estep/view/TimeOutProgressDialog$OnTimeOutListener;
    move-result-object p1
    if-eqz p1, :L0
  .line 30
    iget-object p1, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog$1;->this$0:Lcom/ltwoo/estep/view/TimeOutProgressDialog;
    invoke-static { p1 }, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->\u002d$$Nest$fgetmTimeOutListener(Lcom/ltwoo/estep/view/TimeOutProgressDialog;)Lcom/ltwoo/estep/view/TimeOutProgressDialog$OnTimeOutListener;
    move-result-object p1
    iget-object v0, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog$1;->this$0:Lcom/ltwoo/estep/view/TimeOutProgressDialog;
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/view/TimeOutProgressDialog$OnTimeOutListener;->onTimeOut(Landroid/app/ProgressDialog;)V
  .line 31
    iget-object p1, p0, Lcom/ltwoo/estep/view/TimeOutProgressDialog$1;->this$0:Lcom/ltwoo/estep/view/TimeOutProgressDialog;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/view/TimeOutProgressDialog;->dismiss()V
  :L0
    return-void
.end method
