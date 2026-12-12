.class Lcom/kongzue/dialogx/dialogs/GuideDialog$2;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "GuideDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/GuideDialog;->onDialogRefreshUI()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/GuideDialog;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/GuideDialog;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 552
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/GuideDialog;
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
  .line 555
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->getOnStageLightPathClickListener()Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-interface { v0, v1, p1 }, Lcom/kongzue/dialogx/interfaces/OnDialogButtonClickListener;->onClick(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;)Z
    move-result p1
    if-nez p1, :L0
  .line 556
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog$2;->this$0:Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/GuideDialog;->dismiss()V
  :L0
    return-void
.end method
