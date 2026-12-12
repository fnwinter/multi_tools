.class Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$5;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "PopMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->refreshView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$1"
    }
  .end annotation
  .registers 2
  .line 397
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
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
  .line 400
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v1, v1, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-interface { v0, v1, p1 }, Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;->onClick(Lcom/kongzue/dialogx/interfaces/BaseDialog;Landroid/view/View;)Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 401
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$5;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-virtual { v0, p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->doDismiss(Landroid/view/View;)V
    return-void
.end method
