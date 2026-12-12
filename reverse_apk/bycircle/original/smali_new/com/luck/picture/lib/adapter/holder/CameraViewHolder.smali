.class public Lcom/luck/picture/lib/adapter/holder/CameraViewHolder;
.super Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;
.source "CameraViewHolder.java"

.method public constructor <init>(Landroid/view/View;)V
  .registers 6
  .line 20
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;-><init>(Landroid/view/View;)V
  .line 21
    sget v0, Lcom/luck/picture/lib/R$id;->tvCamera:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
  .line 22
    invoke-static { }, Lcom/luck/picture/lib/config/SelectorProviders;->getInstance()Lcom/luck/picture/lib/config/SelectorProviders;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/luck/picture/lib/config/SelectorProviders;->getSelectorConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v1
    iput-object v1, p0, Lcom/luck/picture/lib/adapter/holder/CameraViewHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
  .line 23
    iget-object v1, p0, Lcom/luck/picture/lib/adapter/holder/CameraViewHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getSelectMainStyle()Lcom/luck/picture/lib/style/SelectMainStyle;
    move-result-object v1
  .line 24
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterCameraBackgroundColor()I
    move-result v2
  .line 25
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v3
    if-eqz v3, :L0
  .line 26
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setBackgroundColor(I)V
  :L0
  .line 28
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterCameraDrawableTop()I
    move-result v2
  .line 29
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v3
    if-eqz v3, :L1
    const/4 v3, 0
  .line 30
    invoke-virtual { v0, v3, v2, v3, v3 }, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V
  :L1
  .line 32
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterCameraTextResId()I
    move-result v2
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L2
  .line 33
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterCameraTextResId()I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v2
    goto :L3
  :L2
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterCameraText()Ljava/lang/String;
    move-result-object v2
  :L3
  .line 34
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkTextValidity(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L4
  .line 35
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    goto :L5
  :L4
  .line 37
    iget-object v2, p0, Lcom/luck/picture/lib/adapter/holder/CameraViewHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v2, v2, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofAudio()I
    move-result v3
    if-ne v2, v3, :L5
  .line 38
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p1
    sget v2, Lcom/luck/picture/lib/R$string;->ps_tape:I
    invoke-virtual { p1, v2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L5
  .line 41
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterCameraTextSize()I
    move-result p1
  .line 42
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v2
    if-eqz v2, :L6
    int-to-float p1, p1
  .line 43
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextSize(F)V
  :L6
  .line 45
    invoke-virtual { v1 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterCameraTextColor()I
    move-result p1
  .line 46
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L7
  .line 47
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
  :L7
    return-void
.end method
