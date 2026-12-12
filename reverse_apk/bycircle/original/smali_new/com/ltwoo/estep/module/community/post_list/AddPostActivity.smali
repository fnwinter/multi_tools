.class public final Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "AddPostActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActAddPostBinding;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nAddPostActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 AddPostActivity.kt\ncom/ltwoo/estep/module/community/post_list/AddPostActivity\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,110:1\n1915#2,2:111\n*S KotlinDebug\n*F\n+ 1 AddPostActivity.kt\ncom/ltwoo/estep/module/community/post_list/AddPostActivity\n*L\n50#1:111,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\n\u001a\u00020\u000bH\u0016J\u0008\u0010\u000c\u001a\u00020\u000bH\u0016J\u0016\u0010\r\u001a\u00020\u000b2\u000c\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008H\u0002J\u0010\u0010\u000f\u001a\u00020\u000b2\u0006\u0010\u0010\u001a\u00020\u0011H\u0002J\u0008\u0010\u0012\u001a\u00020\u000bH\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\t0\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActAddPostBinding;",
    "<init>",
    "()V",
    "mAdapter",
    "Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;",
    "mLocalMedia",
    "",
    "Lcom/luck/picture/lib/entity/LocalMedia;",
    "initData",
    "",
    "initView",
    "uploadPic",
    "list",
    "releaseDynamic",
    "picUrls",
    "",
    "initListener",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field private mAdapter:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;

.field private mLocalMedia:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;"
    }
  .end annotation
.end field

.method public static synthetic $r8$lambda$31tX4cBX0t3EQ9FlW8ZUgx40YKw(Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 21
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 23
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    check-cast v0, Ljava/util/List;
    iput-object v0, p0, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->mLocalMedia:Ljava/util/List;
    return-void
.end method

.method public final static synthetic access$getMLocalMedia$p(Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;)Ljava/util/List;
  .registers 1
  .line 21
    iget-object p0, p0, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->mLocalMedia:Ljava/util/List;
    return-object p0
.end method

.method public final static synthetic access$releaseDynamic(Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;Ljava/lang/String;)V
  .registers 2
  .line 21
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->releaseDynamic(Ljava/lang/String;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;Landroid/view/View;)V
  .registers 2
  .line 106
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->finish()V
    return-void
.end method

.method private final releaseDynamic(Ljava/lang/String;)V
  .registers 5
  .line 69
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 70
    const-string v1, ""
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
  .line 71
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    const-string v2, "img"
    invoke-interface { v1, v2, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
  .line 82
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/api/ApiService;->feedback(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 83
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 84
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 85
    new-instance v0, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity$releaseDynamic$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity$releaseDynamic$1;-><init>(Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final uploadPic(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/luck/picture/lib/entity/LocalMedia;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 49
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    check-cast v0, Ljava/util/List;
  .line 50
    check-cast p1, Ljava/lang/Iterable;
  .line 111
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/luck/picture/lib/entity/LocalMedia;
  .line 51
    new-instance v2, Ljava/io/File;
    invoke-virtual { v1 }, Lcom/luck/picture/lib/entity/LocalMedia;->getCompressPath()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v2, v1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 53
    sget-object p1, Lcom/ltwoo/estep/utils/UploadUtils;->INSTANCE:Lcom/ltwoo/estep/utils/UploadUtils;
    new-instance v1, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity$uploadPic$2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity$uploadPic$2;-><init>(Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;)V
    check-cast v1, Lcom/ltwoo/estep/base/RxSubscriber;
    const-string v2, "3"
    invoke-virtual { p1, v0, v2, v1 }, Lcom/ltwoo/estep/utils/UploadUtils;->uploadMultipleFile(Ljava/util/List;Ljava/lang/String;Lcom/ltwoo/estep/base/RxSubscriber;)V
    return-void
.end method

.method public initData()V
  .registers 1
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 106
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->include6:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 6
  .line 30
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->include6:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->post_title:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 31
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->rvPic:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;
    move-object v2, p0
    check-cast v2, Landroid/content/Context;
    const/4 v3, 3
    invoke-direct { v1, v2, v3 }, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 32
    new-instance v0, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    const/4 v1, 1
    new-array v1, v1, [Lcom/luck/picture/lib/entity/LocalMedia;
    new-instance v2, Lcom/luck/picture/lib/entity/LocalMedia;
    invoke-direct { v2 }, Lcom/luck/picture/lib/entity/LocalMedia;-><init>()V
    const/4 v4, 0
    aput-object v2, v1, v4
    invoke-static { v1 }, Lkotlin/collections/CollectionsKt;->arrayListOf([Ljava/lang/Object;)Ljava/util/ArrayList;
    move-result-object v1
    check-cast v1, Ljava/util/List;
    move-object v2, p0
    check-cast v2, Landroid/app/Activity;
    new-instance v4, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity$initView$1;
    invoke-direct { v4, p0 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity$initView$1;-><init>(Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;)V
    check-cast v4, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;
    invoke-direct { v0, v1, v2, v4 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;-><init>(Ljava/util/List;Landroid/app/Activity;Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter$OnAddDataListener;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->mAdapter:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
  .line 42
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;->setMMaxSelect(I)V
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActAddPostBinding;->rvPic:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/community/post_list/AddPostActivity;->mAdapter:Lcom/ltwoo/estep/module/mine/setting/SelectPictureAdapter;
    if-nez v1, :L0
    const-string v1, "mAdapter"
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v1, 0
  :L0
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    return-void
.end method
