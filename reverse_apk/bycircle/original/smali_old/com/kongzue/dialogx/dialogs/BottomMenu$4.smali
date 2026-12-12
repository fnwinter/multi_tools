.class Lcom/kongzue/dialogx/dialogs/BottomMenu$4;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BottomMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/BottomMenu;->preRefreshUI()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomMenu;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 648
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$4;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 651
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$4;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->refreshUI()V
    return-void
.end method
