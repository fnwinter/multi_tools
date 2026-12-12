.class public final Lcom/ltwoo/estep/module/product/ProductFragment;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "ProductFragment.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/product/ProductFragment$CateAdapter;,
    Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/FragProductBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0002\u000f\u0010B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0016J\u0008\u0010\u0008\u001a\u00020\u0006H\u0016J\u001a\u0010\t\u001a\u00020\u00022\u0006\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0014J\u0008\u0010\u000e\u001a\u00020\u0006H\u0002\u00a8\u0006\u0011"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/product/ProductFragment;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/FragProductBinding;",
    "<init>",
    "()V",
    "initView",
    "",
    "initListener",
    "lazyLoad",
    "onCreateViewBinding",
    "inflater",
    "Landroid/view/LayoutInflater;",
    "parent",
    "Landroid/view/ViewGroup;",
    "getIndex",
    "CateAdapter",
    "IndexListAdapter",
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

.method public constructor <init>()V
  .registers 1
  .line 38
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
    return-void
.end method

.method private final getIndex()V
  .registers 4
  .line 65
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->productIndex(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 66
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 67
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 68
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductFragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    new-instance v2, Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1;-><init>(Lcom/ltwoo/estep/module/product/ProductFragment;Landroid/content/Context;)V
    check-cast v2, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public initListener()V
  .registers 1
    return-void
.end method

.method public initView()V
  .registers 4
  .line 40
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductFragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object v0
    check-cast v0, Landroid/app/Activity;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductFragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/ltwoo/estep/R$color;->colorTransparent:I
    invoke-static { v1, v2 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v1
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/BarUtils;->setStatusBarColor(Landroid/app/Activity;I)Landroid/view/View;
    return-void
.end method

.method public lazyLoad()V
  .registers 1
  .line 48
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/product/ProductFragment;->getIndex()V
    return-void
.end method

.method public bridge synthetic onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
  .registers 3
  .line 38
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/product/ProductFragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragProductBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragProductBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 56
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/FragProductBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragProductBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method
