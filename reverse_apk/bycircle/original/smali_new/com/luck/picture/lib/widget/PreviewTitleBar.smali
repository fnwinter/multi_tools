.class public Lcom/luck/picture/lib/widget/PreviewTitleBar;
.super Lcom/luck/picture/lib/widget/TitleBar;
.source "PreviewTitleBar.java"

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 20
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/widget/TitleBar;-><init>(Landroid/content/Context;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 24
    invoke-direct { p0, p1, p2 }, Lcom/luck/picture/lib/widget/TitleBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 28
    invoke-direct { p0, p1, p2, p3 }, Lcom/luck/picture/lib/widget/TitleBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public setTitleBarStyle()V
  .registers 3
  .line 33
    invoke-super { p0 }, Lcom/luck/picture/lib/widget/TitleBar;->setTitleBarStyle()V
  .line 34
    iget-object v0, p0, Lcom/luck/picture/lib/widget/PreviewTitleBar;->config:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getTitleBarStyle()Lcom/luck/picture/lib/style/TitleBarStyle;
    move-result-object v0
  .line 35
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/TitleBarStyle;->getPreviewTitleBackgroundColor()I
    move-result v1
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L0
  .line 36
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/TitleBarStyle;->getPreviewTitleBackgroundColor()I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/luck/picture/lib/widget/PreviewTitleBar;->setBackgroundColor(I)V
    goto :L1
  :L0
  .line 37
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/TitleBarStyle;->getTitleBackgroundColor()I
    move-result v1
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v1
    if-eqz v1, :L1
  .line 38
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/TitleBarStyle;->getTitleBackgroundColor()I
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/luck/picture/lib/widget/PreviewTitleBar;->setBackgroundColor(I)V
  :L1
  .line 40
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/TitleBarStyle;->getPreviewTitleLeftBackResource()I
    move-result v1
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L2
  .line 41
    iget-object v1, p0, Lcom/luck/picture/lib/widget/PreviewTitleBar;->ivLeftBack:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/TitleBarStyle;->getPreviewTitleLeftBackResource()I
    move-result v0
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  :L2
  .line 43
    iget-object v0, p0, Lcom/luck/picture/lib/widget/PreviewTitleBar;->rlAlbumBg:Landroid/widget/RelativeLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 44
    iget-object v0, p0, Lcom/luck/picture/lib/widget/PreviewTitleBar;->viewAlbumClickArea:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 45
    iget-object v0, p0, Lcom/luck/picture/lib/widget/PreviewTitleBar;->rlAlbumBg:Landroid/widget/RelativeLayout;
    invoke-virtual { v0 }, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v1, 17
  .line 46
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
    const/16 v1, 14
  .line 47
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
  .line 48
    iget-object v0, p0, Lcom/luck/picture/lib/widget/PreviewTitleBar;->rlAlbumBg:Landroid/widget/RelativeLayout;
    sget v1, Lcom/luck/picture/lib/R$drawable;->ps_ic_trans_1px:I
    invoke-virtual { v0, v1 }, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V
  .line 49
    iget-object v0, p0, Lcom/luck/picture/lib/widget/PreviewTitleBar;->tvCancel:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 50
    iget-object v0, p0, Lcom/luck/picture/lib/widget/PreviewTitleBar;->ivArrow:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 51
    iget-object v0, p0, Lcom/luck/picture/lib/widget/PreviewTitleBar;->viewAlbumClickArea:Landroid/view/View;
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
    return-void
.end method
