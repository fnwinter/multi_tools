.class Lcom/lxj/xpopup/impl/BottomListPopupView$3;
.super Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;
.source "BottomListPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/impl/BottomListPopupView;->onCreate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

.field final synthetic val$adapter:Lcom/lxj/easyadapter/EasyAdapter;

.method constructor <init>(Lcom/lxj/xpopup/impl/BottomListPopupView;Lcom/lxj/easyadapter/EasyAdapter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$adapter"
    }
  .end annotation
  .registers 3
  .line 124
    iput-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$3;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    iput-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$3;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;
    invoke-direct { p0 }, Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;-><init>()V
    return-void
.end method

.method public onItemClick(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "view",
      "holder",
      "position"
    }
  .end annotation
  .registers 4
  .line 127
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$3;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    invoke-static { p1 }, Lcom/lxj/xpopup/impl/BottomListPopupView;->access$000(Lcom/lxj/xpopup/impl/BottomListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;
    move-result-object p1
    if-eqz p1, :L0
  .line 128
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$3;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    invoke-static { p1 }, Lcom/lxj/xpopup/impl/BottomListPopupView;->access$000(Lcom/lxj/xpopup/impl/BottomListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;
    move-result-object p1
    iget-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$3;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;
    invoke-virtual { p2 }, Lcom/lxj/easyadapter/EasyAdapter;->getData()Ljava/util/List;
    move-result-object p2
    invoke-interface { p2, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/String;
    invoke-interface { p1, p3, p2 }, Lcom/lxj/xpopup/interfaces/OnSelectListener;->onSelect(ILjava/lang/String;)V
  :L0
  .line 130
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$3;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    iget p1, p1, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I
    const/4 p2, -1
    if-eq p1, p2, :L1
  .line 131
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$3;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    iput p3, p1, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I
  .line 132
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$3;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;
    invoke-virtual { p1 }, Lcom/lxj/easyadapter/EasyAdapter;->notifyDataSetChanged()V
  :L1
  .line 134
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$3;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->autoDismiss:Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L2
    iget-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$3;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/impl/BottomListPopupView;->dismiss()V
  :L2
    return-void
.end method
