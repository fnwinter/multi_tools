.class Lcom/kongzue/dialogx/dialogs/WaitDialog$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/WaitDialog;->show()Lcom/kongzue/dialogx/dialogs/WaitDialog;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 220
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .line 223
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_wait:I
  .line 224
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$000(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v1
    if-eqz v1, :L0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$100(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v1
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;->overrideWaitLayout(Z)I
    move-result v1
    if-eqz v1, :L0
  .line 225
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$200(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;->overrideWaitLayout(Z)I
    move-result v0
  :L0
  .line 227
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    new-instance v2, Ljava/lang/ref/WeakReference;
    new-instance v3, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-direct { v3, v4, v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog;I)V
    invoke-direct { v2, v3 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v2, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogImpl:Ljava/lang/ref/WeakReference;
  .line 228
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L1
  .line 229
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->lazyCreate()V
  .line 230
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getWaitDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L1
  .line 231
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getWaitDialogView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  .line 232
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getWaitDialogView()Landroid/view/View;
    move-result-object v0
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$300(Landroid/view/View;)V
  :L1
    return-void
.end method
