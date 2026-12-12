.class public Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "PictureImageGridAdapter.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
    "Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;",
    ">;"
  }
.end annotation

.field public final static ADAPTER_TYPE_AUDIO:I = 4

.field public final static ADAPTER_TYPE_CAMERA:I = 1

.field public final static ADAPTER_TYPE_IMAGE:I = 2

.field public final static ADAPTER_TYPE_VIDEO:I = 3

.field private isDisplayCamera:Z

.field private listener:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;

.field private final mConfig:Lcom/luck/picture/lib/config/SelectorConfig;

.field private final mContext:Landroid/content/Context;

.field private mData:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(Landroid/content/Context;Lcom/luck/picture/lib/config/SelectorConfig;)V
  .registers 4
  .line 56
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V
  .line 45
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mData:Ljava/util/ArrayList;
  .line 57
    iput-object p2, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mConfig:Lcom/luck/picture/lib/config/SelectorConfig;
  .line 58
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mContext:Landroid/content/Context;
    return-void
.end method

.method static synthetic access$000(Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;)Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->listener:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;
    return-object p0
.end method

.method private getItemResourceId(I)I
  .registers 4
    const/4 v0, 1
    if-eq p1, v0, :L8
    const/4 v0, 4
    const/4 v1, 3
    if-eq p1, v1, :L5
    if-eq p1, v0, :L2
  .line 125
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mContext:Landroid/content/Context;
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-static { p1, v1, v0 }, Lcom/luck/picture/lib/config/InjectResourceSource;->getLayoutResource(Landroid/content/Context;ILcom/luck/picture/lib/config/SelectorConfig;)I
    move-result p1
    if-eqz p1, :L0
    goto :L1
  :L0
  .line 126
    sget p1, Lcom/luck/picture/lib/R$layout;->ps_item_grid_image:I
  :L1
    return p1
  :L2
  .line 122
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mContext:Landroid/content/Context;
    const/4 v0, 5
    iget-object v1, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-static { p1, v0, v1 }, Lcom/luck/picture/lib/config/InjectResourceSource;->getLayoutResource(Landroid/content/Context;ILcom/luck/picture/lib/config/SelectorConfig;)I
    move-result p1
    if-eqz p1, :L3
    goto :L4
  :L3
  .line 123
    sget p1, Lcom/luck/picture/lib/R$layout;->ps_item_grid_audio:I
  :L4
    return p1
  :L5
  .line 119
    iget-object p1, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mContext:Landroid/content/Context;
    iget-object v1, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-static { p1, v0, v1 }, Lcom/luck/picture/lib/config/InjectResourceSource;->getLayoutResource(Landroid/content/Context;ILcom/luck/picture/lib/config/SelectorConfig;)I
    move-result p1
    if-eqz p1, :L6
    goto :L7
  :L6
  .line 120
    sget p1, Lcom/luck/picture/lib/R$layout;->ps_item_grid_video:I
  :L7
    return p1
  :L8
  .line 117
    sget p1, Lcom/luck/picture/lib/R$layout;->ps_item_grid_camera:I
    return p1
.end method

.method public getData()Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/ArrayList<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 78
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mData:Ljava/util/ArrayList;
    return-object v0
.end method

.method public getItemCount()I
  .registers 2
  .line 152
    iget-boolean v0, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->isDisplayCamera:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mData:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    add-int/lit8 v0, v0, 1
    goto :L1
  :L0
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mData:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
  :L1
    return v0
.end method

.method public getItemViewType(I)I
  .registers 3
  .line 87
    iget-boolean v0, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->isDisplayCamera:Z
    if-eqz v0, :L0
    if-nez p1, :L0
    const/4 p1, 1
    return p1
  :L0
    if-eqz v0, :L1
    add-int/lit8 p1, p1, -1
  :L1
  .line 91
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mData:Ljava/util/ArrayList;
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getMimeType()Ljava/lang/String;
    move-result-object p1
  .line 92
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasVideo(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L2
    const/4 p1, 3
    return p1
  :L2
  .line 94
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasAudio(Ljava/lang/String;)Z
    move-result p1
    if-eqz p1, :L3
    const/4 p1, 4
    return p1
  :L3
    const/4 p1, 2
    return p1
.end method

.method public isDataEmpty()Z
  .registers 2
  .line 82
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mData:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isDisplayCamera()Z
  .registers 2
  .line 70
    iget-boolean v0, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->isDisplayCamera:Z
    return v0
.end method

.method public notifyItemPositionChanged(I)V
  .registers 2
  .line 53
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->notifyItemChanged(I)V
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .registers 3
  .line 25
    check-cast p1, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->onBindViewHolder(Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;I)V
    return-void
.end method

.method public onBindViewHolder(Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;I)V
  .registers 5
  .line 132
    invoke-virtual { p0, p2 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getItemViewType(I)I
    move-result v0
    const/4 v1, 1
    if-ne v0, v1, :L0
  .line 133
    iget-object p1, p1, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->itemView:Landroid/view/View;
    new-instance p2, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$1;
    invoke-direct { p2, p0 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$1;-><init>(Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;)V
    invoke-virtual { p1, p2 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :L2
  :L0
  .line 142
    iget-boolean v0, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->isDisplayCamera:Z
    if-eqz v0, :L1
    add-int/lit8 p2, p2, -1
  :L1
  .line 143
    iget-object v0, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mData:Ljava/util/ArrayList;
    invoke-virtual { v0, p2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/luck/picture/lib/entity/LocalMedia;
  .line 144
    invoke-virtual { p1, v0, p2 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->bindData(Lcom/luck/picture/lib/entity/LocalMedia;I)V
  .line 145
    iget-object p2, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->listener:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;
    invoke-virtual { p1, p2 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->setOnItemClickListener(Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;)V
  :L2
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .registers 3
  .line 25
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;
    move-result-object p1
    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;
  .registers 5
  .line 104
    invoke-direct { p0, p2 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getItemResourceId(I)I
    move-result v0
    iget-object v1, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-static { p1, p2, v0, v1 }, Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;->generate(Landroid/view/ViewGroup;IILcom/luck/picture/lib/config/SelectorConfig;)Lcom/luck/picture/lib/adapter/holder/BaseRecyclerMediaHolder;
    move-result-object p1
    return-object p1
.end method

.method public setDataAndDataSetChanged(Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
  .registers 2
    if-eqz p1, :L0
  .line 64
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->mData:Ljava/util/ArrayList;
  .line 65
    invoke-virtual { p0 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->notifyDataSetChanged()V
  :L0
    return-void
.end method

.method public setDisplayCamera(Z)V
  .registers 2
  .line 74
    iput-boolean p1, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->isDisplayCamera:Z
    return-void
.end method

.method public setOnItemClickListener(Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;)V
  .registers 2
  .line 159
    iput-object p1, p0, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->listener:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;
    return-void
.end method
