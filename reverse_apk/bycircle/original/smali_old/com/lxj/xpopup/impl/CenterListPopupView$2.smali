.class Lcom/lxj/xpopup/impl/CenterListPopupView$2;
.super Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;
.source "CenterListPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/impl/CenterListPopupView;->onCreate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

.field final synthetic val$adapter:Lcom/lxj/easyadapter/EasyAdapter;

.method constructor <init>(Lcom/lxj/xpopup/impl/CenterListPopupView;Lcom/lxj/easyadapter/EasyAdapter;)V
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
  .line 107
    iput-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    iput-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;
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
  .line 110
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    invoke-static { p1 }, Lcom/lxj/xpopup/impl/CenterListPopupView;->access$100(Lcom/lxj/xpopup/impl/CenterListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;
    move-result-object p1
    if-eqz p1, :L0
    if-ltz p3, :L0
  .line 111
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;
    invoke-virtual { p1 }, Lcom/lxj/easyadapter/EasyAdapter;->getData()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    if-ge p3, p1, :L0
  .line 112
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    invoke-static { p1 }, Lcom/lxj/xpopup/impl/CenterListPopupView;->access$100(Lcom/lxj/xpopup/impl/CenterListPopupView;)Lcom/lxj/xpopup/interfaces/OnSelectListener;
    move-result-object p1
    iget-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;
    invoke-virtual { p2 }, Lcom/lxj/easyadapter/EasyAdapter;->getData()Ljava/util/List;
    move-result-object p2
    invoke-interface { p2, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/String;
    invoke-interface { p1, p3, p2 }, Lcom/lxj/xpopup/interfaces/OnSelectListener;->onSelect(ILjava/lang/String;)V
  :L0
  .line 114
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    iget p1, p1, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I
    const/4 p2, -1
    if-eq p1, p2, :L1
  .line 115
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    iput p3, p1, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I
  .line 116
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->val$adapter:Lcom/lxj/easyadapter/EasyAdapter;
    invoke-virtual { p1 }, Lcom/lxj/easyadapter/EasyAdapter;->notifyDataSetChanged()V
  :L1
  .line 118
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/impl/CenterListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->autoDismiss:Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L2
    iget-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/impl/CenterListPopupView;->dismiss()V
  :L2
    return-void
.end method
