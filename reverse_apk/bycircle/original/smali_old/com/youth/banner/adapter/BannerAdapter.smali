.class public abstract Lcom/youth/banner/adapter/BannerAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.implements Lcom/youth/banner/holder/IViewHolder;
.source "BannerAdapter.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    "VH:",
    "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
    ">",
    "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
    "TVH;>;",
    "Lcom/youth/banner/holder/IViewHolder<",
    "TT;TVH;>;"
  }
.end annotation

.field protected mDatas:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "TT;>;"
    }
  .end annotation
.end field

.field private mIncreaseCount:I

.field private mOnBannerListener:Lcom/youth/banner/listener/OnBannerListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/youth/banner/listener/OnBannerListener<",
      "TT;>;"
    }
  .end annotation
.end field

.field private mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TVH;"
    }
  .end annotation
.end field

.method public constructor <init>(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "TT;>;)V"
    }
  .end annotation
  .registers 3
  .line 27
    invoke-direct { p0 }, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V
  .line 22
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/youth/banner/adapter/BannerAdapter;->mDatas:Ljava/util/List;
    const/4 v0, 2
  .line 25
    iput v0, p0, Lcom/youth/banner/adapter/BannerAdapter;->mIncreaseCount:I
  .line 28
    invoke-virtual { p0, p1 }, Lcom/youth/banner/adapter/BannerAdapter;->setDatas(Ljava/util/List;)V
    return-void
.end method

.method public getData(I)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 3
  .line 52
    iget-object v0, p0, Lcom/youth/banner/adapter/BannerAdapter;->mDatas:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    if-le p1, v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 55
    iget-object v0, p0, Lcom/youth/banner/adapter/BannerAdapter;->mDatas:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public getItemCount()I
  .registers 3
  .line 103
    invoke-virtual { p0 }, Lcom/youth/banner/adapter/BannerAdapter;->getRealCount()I
    move-result v0
    const/4 v1, 1
    if-le v0, v1, :L0
    invoke-virtual { p0 }, Lcom/youth/banner/adapter/BannerAdapter;->getRealCount()I
    move-result v0
    iget v1, p0, Lcom/youth/banner/adapter/BannerAdapter;->mIncreaseCount:I
    add-int/2addr v0, v1
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/youth/banner/adapter/BannerAdapter;->getRealCount()I
    move-result v0
  :L1
    return v0
.end method

.method public getRealCount()I
  .registers 2
  .line 107
    iget-object v0, p0, Lcom/youth/banner/adapter/BannerAdapter;->mDatas:Ljava/util/List;
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
  :L1
    return v0
.end method

.method public getRealData(I)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)TT;"
    }
  .end annotation
  .registers 3
  .line 65
    invoke-virtual { p0, p1 }, Lcom/youth/banner/adapter/BannerAdapter;->getRealPosition(I)I
    move-result p1
  .line 66
    iget-object v0, p0, Lcom/youth/banner/adapter/BannerAdapter;->mDatas:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    add-int/lit8 v0, v0, -1
    if-le p1, v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 69
    iget-object v0, p0, Lcom/youth/banner/adapter/BannerAdapter;->mDatas:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public getRealPosition(I)I
  .registers 4
  .line 111
    iget v0, p0, Lcom/youth/banner/adapter/BannerAdapter;->mIncreaseCount:I
    const/4 v1, 2
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    invoke-virtual { p0 }, Lcom/youth/banner/adapter/BannerAdapter;->getRealCount()I
    move-result v1
    invoke-static { v0, p1, v1 }, Lcom/youth/banner/util/BannerUtils;->getRealPosition(ZII)I
    move-result p1
    return p1
.end method

.method public getViewHolder()Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TVH;"
    }
  .end annotation
  .registers 2
  .line 119
    iget-object v0, p0, Lcom/youth/banner/adapter/BannerAdapter;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    return-object v0
.end method

.method synthetic lambda$onBindViewHolder$0$com\u002dyouth\u002dbanner\u002dadapter\u002dBannerAdapter(Ljava/lang/Object;ILandroid/view/View;)V
  .registers 4
  .line 82
    iget-object p3, p0, Lcom/youth/banner/adapter/BannerAdapter;->mOnBannerListener:Lcom/youth/banner/listener/OnBannerListener;
    invoke-interface { p3, p1, p2 }, Lcom/youth/banner/listener/OnBannerListener;->OnBannerClick(Ljava/lang/Object;I)V
    return-void
.end method

.method synthetic lambda$onCreateViewHolder$1$com\u002dyouth\u002dbanner\u002dadapter\u002dBannerAdapter(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;Landroid/view/View;)V
  .registers 4
  .line 92
    iget-object p2, p0, Lcom/youth/banner/adapter/BannerAdapter;->mOnBannerListener:Lcom/youth/banner/listener/OnBannerListener;
    if-eqz p2, :L0
  .line 93
    iget-object p2, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    sget v0, Lcom/youth/banner/R$id;->banner_data_key:I
    invoke-virtual { p2, v0 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object p2
  .line 94
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    sget v0, Lcom/youth/banner/R$id;->banner_pos_key:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  .line 95
    iget-object v0, p0, Lcom/youth/banner/adapter/BannerAdapter;->mOnBannerListener:Lcom/youth/banner/listener/OnBannerListener;
    invoke-interface { v0, p2, p1 }, Lcom/youth/banner/listener/OnBannerListener;->OnBannerClick(Ljava/lang/Object;I)V
  :L0
    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TVH;I)V"
    }
  .end annotation
  .registers 7
  .line 75
    iput-object p1, p0, Lcom/youth/banner/adapter/BannerAdapter;->mViewHolder:Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 76
    invoke-virtual { p0, p2 }, Lcom/youth/banner/adapter/BannerAdapter;->getRealPosition(I)I
    move-result p2
  .line 77
    iget-object v0, p0, Lcom/youth/banner/adapter/BannerAdapter;->mDatas:Ljava/util/List;
    invoke-interface { v0, p2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
  .line 78
    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    sget v2, Lcom/youth/banner/R$id;->banner_data_key:I
    invoke-virtual { v1, v2, v0 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
  .line 79
    iget-object v1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    sget v2, Lcom/youth/banner/R$id;->banner_pos_key:I
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-virtual { v1, v2, v3 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
  .line 80
    iget-object v1, p0, Lcom/youth/banner/adapter/BannerAdapter;->mDatas:Ljava/util/List;
    invoke-interface { v1, p2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/youth/banner/adapter/BannerAdapter;->getRealCount()I
    move-result v2
    invoke-virtual { p0, p1, v1, p2, v2 }, Lcom/youth/banner/adapter/BannerAdapter;->onBindView(Ljava/lang/Object;Ljava/lang/Object;II)V
  .line 81
    iget-object v1, p0, Lcom/youth/banner/adapter/BannerAdapter;->mOnBannerListener:Lcom/youth/banner/listener/OnBannerListener;
    if-eqz v1, :L0
  .line 82
    iget-object p1, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    new-instance v1, Lcom/youth/banner/adapter/BannerAdapter$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0, v0, p2 }, Lcom/youth/banner/adapter/BannerAdapter$$ExternalSyntheticLambda1;-><init>(Lcom/youth/banner/adapter/BannerAdapter;Ljava/lang/Object;I)V
    invoke-virtual { p1, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  :L0
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/view/ViewGroup;",
      "I)TVH;"
    }
  .end annotation
  .registers 4
  .line 90
    invoke-virtual { p0, p1, p2 }, Lcom/youth/banner/adapter/BannerAdapter;->onCreateHolder(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
  .line 91
    iget-object p2, p1, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;
    new-instance v0, Lcom/youth/banner/adapter/BannerAdapter$$ExternalSyntheticLambda0;
    invoke-direct { v0, p0, p1 }, Lcom/youth/banner/adapter/BannerAdapter$$ExternalSyntheticLambda0;-><init>(Lcom/youth/banner/adapter/BannerAdapter;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    invoke-virtual { p2, v0 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-object p1
.end method

.method public setDatas(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "TT;>;)V"
    }
  .end annotation
  .registers 3
    if-nez p1, :L0
  .line 38
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
  :L0
  .line 40
    iget-object v0, p0, Lcom/youth/banner/adapter/BannerAdapter;->mDatas:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  .line 41
    iget-object v0, p0, Lcom/youth/banner/adapter/BannerAdapter;->mDatas:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 42
    invoke-virtual { p0 }, Lcom/youth/banner/adapter/BannerAdapter;->notifyDataSetChanged()V
    return-void
.end method

.method public setIncreaseCount(I)V
  .registers 2
  .line 123
    iput p1, p0, Lcom/youth/banner/adapter/BannerAdapter;->mIncreaseCount:I
    return-void
.end method

.method public setOnBannerListener(Lcom/youth/banner/listener/OnBannerListener;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/youth/banner/listener/OnBannerListener<",
      "TT;>;)V"
    }
  .end annotation
  .registers 2
  .line 115
    iput-object p1, p0, Lcom/youth/banner/adapter/BannerAdapter;->mOnBannerListener:Lcom/youth/banner/listener/OnBannerListener;
    return-void
.end method
