.class Lcom/lxj/xpopup/impl/CenterListPopupView$1;
.super Lcom/lxj/easyadapter/EasyAdapter;
.source "CenterListPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/impl/CenterListPopupView;->onCreate()V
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

.field final synthetic this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;

.method constructor <init>(Lcom/lxj/xpopup/impl/CenterListPopupView;Ljava/util/List;I)V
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
  .line 71
    iput-object p1, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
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
  .line 71
    check-cast p2, Ljava/lang/String;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/String;I)V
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
  .line 74
    sget v0, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, v0, p2 }, Lcom/lxj/easyadapter/ViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/lxj/easyadapter/ViewHolder;
  .line 75
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getViewOrNull(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
  .line 76
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/impl/CenterListPopupView;->iconIds:[I
    const/4 v1, 0
    const/16 v2, 8
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/impl/CenterListPopupView;->iconIds:[I
    array-length v0, v0
    if-le v0, p3, :L0
    if-eqz p2, :L1
  .line 78
    invoke-virtual { p2, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 79
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/impl/CenterListPopupView;->iconIds:[I
    aget v0, v0, p3
    invoke-virtual { p2, v0 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
    goto :L1
  :L0
    if-eqz p2, :L1
  .line 82
    invoke-virtual { p2, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L1
  .line 84
    iget-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    invoke-static { p2 }, Lcom/lxj/xpopup/impl/CenterListPopupView;->access$000(Lcom/lxj/xpopup/impl/CenterListPopupView;)I
    move-result p2
    if-nez p2, :L3
  .line 85
    iget-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    iget-object p2, p2, Lcom/lxj/xpopup/impl/CenterListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean p2, p2, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z
    if-eqz p2, :L2
  .line 86
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/impl/CenterListPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v3, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I
    invoke-virtual { v0, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L3
  :L2
  .line 88
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/impl/CenterListPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    sget v3, Lcom/lxj/xpopup/R$color;->_xpopup_dark_color:I
    invoke-virtual { v0, v3 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v0
    invoke-virtual { p2, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  :L3
  .line 92
    iget-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    iget p2, p2, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I
    const/4 v0, -1
    if-eq p2, v0, :L11
  .line 93
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getViewOrNull(I)Landroid/view/View;
    move-result-object p2
    if-eqz p2, :L6
  .line 94
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    iget v0, v0, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I
    if-ne p3, v0, :L4
    goto :L5
  :L4
    move v1, v2
  :L5
    invoke-virtual { p2, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 95
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Lcom/lxj/xpopup/widget/CheckView;
    invoke-static { }, Lcom/lxj/xpopup/XPopup;->getPrimaryColor()I
    move-result v0
    invoke-virtual { p2, v0 }, Lcom/lxj/xpopup/widget/CheckView;->setColor(I)V
  :L6
  .line 97
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iget-object v0, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    iget v0, v0, Lcom/lxj/xpopup/impl/CenterListPopupView;->checkedPosition:I
    if-ne p3, v0, :L7
  .line 98
    invoke-static { }, Lcom/lxj/xpopup/XPopup;->getPrimaryColor()I
    move-result p3
    goto :L8
  :L7
    iget-object p3, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    invoke-virtual { p3 }, Lcom/lxj/xpopup/impl/CenterListPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object p3
    sget v0, Lcom/lxj/xpopup/R$color;->_xpopup_title_color:I
    invoke-virtual { p3, v0 }, Landroid/content/res/Resources;->getColor(I)I
    move-result p3
  :L8
  .line 97
    invoke-virtual { p2, p3 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 99
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/TextView;
    iget-object p2, p0, Lcom/lxj/xpopup/impl/CenterListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/CenterListPopupView;
    invoke-virtual { p2 }, Lcom/lxj/xpopup/impl/CenterListPopupView;->getContext()Landroid/content/Context;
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
  .line 101
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getViewOrNull(I)Landroid/view/View;
    move-result-object p2
    if-eqz p2, :L12
    sget p2, Lcom/lxj/xpopup/R$id;->check_view:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    invoke-virtual { p2, v2 }, Landroid/view/View;->setVisibility(I)V
  :L12
  .line 103
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/TextView;
    const/16 p2, 17
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setGravity(I)V
  :L13
    return-void
.end method
