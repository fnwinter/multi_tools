.class Lcom/kongzue/dialogx/dialogs/PopMenu$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PopMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopMenu;->refreshUI()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/PopMenu;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 788
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$4;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 791
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$4;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    if-eqz v0, :L0
  .line 792
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$4;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/PopMenu;->dialogImpl:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->refreshView()V
  :L0
    return-void
.end method
