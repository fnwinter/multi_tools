.class public final Lcom/ltwoo/estep/module/product/ProductDetailActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "ProductDetailActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActProductDetailBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0005\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\nB\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0008\u0010\u0007\u001a\u00020\u0006H\u0016J\u0008\u0010\u0008\u001a\u00020\u0006H\u0016J\u0008\u0010\t\u001a\u00020\u0006H\u0002\u00a8\u0006\u000b"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/product/ProductDetailActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActProductDetailBinding;",
    "<init>",
    "()V",
    "initData",
    "",
    "initView",
    "initListener",
    "getDetail",
    "SpecAdapter",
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

.method public static synthetic $r8$lambda$Bw6pbXMrYxE07RXWG6_dqwcdzwQ(Lcom/ltwoo/estep/module/product/ProductDetailActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/product/ProductDetailActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 29
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/product/ProductDetailActivity;)Lcom/ltwoo/estep/databinding/ActProductDetailBinding;
  .registers 1
  .line 29
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;
    return-object p0
.end method

.method private final getDetail()V
  .registers 6
  .line 52
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
  .line 53
    new-array v1, v1, [Lkotlin/Pair;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity;->getIntent()Landroid/content/Intent;
    move-result-object v2
    const-string v3, "productId"
    const/4 v4, 0
    invoke-virtual { v2, v3, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "id"
    invoke-static { v3, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    aput-object v2, v1, v4
  .line 52
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getProductDetail(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 55
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 56
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 57
    new-instance v1, Lcom/ltwoo/estep/module/product/ProductDetailActivity$getDetail$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity$getDetail$1;-><init>(Lcom/ltwoo/estep/module/product/ProductDetailActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/product/ProductDetailActivity;Landroid/view/View;)V
  .registers 2
  .line 46
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity;->finish()V
    return-void
.end method

.method public initData()V
  .registers 5
  .line 33
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity;->getWindow()Landroid/view/Window;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    invoke-static { v0, v1 }, Landroidx/core/view/WindowCompat;->getInsetsController(Landroid/view/Window;Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;
    move-result-object v0
    const-string v1, "getInsetsController(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v1, 1
  .line 34
    invoke-virtual { v0, v1 }, Landroidx/core/view/WindowInsetsControllerCompat;->setAppearanceLightStatusBars(Z)V
  .line 35
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity;->getWindow()Landroid/view/Window;
    move-result-object v2
    sget v3, Lcom/ltwoo/estep/R$color;->productPrimary:I
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity;->getColor(I)I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/view/Window;->setStatusBarColor(I)V
  .line 37
    invoke-virtual { v0, v1 }, Landroidx/core/view/WindowInsetsControllerCompat;->setAppearanceLightNavigationBars(Z)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 46
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;->top:Lcom/ltwoo/estep/databinding/ProductTopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ProductTopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/product/ProductDetailActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/product/ProductDetailActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
  .line 41
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity;->getDetail()V
    return-void
.end method
