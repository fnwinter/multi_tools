.class Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$4;
.super Ljava/lang/Object;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.source "PopMenu.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->init()V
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
  .line 366
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "parent",
      "view",
      "position",
      "id"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/widget/AdapterView<",
      "*>;",
      "Landroid/view/View;",
      "IJ)V"
    }
  .end annotation
  .registers 6
  .line 369
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-static { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->access$200(Lcom/kongzue/dialogx/dialogs/PopMenu;)Z
    move-result p1
    if-nez p1, :L0
  .line 370
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->getOnMenuItemClickListener()Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;
    move-result-object p1
    iget-object p2, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object p2, p2, Lcom/kongzue/dialogx/dialogs/PopMenu;->me:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object p4, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p4, p4, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    iget-object p4, p4, Lcom/kongzue/dialogx/dialogs/PopMenu;->menuList:Ljava/util/List;
    invoke-interface { p4, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Ljava/lang/CharSequence;
    invoke-interface { p1, p2, p4, p3 }, Lcom/kongzue/dialogx/interfaces/OnMenuItemClickListener;->onClick(Ljava/lang/Object;Ljava/lang/CharSequence;I)Z
    move-result p1
    if-nez p1, :L0
  .line 371
    iget-object p1, p0, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl$4;->this$1:Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/PopMenu$DialogImpl;->this$0:Lcom/kongzue/dialogx/dialogs/PopMenu;
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/PopMenu;->dismiss()V
  :L0
    return-void
.end method
