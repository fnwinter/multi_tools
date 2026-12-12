.class public final Lcom/ltwoo/estep/module/mine/help/TutorialActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "TutorialActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/mine/help/TutorialActivity$ItemAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActTutorialBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u000cB\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0007\u001a\u00020\u0008H\u0016J\u0008\u0010\t\u001a\u00020\u0008H\u0016J\u0008\u0010\n\u001a\u00020\u0008H\u0002J\u0008\u0010\u000b\u001a\u00020\u0008H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/mine/help/TutorialActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActTutorialBinding;",
    "<init>",
    "()V",
    "productCategoryType",
    "",
    "initData",
    "",
    "initView",
    "getDetail",
    "initListener",
    "ItemAdapter",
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

.field private productCategoryType:I

.method public static synthetic $r8$lambda$cxxYRUuTH9B9GMmxitExrSFFcMU(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 30
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    const/4 v0, 1
  .line 31
    iput v0, p0, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->productCategoryType:I
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;)Lcom/ltwoo/estep/databinding/ActTutorialBinding;
  .registers 1
  .line 30
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActTutorialBinding;
    return-object p0
.end method

.method public final static synthetic access$getProductCategoryType$p(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;)I
  .registers 1
  .line 30
    iget p0, p0, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->productCategoryType:I
    return p0
.end method

.method private final getDetail()V
  .registers 6
  .line 42
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
  .line 43
    new-array v1, v1, [Lkotlin/Pair;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->getIntent()Landroid/content/Intent;
    move-result-object v2
    const-string v3, "cateId"
    const/4 v4, 0
    invoke-virtual { v2, v3, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "categoryId"
    invoke-static { v3, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    aput-object v2, v1, v4
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
  .line 42
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->listByCategory(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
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
    new-instance v1, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$getDetail$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$getDetail$1;-><init>(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;Landroid/view/View;)V
  .registers 2
  .line 117
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->finish()V
    return-void
.end method

.method public initData()V
  .registers 4
  .line 33
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActTutorialBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActTutorialBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string/jumbo v2, "title"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 34
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string/jumbo v1, "type"
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->productCategoryType:I
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 117
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActTutorialBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActTutorialBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/mine/help/TutorialActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
  .line 38
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/mine/help/TutorialActivity;->getDetail()V
    return-void
.end method
