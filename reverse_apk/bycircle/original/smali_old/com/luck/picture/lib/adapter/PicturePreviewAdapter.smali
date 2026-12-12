.class public Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "PicturePreviewAdapter.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
    "Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;",
    ">;"
  }
.end annotation

.field private mData:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;"
    }
  .end annotation
.end field

.field private final mHolderCache:Ljava/util/LinkedHashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashMap<",
      "Ljava/lang/Integer;",
      "Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;",
      ">;"
    }
  .end annotation
.end field

.field private onPreviewEventListener:Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;

.field private final selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;

.method public constructor <init>()V
  .registers 2
  .line 35
    invoke-static { }, Lcom/luck/picture/lib/config/SelectorProviders;->getInstance()Lcom/luck/picture/lib/config/SelectorProviders;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorProviders;->getSelectorConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;-><init>(Lcom/luck/picture/lib/config/SelectorConfig;)V
    return-void
.end method

.method public constructor <init>(Lcom/luck/picture/lib/config/SelectorConfig;)V
  .registers 3
  .line 38
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V
  .line 31
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-direct { v0 }, Ljava/util/LinkedHashMap;-><init>()V
    iput-object v0, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->mHolderCache:Ljava/util/LinkedHashMap;
  .line 39
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-void
.end method

.method public destroy()V
  .registers 4
  .line 173
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->mHolderCache:Ljava/util/LinkedHashMap;
    invoke-virtual { v0 }, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
  .line 174
    iget-object v2, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->mHolderCache:Ljava/util/LinkedHashMap;
    invoke-virtual { v2, v1 }, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
    if-eqz v1, :L0
  .line 176
    invoke-virtual { v1 }, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;->release()V
    goto :L0
  :L1
    return-void
.end method

.method public getCurrentHolder(I)Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
  .registers 3
  .line 43
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->mHolderCache:Ljava/util/LinkedHashMap;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
    return-object p1
.end method

.method public getItem(I)Lcom/luck/picture/lib/entity/LocalMedia;
  .registers 3
  .line 79
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->mData:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-le p1, v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 82
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->mData:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/luck/picture/lib/entity/LocalMedia;
    return-object p1
.end method

.method public getItemCount()I
  .registers 2
  .line 98
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->mData:Ljava/util/List;
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public getItemViewType(I)I
  .registers 3
  .line 87
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->mData:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/entity/LocalMedia;->getMimeType()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasVideo(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p1, 2
    return p1
  :L0
  .line 89
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->mData:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getMimeType()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasAudio(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L1
    const/4 p1, 3
    return p1
  :L1
    const/4 p1, 1
    return p1
.end method

.method public isPlaying(I)Z
  .registers 2
  .line 165
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->getCurrentHolder(I)Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
    move-result-object p1
    if-eqz p1, :L0
  .line 166
    invoke-virtual { p1 }, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;->isPlaying()Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 3
  .line 27
    check-cast p1, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->onBindViewHolder(Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;I)V
    return-void
.end method

.method public onBindViewHolder(Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;I)V
  .registers 6
  .line 72
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->onPreviewEventListener:Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;->setOnPreviewEventListener(Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;)V
  .line 73
    invoke-virtual { p0, p2 }, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->getItem(I)Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object v0
  .line 74
    iget-object v1, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->mHolderCache:Ljava/util/LinkedHashMap;
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-virtual { v1, v2, p1 }, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 75
    invoke-virtual { p1, v0, p2 }, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;->bindData(Lcom/luck/picture/lib/entity/LocalMedia;I)V
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 3
  .line 27
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
    move-result-object p1
    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
  .registers 6
    const/4 v0, 2
    if-ne p2, v0, :L2
  .line 59
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v0
    const/16 v1, 8
    iget-object v2, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-static { v0, v1, v2 }, Lcom/luck/picture/lib/config/InjectResourceSource;->getLayoutResource(Landroid/content/Context;ILcom/luck/picture/lib/config/SelectorConfig;)I
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 60
    sget v0, Lcom/luck/picture/lib/R$layout;->ps_preview_video:I
  :L1
    invoke-static { p1, p2, v0 }, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;->generate(Landroid/view/ViewGroup;II)Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
    move-result-object p1
    return-object p1
  :L2
    const/4 v0, 3
    if-ne p2, v0, :L5
  .line 62
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v0
    const/16 v1, 10
    iget-object v2, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-static { v0, v1, v2 }, Lcom/luck/picture/lib/config/InjectResourceSource;->getLayoutResource(Landroid/content/Context;ILcom/luck/picture/lib/config/SelectorConfig;)I
    move-result v0
    if-eqz v0, :L3
    goto :L4
  :L3
  .line 63
    sget v0, Lcom/luck/picture/lib/R$layout;->ps_preview_audio:I
  :L4
    invoke-static { p1, p2, v0 }, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;->generate(Landroid/view/ViewGroup;II)Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
    move-result-object p1
    return-object p1
  :L5
  .line 65
    invoke-virtual { p1 }, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;
    move-result-object v0
    const/4 v1, 7
    iget-object v2, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-static { v0, v1, v2 }, Lcom/luck/picture/lib/config/InjectResourceSource;->getLayoutResource(Landroid/content/Context;ILcom/luck/picture/lib/config/SelectorConfig;)I
    move-result v0
    if-eqz v0, :L6
    goto :L7
  :L6
  .line 66
    sget v0, Lcom/luck/picture/lib/R$layout;->ps_preview_image:I
  :L7
    invoke-static { p1, p2, v0 }, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;->generate(Landroid/view/ViewGroup;II)Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 2
  .line 27
    check-cast p1, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->onViewAttachedToWindow(Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;)V
    return-void
.end method

.method public onViewAttachedToWindow(Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;)V
  .registers 2
  .line 103
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 104
    invoke-virtual { p1 }, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;->onViewAttachedToWindow()V
    return-void
.end method

.method public bridge synthetic onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .registers 2
  .line 27
    check-cast p1, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->onViewDetachedFromWindow(Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;)V
    return-void
.end method

.method public onViewDetachedFromWindow(Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;)V
  .registers 2
  .line 109
    invoke-super { p0, p1 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewDetachedFromWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
  .line 110
    invoke-virtual { p1 }, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;->onViewDetachedFromWindow()V
    return-void
.end method

.method public setCoverScaleType(I)V
  .registers 4
  .line 119
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->getCurrentHolder(I)Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
    move-result-object v0
    if-eqz v0, :L1
  .line 121
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->getItem(I)Lcom/luck/picture/lib/entity/LocalMedia;
    move-result-object p1
  .line 122
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getWidth()I
    move-result v1
    if-nez v1, :L0
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getHeight()I
    move-result p1
    if-nez p1, :L0
  .line 123
    iget-object p1, v0, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;->coverImageView:Lcom/luck/picture/lib/photoview/PhotoView;
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/photoview/PhotoView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    goto :L1
  :L0
  .line 125
    iget-object p1, v0, Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;->coverImageView:Lcom/luck/picture/lib/photoview/PhotoView;
    sget-object v0, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/photoview/PhotoView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  :L1
    return-void
.end method

.method public setData(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 47
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->mData:Ljava/util/List;
    return-void
.end method

.method public setOnPreviewEventListener(Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;)V
  .registers 2
  .line 51
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->onPreviewEventListener:Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder$OnPreviewEventListener;
    return-void
.end method

.method public setVideoPlayButtonUI(I)V
  .registers 3
  .line 136
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->getCurrentHolder(I)Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
    move-result-object p1
  .line 137
    instance-of v0, p1, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    if-eqz v0, :L0
  .line 138
    check-cast p1, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
  .line 139
    invoke-virtual { p1 }, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->isPlaying()Z
    move-result v0
    if-nez v0, :L0
  .line 140
    iget-object p1, p1, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->ivPlayButton:Landroid/widget/ImageView;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setVisibility(I)V
  :L0
    return-void
.end method

.method public startAutoVideoPlay(I)V
  .registers 3
  .line 151
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/adapter/PicturePreviewAdapter;->getCurrentHolder(I)Lcom/luck/picture/lib/adapter/holder/BasePreviewHolder;
    move-result-object p1
  .line 152
    instance-of v0, p1, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
    if-eqz v0, :L0
  .line 153
    check-cast p1, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;
  .line 154
    invoke-virtual { p1 }, Lcom/luck/picture/lib/adapter/holder/PreviewVideoHolder;->startPlay()V
  :L0
    return-void
.end method
