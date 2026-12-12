.class public Lcom/luck/picture/lib/PictureSelectorFragment;
.super Lcom/luck/picture/lib/basic/PictureCommonFragment;
.implements Lcom/luck/picture/lib/interfaces/OnRecyclerViewPreloadMoreListener;
.implements Lcom/luck/picture/lib/basic/IPictureSelectorEvent;
.source "PictureSelectorFragment.java"

.field private final static LOCK:Ljava/lang/Object;

.field private static SELECT_ANIM_DURATION:I = 135

.field public final static TAG:Ljava/lang/String; = "PictureSelectorFragment"

.field private albumListPopWindow:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;

.field private allFolderSize:I

.field private bottomNarBar:Lcom/luck/picture/lib/widget/BottomNavBar;

.field private completeSelectView:Lcom/luck/picture/lib/widget/CompleteSelectView;

.field private currentPosition:I

.field private intervalClickTime:J

.field private isCameraCallback:Z

.field private isDisplayCamera:Z

.field private isMemoryRecycling:Z

.field private mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;

.field private mDragSelectTouchListener:Lcom/luck/picture/lib/widget/SlideSelectTouchListener;

.field private mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;

.field private titleBar:Lcom/luck/picture/lib/widget/TitleBar;

.field private tvCurrentDataTime:Landroid/widget/TextView;

.field private tvDataEmpty:Landroid/widget/TextView;

.method static constructor <clinit>()V
  .registers 1
  .line 87
    new-instance v0, Ljava/lang/Object;
    invoke-direct { v0 }, Ljava/lang/Object;-><init>()V
    sput-object v0, Lcom/luck/picture/lib/PictureSelectorFragment;->LOCK:Ljava/lang/Object;
    return-void
.end method

.method public constructor <init>()V
  .registers 3
  .line 84
    invoke-direct { p0 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;-><init>()V
    const-wide/16 v0, 0
  .line 98
    iput-wide v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->intervalClickTime:J
    const/4 v0, -1
  .line 100
    iput v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->currentPosition:I
    return-void
.end method

.method static synthetic access$000(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    return-object p0
.end method

.method static synthetic access$100(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$1000(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/widget/TitleBar;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
    return-object p0
.end method

.method static synthetic access$1100(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$1200(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 1
  .line 84
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->beginLoadData()V
    return-void
.end method

.method static synthetic access$1300(Lcom/luck/picture/lib/PictureSelectorFragment;)Z
  .registers 1
  .line 84
    iget-boolean p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isDisplayCamera:Z
    return p0
.end method

.method static synthetic access$1302(Lcom/luck/picture/lib/PictureSelectorFragment;Z)Z
  .registers 2
  .line 84
    iput-boolean p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isDisplayCamera:Z
    return p1
.end method

.method static synthetic access$1400(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$1500(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$1600(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$1700(Lcom/luck/picture/lib/PictureSelectorFragment;)I
  .registers 1
  .line 84
    iget p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    return p0
.end method

.method static synthetic access$1800(Lcom/luck/picture/lib/PictureSelectorFragment;Ljava/util/ArrayList;)V
  .registers 2
  .line 84
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->setAdapterData(Ljava/util/ArrayList;)V
    return-void
.end method

.method static synthetic access$1902(Lcom/luck/picture/lib/PictureSelectorFragment;I)I
  .registers 2
  .line 84
    iput p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    return p1
.end method

.method static synthetic access$200(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$2002(Lcom/luck/picture/lib/PictureSelectorFragment;I)I
  .registers 2
  .line 84
    iput p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    return p1
.end method

.method static synthetic access$2100(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$2200(Lcom/luck/picture/lib/PictureSelectorFragment;)I
  .registers 1
  .line 84
    iget p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    return p0
.end method

.method static synthetic access$2300(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$2400(Lcom/luck/picture/lib/PictureSelectorFragment;Ljava/util/ArrayList;Z)V
  .registers 3
  .line 84
    invoke-direct { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->handleSwitchAlbum(Ljava/util/ArrayList;Z)V
    return-void
.end method

.method static synthetic access$2500(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$2600(Lcom/luck/picture/lib/PictureSelectorFragment;)I
  .registers 1
  .line 84
    iget p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    return p0
.end method

.method static synthetic access$2700(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$2800(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/loader/IBridgeMediaLoader;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mLoader:Lcom/luck/picture/lib/loader/IBridgeMediaLoader;
    return-object p0
.end method

.method static synthetic access$2900(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$300(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 1
  .line 84
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->onExitPictureSelector()V
    return-void
.end method

.method static synthetic access$3000(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/widget/SlideSelectTouchListener;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mDragSelectTouchListener:Lcom/luck/picture/lib/widget/SlideSelectTouchListener;
    return-object p0
.end method

.method static synthetic access$3100(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$3200(Lcom/luck/picture/lib/PictureSelectorFragment;IZ)V
  .registers 3
  .line 84
    invoke-direct { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->onStartPreview(IZ)V
    return-void
.end method

.method static synthetic access$3300(Lcom/luck/picture/lib/PictureSelectorFragment;ZLjava/util/List;)V
  .registers 3
  .line 84
    invoke-direct { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->handleAllAlbumData(ZLjava/util/List;)V
    return-void
.end method

.method static synthetic access$3400(Lcom/luck/picture/lib/PictureSelectorFragment;Ljava/util/ArrayList;Z)V
  .registers 3
  .line 84
    invoke-direct { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->handleFirstPageMedia(Ljava/util/ArrayList;Z)V
    return-void
.end method

.method static synthetic access$3500(Lcom/luck/picture/lib/PictureSelectorFragment;Lcom/luck/picture/lib/entity/LocalMediaFolder;)V
  .registers 2
  .line 84
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->handleInAppDirAllMedia(Lcom/luck/picture/lib/entity/LocalMediaFolder;)V
    return-void
.end method

.method static synthetic access$3600(Lcom/luck/picture/lib/PictureSelectorFragment;)I
  .registers 1
  .line 84
    iget p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->currentPosition:I
    return p0
.end method

.method static synthetic access$3700(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$3800(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$3902(I)I
  .registers 1
  .line 84
    sput p0, Lcom/luck/picture/lib/PictureSelectorFragment;->SELECT_ANIM_DURATION:I
    return p0
.end method

.method static synthetic access$400(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 1
  .line 84
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->dispatchTransformResult()V
    return-void
.end method

.method static synthetic access$4000(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$4100(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$4200(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$4300(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 1
  .line 84
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->dispatchTransformResult()V
    return-void
.end method

.method static synthetic access$4400(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$4500(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$4600(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$4700(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$4800(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$4900(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 1
  .line 84
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->setCurrentMediaCreateTimeText()V
    return-void
.end method

.method static synthetic access$500(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$5000(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 1
  .line 84
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->showCurrentMediaCreateTimeUI()V
    return-void
.end method

.method static synthetic access$5100(Lcom/luck/picture/lib/PictureSelectorFragment;)V
  .registers 1
  .line 84
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->hideCurrentMediaCreateTimeUI()V
    return-void
.end method

.method static synthetic access$5200(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$5300(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$5400(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method static synthetic access$5500(Lcom/luck/picture/lib/PictureSelectorFragment;Ljava/util/ArrayList;)V
  .registers 2
  .line 84
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->setAdapterDataComplete(Ljava/util/ArrayList;)V
    return-void
.end method

.method static synthetic access$5600(Lcom/luck/picture/lib/PictureSelectorFragment;Ljava/util/List;Z)V
  .registers 3
  .line 84
    invoke-direct { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->handleMoreMediaData(Ljava/util/List;Z)V
    return-void
.end method

.method static synthetic access$600(Lcom/luck/picture/lib/PictureSelectorFragment;)J
  .registers 3
  .line 84
    iget-wide v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->intervalClickTime:J
    return-wide v0
.end method

.method static synthetic access$602(Lcom/luck/picture/lib/PictureSelectorFragment;J)J
  .registers 3
  .line 84
    iput-wide p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->intervalClickTime:J
    return-wide p1
.end method

.method static synthetic access$700(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/widget/RecyclerPreloadView;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    return-object p0
.end method

.method static synthetic access$800(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->albumListPopWindow:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    return-object p0
.end method

.method static synthetic access$900(Lcom/luck/picture/lib/PictureSelectorFragment;)Lcom/luck/picture/lib/config/SelectorConfig;
  .registers 1
  .line 84
    iget-object p0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    return-object p0
.end method

.method private addAlbumPopWindowAction()V
  .registers 3
  .line 516
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->albumListPopWindow:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    new-instance v1, Lcom/luck/picture/lib/PictureSelectorFragment$7;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$7;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->setOnIBridgeAlbumWidget(Lcom/luck/picture/lib/interfaces/OnAlbumItemClickListener;)V
    return-void
.end method

.method private addRecyclerAction()V
  .registers 4
  .line 820
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    new-instance v1, Lcom/luck/picture/lib/PictureSelectorFragment$16;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$16;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->setOnItemClickListener(Lcom/luck/picture/lib/adapter/PictureImageGridAdapter$OnItemClickListener;)V
  .line 874
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    new-instance v1, Lcom/luck/picture/lib/PictureSelectorFragment$17;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$17;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setOnRecyclerViewScrollStateListener(Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollStateListener;)V
  .line 889
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    new-instance v1, Lcom/luck/picture/lib/PictureSelectorFragment$18;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$18;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setOnRecyclerViewScrollListener(Lcom/luck/picture/lib/interfaces/OnRecyclerViewScrollListener;)V
  .line 905
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isFastSlidingSelect:Z
    if-eqz v0, :L0
  .line 906
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
  .line 907
    new-instance v1, Lcom/luck/picture/lib/widget/SlideSelectionHandler;
    new-instance v2, Lcom/luck/picture/lib/PictureSelectorFragment$19;
    invoke-direct { v2, p0, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment$19;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;Ljava/util/HashSet;)V
    invoke-direct { v1, v2 }, Lcom/luck/picture/lib/widget/SlideSelectionHandler;-><init>(Lcom/luck/picture/lib/widget/SlideSelectionHandler$ISelectionHandler;)V
  .line 928
    new-instance v0, Lcom/luck/picture/lib/widget/SlideSelectTouchListener;
    invoke-direct { v0 }, Lcom/luck/picture/lib/widget/SlideSelectTouchListener;-><init>()V
  .line 929
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v2 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->isDisplayCamera()Z
    move-result v2
    invoke-virtual { v0, v2 }, Lcom/luck/picture/lib/widget/SlideSelectTouchListener;->setRecyclerViewHeaderCount(I)Lcom/luck/picture/lib/widget/SlideSelectTouchListener;
    move-result-object v0
  .line 930
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/widget/SlideSelectTouchListener;->withSelectListener(Lcom/luck/picture/lib/widget/SlideSelectTouchListener$OnSlideSelectListener;)Lcom/luck/picture/lib/widget/SlideSelectTouchListener;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mDragSelectTouchListener:Lcom/luck/picture/lib/widget/SlideSelectTouchListener;
  .line 931
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { v1, v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->addOnItemTouchListener(Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;)V
  :L0
    return-void
.end method

.method private beginLoadData()V
  .registers 3
    const/4 v0, 0
    const/4 v1, 0
  .line 474
    invoke-virtual { p0, v0, v1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->onPermissionExplainEvent(Z[Ljava/lang/String;)V
  .line 475
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isOnlySandboxDir:Z
    if-eqz v0, :L0
  .line 476
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->loadOnlyInAppDirectoryAllMediaData()V
    return-void
  :L0
  .line 478
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->loadAllAlbumData()V
    return-void
.end method

.method private checkNotifyStrategy(Z)Z
  .registers 6
  .line 190
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isMaxSelectEnabledMask:Z
    const/4 v1, 0
    if-eqz v0, :L12
  .line 191
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isWithVideoImage:Z
    const/4 v2, 1
    if-eqz v0, :L3
  .line 192
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectionMode:I
    if-ne v0, v2, :L0
    goto/16 :L12
  :L0
  .line 195
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v0
    iget-object v3, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v3, v3, Lcom/luck/picture/lib/config/SelectorConfig;->maxSelectNum:I
    if-eq v0, v3, :L2
    if-nez p1, :L1
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
  .line 196
    invoke-virtual { p1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result p1
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->maxSelectNum:I
    sub-int/2addr v0, v2
    if-ne p1, v0, :L1
    goto :L2
  :L1
    return v1
  :L2
    return v2
  :L3
  .line 199
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v0
    if-eqz v0, :L11
    if-eqz p1, :L4
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v0
    if-ne v0, v2, :L4
    goto :L11
  :L4
  .line 203
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getResultFirstMimeType()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/config/PictureMimeType;->isHasVideo(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L9
  .line 204
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->maxVideoSelectNum:I
    if-lez v0, :L5
  .line 205
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->maxVideoSelectNum:I
    goto :L6
  :L5
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->maxSelectNum:I
  :L6
  .line 206
    iget-object v3, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v3 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v3
    if-eq v3, v0, :L8
    if-nez p1, :L7
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
  .line 207
    invoke-virtual { p1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result p1
    sub-int/2addr v0, v2
    if-ne p1, v0, :L7
    goto :L8
  :L7
    return v1
  :L8
    return v2
  :L9
  .line 209
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v0
    iget-object v3, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v3, v3, Lcom/luck/picture/lib/config/SelectorConfig;->maxSelectNum:I
    if-eq v0, v3, :L11
    if-nez p1, :L10
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
  .line 210
    invoke-virtual { p1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result p1
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->maxSelectNum:I
    sub-int/2addr v0, v2
    if-ne p1, v0, :L10
    goto :L11
  :L10
    return v1
  :L11
    return v2
  :L12
    return v1
.end method

.method private handleAllAlbumData(ZLjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 649
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->isDestroy(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 652
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result v0
    if-lez v0, :L6
    const/4 v0, 0
    if-eqz p1, :L1
  .line 655
    invoke-interface { p2, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/luck/picture/lib/entity/LocalMediaFolder;
  .line 656
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iput-object p1, v0, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
    goto :L3
  :L1
  .line 658
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
    if-eqz p1, :L2
  .line 659
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
    goto :L3
  :L2
  .line 661
    invoke-interface { p2, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/luck/picture/lib/entity/LocalMediaFolder;
  .line 662
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iput-object p1, v0, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
  :L3
  .line 665
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/widget/TitleBar;->setTitle(Ljava/lang/String;)V
  .line 666
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->albumListPopWindow:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-virtual { v0, p2 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->bindAlbumData(Ljava/util/List;)V
  .line 667
    iget-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean p2, p2, Lcom/luck/picture/lib/config/SelectorConfig;->isPageStrategy:Z
    if-eqz p2, :L5
  .line 668
    iget-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean p2, p2, Lcom/luck/picture/lib/config/SelectorConfig;->isPreloadFirst:Z
    if-eqz p2, :L4
  .line 669
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    const/4 p2, 1
    invoke-virtual { p1, p2 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setEnabledLoadMore(Z)V
    return-void
  :L4
  .line 671
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getBucketId()J
    move-result-wide p1
    invoke-virtual { p0, p1, p2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->loadFirstPageMediaData(J)V
    return-void
  :L5
  .line 674
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getData()Ljava/util/ArrayList;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->setAdapterData(Ljava/util/ArrayList;)V
    return-void
  :L6
  .line 677
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->showDataNull()V
    return-void
.end method

.method private handleFirstPageMedia(Ljava/util/ArrayList;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;Z)V"
    }
  .end annotation
  .registers 4
  .line 706
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->isDestroy(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 709
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { v0, p2 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setEnabledLoadMore(Z)V
  .line 710
    iget-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { p2 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isEnabledLoadMore()Z
    move-result p2
    if-eqz p2, :L1
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p2
    if-nez p2, :L1
  .line 713
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->onRecyclerViewPreloadMore()V
    return-void
  :L1
  .line 715
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->setAdapterData(Ljava/util/ArrayList;)V
    return-void
.end method

.method private handleInAppDirAllMedia(Lcom/luck/picture/lib/entity/LocalMediaFolder;)V
  .registers 5
  .line 740
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->isDestroy(Landroid/app/Activity;)Z
    move-result v0
    if-nez v0, :L5
  .line 741
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->sandboxDir:Ljava/lang/String;
    if-eqz p1, :L0
    const/4 v1, 1
    goto :L1
  :L0
    const/4 v1, 0
  :L1
    if-eqz v1, :L2
  .line 743
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderName()Ljava/lang/String;
    move-result-object v0
    goto :L3
  :L2
    new-instance v2, Ljava/io/File;
    invoke-direct { v2, v0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v0
  :L3
  .line 744
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
    invoke-virtual { v2, v0 }, Lcom/luck/picture/lib/widget/TitleBar;->setTitle(Ljava/lang/String;)V
    if-eqz v1, :L4
  .line 746
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iput-object p1, v0, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
  .line 747
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getData()Ljava/util/ArrayList;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->setAdapterData(Ljava/util/ArrayList;)V
    return-void
  :L4
  .line 749
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->showDataNull()V
  :L5
    return-void
.end method

.method private handleMoreMediaData(Ljava/util/List;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;Z)V"
    }
  .end annotation
  .registers 5
  .line 1091
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->isDestroy(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
    goto :L3
  :L0
  .line 1094
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { v0, p2 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setEnabledLoadMore(Z)V
  .line 1095
    iget-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { p2 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isEnabledLoadMore()Z
    move-result p2
    if-eqz p2, :L3
  .line 1096
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->removePageCameraRepeatData(Ljava/util/List;)V
  .line 1097
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p2
    if-lez p2, :L1
  .line 1098
    iget-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { p2 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/util/ArrayList;->size()I
    move-result p2
  .line 1099
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
  .line 1100
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getItemCount()I
    move-result v1
    invoke-virtual { v0, p2, v1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->notifyItemRangeChanged(II)V
  .line 1101
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->hideDataNull()V
    goto :L2
  :L1
  .line 1104
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->onRecyclerViewPreloadMore()V
  :L2
  .line 1106
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p1
    const/16 p2, 10
    if-ge p1, p2, :L3
  .line 1108
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->getScrollX()I
    move-result p2
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->getScrollY()I
    move-result v0
    invoke-virtual { p1, p2, v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->onScrolled(II)V
  :L3
    return-void
.end method

.method private handleRecoverAlbumData(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMediaFolder;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 403
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->isDestroy(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 406
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    if-lez v0, :L4
  .line 408
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
    if-eqz v0, :L1
  .line 409
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
    goto :L2
  :L1
    const/4 v0, 0
  .line 411
    invoke-interface { p1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/luck/picture/lib/entity/LocalMediaFolder;
  .line 412
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iput-object v0, v1, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
  :L2
  .line 414
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/luck/picture/lib/widget/TitleBar;->setTitle(Ljava/lang/String;)V
  .line 415
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->albumListPopWindow:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-virtual { v1, p1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->bindAlbumData(Ljava/util/List;)V
  .line 416
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->isPageStrategy:Z
    if-eqz p1, :L3
  .line 417
    new-instance p1, Ljava/util/ArrayList;
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->dataSource:Ljava/util/ArrayList;
    invoke-direct { p1, v0 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->handleFirstPageMedia(Ljava/util/ArrayList;Z)V
    return-void
  :L3
  .line 419
    invoke-virtual { v0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getData()Ljava/util/ArrayList;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->setAdapterData(Ljava/util/ArrayList;)V
    return-void
  :L4
  .line 422
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->showDataNull()V
    return-void
.end method

.method private handleSwitchAlbum(Ljava/util/ArrayList;Z)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;Z)V"
    }
  .end annotation
  .registers 4
  .line 577
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->isDestroy(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 580
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { v0, p2 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setEnabledLoadMore(Z)V
  .line 581
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p2
    if-nez p2, :L1
  .line 583
    iget-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { p2 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/util/ArrayList;->clear()V
  :L1
  .line 585
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->setAdapterData(Ljava/util/ArrayList;)V
  .line 586
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    const/4 p2, 0
    invoke-virtual { p1, p2, p2 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->onScrolled(II)V
  .line 587
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { p1, p2 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->smoothScrollToPosition(I)V
    return-void
.end method

.method private hideCurrentMediaCreateTimeUI()V
  .registers 4
  .line 966
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isDisplayTimeAxis:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lez v0, :L0
  .line 967
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->tvCurrentDataTime:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v1, 250
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L0
    return-void
.end method

.method private hideDataNull()V
  .registers 3
  .line 1285
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->tvDataEmpty:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getVisibility()I
    move-result v0
    if-nez v0, :L0
  .line 1286
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->tvDataEmpty:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  :L0
    return-void
.end method

.method private initAlbumListPopWindow()V
  .registers 3
  .line 372
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-static { v0, v1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->buildPopWindow(Landroid/content/Context;Lcom/luck/picture/lib/config/SelectorConfig;)Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->albumListPopWindow:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
  .line 373
    new-instance v1, Lcom/luck/picture/lib/PictureSelectorFragment$4;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$4;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->setOnPopupWindowStatusListener(Lcom/luck/picture/lib/dialog/AlbumListPopWindow$OnPopupWindowStatusListener;)V
  .line 388
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->addAlbumPopWindowAction()V
    return-void
.end method

.method private initBottomNavBar()V
  .registers 3
  .line 592
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->bottomNarBar:Lcom/luck/picture/lib/widget/BottomNavBar;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->setBottomNavBarStyle()V
  .line 593
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->bottomNarBar:Lcom/luck/picture/lib/widget/BottomNavBar;
    new-instance v1, Lcom/luck/picture/lib/PictureSelectorFragment$8;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$8;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/widget/BottomNavBar;->setOnBottomNavBarListener(Lcom/luck/picture/lib/widget/BottomNavBar$OnBottomNavBarListener;)V
  .line 604
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->bottomNarBar:Lcom/luck/picture/lib/widget/BottomNavBar;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->setSelectedChange()V
    return-void
.end method

.method private initComplete()V
  .registers 4
  .line 281
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectionMode:I
    const/4 v1, 1
    const/4 v2, 0
    if-ne v0, v1, :L0
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isDirectReturnSingle:Z
    if-eqz v0, :L0
  .line 282
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getTitleBarStyle()Lcom/luck/picture/lib/style/TitleBarStyle;
    move-result-object v0
    invoke-virtual { v0, v2 }, Lcom/luck/picture/lib/style/TitleBarStyle;->setHideCancelButton(Z)V
  .line 283
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/TitleBar;->getTitleCancelView()Landroid/widget/TextView;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 284
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->completeSelectView:Lcom/luck/picture/lib/widget/CompleteSelectView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setVisibility(I)V
    return-void
  :L0
  .line 286
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->completeSelectView:Lcom/luck/picture/lib/widget/CompleteSelectView;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setCompleteSelectViewStyle()V
  .line 287
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->completeSelectView:Lcom/luck/picture/lib/widget/CompleteSelectView;
    invoke-virtual { v0, v2 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setSelectedChange(Z)V
  .line 288
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getSelectMainStyle()Lcom/luck/picture/lib/style/SelectMainStyle;
    move-result-object v0
  .line 289
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/SelectMainStyle;->isCompleteSelectRelativeTop()Z
    move-result v0
    if-eqz v0, :L2
  .line 290
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->completeSelectView:Lcom/luck/picture/lib/widget/CompleteSelectView;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    instance-of v0, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;
    if-eqz v0, :L1
  .line 291
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->completeSelectView:Lcom/luck/picture/lib/widget/CompleteSelectView;
  .line 292
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;
    sget v1, Lcom/luck/picture/lib/R$id;->title_bar:I
    iput v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topToTop:I
  .line 293
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->completeSelectView:Lcom/luck/picture/lib/widget/CompleteSelectView;
  .line 294
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;
    sget v1, Lcom/luck/picture/lib/R$id;->title_bar:I
    iput v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->bottomToBottom:I
  .line 295
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isPreviewFullScreenMode:Z
    if-eqz v0, :L2
  .line 296
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->completeSelectView:Lcom/luck/picture/lib/widget/CompleteSelectView;
  .line 297
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/DensityUtil;->getStatusBarHeight(Landroid/content/Context;)I
    move-result v1
    iput v1, v0, Landroidx/constraintlayout/widget/ConstraintLayout$LayoutParams;->topMargin:I
    goto :L2
  :L1
  .line 299
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->completeSelectView:Lcom/luck/picture/lib/widget/CompleteSelectView;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    instance-of v0, v0, Landroid/widget/RelativeLayout$LayoutParams;
    if-eqz v0, :L2
  .line 300
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isPreviewFullScreenMode:Z
    if-eqz v0, :L2
  .line 301
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->completeSelectView:Lcom/luck/picture/lib/widget/CompleteSelectView;
  .line 302
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/DensityUtil;->getStatusBarHeight(Landroid/content/Context;)I
    move-result v1
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I
  :L2
  .line 306
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->completeSelectView:Lcom/luck/picture/lib/widget/CompleteSelectView;
    new-instance v1, Lcom/luck/picture/lib/PictureSelectorFragment$2;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$2;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method private initRecycler(Landroid/view/View;)V
  .registers 7
  .line 770
    sget v0, Lcom/luck/picture/lib/R$id;->recycler:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    iput-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
  .line 771
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
  .line 772
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getSelectMainStyle()Lcom/luck/picture/lib/style/SelectMainStyle;
    move-result-object v0
  .line 773
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getMainListBackgroundColor()I
    move-result v1
  .line 774
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkStyleValidity(I)Z
    move-result v2
    if-eqz v2, :L0
  .line 775
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { v2, v1 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setBackgroundColor(I)V
    goto :L1
  :L0
  .line 777
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getAppContext()Landroid/content/Context;
    move-result-object v2
    sget v3, Lcom/luck/picture/lib/R$color;->ps_color_black:I
    invoke-static { v2, v3 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v2
    invoke-virtual { v1, v2 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setBackgroundColor(I)V
  :L1
  .line 779
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->imageSpanCount:I
    if-gtz v1, :L2
    const/4 v1, 4
    goto :L3
  :L2
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->imageSpanCount:I
  :L3
  .line 780
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { v2 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->getItemDecorationCount()I
    move-result v2
    if-nez v2, :L5
  .line 781
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterItemSpacingSize()I
    move-result v2
    invoke-static { v2 }, Lcom/luck/picture/lib/utils/StyleUtils;->checkSizeValidity(I)Z
    move-result v2
    if-eqz v2, :L4
  .line 782
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    new-instance v2, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;
  .line 783
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/SelectMainStyle;->getAdapterItemSpacingSize()I
    move-result v3
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/SelectMainStyle;->isAdapterItemIncludeEdge()Z
    move-result v0
    invoke-direct { v2, v1, v3, v0 }, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;-><init>(IIZ)V
  .line 782
    invoke-virtual { p1, v2 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V
    goto :L5
  :L4
  .line 785
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    new-instance v3, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;
  .line 786
    invoke-virtual { p1 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p1
    const/high16 v4, 16256
    invoke-static { p1, v4 }, Lcom/luck/picture/lib/utils/DensityUtil;->dip2px(Landroid/content/Context;F)I
    move-result p1
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/SelectMainStyle;->isAdapterItemIncludeEdge()Z
    move-result v0
    invoke-direct { v3, v1, p1, v0 }, Lcom/luck/picture/lib/decoration/GridSpacingItemDecoration;-><init>(IIZ)V
  .line 785
    invoke-virtual { v2, v3 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V
  :L5
  .line 789
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    new-instance v0, Landroidx/recyclerview/widget/GridLayoutManager;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v0, v2, v1 }, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 790
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->getItemAnimator()Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;
    move-result-object p1
    if-eqz p1, :L6
  .line 792
    check-cast p1, Landroidx/recyclerview/widget/SimpleItemAnimator;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroidx/recyclerview/widget/SimpleItemAnimator;->setSupportsChangeAnimations(Z)V
  .line 793
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V
  :L6
  .line 795
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->isPageStrategy:Z
    const/4 v0, 2
    const/4 v1, 1
    if-eqz p1, :L7
  .line 796
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setReachBottomRow(I)V
  .line 797
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { p1, p0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setOnRecyclerViewPreloadListener(Lcom/luck/picture/lib/interfaces/OnRecyclerViewPreloadMoreListener;)V
    goto :L8
  :L7
  .line 799
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { p1, v1 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setHasFixedSize(Z)V
  :L8
  .line 801
    new-instance p1, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v2
    iget-object v3, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-direct { p1, v2, v3 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;-><init>(Landroid/content/Context;Lcom/luck/picture/lib/config/SelectorConfig;)V
    iput-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
  .line 802
    iget-boolean v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isDisplayCamera:Z
    invoke-virtual { p1, v2 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->setDisplayCamera(Z)V
  .line 803
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->animationMode:I
    if-eq p1, v1, :L10
    if-eq p1, v0, :L9
  .line 811
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    goto :L11
  :L9
  .line 808
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    new-instance v0, Lcom/luck/picture/lib/animators/SlideInBottomAnimationAdapter;
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-direct { v0, v1 }, Lcom/luck/picture/lib/animators/SlideInBottomAnimationAdapter;-><init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    goto :L11
  :L10
  .line 805
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    new-instance v0, Lcom/luck/picture/lib/animators/AlphaInAnimationAdapter;
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-direct { v0, v1 }, Lcom/luck/picture/lib/animators/AlphaInAnimationAdapter;-><init>(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  :L11
  .line 815
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->addRecyclerAction()V
    return-void
.end method

.method private initTitleBar()V
  .registers 3
  .line 335
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getTitleBarStyle()Lcom/luck/picture/lib/style/TitleBarStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/TitleBarStyle;->isHideTitleBar()Z
    move-result v0
    if-eqz v0, :L0
  .line 336
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/widget/TitleBar;->setVisibility(I)V
  :L0
  .line 338
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/TitleBar;->setTitleBarStyle()V
  .line 339
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
    new-instance v1, Lcom/luck/picture/lib/PictureSelectorFragment$3;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$3;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/widget/TitleBar;->setOnTitleBarListener(Lcom/luck/picture/lib/widget/TitleBar$OnTitleBarListener;)V
    return-void
.end method

.method private isAddSameImp(I)Z
  .registers 4
    const/4 v0, 0
    if-nez p1, :L0
    return v0
  :L0
  .line 1254
    iget v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->allFolderSize:I
    if-lez v1, :L1
    if-ge v1, p1, :L1
    const/4 p1, 1
    return p1
  :L1
    return v0
.end method

.method private mergeFolder(Lcom/luck/picture/lib/entity/LocalMedia;)V
  .registers 12
  .line 1184
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->albumListPopWindow:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->getAlbumList()Ljava/util/List;
    move-result-object v0
  .line 1185
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->albumListPopWindow:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->getFolderCount()I
    move-result v1
    const-wide/16 v2, -1
    const/4 v4, 0
    if-nez v1, :L4
  .line 1187
    new-instance v1, Lcom/luck/picture/lib/entity/LocalMediaFolder;
    invoke-direct { v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;-><init>()V
  .line 1189
    iget-object v5, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v5, v5, Lcom/luck/picture/lib/config/SelectorConfig;->defaultAlbumName:Ljava/lang/String;
    invoke-static { v5 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v5
    if-eqz v5, :L2
  .line 1190
    iget-object v5, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v5, v5, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofAudio()I
    move-result v6
    if-ne v5, v6, :L0
    sget v5, Lcom/luck/picture/lib/R$string;->ps_all_audio:I
    goto :L1
  :L0
    sget v5, Lcom/luck/picture/lib/R$string;->ps_camera_roll:I
  :L1
    invoke-virtual { p0, v5 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getString(I)Ljava/lang/String;
    move-result-object v5
    goto :L3
  :L2
  .line 1192
    iget-object v5, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v5, v5, Lcom/luck/picture/lib/config/SelectorConfig;->defaultAlbumName:Ljava/lang/String;
  :L3
  .line 1194
    invoke-virtual { v1, v5 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFolderName(Ljava/lang/String;)V
  .line 1195
    const-string v5, ""
    invoke-virtual { v1, v5 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFirstImagePath(Ljava/lang/String;)V
  .line 1196
    invoke-virtual { v1, v2, v3 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setBucketId(J)V
  .line 1197
    invoke-interface { v0, v4, v1 }, Ljava/util/List;->add(ILjava/lang/Object;)V
    goto :L5
  :L4
  .line 1200
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->albumListPopWindow:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-virtual { v1, v4 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->getFolder(I)Lcom/luck/picture/lib/entity/LocalMediaFolder;
    move-result-object v1
  :L5
  .line 1202
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getPath()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v5 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFirstImagePath(Ljava/lang/String;)V
  .line 1203
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getMimeType()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v5 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFirstMimeType(Ljava/lang/String;)V
  .line 1204
    iget-object v5, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v5 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object v5
    invoke-virtual { v1, v5 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setData(Ljava/util/ArrayList;)V
  .line 1205
    invoke-virtual { v1, v2, v3 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setBucketId(J)V
  .line 1206
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v5
    invoke-direct { p0, v5 }, Lcom/luck/picture/lib/PictureSelectorFragment;->isAddSameImp(I)Z
    move-result v5
    const/4 v6, 1
    if-eqz v5, :L6
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v5
    goto :L7
  :L6
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v5
    add-int/2addr v5, v6
  :L7
    invoke-virtual { v1, v5 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFolderTotalNum(I)V
  .line 1207
    iget-object v5, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v5, v5, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
    if-eqz v5, :L8
  .line 1208
    invoke-virtual { v5 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v5
    if-nez v5, :L9
  :L8
  .line 1209
    iget-object v5, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iput-object v1, v5, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
  :L9
    move v5, v4
  :L10
  .line 1213
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v7
    if-ge v5, v7, :L12
  .line 1214
    invoke-interface { v0, v5 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Lcom/luck/picture/lib/entity/LocalMediaFolder;
  .line 1215
    invoke-virtual { v7 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderName()Ljava/lang/String;
    move-result-object v8
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getParentFolderName()Ljava/lang/String;
    move-result-object v9
    invoke-static { v8, v9 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v8
    if-eqz v8, :L11
    goto :L13
  :L11
    add-int/lit8 v5, v5, 1
    goto :L10
  :L12
    const/4 v7, 0
  :L13
    if-nez v7, :L14
  .line 1222
    new-instance v7, Lcom/luck/picture/lib/entity/LocalMediaFolder;
    invoke-direct { v7 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;-><init>()V
  .line 1223
    invoke-interface { v0, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L14
  .line 1225
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getParentFolderName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v7, v5 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFolderName(Ljava/lang/String;)V
  .line 1226
    invoke-virtual { v7 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getBucketId()J
    move-result-wide v8
    cmp-long v2, v8, v2
    if-eqz v2, :L15
    invoke-virtual { v7 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getBucketId()J
    move-result-wide v2
    const-wide/16 v8, 0
    cmp-long v2, v2, v8
    if-nez v2, :L16
  :L15
  .line 1227
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getBucketId()J
    move-result-wide v2
    invoke-virtual { v7, v2, v3 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setBucketId(J)V
  :L16
  .line 1230
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v2, v2, Lcom/luck/picture/lib/config/SelectorConfig;->isPageStrategy:Z
    if-eqz v2, :L17
  .line 1231
    invoke-virtual { v7, v6 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setHasMore(Z)V
    goto :L19
  :L17
  .line 1234
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v2
    invoke-direct { p0, v2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->isAddSameImp(I)Z
    move-result v2
    if-eqz v2, :L18
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v2, v2, Lcom/luck/picture/lib/config/SelectorConfig;->outPutCameraDir:Ljava/lang/String;
  .line 1235
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L18
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v2, v2, Lcom/luck/picture/lib/config/SelectorConfig;->outPutAudioDir:Ljava/lang/String;
  .line 1236
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-nez v2, :L19
  :L18
  .line 1237
    invoke-virtual { v7 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getData()Ljava/util/ArrayList;
    move-result-object v2
    invoke-virtual { v2, v4, p1 }, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
  :L19
  .line 1240
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v1
    invoke-direct { p0, v1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->isAddSameImp(I)Z
    move-result v1
    if-eqz v1, :L20
  .line 1241
    invoke-virtual { v7 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v1
    goto :L21
  :L20
    invoke-virtual { v7 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v1
    add-int/2addr v1, v6
  :L21
  .line 1240
    invoke-virtual { v7, v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFolderTotalNum(I)V
  .line 1242
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->cameraPath:Ljava/lang/String;
    invoke-virtual { v7, v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFirstImagePath(Ljava/lang/String;)V
  .line 1243
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getMimeType()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v7, p1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFirstMimeType(Ljava/lang/String;)V
  .line 1244
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->albumListPopWindow:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->bindAlbumData(Ljava/util/List;)V
    return-void
.end method

.method public static newInstance()Lcom/luck/picture/lib/PictureSelectorFragment;
  .registers 2
  .line 118
    new-instance v0, Lcom/luck/picture/lib/PictureSelectorFragment;
    invoke-direct { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;-><init>()V
  .line 119
    new-instance v1, Landroid/os/Bundle;
    invoke-direct { v1 }, Landroid/os/Bundle;-><init>()V
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->setArguments(Landroid/os/Bundle;)V
    return-object v0
.end method

.method private onStartPreview(IZ)V
  .registers 20
    move-object/from16 v0, p0
  .line 978
    invoke-virtual { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v1
    sget-object v2, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->TAG:Ljava/lang/String;
    invoke-static { v1, v2 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->checkFragmentNonExits(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L9
    const/4 v1, 0
    if-eqz p2, :L1
  .line 983
    new-instance v2, Ljava/util/ArrayList;
    iget-object v3, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v3 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectedResult()Ljava/util/ArrayList;
    move-result-object v3
    invoke-direct { v2, v3 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 984
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v3
    const-wide/16 v4, 0
  :L0
    move-object v15, v2
    move v9, v3
    move-wide v13, v4
    goto :L4
  :L1
  .line 986
    new-instance v2, Ljava/util/ArrayList;
    iget-object v3, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v3 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object v3
    invoke-direct { v2, v3 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 987
    iget-object v3, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v3, v3, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
    if-eqz v3, :L2
  .line 989
    invoke-virtual { v3 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getFolderTotalNum()I
    move-result v4
  .line 990
    invoke-virtual { v3 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getBucketId()J
    move-result-wide v5
    move-object v15, v2
    move v9, v4
    move-wide v13, v5
    goto :L4
  :L2
  .line 992
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v3
  .line 993
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v4
    if-lez v4, :L3
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { v4 }, Lcom/luck/picture/lib/entity/LocalMedia;->getBucketId()J
    move-result-wide v4
    goto :L0
  :L3
    const-wide/16 v4, -1
    goto :L0
  :L4
    if-nez p2, :L7
  .line 996
    iget-object v2, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v2, v2, Lcom/luck/picture/lib/config/SelectorConfig;->isPreviewZoomEffect:Z
    if-eqz v2, :L7
  .line 997
    iget-object v2, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
  .line 998
    iget-object v3, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v3, v3, Lcom/luck/picture/lib/config/SelectorConfig;->isPreviewFullScreenMode:Z
    if-eqz v3, :L5
    goto :L6
  :L5
    invoke-virtual { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/DensityUtil;->getStatusBarHeight(Landroid/content/Context;)I
    move-result v1
  :L6
  .line 997
    invoke-static { v2, v1 }, Lcom/luck/picture/lib/magical/BuildRecycleItemViewParams;->generateViewParams(Landroid/view/ViewGroup;I)V
  :L7
  .line 1000
    iget-object v1, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->onPreviewInterceptListener:Lcom/luck/picture/lib/interfaces/OnPreviewInterceptListener;
    if-eqz v1, :L8
  .line 1001
    iget-object v1, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v6, v1, Lcom/luck/picture/lib/config/SelectorConfig;->onPreviewInterceptListener:Lcom/luck/picture/lib/interfaces/OnPreviewInterceptListener;
  .line 1002
    invoke-virtual { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v7
    iget v10, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    iget-object v1, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/widget/TitleBar;->getTitleText()Ljava/lang/String;
    move-result-object v1
    iget-object v2, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
  .line 1003
    invoke-virtual { v2 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->isDisplayCamera()Z
    move-result v2
    move/from16 v8, p1
    move/from16 v16, p2
    move-wide v11, v13
    move-object v13, v1
    move v14, v2
  .line 1002
    invoke-interface/range { v6 .. v16 }, Lcom/luck/picture/lib/interfaces/OnPreviewInterceptListener;->onPreview(Landroid/content/Context;IIIJLjava/lang/String;ZLjava/util/ArrayList;Z)V
    return-void
  :L8
  .line 1005
    invoke-virtual { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v1
    sget-object v2, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->TAG:Ljava/lang/String;
    invoke-static { v1, v2 }, Lcom/luck/picture/lib/utils/ActivityCompatHelper;->checkFragmentNonExits(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L9
  .line 1006
    invoke-static { }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->newInstance()Lcom/luck/picture/lib/PictureSelectorPreviewFragment;
    move-result-object v6
  .line 1007
    iget-object v1, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/widget/TitleBar;->getTitleText()Ljava/lang/String;
    move-result-object v8
    iget-object v1, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->isDisplayCamera()Z
    move-result v1
    iget v12, v0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    move/from16 v10, p1
    move/from16 v7, p2
    move v11, v9
    move v9, v1
    invoke-virtual/range { v6 .. v15 }, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->setInternalPreviewData(ZLjava/lang/String;ZIIIJLjava/util/ArrayList;)V
  .line 1009
    invoke-virtual { v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v1
    sget-object v2, Lcom/luck/picture/lib/PictureSelectorPreviewFragment;->TAG:Ljava/lang/String;
    invoke-static { v1, v2, v6 }, Lcom/luck/picture/lib/basic/FragmentInjectManager;->injectFragment(Landroidx/fragment/app/FragmentActivity;Ljava/lang/String;Landroidx/fragment/app/Fragment;)V
  :L9
    return-void
.end method

.method private preloadPageFirstData()Z
  .registers 5
  .line 632
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isPageStrategy:Z
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isPreloadFirst:Z
    if-eqz v0, :L4
  .line 633
    new-instance v0, Lcom/luck/picture/lib/entity/LocalMediaFolder;
    invoke-direct { v0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;-><init>()V
    const-wide/16 v1, -1
  .line 634
    invoke-virtual { v0, v1, v2 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setBucketId(J)V
  .line 635
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->defaultAlbumName:Ljava/lang/String;
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L2
  .line 636
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v2, v2, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofAudio()I
    move-result v3
    if-ne v2, v3, :L0
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->requireContext()Landroid/content/Context;
    move-result-object v2
    sget v3, Lcom/luck/picture/lib/R$string;->ps_all_audio:I
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->requireContext()Landroid/content/Context;
    move-result-object v2
    sget v3, Lcom/luck/picture/lib/R$string;->ps_camera_roll:I
  :L1
    invoke-virtual { v2, v3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/luck/picture/lib/widget/TitleBar;->setTitle(Ljava/lang/String;)V
    goto :L3
  :L2
  .line 638
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v2, v2, Lcom/luck/picture/lib/config/SelectorConfig;->defaultAlbumName:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Lcom/luck/picture/lib/widget/TitleBar;->setTitle(Ljava/lang/String;)V
  :L3
  .line 640
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/widget/TitleBar;->getTitleText()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFolderName(Ljava/lang/String;)V
  .line 641
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iput-object v0, v1, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
  .line 642
    invoke-virtual { v0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getBucketId()J
    move-result-wide v0
    invoke-virtual { p0, v0, v1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->loadFirstPageMediaData(J)V
    const/4 v0, 1
    return v0
  :L4
    const/4 v0, 0
    return v0
.end method

.method private recoverSaveInstanceData()V
  .registers 3
  .line 392
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    iget-boolean v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isDisplayCamera:Z
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->setDisplayCamera(Z)V
    const-wide/16 v0, 0
  .line 393
    invoke-virtual { p0, v0, v1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->setEnterAnimationDuration(J)V
  .line 394
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isOnlySandboxDir:Z
    if-eqz v0, :L0
  .line 395
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->handleInAppDirAllMedia(Lcom/luck/picture/lib/entity/LocalMediaFolder;)V
    return-void
  :L0
  .line 397
    new-instance v0, Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->albumDataSource:Ljava/util/ArrayList;
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->handleRecoverAlbumData(Ljava/util/List;)V
    return-void
.end method

.method private recoveryRecyclerPosition()V
  .registers 3
  .line 758
    iget v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->currentPosition:I
    if-lez v0, :L0
  .line 759
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    new-instance v1, Lcom/luck/picture/lib/PictureSelectorFragment$15;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$15;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->post(Ljava/lang/Runnable;)Z
  :L0
    return-void
.end method

.method private removePageCameraRepeatData(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L8
  .catchall { :L0 .. :L1 } :L7
  .catchall { :L1 .. :L5 } :L4
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L8
  .catchall { :L5 .. :L6 } :L7
  .catchall { :L9 .. :L10 } :L7
  .registers 6
    const/4 v0, 0
  :L0
  .line 1115
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->isPageStrategy:Z
    if-eqz v1, :L6
    iget-boolean v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isCameraCallback:Z
    if-eqz v1, :L6
  .line 1116
    sget-object v1, Lcom/luck/picture/lib/PictureSelectorFragment;->LOCK:Ljava/lang/Object;
    monitor-enter v1
  :L1
  .line 1117
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L2
  .line 1118
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L3
  .line 1119
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v2 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object v2
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L2
  .line 1120
    invoke-interface { p1 }, Ljava/util/Iterator;->remove()V
    goto :L2
  :L3
  .line 1123
    monitor-exit v1
    goto :L6
  :L4
    move-exception p1
    monitor-exit v1
  :L5
    throw p1
  :L6
  .line 1128
    iput-boolean v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isCameraCallback:Z
    return-void
  :L7
    move-exception p1
    goto :L11
  :L8
    move-exception p1
  :L9
  .line 1126
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
  :L10
  .line 1128
    iput-boolean v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isCameraCallback:Z
    return-void
  :L11
    iput-boolean v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isCameraCallback:Z
  .line 1129
    throw p1
.end method

.method private requestLoadData()V
  .registers 4
  .line 428
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    iget-boolean v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isDisplayCamera:Z
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->setDisplayCamera(Z)V
  .line 429
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->isCheckReadStorage(ILandroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L0
  .line 430
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->beginLoadData()V
    return-void
  :L0
  .line 432
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getAppContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-static { v0, v1 }, Lcom/luck/picture/lib/permissions/PermissionConfig;->getReadPermissionArray(Landroid/content/Context;I)[Ljava/lang/String;
    move-result-object v0
    const/4 v1, 1
  .line 433
    invoke-virtual { p0, v1, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->onPermissionExplainEvent(Z[Ljava/lang/String;)V
  .line 434
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->onPermissionsEventListener:Lcom/luck/picture/lib/interfaces/OnPermissionsInterceptListener;
    if-eqz v1, :L1
    const/4 v1, -1
  .line 435
    invoke-virtual { p0, v1, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->onApplyPermissionsEvent(I[Ljava/lang/String;)V
    return-void
  :L1
  .line 437
    invoke-static { }, Lcom/luck/picture/lib/permissions/PermissionChecker;->getInstance()Lcom/luck/picture/lib/permissions/PermissionChecker;
    move-result-object v1
    new-instance v2, Lcom/luck/picture/lib/PictureSelectorFragment$5;
    invoke-direct { v2, p0, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment$5;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;[Ljava/lang/String;)V
    invoke-virtual { v1, p0, v0, v2 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->requestPermissions(Landroidx/fragment/app/Fragment;[Ljava/lang/String;Lcom/luck/picture/lib/permissions/PermissionResultCallback;)V
    return-void
.end method

.method private setAdapterData(Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 1019
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getEnterAnimationDuration()J
    move-result-wide v0
    const-wide/16 v2, 0
    cmp-long v2, v0, v2
    if-lez v2, :L0
  .line 1021
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->requireView()Landroid/view/View;
    move-result-object v2
    new-instance v3, Lcom/luck/picture/lib/PictureSelectorFragment$20;
    invoke-direct { v3, p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment$20;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;Ljava/util/ArrayList;)V
    invoke-virtual { v2, v3, v0, v1 }, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
  :L0
  .line 1028
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->setAdapterDataComplete(Ljava/util/ArrayList;)V
    return-void
.end method

.method private setAdapterDataComplete(Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-wide/16 v0, 0
  .line 1033
    invoke-virtual { p0, v0, v1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->setEnterAnimationDuration(J)V
    const/4 v0, 0
  .line 1034
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->sendChangeSubSelectPositionEvent(Z)V
  .line 1035
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->setDataAndDataSetChanged(Ljava/util/ArrayList;)V
  .line 1036
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->dataSource:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->clear()V
  .line 1037
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->albumDataSource:Ljava/util/ArrayList;
    invoke-virtual { p1 }, Ljava/util/ArrayList;->clear()V
  .line 1038
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->recoveryRecyclerPosition()V
  .line 1039
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->isDataEmpty()Z
    move-result p1
    if-eqz p1, :L0
  .line 1040
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->showDataNull()V
    return-void
  :L0
  .line 1042
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->hideDataNull()V
    return-void
.end method

.method private setCurrentMediaCreateTimeText()V
  .registers 7
  .line 939
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isDisplayTimeAxis:Z
    if-eqz v0, :L0
  .line 940
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->getFirstVisiblePosition()I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L0
  .line 942
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object v1
  .line 943
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-le v2, v0, :L0
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { v2 }, Lcom/luck/picture/lib/entity/LocalMedia;->getDateAddedTime()J
    move-result-wide v2
    const-wide/16 v4, 0
    cmp-long v2, v2, v4
    if-lez v2, :L0
  .line 944
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->tvCurrentDataTime:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v3
  .line 945
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/entity/LocalMedia;->getDateAddedTime()J
    move-result-wide v0
  .line 944
    invoke-static { v3, v0, v1 }, Lcom/luck/picture/lib/utils/DateUtils;->getDataFormat(Landroid/content/Context;J)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
    return-void
.end method

.method private showCurrentMediaCreateTimeUI()V
  .registers 4
  .line 955
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isDisplayTimeAxis:Z
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result v0
    if-lez v0, :L0
  .line 956
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->tvCurrentDataTime:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getAlpha()F
    move-result v0
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-nez v0, :L0
  .line 957
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->tvCurrentDataTime:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const-wide/16 v1, 150
    invoke-virtual { v0, v1, v2 }, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    const/high16 v1, 16256
    invoke-virtual { v0, v1 }, Landroid/view/ViewPropertyAnimator;->alphaBy(F)Landroid/view/ViewPropertyAnimator;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/ViewPropertyAnimator;->start()V
  :L0
    return-void
.end method

.method private showDataNull()V
  .registers 5
  .line 1270
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
  .line 1271
    invoke-virtual { v0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getBucketId()J
    move-result-wide v0
    const-wide/16 v2, -1
    cmp-long v0, v0, v2
    if-nez v0, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 1272
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->tvDataEmpty:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getVisibility()I
    move-result v0
    const/16 v1, 8
    const/4 v2, 0
    if-ne v0, v1, :L2
  .line 1273
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->tvDataEmpty:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
  :L2
  .line 1275
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->tvDataEmpty:Landroid/widget/TextView;
    sget v1, Lcom/luck/picture/lib/R$drawable;->ps_ic_no_data:I
    invoke-virtual { v0, v2, v1, v2, v2 }, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(IIII)V
  .line 1276
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofAudio()I
    move-result v1
    if-ne v0, v1, :L3
    sget v0, Lcom/luck/picture/lib/R$string;->ps_audio_empty:I
    goto :L4
  :L3
    sget v0, Lcom/luck/picture/lib/R$string;->ps_empty:I
  :L4
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 1277
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->tvDataEmpty:Landroid/widget/TextView;
    invoke-virtual { v1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public dispatchCameraMediaResult(Lcom/luck/picture/lib/entity/LocalMedia;)V
  .registers 7
  .line 1135
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->albumListPopWindow:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->getFirstAlbumImageCount()I
    move-result v0
  .line 1136
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->isAddSameImp(I)Z
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    if-nez v0, :L0
  .line 1137
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { v0, v2, p1 }, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
  .line 1138
    iput-boolean v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isCameraCallback:Z
  :L0
  .line 1140
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectionMode:I
    if-ne v0, v1, :L1
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isDirectReturnSingle:Z
    if-eqz v0, :L1
  .line 1141
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectedResult:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 1142
    invoke-virtual { p0, p1, v2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->confirmSelect(Lcom/luck/picture/lib/entity/LocalMedia;Z)I
    move-result v0
    if-nez v0, :L2
  .line 1144
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->dispatchTransformResult()V
    goto :L2
  :L1
  .line 1147
    invoke-virtual { p0, p1, v2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->confirmSelect(Lcom/luck/picture/lib/entity/LocalMedia;Z)I
  :L2
  .line 1149
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->isDisplayCamera:Z
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->notifyItemInserted(I)V
  .line 1150
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->isDisplayCamera:Z
    iget-object v3, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v3 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v3
    invoke-virtual { v0, v1, v3 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->notifyItemRangeChanged(II)V
  .line 1151
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isOnlySandboxDir:Z
    if-eqz v0, :L4
  .line 1152
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
    if-nez v0, :L3
  .line 1154
    new-instance v0, Lcom/luck/picture/lib/entity/LocalMediaFolder;
    invoke-direct { v0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;-><init>()V
  :L3
  .line 1156
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getParentFolderName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->hashCode()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/ValueOf;->toLong(Ljava/lang/Object;)J
    move-result-wide v3
    invoke-virtual { v0, v3, v4 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setBucketId(J)V
  .line 1157
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getParentFolderName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFolderName(Ljava/lang/String;)V
  .line 1158
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getMimeType()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFirstMimeType(Ljava/lang/String;)V
  .line 1159
    invoke-virtual { p1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getPath()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFirstImagePath(Ljava/lang/String;)V
  .line 1160
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setFolderTotalNum(I)V
  .line 1161
    iget p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setCurrentDataPage(I)V
  .line 1162
    invoke-virtual { v0, v2 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setHasMore(Z)V
  .line 1163
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->setData(Ljava/util/ArrayList;)V
  .line 1164
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { p1, v2 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setEnabledLoadMore(Z)V
  .line 1165
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iput-object v0, p1, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
    goto :L5
  :L4
  .line 1167
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->mergeFolder(Lcom/luck/picture/lib/entity/LocalMedia;)V
  :L5
  .line 1169
    iput v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->allFolderSize:I
  .line 1170
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { p1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/util/ArrayList;->size()I
    move-result p1
    if-gtz p1, :L7
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->isDirectReturnSingle:Z
    if-eqz p1, :L6
    goto :L7
  :L6
  .line 1173
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->showDataNull()V
    return-void
  :L7
  .line 1171
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->hideDataNull()V
    return-void
.end method

.method public getFragmentTag()Ljava/lang/String;
  .registers 2
  .line 125
    sget-object v0, Lcom/luck/picture/lib/PictureSelectorFragment;->TAG:Ljava/lang/String;
    return-object v0
.end method

.method public getResourceId()I
  .registers 4
  .line 130
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v0
    const/4 v1, 1
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-static { v0, v1, v2 }, Lcom/luck/picture/lib/config/InjectResourceSource;->getLayoutResource(Landroid/content/Context;ILcom/luck/picture/lib/config/SelectorConfig;)I
    move-result v0
    if-eqz v0, :L0
    return v0
  :L0
  .line 134
    sget v0, Lcom/luck/picture/lib/R$layout;->ps_fragment_selector:I
    return v0
.end method

.method public handlePermissionSettingResult([Ljava/lang/String;)V
  .registers 5
    if-nez p1, :L0
    return-void
  :L0
    const/4 v0, 0
    const/4 v1, 0
  .line 487
    invoke-virtual { p0, v1, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->onPermissionExplainEvent(Z[Ljava/lang/String;)V
  .line 488
    array-length v0, p1
    if-lez v0, :L1
    aget-object v0, p1, v1
    sget-object v2, Lcom/luck/picture/lib/permissions/PermissionConfig;->CAMERA:[Ljava/lang/String;
    aget-object v2, v2, v1
    invoke-static { v0, v2 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
    goto :L2
  :L1
    move v0, v1
  :L2
  .line 490
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v2, v2, Lcom/luck/picture/lib/config/SelectorConfig;->onPermissionsEventListener:Lcom/luck/picture/lib/interfaces/OnPermissionsInterceptListener;
    if-eqz v2, :L3
  .line 491
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v2, v2, Lcom/luck/picture/lib/config/SelectorConfig;->onPermissionsEventListener:Lcom/luck/picture/lib/interfaces/OnPermissionsInterceptListener;
    invoke-interface { v2, p0, p1 }, Lcom/luck/picture/lib/interfaces/OnPermissionsInterceptListener;->hasPermissions(Landroidx/fragment/app/Fragment;[Ljava/lang/String;)Z
    move-result p1
    goto :L4
  :L3
  .line 493
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2, p1 }, Lcom/luck/picture/lib/permissions/PermissionChecker;->isCheckSelfPermission(Landroid/content/Context;[Ljava/lang/String;)Z
    move-result p1
  :L4
    if-eqz p1, :L6
    if-eqz v0, :L5
  .line 497
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->openSelectedCamera()V
    goto :L8
  :L5
  .line 499
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->beginLoadData()V
    goto :L8
  :L6
    if-eqz v0, :L7
  .line 503
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object p1
    sget v0, Lcom/luck/picture/lib/R$string;->ps_camera:I
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { p1, v0 }, Lcom/luck/picture/lib/utils/ToastUtils;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    goto :L8
  :L7
  .line 505
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object p1
    sget v0, Lcom/luck/picture/lib/R$string;->ps_jurisdiction:I
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getString(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { p1, v0 }, Lcom/luck/picture/lib/utils/ToastUtils;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 506
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->onKeyBackFragmentFinish()V
  :L8
  .line 509
    new-array p1, v1, [Ljava/lang/String;
    sput-object p1, Lcom/luck/picture/lib/permissions/PermissionConfig;->CURRENT_REQUEST_PERMISSION:[Ljava/lang/String;
    return-void
.end method

.method public loadAllAlbumData()V
  .registers 4
  .line 610
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->loaderDataEngine:Lcom/luck/picture/lib/engine/ExtendLoaderEngine;
    if-eqz v0, :L0
  .line 611
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->loaderDataEngine:Lcom/luck/picture/lib/engine/ExtendLoaderEngine;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v1
    new-instance v2, Lcom/luck/picture/lib/PictureSelectorFragment$9;
    invoke-direct { v2, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$9;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-interface { v0, v1, v2 }, Lcom/luck/picture/lib/engine/ExtendLoaderEngine;->loadAllAlbumData(Landroid/content/Context;Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener;)V
    return-void
  :L0
  .line 619
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->preloadPageFirstData()Z
    move-result v0
  .line 620
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mLoader:Lcom/luck/picture/lib/loader/IBridgeMediaLoader;
    new-instance v2, Lcom/luck/picture/lib/PictureSelectorFragment$10;
    invoke-direct { v2, p0, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment$10;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;Z)V
    invoke-virtual { v1, v2 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->loadAllAlbum(Lcom/luck/picture/lib/interfaces/OnQueryAllAlbumListener;)V
    return-void
.end method

.method public loadFirstPageMediaData(J)V
  .registers 17
    const/4 v0, 1
  .line 683
    iput v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
  .line 684
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { v1, v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->setEnabledLoadMore(Z)V
  .line 685
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->loaderDataEngine:Lcom/luck/picture/lib/engine/ExtendLoaderEngine;
    if-eqz v0, :L0
  .line 686
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v1, v0, Lcom/luck/picture/lib/config/SelectorConfig;->loaderDataEngine:Lcom/luck/picture/lib/engine/ExtendLoaderEngine;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v2
    iget v5, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    iget v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    iget-object v3, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v3, v3, Lcom/luck/picture/lib/config/SelectorConfig;->pageSize:I
    mul-int v6, v0, v3
    new-instance v7, Lcom/luck/picture/lib/PictureSelectorFragment$11;
    invoke-direct { v7, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$11;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    move-wide v3, p1
    invoke-interface/range { v1 .. v7 }, Lcom/luck/picture/lib/engine/ExtendLoaderEngine;->loadFirstPageMediaData(Landroid/content/Context;JIILcom/luck/picture/lib/interfaces/OnQueryDataResultListener;)V
    return-void
  :L0
  .line 695
    iget-object v8, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mLoader:Lcom/luck/picture/lib/loader/IBridgeMediaLoader;
    iget v11, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    iget v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v1, v1, Lcom/luck/picture/lib/config/SelectorConfig;->pageSize:I
    mul-int v12, v0, v1
    new-instance v13, Lcom/luck/picture/lib/PictureSelectorFragment$12;
    invoke-direct { v13, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$12;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    move-wide v9, p1
    invoke-virtual/range { v8 .. v13 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->loadPageMediaData(JIILcom/luck/picture/lib/interfaces/OnQueryDataResultListener;)V
    return-void
.end method

.method public loadMoreMediaData()V
  .registers 11
  .line 1066
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->isEnabledLoadMore()Z
    move-result v0
    if-eqz v0, :L3
  .line 1067
    iget v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
  .line 1068
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->currentLocalMediaFolder:Lcom/luck/picture/lib/entity/LocalMediaFolder;
    if-eqz v0, :L0
  .line 1069
    invoke-virtual { v0 }, Lcom/luck/picture/lib/entity/LocalMediaFolder;->getBucketId()J
    move-result-wide v0
    goto :L1
  :L0
    const-wide/16 v0, 0
  :L1
    move-wide v3, v0
  .line 1070
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->loaderDataEngine:Lcom/luck/picture/lib/engine/ExtendLoaderEngine;
    if-eqz v0, :L2
  .line 1071
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v2, v0, Lcom/luck/picture/lib/config/SelectorConfig;->loaderDataEngine:Lcom/luck/picture/lib/engine/ExtendLoaderEngine;
    move-wide v4, v3
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v3
    iget v6, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v7, v0, Lcom/luck/picture/lib/config/SelectorConfig;->pageSize:I
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v8, v0, Lcom/luck/picture/lib/config/SelectorConfig;->pageSize:I
    new-instance v9, Lcom/luck/picture/lib/PictureSelectorFragment$22;
    invoke-direct { v9, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$22;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-interface/range { v2 .. v9 }, Lcom/luck/picture/lib/engine/ExtendLoaderEngine;->loadMoreMediaData(Landroid/content/Context;JIIILcom/luck/picture/lib/interfaces/OnQueryDataResultListener;)V
    return-void
  :L2
    move-wide v4, v3
  .line 1079
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mLoader:Lcom/luck/picture/lib/loader/IBridgeMediaLoader;
    move-wide v3, v4
    iget v5, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget v6, v0, Lcom/luck/picture/lib/config/SelectorConfig;->pageSize:I
    new-instance v7, Lcom/luck/picture/lib/PictureSelectorFragment$23;
    invoke-direct { v7, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$23;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-virtual/range { v2 .. v7 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->loadPageMediaData(JIILcom/luck/picture/lib/interfaces/OnQueryDataResultListener;)V
  :L3
    return-void
.end method

.method public loadOnlyInAppDirectoryAllMediaData()V
  .registers 4
  .line 721
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->loaderDataEngine:Lcom/luck/picture/lib/engine/ExtendLoaderEngine;
    if-eqz v0, :L0
  .line 722
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->loaderDataEngine:Lcom/luck/picture/lib/engine/ExtendLoaderEngine;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getContext()Landroid/content/Context;
    move-result-object v1
    new-instance v2, Lcom/luck/picture/lib/PictureSelectorFragment$13;
    invoke-direct { v2, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$13;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-interface { v0, v1, v2 }, Lcom/luck/picture/lib/engine/ExtendLoaderEngine;->loadOnlyInAppDirAllMediaData(Landroid/content/Context;Lcom/luck/picture/lib/interfaces/OnQueryAlbumListener;)V
    return-void
  :L0
  .line 730
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mLoader:Lcom/luck/picture/lib/loader/IBridgeMediaLoader;
    new-instance v1, Lcom/luck/picture/lib/PictureSelectorFragment$14;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$14;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;->loadOnlyInAppDirAllMedia(Lcom/luck/picture/lib/interfaces/OnQueryAlbumListener;)V
    return-void
.end method

.method public onApplyPermissionsEvent(I[Ljava/lang/String;)V
  .registers 4
    const/4 v0, -1
    if-eq p1, v0, :L0
  .line 455
    invoke-super { p0, p1, p2 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->onApplyPermissionsEvent(I[Ljava/lang/String;)V
    return-void
  :L0
  .line 457
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->onPermissionsEventListener:Lcom/luck/picture/lib/interfaces/OnPermissionsInterceptListener;
    new-instance v0, Lcom/luck/picture/lib/PictureSelectorFragment$6;
    invoke-direct { v0, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$6;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    invoke-interface { p1, p0, p2, v0 }, Lcom/luck/picture/lib/interfaces/OnPermissionsInterceptListener;->requestPermission(Landroidx/fragment/app/Fragment;[Ljava/lang/String;Lcom/luck/picture/lib/interfaces/OnRequestPermissionListener;)V
    return-void
.end method

.method public onCheckOriginalChange()V
  .registers 2
  .line 179
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->bottomNarBar:Lcom/luck/picture/lib/widget/BottomNavBar;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->setOriginalCheck()V
    return-void
.end method

.method public onCreateLoader()V
  .registers 4
  .line 322
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->loaderFactory:Lcom/luck/picture/lib/basic/IBridgeLoaderFactory;
    if-eqz v0, :L1
  .line 323
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->loaderFactory:Lcom/luck/picture/lib/basic/IBridgeLoaderFactory;
    invoke-interface { v0 }, Lcom/luck/picture/lib/basic/IBridgeLoaderFactory;->onCreateLoader()Lcom/luck/picture/lib/loader/IBridgeMediaLoader;
    move-result-object v0
    iput-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mLoader:Lcom/luck/picture/lib/loader/IBridgeMediaLoader;
  .line 324
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mLoader:Lcom/luck/picture/lib/loader/IBridgeMediaLoader;
    if-eqz v0, :L0
    return-void
  :L0
  .line 325
    new-instance v0, Ljava/lang/NullPointerException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "No available "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-class v2, Lcom/luck/picture/lib/loader/IBridgeMediaLoader;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " loader found"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 328
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isPageStrategy:Z
    if-eqz v0, :L2
  .line 329
    new-instance v0, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getAppContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-direct { v0, v1, v2 }, Lcom/luck/picture/lib/loader/LocalMediaPageLoader;-><init>(Landroid/content/Context;Lcom/luck/picture/lib/config/SelectorConfig;)V
    goto :L3
  :L2
  .line 330
    new-instance v0, Lcom/luck/picture/lib/loader/LocalMediaLoader;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->getAppContext()Landroid/content/Context;
    move-result-object v1
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-direct { v0, v1, v2 }, Lcom/luck/picture/lib/loader/LocalMediaLoader;-><init>(Landroid/content/Context;Lcom/luck/picture/lib/config/SelectorConfig;)V
  :L3
    iput-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mLoader:Lcom/luck/picture/lib/loader/IBridgeMediaLoader;
    return-void
.end method

.method public onDestroyView()V
  .registers 2
  .line 1260
    invoke-super { p0 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->onDestroyView()V
  .line 1261
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mDragSelectTouchListener:Lcom/luck/picture/lib/widget/SlideSelectTouchListener;
    if-eqz v0, :L0
  .line 1262
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/SlideSelectTouchListener;->stopAutoScroll()V
  :L0
    return-void
.end method

.method public onFixedSelectedChange(Lcom/luck/picture/lib/entity/LocalMedia;)V
  .registers 3
  .line 161
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    iget p1, p1, Lcom/luck/picture/lib/entity/LocalMedia;->position:I
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->notifyItemPositionChanged(I)V
    return-void
.end method

.method public onFragmentResume()V
  .registers 2
  .line 261
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->requireView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->setRootViewKeyListener(Landroid/view/View;)V
    return-void
.end method

.method public onRecyclerViewPreloadMore()V
  .registers 5
  .line 1048
    iget-boolean v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isMemoryRecycling:Z
    if-eqz v0, :L0
  .line 1050
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->requireView()Landroid/view/View;
    move-result-object v0
    new-instance v1, Lcom/luck/picture/lib/PictureSelectorFragment$21;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$21;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    const-wide/16 v2, 350
    invoke-virtual { v0, v1, v2, v3 }, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
  :L0
  .line 1057
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->loadMoreMediaData()V
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
  .registers 4
  .line 220
    invoke-super { p0, p1 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->onSaveInstanceState(Landroid/os/Bundle;)V
  .line 221
    const-string v0, "com.luck.picture.lib.all_folder_size"
    iget v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->allFolderSize:I
    invoke-virtual { p1, v0, v1 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
  .line 222
    const-string v0, "com.luck.picture.lib.current_page"
    iget v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    invoke-virtual { p1, v0, v1 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
  .line 223
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    if-eqz v0, :L0
  .line 224
    const-string v1, "com.luck.picture.lib.current_preview_position"
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->getLastVisiblePosition()I
    move-result v0
    invoke-virtual { p1, v1, v0 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
  :L0
  .line 226
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    if-eqz v0, :L1
  .line 227
    const-string v1, "com.luck.picture.lib.display_camera"
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->isDisplayCamera()Z
    move-result v0
    invoke-virtual { p1, v1, v0 }, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
  .line 228
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->getData()Ljava/util/ArrayList;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->addDataSource(Ljava/util/ArrayList;)V
  :L1
  .line 230
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->albumListPopWindow:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    if-eqz p1, :L2
  .line 231
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->albumListPopWindow:Lcom/luck/picture/lib/dialog/AlbumListPopWindow;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/dialog/AlbumListPopWindow;->getAlbumList()Ljava/util/List;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/luck/picture/lib/config/SelectorConfig;->addAlbumDataSource(Ljava/util/List;)V
  :L2
    return-void
.end method

.method public onSelectedChange(ZLcom/luck/picture/lib/entity/LocalMedia;)V
  .registers 6
  .line 140
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->bottomNarBar:Lcom/luck/picture/lib/widget/BottomNavBar;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/widget/BottomNavBar;->setSelectedChange()V
  .line 141
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->completeSelectView:Lcom/luck/picture/lib/widget/CompleteSelectView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/luck/picture/lib/widget/CompleteSelectView;->setSelectedChange(Z)V
  .line 143
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->checkNotifyStrategy(Z)Z
    move-result v0
    if-eqz v0, :L0
  .line 144
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    iget p2, p2, Lcom/luck/picture/lib/entity/LocalMedia;->position:I
    invoke-virtual { v0, p2 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->notifyItemPositionChanged(I)V
  .line 145
    iget-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mRecycler:Lcom/luck/picture/lib/widget/RecyclerPreloadView;
    new-instance v0, Lcom/luck/picture/lib/PictureSelectorFragment$1;
    invoke-direct { v0, p0 }, Lcom/luck/picture/lib/PictureSelectorFragment$1;-><init>(Lcom/luck/picture/lib/PictureSelectorFragment;)V
    sget v1, Lcom/luck/picture/lib/PictureSelectorFragment;->SELECT_ANIM_DURATION:I
    int-to-long v1, v1
    invoke-virtual { p2, v0, v1, v2 }, Lcom/luck/picture/lib/widget/RecyclerPreloadView;->postDelayed(Ljava/lang/Runnable;J)Z
    goto :L1
  :L0
  .line 152
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    iget p2, p2, Lcom/luck/picture/lib/entity/LocalMedia;->position:I
    invoke-virtual { v0, p2 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->notifyItemPositionChanged(I)V
  :L1
    if-nez p1, :L2
    const/4 p1, 1
  .line 155
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->sendChangeSubSelectPositionEvent(Z)V
  :L2
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
  .registers 3
  .line 237
    invoke-super { p0, p1, p2 }, Lcom/luck/picture/lib/basic/PictureCommonFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
  .line 238
    invoke-virtual { p0, p2 }, Lcom/luck/picture/lib/PictureSelectorFragment;->reStartSavedInstance(Landroid/os/Bundle;)V
    if-eqz p2, :L0
    const/4 p2, 1
    goto :L1
  :L0
    const/4 p2, 0
  :L1
  .line 239
    iput-boolean p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isMemoryRecycling:Z
  .line 240
    sget p2, Lcom/luck/picture/lib/R$id;->tv_data_empty:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iput-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->tvDataEmpty:Landroid/widget/TextView;
  .line 241
    sget p2, Lcom/luck/picture/lib/R$id;->ps_complete_select:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Lcom/luck/picture/lib/widget/CompleteSelectView;
    iput-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->completeSelectView:Lcom/luck/picture/lib/widget/CompleteSelectView;
  .line 242
    sget p2, Lcom/luck/picture/lib/R$id;->title_bar:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Lcom/luck/picture/lib/widget/TitleBar;
    iput-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->titleBar:Lcom/luck/picture/lib/widget/TitleBar;
  .line 243
    sget p2, Lcom/luck/picture/lib/R$id;->bottom_nar_bar:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Lcom/luck/picture/lib/widget/BottomNavBar;
    iput-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->bottomNarBar:Lcom/luck/picture/lib/widget/BottomNavBar;
  .line 244
    sget p2, Lcom/luck/picture/lib/R$id;->tv_current_data_time:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    iput-object p2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->tvCurrentDataTime:Landroid/widget/TextView;
  .line 245
    invoke-virtual { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->onCreateLoader()V
  .line 246
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->initAlbumListPopWindow()V
  .line 247
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->initTitleBar()V
  .line 248
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->initComplete()V
  .line 249
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/PictureSelectorFragment;->initRecycler(Landroid/view/View;)V
  .line 250
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->initBottomNavBar()V
  .line 251
    iget-boolean p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isMemoryRecycling:Z
    if-eqz p1, :L2
  .line 252
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->recoverSaveInstanceData()V
    return-void
  :L2
  .line 254
    invoke-direct { p0 }, Lcom/luck/picture/lib/PictureSelectorFragment;->requestLoadData()V
    return-void
.end method

.method public reStartSavedInstance(Landroid/os/Bundle;)V
  .registers 4
    if-eqz p1, :L0
  .line 267
    const-string v0, "com.luck.picture.lib.all_folder_size"
    invoke-virtual { p1, v0 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I
    move-result v0
    iput v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->allFolderSize:I
  .line 268
    const-string v0, "com.luck.picture.lib.current_page"
    iget v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
    invoke-virtual { p1, v0, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mPage:I
  .line 269
    const-string v0, "com.luck.picture.lib.current_preview_position"
    iget v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->currentPosition:I
    invoke-virtual { p1, v0, v1 }, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->currentPosition:I
  .line 270
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->isDisplayCamera:Z
    const-string v1, "com.luck.picture.lib.display_camera"
    invoke-virtual { p1, v1, v0 }, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z
    move-result p1
    iput-boolean p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isDisplayCamera:Z
    return-void
  :L0
  .line 272
    iget-object p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-boolean p1, p1, Lcom/luck/picture/lib/config/SelectorConfig;->isDisplayCamera:Z
    iput-boolean p1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->isDisplayCamera:Z
    return-void
.end method

.method public sendChangeSubSelectPositionEvent(Z)V
  .registers 5
  .line 166
    iget-object v0, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    iget-object v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->selectorStyle:Lcom/luck/picture/lib/style/PictureSelectorStyle;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/PictureSelectorStyle;->getSelectMainStyle()Lcom/luck/picture/lib/style/SelectMainStyle;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/style/SelectMainStyle;->isSelectNumberStyle()Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 0
  :L0
  .line 167
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectCount()I
    move-result v1
    if-ge v0, v1, :L1
  .line 168
    iget-object v1, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->selectorConfig:Lcom/luck/picture/lib/config/SelectorConfig;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/config/SelectorConfig;->getSelectedResult()Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/luck/picture/lib/entity/LocalMedia;
    add-int/lit8 v0, v0, 1
  .line 169
    invoke-virtual { v1, v0 }, Lcom/luck/picture/lib/entity/LocalMedia;->setNum(I)V
    if-eqz p1, :L0
  .line 171
    iget-object v2, p0, Lcom/luck/picture/lib/PictureSelectorFragment;->mAdapter:Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;
    iget v1, v1, Lcom/luck/picture/lib/entity/LocalMedia;->position:I
    invoke-virtual { v2, v1 }, Lcom/luck/picture/lib/adapter/PictureImageGridAdapter;->notifyItemPositionChanged(I)V
    goto :L0
  :L1
    return-void
.end method
