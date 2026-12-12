.class Lcom/lxj/xpopup/impl/BottomListPopupView$2;
.super Lcom/lxj/easyadapter/EasyAdapter;
.source "BottomListPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/impl/BottomListPopupView;->onCreate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/lxj/easyadapter/EasyAdapter<",
    "Ljava/lang/String;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;

.method constructor <init>(Lcom/lxj/xpopup/impl/BottomListPopupView;Ljava/util/List;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      0,
      0
    }
    names = {
      "this$0",
      "arg0",
      "arg1"
    }
  .end annotation
  .registers 4
  .line 87
    iput-object p1, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    invoke-direct { p0, p2, p3 }, Lcom/lxj/easyadapter/EasyAdapter;-><init>(Ljava/util/List;I)V
    return-void
.end method

.method protected bridge synthetic bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      4096
    }
    names = {
      "holder",
      "s",
      "position"
    }
  .end annotation
  .registers 4
  .line 87
    check-cast p2, Ljava/lang/String;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/String;I)V
    return-void
.end method

.method protected bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "holder",
      "s",
      "position"
    }
  .end annotation
  .registers 8
  .line 90
    sget v0, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, v0, p2 }, Lcom/lxj/easyadapter/ViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/lxj/easyadapter/ViewHolder;
  .line 91
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getViewOrNull(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
  .line 92
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/impl/BottomListPopupView;->iconIds:[I
    const/4 v1, 0
    const/16 v2, 8
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/impl/BottomListPopupView;->iconIds:[I
    array-length v0, v0
    if-le v0, p3, :L0
    if-eqz p2, :L1
  .line 94
    invoke-virtual { p2, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 95
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/impl/BottomListPopupView;->iconIds:[I
    aget v0, v0, p3
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
    goto :L1
  :L0
    if-eqz p2, :L1
  .line 98
    invoke-virtual { p2, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L1
  .line 101
    iget-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    iget p2, p2, Lcom/lxj/xpopup/impl/BottomListPopupView;->bindItemLayoutId:I
    if-nez p2, :L3
  .line 102
    iget-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    iget-object p2, p2, Lcom/lxj/xpopup/impl/BottomListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean p2, p2, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z
    if-eqz p2, :L2
  .line 103
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v3, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I
    invoke-virtual { v0, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L3
  :L2
  .line 105
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v3, Lcom/lxj/xpopup/R$color;->_xpopup_dark_color:I
    invoke-virtual { v0, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  :L3
  .line 110
    iget-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    iget p2, p2, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I
    const/4 v0, -1
    if-eq p2, v0, :L11
  .line 111
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getViewOrNull(I)Landroid/view/View;
    move-result-object p2
    if-eqz p2, :L6
  .line 112
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    iget v0, v0, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I
    if-ne p3, v0, :L4
    goto :L5
  :L4
    move v1, v2
  :L5
    invoke-virtual { p2, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 113
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Lcom/lxj/xpopup/widget/CheckView;
    invoke-static { }, Lcom/lxj/xpopup/XPopup;->getPrimaryColor()I
    move-result v0
    invoke-virtual { p2, v0 }, Lcom/lxj/xpopup/widget/CheckView;->setColor(I)V
  :L6
  .line 115
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iget-object v0, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    iget v0, v0, Lcom/lxj/xpopup/impl/BottomListPopupView;->checkedPosition:I
    if-ne p3, v0, :L7
  .line 116
    invoke-static { }, Lcom/lxj/xpopup/XPopup;->getPrimaryColor()I
    move-result p3
    goto :L8
  :L7
    iget-object p3, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    invoke-virtual { p3 }, Lcom/lxj/xpopup/impl/BottomListPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object p3
    sget v0, Lcom/lxj/xpopup/R$color;->_xpopup_title_color:I
    invoke-virtual { p3, v0 }, Landroid/content/res/Resources;->getColor(I)I
    move-result p3
  :L8
  .line 115
    invoke-virtual { p2, p3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 117
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/TextView;
    iget-object p2, p0, Lcom/lxj/xpopup/impl/BottomListPopupView$2;->this$0:Lcom/lxj/xpopup/impl/BottomListPopupView;
    invoke-virtual { p2 }, Lcom/lxj/xpopup/impl/BottomListPopupView;->getContext()Landroid/content/Context;
    move-result-object p2
    invoke-static { p2 }, Lcom/lxj/xpopup/util/XPopupUtils;->isLayoutRtl(Landroid/content/Context;)Z
    move-result p2
    if-eqz p2, :L9
    const p2, 8388613
    goto :L10
  :L9
    const p2, 8388611
  :L10
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setGravity(I)V
    goto :L13
  :L11
  .line 119
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getViewOrNull(I)Landroid/view/View;
    move-result-object p2
    if-eqz p2, :L12
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  :L12
  .line 120
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/TextView;
    const/16 p2, 17
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setGravity(I)V
  :L13
    return-void
.end method
