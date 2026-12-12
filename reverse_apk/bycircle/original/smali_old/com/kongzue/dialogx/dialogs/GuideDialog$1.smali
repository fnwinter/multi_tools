.class Lcom/kongzue/dialogx/dialogs/GuideDialog$1;
.super Lcom/kongzue/dialogx/interfaces/OnBindView;
.source "GuideDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/GuideDialog;->onDialogRefreshUI()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/kongzue/dialogx/interfaces/OnBindView<",
    "Lcom/kongzue/dialogx/dialogs/CustomDialog;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/GuideDialog;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/GuideDialog;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      0
    }
    names = {
      "this$0",
      "customView"
    }
  .end annotation
  .registers 3
  .line 542
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/GuideDialog$1;->this$0:Lcom/kongzue/dialogx/dialogs/GuideDialog;
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/interfaces/OnBindView;-><init>(Landroid/view/View;)V
    return-void
.end method

.method public onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "dialog",
      "v"
    }
  .end annotation
  .registers 3
    return-void
.end method

.method public bridge synthetic onBind(Ljava/lang/Object;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "dialog",
      "v"
    }
  .end annotation
  .registers 3
  .line 542
    check-cast p1, Lcom/kongzue/dialogx/dialogs/CustomDialog;
    invoke-virtual { p0, p1, p2 }, Lcom/kongzue/dialogx/dialogs/GuideDialog$1;->onBind(Lcom/kongzue/dialogx/dialogs/CustomDialog;Landroid/view/View;)V
    return-void
.end method
