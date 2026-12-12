.class Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6$1;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/util/ObjectRunnable;
.source "BottomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/kongzue/dialogx/util/ObjectRunnable<",
    "Ljava/lang/Float;",
    ">;"
  }
.end annotation

.field final synthetic this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$2"
    }
  .end annotation
  .registers 2
  .line 453
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run(Ljava/lang/Float;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 5
  .line 456
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBkgAlpha(F)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
  .line 457
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    const/high16 v0, 16256
    cmpl-float p1, p1, v0
    if-nez p1, :L0
  .line 458
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    new-instance v0, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/BottomDialog;->me:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v2, p0, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6$1;->this$2:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6;->this$1:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/BottomDialog;
    iget-object v2, v2, Lcom/kongzue/dialogx/dialogs/BottomDialog;->dialogImpl:Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;
    invoke-direct { v0, v1, v2 }, Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;-><init>(Lcom/kongzue/dialogx/dialogs/BottomDialog;Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;)V
    invoke-static { p1, v0 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;->access$1702(Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl;Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;)Lcom/kongzue/dialogx/util/BottomDialogTouchEventInterceptor;
  :L0
    return-void
.end method

.method public bridge synthetic run(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "value"
    }
  .end annotation
  .registers 2
  .line 453
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/BottomDialog$DialogImpl$6$1;->run(Ljava/lang/Float;)V
    return-void
.end method
