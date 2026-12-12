.class public Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
.super Landroid/widget/PopupWindow;
.source "AlbumListPopWindow.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/luck/picture/lib/dialog/AlbumListPopWindow$OnPopupWindowStatusListener;
  }
.end annotation

.field private final static ALBUM_MAX_COUNT:I = 8

.field private isDismiss:Z

.field private mAdapter:Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;

.field private final mContext:Landroid/content/Context;

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;

.field private windMask:Landroid/view/View;

.field private windowMaxHeight:I

.field private windowStatusListener:Lcom/luck/picture/lib/dialog/AlbumListPopWindow$OnPopupWindowStatusListener;

.method public constructor <init>(Landroid/content/Context;Lcom/luck/picture/lib/config/SelectorConfig;)V
  .registers 4
  .line 43
    invoke-direct { p0 }, Landroid/widget/PopupWindow;-><init>()V
    const/4 v0, 0
  .line 38
    iput-boolean v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->isDismiss:Z
  .line 44
    iput-object p1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mContext:Landroid/content/Context;
  .line 45
    iput-object p2, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
  .line 46
    invoke-static { p1 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object p1
    sget p2, Lcom/luck/picture/lib/R$layout;->ps_window_folder:I
    const/4 v0, 0
    invoke-virtual { p1, p2, v0 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->setContentView(Landroid/view/View;)V
    const/4 p1, -1
  .line 47
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->setWidth(I)V
    const/4 p1, -2
  .line 48
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->setHeight(I)V
  .line 49
    sget p1, Lcom/luck/picture/lib/R$style;->PictureThemeWindowStyle:I
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->setAnimationStyle(I)V
    const/4 p1, 1
  .line 50
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->setFocusable(Z)V
  .line 51
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->setOutsideTouchable(Z)V
  .line 52
    invoke-virtual { p0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->update()V
  .line 53
    invoke-direct { p0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->initViews()V
    return-void
.end method

.method static synthetic access$001(Lcom/luck/picture/lib/dialog/AlbumListPopWindow;)V
  .registers 1
  .line 33
    invoke-super { p0 }, Landroid/widget/PopupWindow;->dismiss()V
    return-void
.end method

.method static synthetic access$102(Lcom/luck/picture/lib/dialog/AlbumListPopWindow;Z)Z
  .registers 2
  .line 33
    iput-boolean p1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->isDismiss:Z
    return p1
.end method

.method public static buildPopWindow(Landroid/content/Context;Lcom/luck/picture/lib/config/SelectorConfig;)Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
  .registers 3
  .line 114
    new-instance v0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-direct { v0, p0, p1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;-><init>(Landroid/content/Context;Lcom/luck/picture/lib/config/SelectorConfig;)V
    return-object v0
.end method

.method private initViews()V
  .registers 5
  .line 57
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mContext:Landroid/content/Context;
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/DensityUtil;->getScreenHeight(Landroid/content/Context;)I
    move-result v0
    int-to-double v0, v0
    const-wide v2, 4603579539098121011L
    mul-double/2addr v0, v2
    double-to-int v0, v0
    iput v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->windowMaxHeight:I
  .line 58
    invoke-virtual { p0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->getContentView()Landroid/view/View;
    move-result-object v0
    sget v1, Lcom/luck/picture/lib/R$id;->folder_list:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;
    iput-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
  .line 59
    invoke-virtual { p0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->getContentView()Landroid/view/View;
    move-result-object v0
    sget v1, Lcom/luck/picture/lib/R$id;->rootViewBg:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->windMask:Landroid/view/View;
  .line 60
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Lcom/luck/picture/lib/decoration/WrapContentLinearLayoutManager;
    iget-object v2, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mContext:Landroid/content/Context;
    invoke-direct { v1, v2 }, Lcom/luck/picture/lib/decoration/WrapContentLinearLayoutManager;-><init>(Landroid/content/Context;)V
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 61
    new-instance v0, Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;
    iget-object v1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-direct { v0, v1 }, Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;-><init>(Lcom/luck/picture/lib/config/SelectorConfig;)V
    iput-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mAdapter:Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;
  .line 62
    iget-object v1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v1, v0 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 63
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->windMask:Landroid/view/View;
    new-instance v1, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$1;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$1;-><init>(Lcom/luck/picture/lib/dialog/AlbumListPopWindow;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 69
    invoke-virtual { p0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->getContentView()Landroid/view/View;
    move-result-object v0
    sget v1, Lcom/luck/picture/lib/R$id;->rootView:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    new-instance v1, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$2;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$2;-><init>(Lcom/luck/picture/lib/dialog/AlbumListPopWindow;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public bindAlbumData(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 81
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mAdapter:Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;->bindAlbumData(Ljava/util/List;)V
  .line 82
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mAdapter:Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;->notifyDataSetChanged()V
  .line 83
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;
    invoke-virtual { v0 }, Landroidx/recyclerview/widget/RecyclerView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
  .line 84
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    const/16 v1, 8
    if-le p1, v1, :L0
    iget p1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->windowMaxHeight:I
    goto :L1
  :L0
    const/4 p1, -2
  :L1
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
    return-void
.end method

.method public changeSelectedAlbumStyle()V
  .registers 10
  .line 141
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mAdapter:Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;->getAlbumList()Ljava/util/List;
    move-result-object v0
    const/4 v1, 0
    move v2, v1
  :L0
  .line 142
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v3
    if-ge v2, v3, :L5
  .line 143
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/luck/picture/lib/entity/LocalMediaFolder;
  .line 144
    invoke-virtual { v3, v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setSelectTag(Z)V
  .line 145
    iget-object v4, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mAdapter:Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;
    invoke-virtual { v4, v2 }, Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;->notifyItemChanged(I)V
    move v4, v1
  :L1
  .line 146
    iget-object v5, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v5 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v5
    if-ge v4, v5, :L4
  .line 147
    iget-object v5, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v5 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectedResult()Ljava/util/ArrayList;
    move-result-object v5
    invoke-virtual { v5, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/luck/picture/lib/entity/LocalMedia;
  .line 148
    invoke-virtual { v3 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5 }, Lcom/luck/picture/lib/entity/LocalMedia;->getParentFolderName()Ljava/lang/String;
    move-result-object v5
    invoke-static { v6, v5 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v5
    if-nez v5, :L3
  .line 149
    invoke-virtual { v3 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getBucketId()J
    move-result-wide v5
    const-wide/16 v7, -1
    cmp-long v5, v5, v7
    if-nez v5, :L2
    goto :L3
  :L2
    add-int/lit8 v4, v4, 1
    goto :L1
  :L3
    const/4 v4, 1
  .line 150
    invoke-virtual { v3, v4 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setSelectTag(Z)V
  .line 151
    iget-object v3, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mAdapter:Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;
    invoke-virtual { v3, v2 }, Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;->notifyItemChanged(I)V
  :L4
    add-int/lit8 v2, v2, 1
    goto :L0
  :L5
    return-void
.end method

.method public dismiss()V
  .registers 3
  .line 160
    iget-boolean v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->isDismiss:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 163
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->windMask:Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setAlpha(F)V
  .line 164
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->windowStatusListener:Lcom/luck/picture/lib/dialog/AlbumListPopWindow$OnPopupWindowStatusListener;
    if-eqz v0, :L1
  .line 165
    invoke-interface { v0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$OnPopupWindowStatusListener;->onDismissPopupWindow()V
  :L1
    const/4 v0, 1
  .line 167
    iput-boolean v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->isDismiss:Z
  .line 168
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->windMask:Landroid/view/View;
    new-instance v1, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$3;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$3;-><init>(Lcom/luck/picture/lib/dialog/AlbumListPopWindow;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public getAlbumList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 88
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mAdapter:Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;->getAlbumList()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getFirstAlbumImageCount()I
  .registers 3
  .line 97
    invoke-virtual { p0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->getFolderCount()I
    move-result v0
    const/4 v1, 0
    if-lez v0, :L0
    invoke-virtual { p0, v1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->getFolder(I)Lcom/luck/picture/lib/entity/LocalMediaFolder;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v0
    return v0
  :L0
    return v1
.end method

.method public getFolder(I)Lcom/luck/picture/lib/entity/LocalMediaFolder;
  .registers 3
  .line 93
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mAdapter:Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;
  .line 92
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;->getAlbumList()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-lez v0, :L0
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mAdapter:Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;
  .line 93
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;->getAlbumList()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p1, v0, :L0
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mAdapter:Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;->getAlbumList()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/luck/picture/lib/entity/LocalMediaFolder;
    return-object p1
  :L0
    const/4 p1, 0
    return-object p1
.end method

.method public getFolderCount()I
  .registers 2
  .line 101
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mAdapter:Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;->getAlbumList()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    return v0
.end method

.method public setOnIBridgeAlbumWidget(Lcom/luck/picture/lib/interfaces/OnAlbumItemClickListener;)V
  .registers 3
  .line 110
    iget-object v0, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->mAdapter:Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/adapter/PictureAlbumAdapter;->setOnIBridgeAlbumWidget(Lcom/luck/picture/lib/interfaces/OnAlbumItemClickListener;)V
    return-void
.end method

.method public setOnPopupWindowStatusListener(Lcom/luck/picture/lib/dialog/AlbumListPopWindow$OnPopupWindowStatusListener;)V
  .registers 2
  .line 184
    iput-object p1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->windowStatusListener:Lcom/luck/picture/lib/dialog/AlbumListPopWindow$OnPopupWindowStatusListener;
    return-void
.end method

.method public showAsDropDown(Landroid/view/View;)V
  .registers 5
  .line 119
    invoke-virtual { p0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->getAlbumList()Ljava/util/List;
    move-result-object v0
    if-eqz v0, :L4
    invoke-virtual { p0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->getAlbumList()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-nez v0, :L0
    goto :L4
  :L0
  .line 122
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isN()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L1
    const/4 v0, 2
  .line 123
    new-array v0, v0, [I
  .line 124
    invoke-virtual { p1, v0 }, Landroid/view/View;->getLocationInWindow([I)V
    const/4 v2, 1
  .line 125
    aget v0, v0, v2
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v2
    add-int/2addr v0, v2
    invoke-virtual { p0, p1, v1, v1, v0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->showAtLocation(Landroid/view/View;III)V
    goto :L2
  :L1
  .line 127
    invoke-super { p0, p1 }, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;)V
  :L2
  .line 129
    iput-boolean v1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->isDismiss:Z
  .line 130
    iget-object p1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->windowStatusListener:Lcom/luck/picture/lib/dialog/AlbumListPopWindow$OnPopupWindowStatusListener;
    if-eqz p1, :L3
  .line 131
    invoke-interface { p1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow$OnPopupWindowStatusListener;->onShowPopupWindow()V
  :L3
  .line 133
    iget-object p1, p0, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->windMask:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const/high16 v0, 16256
    invoke-virtual { p1, v0 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    const-wide/16 v0, 250
    invoke-virtual { p1, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    invoke-virtual { p1, v0, v1 }, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/view/ViewPropertyAnimator;->start()V
  .line 134
    invoke-virtual { p0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->changeSelectedAlbumStyle()V
  :L4
    return-void
.end method
