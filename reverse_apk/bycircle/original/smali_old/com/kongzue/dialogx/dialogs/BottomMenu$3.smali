.class Lcom/kongzue/dialogx/dialogs/BottomMenu$3;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BottomMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/BottomMenu;->onDialogShow()V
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
  .line 604
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$3;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 607
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$3;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$300(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Landroid/widget/BaseAdapter;
    move-result-object v0
    instance-of v0, v0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;
    if-eqz v0, :L0
  .line 608
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$3;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$300(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Landroid/widget/BaseAdapter;
    move-result-object v0
    check-cast v0, Lcom/kongzue/dialogx/util/BottomMenuArrayAdapter;
  .line 610
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$3;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->access$400(Lcom/kongzue/dialogx/dialogs/BottomMenu;)Lcom/kongzue/dialogx/util/views/BottomDialogListView;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/dialogs/BottomMenu$3;->this$0:Lcom/kongzue/dialogx/dialogs/BottomMenu;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/dialogs/BottomMenu;->getSelection()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/util/views/BottomDialogListView;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :L0
  .line 612
    new-instance v1, Lcom/kongzue/dialogx/dialogs/BottomMenu$3$1;
    invoke-direct { v1, p0, v0 }, Lcom/kongzue/dialogx/dialogs/BottomMenu$3$1;-><init>(Lcom/kongzue/dialogx/dialogs/BottomMenu$3;Landroid/view/View;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
  :L0
    return-void
.end method
