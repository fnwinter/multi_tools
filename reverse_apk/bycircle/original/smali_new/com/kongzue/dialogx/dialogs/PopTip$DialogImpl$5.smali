.class Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$5;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "PopTip.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->init()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 547
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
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
  .line 550
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    if-eqz v0, :L1
  .line 551
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopTip;->onButtonClickListener:Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopTip;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopTip;->me:Lcom/kongzue/dialogx/dialogs/PopTip;
    invoke-interface { v0, v1, p1 }, Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;->onClick(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;)Z
    move-result v0
    if-nez v0, :L0
  .line 552
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->doDismiss(Landroid/view/View;)V
  :L0
    return-void
  :L1
  .line 555
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/PopTip$DialogImpl;->doDismiss(Landroid/view/View;)V
    return-void
.end method
