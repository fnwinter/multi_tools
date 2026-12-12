.class Lcom/kongzue/dialogx/dialogs/WaitDialog$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;

.field final synthetic val$activity:Landroid/app/Activity;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog;Landroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$activity"
    }
  .end annotation
  .registers 3
  .line 242
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->val$activity:Landroid/app/Activity;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 6
  .line 245
    sget v0, Lcom/kongzue/dialogx/R$layout;->layout_dialogx_wait:I
  .line 246
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$400(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v1
    if-eqz v1, :L0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$500(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v1
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isLightTheme()Z
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;->overrideWaitLayout(Z)I
    move-result v1
    if-eqz v1, :L0
  .line 247
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$600(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Lcom/kongzue/dialogx/interfaces/DialogXStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle;->overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isLightTheme()Z
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;->overrideWaitLayout(Z)I
    move-result v0
  :L0
  .line 249
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    new-instance v2, Ljava/lang/ref/WeakReference;
    new-instance v3, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v4, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-direct { v3, v4, v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;-><init>(Lcom/kongzue/dialogx/dialogs/WaitDialog;I)V
    invoke-direct { v2, v3 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v2, v1, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dialogImpl:Ljava/lang/ref/WeakReference;
  .line 250
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    move-result-object v0
    if-eqz v0, :L1
  .line 251
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getDialogImpl()Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->lazyCreate()V
  .line 252
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getWaitDialogView()Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L1
  .line 253
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getWaitDialogView()Landroid/view/View;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setTag(Ljava/lang/Object;)V
  .line 254
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->val$activity:Landroid/app/Activity;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/WaitDialog;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getWaitDialogView()Landroid/view/View;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->access$700(Landroid/app/Activity;Landroid/view/View;)V
  :L1
    return-void
.end method
