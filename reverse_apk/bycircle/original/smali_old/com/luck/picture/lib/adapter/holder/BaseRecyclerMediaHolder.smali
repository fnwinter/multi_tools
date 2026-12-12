.class public Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "BaseRecyclerMediaHolder.java"

.field public btnCheck:Landroid/view/View;

.field private defaultColorFilter:Landroid/graphics/ColorFilter;

.field public isHandleMask:Z

.field public isSelectNumberStyle:Z

.field public ivPicture:Landroid/widget/ImageView;

.field private listener:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;

.field public mContext:Landroid/content/Context;

.field private maskWhiteColorFilter:Landroid/graphics/ColorFilter;

.field private selectColorFilter:Landroid/graphics/ColorFilter;

.field public selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;

.field public tvCheck:Landroid/widget/TextView;

.method public constructor <init>(Landroid/view/View;)V
  .registers 2
  .line 60
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lcom/luck/picture/lib/config/SelectorConfig;)V
  .registers 9
  .line 64
    invoke-direct { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V
  .line 65
    iput-object p2, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
  .line 66
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->mContext:Landroid/content/Context;
  .line 67
    sget v1, Lcom/luck/picture/lib/R$color;->ps_color_20:I
    invoke-static { v0, v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->getColorFilter(Landroid/content/Context;I)Landroid/graphics/ColorFilter;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->defaultColorFilter:Landroid/graphics/ColorFilter;
  .line 68
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->mContext:Landroid/content/Context;
    sget v1, Lcom/luck/picture/lib/R$color;->ps_color_80:I
    invoke-static { v0, v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->getColorFilter(Landroid/content/Context;I)Landroid/graphics/ColorFilter;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectColorFilter:Landroid/graphics/ColorFilter;
  .line 69
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->mContext:Landroid/content/Context;
    sget v1, Lcom/luck/picture/lib/R$color;->ps_color_half_white:I
    invoke-static { v0, v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->getColorFilter(Landroid/content/Context;I)Landroid/graphics/ColorFilter;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->maskWhiteColorFilter:Landroid/graphics/ColorFilter;
  .line 70
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getSelectMainStyle()Lcom/luck/picture/lib/style/SelectMainStyle;
    move-result-object v0
  .line 71
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/SelectMainStyle;->isSelectNumberStyle()Z
    move-result v1
    iput-boolean v1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->isSelectNumberStyle:Z
  .line 72
    sget v1, Lcom/luck/picture/lib/R$id;->ivPicture:I
    invoke-virtual { p1, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/ImageView;
    iput-object v1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->ivPicture:Landroid/widget/ImageView;
  .line 73
    sget v1, Lcom/luck/picture/lib/R$id;->tvCheck:I
    invoke-virtual { p1, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v1
    check-cast v1, Landroid/widget/TextView;
    iput-object v1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
  .line 74
    sget v1, Lcom/luck/picture/lib/R$id;->btnCheck:I
    invoke-virtual { p1, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->btnCheck:Landroid/view/View;
  .line 75
    iget p1, p2, Lcom/luck/picture/lib/config/SelectorConfig;->selectionMode:I
    const/4 v1, 0
    const/4 v2, 1
    if-ne p1, v2, :L0
    iget-boolean p1, p2, Lcom/luck/picture/lib/config/SelectorConfig;->isDirectReturnSingle:Z
    if-eqz p1, :L0
  .line 76
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
    const/16 v3, 8
    invoke-virtual { p1, v3 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 77
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->btnCheck:Landroid/view/View;
    invoke-virtual { p1, v3 }, Landroid/view/View;->setVisibility(I)V
    goto :L1
  :L0
  .line 79
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 80
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->btnCheck:Landroid/view/View;
    invoke-virtual { p1, v1 }, Landroid/view/View;->setVisibility(I)V
  :L1
  .line 83
    iget-boolean p1, p2, Lcom/luck/picture/lib/config/SelectorConfig;->isDirectReturnSingle:Z
    if-nez p1, :L2
    iget p1, p2, Lcom/luck/picture/lib/config/SelectorConfig;->selectionMode:I
    if-eq p1, v2, :L3
    iget p1, p2, Lcom/luck/picture/lib/config/SelectorConfig;->selectionMode:I
    const/4 p2, 2
    if-ne p1, p2, :L2
    goto :L3
  :L2
    move v2, v1
  :L3
    iput-boolean v2, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->isHandleMask:Z
  .line 86
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterSelectTextSize()I
    move-result p1
  .line 87
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result p2
    if-eqz p2, :L4
  .line 88
    iget-object p2, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
    int-to-float p1, p1
    invoke-virtual { p2, p1 }, Landroid/widget/TextView;->setTextSize(F)V
  :L4
  .line 90
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterSelectTextColor()I
    move-result p1
  .line 91
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result p2
    if-eqz p2, :L5
  .line 92
    iget-object p2, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
    invoke-virtual { p2, p1 }, Landroid/widget/TextView;->setTextColor(I)V
  :L5
  .line 94
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getSelectBackground()I
    move-result p1
  .line 95
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result p2
    if-eqz p2, :L6
  .line 96
    iget-object p2, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
    invoke-virtual { p2, p1 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  :L6
  .line 98
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterSelectStyleGravity()[I
    move-result-object p1
  .line 99
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkArrayValidity([I)Z
    move-result p2
    if-eqz p2, :L11
  .line 100
    iget-object p2, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
    invoke-virtual { p2 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
    instance-of p2, p2, Landroid/widget/RelativeLayout$LayoutParams;
    const/16 v2, 21
    if-eqz p2, :L8
  .line 101
    iget-object p2, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
    invoke-virtual { p2 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
    check-cast p2, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual { p2, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 102
    array-length p2, p1
    move v3, v1
  :L7
    if-ge v3, p2, :L8
    aget v4, p1, v3
  .line 103
    iget-object v5, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
    invoke-virtual { v5 }, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v5
    check-cast v5, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual { v5, v4 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    add-int/lit8 v3, v3, 1
    goto :L7
  :L8
  .line 106
    iget-object p2, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->btnCheck:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
    instance-of p2, p2, Landroid/widget/RelativeLayout$LayoutParams;
    if-eqz p2, :L10
  .line 107
    iget-object p2, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->btnCheck:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
    check-cast p2, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual { p2, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->removeRule(I)V
  .line 108
    array-length p2, p1
  :L9
    if-ge v1, p2, :L10
    aget v2, p1, v1
  .line 109
    iget-object v3, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->btnCheck:Landroid/view/View;
    invoke-virtual { v3 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v3
    check-cast v3, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual { v3, v2 }, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V
    add-int/lit8 v1, v1, 1
    goto :L9
  :L10
  .line 113
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterSelectClickArea()I
    move-result p1
  .line 114
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result p2
    if-eqz p2, :L11
  .line 115
    iget-object p2, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->btnCheck:Landroid/view/View;
    invoke-virtual { p2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p2
  .line 116
    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->width:I
  .line 117
    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I
  :L11
    return-void
.end method

.method static synthetic access$000(Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;)Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;
  .registers 1
  .line 35
    iget-object p0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->listener:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;
    return-object p0
.end method

.method static synthetic access$100(Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;Lcom/luck/picture/lib/entity/LocalMedia;)Z
  .registers 2
  .line 35
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->isSelected(Lcom/luck/picture/lib/entity/LocalMedia;)Z
    move-result p0
    return p0
.end method

.method static synthetic access$200(Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;Z)V
  .registers 2
  .line 35
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectedMedia(Z)V
    return-void
.end method

.method private dispatchHandleMask(Lcom/luck/picture/lib/entity/LocalMedia;)V
  .registers 5
  .line 233
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v0
    if-lez v0, :L10
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectedResult()Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L10
  .line 234
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isWithVideoImage:Z
    const v1, 2147483647
    const/4 v2, 1
    if-eqz v0, :L1
  .line 235
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectionMode:I
    if-ne v0, v2, :L0
  .line 236
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v0
    if-ne v0, v1, :L10
    goto :L9
  :L0
  .line 238
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v0
    iget-object v1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->maxSelectNum:I
    if-ne v0, v1, :L10
    goto :L9
  :L1
  .line 241
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getResultFirstMimeType()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasVideo(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L6
  .line 243
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectionMode:I
    if-ne v0, v2, :L2
    goto :L5
  :L2
  .line 246
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->maxVideoSelectNum:I
    if-lez v0, :L3
  .line 247
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->maxVideoSelectNum:I
    goto :L4
  :L3
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->maxSelectNum:I
  :L4
    move v1, v0
  :L5
  .line 249
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v0
    if-eq v0, v1, :L9
  .line 250
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getMimeType()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasImage(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L10
    goto :L9
  :L6
  .line 253
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectionMode:I
    if-ne v0, v2, :L7
    goto :L8
  :L7
  .line 256
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v1, v0, Lcom/luck/picture/lib/config/SelectorConfig;->maxSelectNum:I
  :L8
  .line 258
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v0
    if-eq v0, v1, :L9
  .line 259
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getMimeType()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasVideo(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L10
  :L9
  .line 264
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->ivPicture:Landroid/widget/ImageView;
    iget-object v1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->maskWhiteColorFilter:Landroid/graphics/ColorFilter;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V
  .line 265
    invoke-virtual { p1, v2 }, Lcom/luck/picture/lib/entity/LocalMedia;->setMaxSelectEnabledMask(Z)V
    goto :L11
  :L10
    const/4 v0, 0
  .line 267
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/entity/LocalMedia;->setMaxSelectEnabledMask(Z)V
  :L11
    return-void
.end method

.method public static generate(Landroid/view/ViewGroup;IILcom/luck/picture/lib/config/SelectorConfig;)Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;
  .registers 6
  .line 46
    invoke-virtual { p0 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, p2, p0, v1 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object p0
    const/4 p2, 1
    if-eq p1, p2, :L2
    const/4 p2, 3
    if-eq p1, p2, :L1
    const/4 p2, 4
    if-eq p1, p2, :L0
  .line 55
    new-instance p1, Lcom/luck/picture/lib/adapter/holder/ImageViewHolder;
    invoke-direct { p1, p0, p3 }, Lcom/luck/picture/lib/adapter/holder/ImageViewHolder;-><init>(Landroid/view/View;Lcom/luck/picture/lib/config/SelectorConfig;)V
    return-object p1
  :L0
  .line 53
    new-instance p1, Lcom/luck/picture/lib/adapter/holder/AudioViewHolder;
    invoke-direct { p1, p0, p3 }, Lcom/luck/picture/lib/adapter/holder/AudioViewHolder;-><init>(Landroid/view/View;Lcom/luck/picture/lib/config/SelectorConfig;)V
    return-object p1
  :L1
  .line 51
    new-instance p1, Lcom/luck/picture/lib/adapter/holder/VideoViewHolder;
    invoke-direct { p1, p0, p3 }, Lcom/luck/picture/lib/adapter/holder/VideoViewHolder;-><init>(Landroid/view/View;Lcom/luck/picture/lib/config/SelectorConfig;)V
    return-object p1
  :L2
  .line 49
    new-instance p1, Lcom/luck/picture/lib/adapter/holder/CameraViewHolder;
    invoke-direct { p1, p0 }, Lcom/luck/picture/lib/adapter/holder/CameraViewHolder;-><init>(Landroid/view/View;)V
    return-object p1
.end method

.method private isSelected(Lcom/luck/picture/lib/entity/LocalMedia;)Z
  .registers 5
  .line 294
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectedResult()Ljava/util/ArrayList;
    move-result-object v0
  .line 295
    invoke-interface { v0, p1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 297
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getCompareLocalMedia()Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object v1
    if-eqz v1, :L0
  .line 298
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->isEditorImage()Z
    move-result v2
    if-eqz v2, :L0
  .line 299
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getCutPath()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v2 }, Lcom/luck/picture/lib/entity/LocalMedia;->setCutPath(Ljava/lang/String;)V
  .line 300
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getCutPath()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    xor-int/lit8 v2, v2, 1
    invoke-virtual { p1, v2 }, Lcom/luck/picture/lib/entity/LocalMedia;->setCut(Z)V
  .line 301
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->isEditorImage()Z
    move-result v1
    invoke-virtual { p1, v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->setEditorImage(Z)V
  :L0
    return v0
.end method

.method private notifySelectNumberStyle(Lcom/luck/picture/lib/entity/LocalMedia;)V
  .registers 8
  .line 311
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
    const-string v1, ""
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v0, 0
  :L0
  .line 312
    iget-object v1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v1
    if-ge v0, v1, :L3
  .line 313
    iget-object v1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectedResult()Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/luck/picture/lib/entity/LocalMedia;
  .line 314
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getPath()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getPath()Ljava/lang/String;
    move-result-object v3
    invoke-static { v2, v3 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L1
  .line 315
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getId()J
    move-result-wide v2
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getId()J
    move-result-wide v4
    cmp-long v2, v2, v4
    if-nez v2, :L2
  :L1
  .line 316
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getNum()I
    move-result v2
    invoke-virtual { p1, v2 }, Lcom/luck/picture/lib/entity/LocalMedia;->setNum(I)V
  .line 317
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getPosition()I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/luck/picture/lib/entity/LocalMedia;->setPosition(I)V
  .line 318
    iget-object v1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getNum()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/ValueOf;->toString(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
    return-void
.end method

.method private selectedMedia(Z)V
  .registers 3
  .line 277
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->isSelected()Z
    move-result v0
    if-eq v0, p1, :L0
  .line 278
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setSelected(Z)V
  :L0
  .line 280
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isDirectReturnSingle:Z
    if-eqz v0, :L1
  .line 281
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->ivPicture:Landroid/widget/ImageView;
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->defaultColorFilter:Landroid/graphics/ColorFilter;
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V
    goto :L4
  :L1
  .line 283
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->ivPicture:Landroid/widget/ImageView;
    if-eqz p1, :L2
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectColorFilter:Landroid/graphics/ColorFilter;
    goto :L3
  :L2
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->defaultColorFilter:Landroid/graphics/ColorFilter;
  :L3
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V
  :L4
    return-void
.end method

.method public bindData(Lcom/luck/picture/lib/entity/LocalMedia;I)V
  .registers 5
  .line 129
    invoke-virtual { p0 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->getAbsoluteAdapterPosition()I
    move-result v0
    iput v0, p1, Lcom/luck/picture/lib/entity/LocalMedia;->position:I
  .line 131
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->isSelected(Lcom/luck/picture/lib/entity/LocalMedia;)Z
    move-result v0
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectedMedia(Z)V
  .line 133
    iget-boolean v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->isSelectNumberStyle:Z
    if-eqz v0, :L0
  .line 134
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->notifySelectNumberStyle(Lcom/luck/picture/lib/entity/LocalMedia;)V
  :L0
  .line 137
    iget-boolean v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->isHandleMask:Z
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isMaxSelectEnabledMask:Z
    if-eqz v0, :L1
  .line 138
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->dispatchHandleMask(Lcom/luck/picture/lib/entity/LocalMedia;)V
  :L1
  .line 141
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getPath()Ljava/lang/String;
    move-result-object v0
  .line 142
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->isEditorImage()Z
    move-result v1
    if-eqz v1, :L2
  .line 143
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getCutPath()Ljava/lang/String;
    move-result-object v0
  :L2
  .line 146
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->loadCover(Ljava/lang/String;)V
  .line 148
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->tvCheck:Landroid/widget/TextView;
    new-instance v1, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder$1;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder$1;-><init>(Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 155
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->btnCheck:Landroid/view/View;
    new-instance v1, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder$2;
    invoke-direct { v1, p0, p2, p1 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder$2;-><init>(Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;ILcom/luck/picture/lib/entity/LocalMedia;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 184
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->itemView:Landroid/view/View;
    new-instance v1, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder$3;
    invoke-direct { v1, p0, p2 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder$3;-><init>(Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;I)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .line 194
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->itemView:Landroid/view/View;
    new-instance v1, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder$4;
    invoke-direct { v1, p0, p1, p2 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder$4;-><init>(Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;Lcom/luck/picture/lib/entity/LocalMedia;I)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method protected loadCover(Ljava/lang/String;)V
  .registers 5
  .line 222
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->imageEngine:Lcom/luck/picture/lib/engine/ImageEngine;
    if-eqz v0, :L0
  .line 223
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->imageEngine:Lcom/luck/picture/lib/engine/ImageEngine;
    iget-object v1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->ivPicture:Landroid/widget/ImageView;
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->ivPicture:Landroid/widget/ImageView;
    invoke-interface { v0, v1, p1, v2 }, Lcom/luck/picture/lib/engine/ImageEngine;->loadGridImage(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;)V
  :L0
    return-void
.end method

.method public setOnItemClickListener(Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;)V
  .registers 2
  .line 326
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->listener:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;
    return-void
.end method
