.class public Lcom/luck/picture/lib/adapter/holder/AudioViewHolder;
.super Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;
.source "AudioViewHolder.java"

.field private final tvDuration:Landroid/widget/TextView;

.method public constructor <init>(Landroid/view/View;Lcom/luck/picture/lib/config/SelectorConfig;)V
  .registers 6
  .line 25
    invoke-direct { p0, p1, p2 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;-><init>(Landroid/view/View;Lcom/luck/picture/lib/config/SelectorConfig;)V
  .line 26
    sget p2, Lcom/luck/picture/lib/R$id;->tv_duration:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/TextView;
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/holder/AudioViewHolder;->tvDuration:Landroid/widget/TextView;
  .line 27
    iget-object p2, p0, Lcom/luck/picture/lib/adapter/holder/AudioViewHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object p2, p2, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
    invoke-virtual { p2 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getSelectMainStyle()Lcom/luck/picture/lib/style/SelectMainStyle;
    move-result-object p2
  .line 28
    invoke-virtual { p2 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterDurationDrawableLeft()I
    move-result v0
  .line 29
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L0
  .line 30
    invoke-virtual { p1, v0, v2, v2, v2 }, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V
  :L0
  .line 32
    invoke-virtual { p2 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterDurationTextSize()I
    move-result v0
  .line 33
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v1
    if-eqz v1, :L1
    int-to-float v0, v0
  .line 34
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextSize(F)V
  :L1
  .line 36
    invoke-virtual { p2 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterDurationTextColor()I
    move-result v0
  .line 37
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L2
  .line 38
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setTextColor(I)V
  :L2
  .line 41
    invoke-virtual { p2 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterDurationBackgroundResources()I
    move-result v0
  .line 42
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v1
    if-eqz v1, :L3
  .line 43
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  :L3
  .line 46
    invoke-virtual { p2 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterDurationGravity()[I
    move-result-object p2
  .line 47
    invoke-static { p2 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkArrayValidity([I)Z
    move-result v0
    if-eqz v0, :L5
  .line 48
    invoke-virtual { p1 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    instance-of v0, v0, Landroid/widget/RelativeLayout$LayoutParams;
    if-eqz v0, :L5
  .line 49
    invoke-virtual { p1 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v0, 12
    invoke-virtual { p1, v0 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 50
    array-length p1, p2
  :L4
    if-ge v2, p1, :L5
    aget v0, p2, v2
  .line 51
    iget-object v1, p0, Lcom/luck/picture/lib/adapter/holder/AudioViewHolder;->tvDuration:Landroid/widget/TextView;
    invoke-virtual { v1 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    check-cast v1, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual { v1, v0 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    add-int/lit8 v2, v2, 1
    goto :L4
  :L5
    return-void
.end method

.method public bindData(Lcom/luck/picture/lib/entity/LocalMedia;I)V
  .registers 5
  .line 59
    invoke-super { p0, p1, p2 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->bindData(Lcom/luck/picture/lib/entity/LocalMedia;I)V
  .line 60
    iget-object p2, p0, Lcom/luck/picture/lib/adapter/holder/AudioViewHolder;->tvDuration:Landroid/widget/TextView;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getDuration()J
    move-result-wide v0
    invoke-static { v0, v1 }, Lcom/luck/picture/lib/utils/DateUtils;->formatDurationTime(J)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method protected loadCover(Ljava/lang/String;)V
  .registers 3
  .line 65
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/AudioViewHolder;->ivPicture:Landroid/widget/ImageView;
    sget v0, Lcom/luck/picture/lib/R$drawable;->ps_audio_placeholder:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
    return-void
.end method
