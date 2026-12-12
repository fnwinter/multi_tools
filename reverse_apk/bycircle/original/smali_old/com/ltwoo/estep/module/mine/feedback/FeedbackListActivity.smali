.class public final Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "FeedbackListActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;,
    Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$PicListAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\t\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0002\u0015\u0016B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\r\u001a\u00020\u000eH\u0016J\u0008\u0010\u000f\u001a\u00020\u000eH\u0016J\u0008\u0010\u0010\u001a\u00020\u000eH\u0016J\u0006\u0010\u0011\u001a\u00020\u000eJ\u0006\u0010\u0012\u001a\u00020\u000eJ\u0008\u0010\u0013\u001a\u00020\u000eH\u0002J\u0006\u0010\u0014\u001a\u00020\u000eR\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0007\u001a\u0012\u0012\u0004\u0012\u00020\t0\u0008j\u0008\u0012\u0004\u0012\u00020\t`\nX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u000b\u001a\u00060\u000cR\u00020\u0000X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;",
    "<init>",
    "()V",
    "mCurrentPage",
    "",
    "list",
    "Ljava/util/ArrayList;",
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;",
    "Lkotlin/collections/ArrayList;",
    "listAdapter",
    "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;",
    "initData",
    "",
    "initView",
    "initListener",
    "onRefresh",
    "onLoadMore",
    "onRefreshComplete",
    "feedbackList",
    "FeedbackListAdapter",
    "PicListAdapter",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.field private final list:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/ltwoo/estep/module/mine/feedback/FeedbackListBean$DataBean;",
      ">;"
    }
  .end annotation
.end field

.field private listAdapter:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;

.field private mCurrentPage:I

.method public static synthetic $r8$lambda$MDCWydbTkpK6F8XFx4VPHjzXsWo(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
    return-void
.end method

.method public static synthetic $r8$lambda$l3C3vdsOiEg_B3rtRBRG80oEJy8(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
    return-void
.end method

.method public static synthetic $r8$lambda$lWMd3QK6TaV66Zw3dNS9M8BxIn0(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 32
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    const/4 v0, 1
  .line 35
    iput v0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->mCurrentPage:I
  .line 36
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->list:Ljava/util/ArrayList;
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
  .registers 1
  .line 32
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
    return-object p0
.end method

.method public final static synthetic access$getList$p(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)Ljava/util/ArrayList;
  .registers 1
  .line 32
    iget-object p0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->list:Ljava/util/ArrayList;
    return-object p0
.end method

.method public final static synthetic access$getListAdapter$p(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;
  .registers 1
  .line 32
    iget-object p0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->listAdapter:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;
    return-object p0
.end method

.method public final static synthetic access$getMCurrentPage$p(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)I
  .registers 1
  .line 32
    iget p0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->mCurrentPage:I
    return p0
.end method

.method public final static synthetic access$onRefreshComplete(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)V
  .registers 1
  .line 32
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->onRefreshComplete()V
    return-void
.end method

.method public final static synthetic access$setMCurrentPage$p(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;I)V
  .registers 2
  .line 32
    iput p1, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->mCurrentPage:I
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Landroid/view/View;)V
  .registers 2
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 3
    const-string v0, "it"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 53
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->onRefresh()V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 3
    const-string v0, "it"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 54
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->onLoadMore()V
    return-void
.end method

.method private final onRefreshComplete()V
  .registers 2
  .line 69
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->feedbackSmart:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .line 70
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->feedbackSmart:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishLoadMore()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
.end method

.method public final feedbackList()V
  .registers 5
  .line 74
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 75
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    iget v2, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->mCurrentPage:I
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "page"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 76
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    invoke-interface { v1, v0 }, Lcom/ltwoo/estep/api/ApiService;->feedbackList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 77
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 78
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 79
    new-instance v1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$feedbackList$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$feedbackList$1;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public initData()V
  .registers 1
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->include8:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 53
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->feedbackSmart:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    new-instance v1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)V
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setOnRefreshListener(Lcom/scwang/smart/refresh/layout/listener/OnRefreshListener;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .line 54
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->feedbackSmart:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    new-instance v1, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;)V
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setOnLoadMoreListener(Lcom/scwang/smart/refresh/layout/listener/OnLoadMoreListener;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
.end method

.method public initView()V
  .registers 4
  .line 44
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->include8:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->menu_my_feedback:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 45
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->rvFeedback:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    move-object v2, p0
    check-cast v2, Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 46
    new-instance v0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    check-cast v1, Ljava/util/List;
    invoke-direct { v0, p0, v1 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;-><init>(Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;Ljava/util/List;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->listAdapter:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;
  .line 47
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFeedbackListBinding;->rvFeedback:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->listAdapter:Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity$FeedbackListAdapter;
    if-nez v1, :L0
    const-string v1, "listAdapter"
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v1, 0
  :L0
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 48
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->feedbackList()V
    return-void
.end method

.method public final onLoadMore()V
  .registers 2
  .line 64
    iget v0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->mCurrentPage:I
    add-int/lit8 v0, v0, 1
    iput v0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->mCurrentPage:I
  .line 65
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->feedbackList()V
    return-void
.end method

.method public final onRefresh()V
  .registers 2
    const/4 v0, 1
  .line 58
    iput v0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->mCurrentPage:I
  .line 59
    iget-object v0, p0, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->list:Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/ArrayList;->clear()V
  .line 60
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/feedback/FeedbackListActivity;->feedbackList()V
    return-void
.end method
