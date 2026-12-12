.class Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1$1;
.super Ljava/lang/Object;
.implements Lcom/kongzue/dialogx/util/ObjectRunnable;
.source "WaitDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;->run()V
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

.field final synthetic this$3:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$3"
    }
  .end annotation
  .registers 2
  .line 343
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1$1;->this$3:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;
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
  .registers 3
  .line 346
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1$1;->this$3:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1;->this$2:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1;->this$1:Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl;->boxRoot:Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
    invoke-virtual { p1 }, Ljava/lang/Float;->floatValue()F
    move-result p1
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;->setBkgAlpha(F)Lcom/kongzue/dialogx/util/views/DialogXBaseRelativeLayout;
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
  .line 343
    check-cast p1, Ljava/lang/Float;
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog$DialogImpl$1$1$1;->run(Ljava/lang/Float;)V
    return-void
.end method
