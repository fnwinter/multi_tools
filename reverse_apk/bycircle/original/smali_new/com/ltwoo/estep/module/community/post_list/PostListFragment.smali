.class public final Lcom/ltwoo/estep/module/community/post_list/PostListFragment;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "PostListFragment.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/FragPostListBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0011\u0012\u0008\u0008\u0002\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0008\u0010\u000b\u001a\u00020\u000cH\u0016J\u0008\u0010\r\u001a\u00020\u000cH\u0016J\u0008\u0010\u000e\u001a\u00020\u000cH\u0016J\u001a\u0010\u000f\u001a\u00020\u00022\u0006\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u0012\u001a\u0004\u0018\u00010\u0013H\u0014J\u0008\u0010\u0014\u001a\u00020\u000cH\u0002R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/community/post_list/PostListFragment;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/FragPostListBinding;",
    "postListType",
    "",
    "<init>",
    "(Ljava/lang/String;)V",
    "pageSize",
    "",
    "page",
    "listType",
    "initView",
    "",
    "initListener",
    "lazyLoad",
    "onCreateViewBinding",
    "inflater",
    "Landroid/view/LayoutInflater;",
    "parent",
    "Landroid/view/ViewGroup;",
    "getPostList",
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

.field private listType:Ljava/lang/String;

.field private page:I

.field private final pageSize:I

.method public static synthetic $r8$lambda$4TI_Zt82YJ0yZeVrrhg\u002dtRplcq4(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->initListener$lambda$0(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
    return-void
.end method

.method public static synthetic $r8$lambda$jqTl9B2nvcPRydaE3AnLSpyXrFg(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->initListener$lambda$1(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 3
    const/4 v0, 0
    const/4 v1, 1
    invoke-direct { p0, v0, v1, v0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;-><init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
  .registers 3
    const-string v0, "postListType"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 16
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
    const/4 v0, 1
  .line 17
    iput v0, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->pageSize:I
  .line 18
    iput v0, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->page:I
  .line 21
    iput-object p1, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->listType:Ljava/lang/String;
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 4
    and-int/lit8 p2, p2, 1
    if-eqz p2, :L0
  .line 16
    const-string p1, "1"
  :L0
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;-><init>(Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$getPage$p(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;)I
  .registers 1
  .line 16
    iget p0, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->page:I
    return p0
.end method

.method public final static synthetic access$setPage$p(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;I)V
  .registers 2
  .line 16
    iput p1, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->page:I
    return-void
.end method

.method private final getPostList()V
  .registers 5
  .line 60
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 61
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    const-string/jumbo v2, "type"
    iget-object v3, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->listType:Ljava/lang/String;
    invoke-interface { v1, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 62
    iget v2, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->page:I
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "page"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 63
    iget v2, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->pageSize:I
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "pageSize"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 64
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    invoke-interface { v1, v0 }, Lcom/ltwoo/estep/api/ApiService;->postsListIndex(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 65
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 66
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 67
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    new-instance v2, Lcom/ltwoo/estep/module/community/post_list/PostListFragment$getPostList$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment$getPostList$1;-><init>(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;Landroid/content/Context;)V
    check-cast v2, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 3
    const-string v0, "it"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 35
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L0
    const/4 p1, 1
  .line 36
    iput p1, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->page:I
  .line 37
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->getPostList()V
  :L0
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 3
    const-string v0, "it"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 41
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L0
  .line 42
    iget p1, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->page:I
    add-int/lit8 p1, p1, 1
    iput p1, p0, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->page:I
  .line 43
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->getPostList()V
  :L0
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 34
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragPostListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragPostListBinding;->postSrl:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    new-instance v1, Lcom/ltwoo/estep/module/community/post_list/PostListFragment$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;)V
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setOnRefreshListener(Lcom/scwang/smart/refresh/layout/listener/OnRefreshListener;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .line 40
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragPostListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragPostListBinding;->postSrl:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    new-instance v1, Lcom/ltwoo/estep/module/community/post_list/PostListFragment$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/community/post_list/PostListFragment;)V
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setOnLoadMoreListener(Lcom/scwang/smart/refresh/layout/listener/OnLoadMoreListener;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
.end method

.method public initView()V
  .registers 4
  .line 26
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragPostListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragPostListBinding;->rvCommunity:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->requireContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 29
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->getPostList()V
    return-void
.end method

.method public lazyLoad()V
  .registers 1
    return-void
.end method

.method public bridge synthetic onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
  .registers 3
  .line 16
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/community/post_list/PostListFragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragPostListBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragPostListBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 56
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/FragPostListBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragPostListBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method
