.class public Lcom/lxj/xpopup/impl/ConfirmPopupView;
.super Lcom/lxj/xpopup/core/CenterPopupView;
.implements Landroid/view/View$OnClickListener;
.source "ConfirmPopupView.java"

.field cancelListener:Lcom/lxj/xpopup/interfaces/OnCancelListener;

.field cancelText:Ljava/lang/CharSequence;

.field confirmListener:Lcom/lxj/xpopup/interfaces/OnConfirmListener;

.field confirmText:Ljava/lang/CharSequence;

.field content:Ljava/lang/CharSequence;

.field divider1:Landroid/view/View;

.field divider2:Landroid/view/View;

.field et_input:Landroid/widget/EditText;

.field hint:Ljava/lang/CharSequence;

.field public isHideCancel:Z

.field title:Ljava/lang/CharSequence;

.field tv_cancel:Landroid/widget/TextView;

.field tv_confirm:Landroid/widget/TextView;

.field tv_content:Landroid/widget/TextView;

.field tv_title:Landroid/widget/TextView;

.method public constructor <init>(Landroid/content/Context;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "bindLayoutId"
    }
  .end annotation
  .registers 3
  .line 41
    invoke-direct { p0, p1 }, Lcom/lxj/xpopup/core/CenterPopupView;-><init>(Landroid/content/Context;)V
    const/4 p1, 0
  .line 33
    iput-boolean p1, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->isHideCancel:Z
  .line 42
    iput p2, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->bindLayoutId:I
  .line 43
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->addInnerContent()V
    return-void
.end method

.method protected applyDarkTheme()V
  .registers 4
  .line 117
    invoke-super { p0 }, Lcom/lxj/xpopup/core/CenterPopupView;->applyDarkTheme()V
  .line 118
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_title:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 119
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_content:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 120
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_cancel:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 121
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_confirm:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_white_color:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 122
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->divider1:Landroid/view/View;
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_list_dark_divider:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
  :L0
  .line 123
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->divider2:Landroid/view/View;
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_list_dark_divider:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
  :L1
    return-void
.end method

.method protected applyLightTheme()V
  .registers 4
  .line 91
    invoke-super { p0 }, Lcom/lxj/xpopup/core/CenterPopupView;->applyLightTheme()V
  .line 92
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_title:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_content_color:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 93
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_content:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_content_color:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 94
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_cancel:Landroid/widget/TextView;
    const-string v1, "#666666"
    invoke-static { v1 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 95
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_confirm:Landroid/widget/TextView;
    invoke-static { }, Lcom/lxj/xpopup/XPopup;->getPrimaryColor()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 96
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->divider1:Landroid/view/View;
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_list_divider:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
  :L0
  .line 97
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->divider2:Landroid/view/View;
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v2, Lcom/lxj/xpopup/R$color;->_xpopup_list_divider:I
    invoke-virtual { v1, v2 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/view/View;->setBackgroundColor(I)V
  :L1
    return-void
.end method

.method public getCancelTextView()Landroid/widget/TextView;
  .registers 2
  .line 109
    sget v0, Lcom/lxj/xpopup/R$id;->tv_cancel:I
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    return-object v0
.end method

.method public getConfirmTextView()Landroid/widget/TextView;
  .registers 2
  .line 113
    sget v0, Lcom/lxj/xpopup/R$id;->tv_confirm:I
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    return-object v0
.end method

.method public getContentTextView()Landroid/widget/TextView;
  .registers 2
  .line 105
    sget v0, Lcom/lxj/xpopup/R$id;->tv_content:I
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    return-object v0
.end method

.method protected getImplLayoutId()I
  .registers 2
  .line 48
    iget v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->bindLayoutId:I
    if-eqz v0, :L0
    iget v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->bindLayoutId:I
    goto :L1
  :L0
    sget v0, Lcom/lxj/xpopup/R$layout;->_xpopup_center_impl_confirm:I
  :L1
    return v0
.end method

.method protected getMaxHeight()I
  .registers 5
  .line 162
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    if-nez v0, :L0
    const/4 v0, 0
    return v0
  :L0
  .line 163
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxHeight:I
    if-nez v0, :L1
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppHeight(Landroid/content/Context;)I
    move-result v0
    int-to-double v0, v0
    const-wide v2, 4605380978949069210L
    mul-double/2addr v0, v2
    double-to-int v0, v0
    goto :L2
  :L1
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget v0, v0, Lcom/lxj/xpopup/core/PopupInfo;->maxHeight:I
  :L2
    return v0
.end method

.method public getTitleTextView()Landroid/widget/TextView;
  .registers 2
  .line 101
    sget v0, Lcom/lxj/xpopup/R$id;->tv_title:I
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    return-object v0
.end method

.method public onClick(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 3
  .line 151
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_cancel:Landroid/widget/TextView;
    if-ne p1, v0, :L1
  .line 152
    iget-object p1, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->cancelListener:Lcom/lxj/xpopup/interfaces/OnCancelListener;
    if-eqz p1, :L0
    invoke-interface { p1 }, Lcom/lxj/xpopup/interfaces/OnCancelListener;->onCancel()V
  :L0
  .line 153
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->dismiss()V
    goto :L3
  :L1
  .line 154
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_confirm:Landroid/widget/TextView;
    if-ne p1, v0, :L3
  .line 155
    iget-object p1, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->confirmListener:Lcom/lxj/xpopup/interfaces/OnConfirmListener;
    if-eqz p1, :L2
    invoke-interface { p1 }, Lcom/lxj/xpopup/interfaces/OnConfirmListener;->onConfirm()V
  :L2
  .line 156
    iget-object p1, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->popupInfo:Lcom/lxj/xpopup/core/PopupInfo;
    iget-object p1, p1, Lcom/lxj/xpopup/core/PopupInfo;->autoDismiss:Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L3
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->dismiss()V
  :L3
    return-void
.end method

.method protected onCreate()V
  .registers 4
  .line 53
    invoke-super { p0 }, Lcom/lxj/xpopup/core/CenterPopupView;->onCreate()V
  .line 54
    sget v0, Lcom/lxj/xpopup/R$id;->tv_title:I
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_title:Landroid/widget/TextView;
  .line 55
    sget v0, Lcom/lxj/xpopup/R$id;->tv_content:I
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_content:Landroid/widget/TextView;
  .line 56
    sget v0, Lcom/lxj/xpopup/R$id;->tv_cancel:I
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_cancel:Landroid/widget/TextView;
  .line 57
    sget v0, Lcom/lxj/xpopup/R$id;->tv_confirm:I
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_confirm:Landroid/widget/TextView;
  .line 58
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_content:Landroid/widget/TextView;
    invoke-static { }, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V
  .line 59
    sget v0, Lcom/lxj/xpopup/R$id;->et_input:I
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/EditText;
    iput-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->et_input:Landroid/widget/EditText;
  .line 60
    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider1:I
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->divider1:Landroid/view/View;
  .line 61
    sget v0, Lcom/lxj/xpopup/R$id;->xpopup_divider2:I
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->divider2:Landroid/view/View;
  .line 63
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_cancel:Landroid/widget/TextView;
    invoke-virtual { v0, p0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 64
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_confirm:Landroid/widget/TextView;
    invoke-virtual { v0, p0 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 66
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->title:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
  .line 67
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_title:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->title:Ljava/lang/CharSequence;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L1
  :L0
  .line 69
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_title:Landroid/widget/TextView;
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->setVisible(Landroid/view/View;Z)V
  :L1
  .line 72
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->content:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L2
  .line 73
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_content:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->content:Ljava/lang/CharSequence;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L3
  :L2
  .line 75
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_content:Landroid/widget/TextView;
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->setVisible(Landroid/view/View;Z)V
  :L3
  .line 77
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->cancelText:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L4
  .line 78
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_cancel:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->cancelText:Ljava/lang/CharSequence;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L4
  .line 80
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->confirmText:Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L5
  .line 81
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_confirm:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->confirmText:Ljava/lang/CharSequence;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L5
  .line 83
    iget-boolean v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->isHideCancel:Z
    if-eqz v0, :L6
  .line 84
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->tv_cancel:Landroid/widget/TextView;
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->setVisible(Landroid/view/View;Z)V
  .line 85
    iget-object v0, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->divider2:Landroid/view/View;
    invoke-static { v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->setVisible(Landroid/view/View;Z)V
  :L6
  .line 87
    invoke-virtual { p0 }, Lcom/lxj/xpopup/impl/ConfirmPopupView;->applyTheme()V
    return-void
.end method

.method public setCancelText(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/ConfirmPopupView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "cancelText"
    }
  .end annotation
  .registers 2
  .line 140
    iput-object p1, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->cancelText:Ljava/lang/CharSequence;
    return-object p0
.end method

.method public setConfirmText(Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/ConfirmPopupView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "confirmText"
    }
  .end annotation
  .registers 2
  .line 145
    iput-object p1, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->confirmText:Ljava/lang/CharSequence;
    return-object p0
.end method

.method public setListener(Lcom/lxj/xpopup/interfaces/OnConfirmListener;Lcom/lxj/xpopup/interfaces/OnCancelListener;)Lcom/lxj/xpopup/impl/ConfirmPopupView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "confirmListener",
      "cancelListener"
    }
  .end annotation
  .registers 3
  .line 127
    iput-object p2, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->cancelListener:Lcom/lxj/xpopup/interfaces/OnCancelListener;
  .line 128
    iput-object p1, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->confirmListener:Lcom/lxj/xpopup/interfaces/OnConfirmListener;
    return-object p0
.end method

.method public setTitleContent(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Lcom/lxj/xpopup/impl/ConfirmPopupView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "title",
      "content",
      "hint"
    }
  .end annotation
  .registers 4
  .line 133
    iput-object p1, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->title:Ljava/lang/CharSequence;
  .line 134
    iput-object p2, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->content:Ljava/lang/CharSequence;
  .line 135
    iput-object p3, p0, Lcom/lxj/xpopup/impl/ConfirmPopupView;->hint:Ljava/lang/CharSequence;
    return-object p0
.end method
