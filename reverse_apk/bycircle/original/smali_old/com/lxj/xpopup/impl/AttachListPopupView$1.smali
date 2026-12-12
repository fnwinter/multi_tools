.class Lcom/lxj/xpopup/impl/AttachListPopupView$1;
.super Lcom/lxj/easyadapter/EasyAdapter;
.source "AttachListPopupView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/impl/AttachListPopupView;->onCreate()V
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

.field final synthetic this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;

.method constructor <init>(Lcom/lxj/xpopup/impl/AttachListPopupView;Ljava/util/List;I)V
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
  .line 57
    iput-object p1, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;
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
  .line 57
    check-cast p2, Ljava/lang/String;
    invoke-virtual { p0, p1, p2, p3 }, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/String;I)V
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
  .registers 5
  .line 60
    sget v0, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, v0, p2 }, Lcom/lxj/easyadapter/ViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/lxj/easyadapter/ViewHolder;
  .line 61
    sget p2, Lcom/lxj/xpopup/R$id;->iv_image:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getViewOrNull(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/ImageView;
  .line 62
    iget-object v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/impl/AttachListPopupView;->iconIds:[I
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/impl/AttachListPopupView;->iconIds:[I
    array-length v0, v0
    if-le v0, p3, :L0
    if-eqz p2, :L1
    const/4 v0, 1
  .line 64
    invoke-static { p2, v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->setVisible(Landroid/view/View;Z)V
  .line 65
    iget-object v0, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;
    iget-object v0, v0, Lcom/lxj/xpopup/impl/AttachListPopupView;->iconIds:[I
    aget p3, v0, p3
    invoke-virtual { p2, p3 }, Landroid/widget/ImageView;->setBackgroundResource(I)V
    goto :L1
  :L0
    const/4 p3, 0
  .line 68
    invoke-static { p2, p3 }, Lcom/lxj/xpopup/util/XPopupUtils;->setVisible(Landroid/view/View;Z)V
  :L1
  .line 71
    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;
    iget p2, p2, Lcom/lxj/xpopup/impl/AttachListPopupView;->bindItemLayoutId:I
    if-nez p2, :L4
  .line 72
    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;
    iget-object p2, p2, Lcom/lxj/xpopup/impl/AttachListPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-boolean p2, p2, Lcom/lxj/xpopup/core/PopupInfo;->isDarkTheme:Z
    if-eqz p2, :L2
  .line 73
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iget-object p3, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;
    invoke-virtual { p3 }, Lcom/lxj/xpopup/impl/AttachListPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object p3
    sget v0, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I
    invoke-virtual { p3, v0 }, Landroid/content/res/Resources;->getColor(I)I
    move-result p3
    invoke-virtual { p2, p3 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L3
  :L2
  .line 75
    sget p2, Lcom/lxj/xpopup/R$id;->tv_text:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iget-object p3, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;
    invoke-virtual { p3 }, Lcom/lxj/xpopup/impl/AttachListPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object p3
    sget v0, Lcom/lxj/xpopup/R$color;->_xpopup_dark_color:I
    invoke-virtual { p3, v0 }, Landroid/content/res/Resources;->getColor(I)I
    move-result p3
    invoke-virtual { p2, p3 }, Landroid/widget/TextView;->setTextColor(I)V
  :L3
  .line 77
    sget p2, Lcom/lxj/xpopup/R$id;->_ll_temp:I
    invoke-virtual { p1, p2 }, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/LinearLayout;
  .line 78
    iget-object p2, p0, Lcom/lxj/xpopup/impl/AttachListPopupView$1;->this$0:Lcom/lxj/xpopup/impl/AttachListPopupView;
    iget p2, p2, Lcom/lxj/xpopup/impl/AttachListPopupView;->contentGravity:I
    invoke-virtual { p1, p2 }, Landroid/widget/LinearLayout;->setGravity(I)V
  :L4
    return-void
.end method
