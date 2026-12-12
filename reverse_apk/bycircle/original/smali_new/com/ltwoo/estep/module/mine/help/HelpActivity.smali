.class public final Lcom/ltwoo/estep/module/mine/help/HelpActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "HelpActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;,
    Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateItemAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActHelpBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0006\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0002\u000c\rB\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0007\u001a\u00020\u0008H\u0016J\u0008\u0010\t\u001a\u00020\u0008H\u0016J\u0008\u0010\n\u001a\u00020\u0008H\u0002J\u0008\u0010\u000b\u001a\u00020\u0008H\u0016R\u0014\u0010\u0005\u001a\u0008\u0018\u00010\u0006R\u00020\u0000X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000e"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/help/HelpActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActHelpBinding;",
    "<init>",
    "()V",
    "adapter",
    "Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;",
    "initData",
    "",
    "initView",
    "getData",
    "initListener",
    "CateAdapter",
    "CateItemAdapter",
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

.field private adapter:Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;

.method public static synthetic $r8$lambda$UysGZ\u002dAVUIQnuZLmOXwRd4VTjm8(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method public final static synthetic access$getAdapter$p(Lcom/ltwoo/estep/module/mine/help/HelpActivity;)Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;
  .registers 1
  .line 30
    iget-object p0, p0, Lcom/ltwoo/estep/module/mine/help/HelpActivity;->adapter:Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;
    return-object p0
.end method

.method private final getData()V
  .registers 3
  .line 44
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->listAllProductCategory(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 45
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 46
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 47
    new-instance v1, Lcom/ltwoo/estep/module/mine/help/HelpActivity$getData$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$getData$1;-><init>(Lcom/ltwoo/estep/module/mine/help/HelpActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Landroid/view/View;)V
  .registers 2
  .line 120
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity;->finish()V
    return-void
.end method

.method public initData()V
  .registers 3
  .line 34
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActHelpBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActHelpBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->tutorial:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 35
    new-instance v0, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    check-cast v1, Ljava/util/List;
    invoke-direct { v0, p0, v1 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;-><init>(Lcom/ltwoo/estep/module/mine/help/HelpActivity;Ljava/util/List;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/mine/help/HelpActivity;->adapter:Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 120
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActHelpBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActHelpBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/help/HelpActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/help/HelpActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 3
  .line 39
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActHelpBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActHelpBinding;->rvList:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/mine/help/HelpActivity;->adapter:Lcom/ltwoo/estep/module/mine/help/HelpActivity$CateAdapter;
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 40
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/help/HelpActivity;->getData()V
    return-void
.end method
