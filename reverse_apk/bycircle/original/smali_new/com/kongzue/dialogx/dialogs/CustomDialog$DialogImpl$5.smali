.class Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$5;
.super Ljava/lang/Object;
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;
.source "CustomDialog.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;->refreshView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;

.field final synthetic val$onLayoutChangeRunnable:Ljava/lang/Runnable;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;Ljava/lang/Runnable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$1",
      "val$onLayoutChangeRunnable"
    }
  .end annotation
  .registers 3
  .line 294
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$5;->val$onLayoutChangeRunnable:Ljava/lang/Runnable;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onGlobalLayout()V
  .registers 2
  .line 297
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/CustomDialog$DialogImpl$5;->val$onLayoutChangeRunnable:Ljava/lang/Runnable;
    invoke-interface { v0 }, Ljava/lang/Runnable;->run()V
    return-void
.end method
