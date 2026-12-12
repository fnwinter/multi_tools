.class Lcom/kongzue/dialogx/dialogs/BottomMenu$3$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BottomMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/BottomMenu$3;->run()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$1:Lcom/kongzue/dialogx/dialogs/BottomMenu$3;

.field final synthetic val$selectItemView:Landroid/view/View;

.method constructor <init>(Lcom/kongzue/dialogx/dialogs/BottomMenu$3;Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$1",
      "val$selectItemView"
    }
  .end annotation
  .registers 3
  .line 612
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$3$1;->this$1:Lcom/kongzue/dialogx/dialogs/BottomMenu$3;
    iput-object p2, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$3$1;->val$selectItemView:Landroid/view/View;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 615
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$3$1;->val$selectItemView:Landroid/view/View;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setPressed(Z)V
    return-void
.end method
