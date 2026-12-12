.class public final Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "ProductFragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/product/ProductFragment;->getIndex()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/product/ProductIndexBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/product/ProductFragment$getIndex$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/product/ProductIndexBean;",
    "_onError",
    "",
    "message",
    "",
    "onSubscribe",
    "d",
    "Lio/reactivex/rxjava3/disposables/Disposable;",
    "_onNext",
    "t",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/product/ProductFragment;

.method public static synthetic $r8$lambda$3W64Cda4NlD0PyAOPTjnjwXZWUc(Lcom/ltwoo/estep/module/product/ProductFragment;Ljava/lang/Object;I)V
  .registers 3
    invoke-static { p0, p1, p2 }, Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1;->_onNext$lambda$1$lambda$0(Lcom/ltwoo/estep/module/product/ProductFragment;Ljava/lang/Object;I)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/product/ProductFragment;Landroid/content/Context;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1;->this$0:Lcom/ltwoo/estep/module/product/ProductFragment;
    const/4 p1, 0
  .line 68
    invoke-direct { p0, p2, p1 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method private final static _onNext$lambda$1$lambda$0(Lcom/ltwoo/estep/module/product/ProductFragment;Ljava/lang/Object;I)V
  .registers 5
  .line 99
    const-string p2, "null cannot be cast to non-null type com.ltwoo.estep.module.product.BannerListBean"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Lcom/ltwoo/estep/module/product/BannerListBean;
    iget p2, p1, Lcom/ltwoo/estep/module/product/BannerListBean;->operateType:I
    const/4 v0, 1
    if-ne p2, v0, :L0
  .line 100
    new-instance p2, Landroid/content/Intent;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    const-class v1, Lcom/ltwoo/estep/module/product/ProductDetailActivity;
    invoke-direct { p2, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 101
    const-string v0, "productId"
    iget p1, p1, Lcom/ltwoo/estep/module/product/BannerListBean;->productId:I
    invoke-virtual { p2, v0, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
  .line 102
    invoke-virtual { p0, p2 }, Lcom/ltwoo/estep/module/product/ProductFragment;->startActivity(Landroid/content/Intent;)V
    goto :L1
  :L0
  .line 103
    iget p2, p1, Lcom/ltwoo/estep/module/product/BannerListBean;->operateType:I
    const/4 v0, 2
    if-ne p2, v0, :L1
  .line 105
    new-instance p2, Landroid/content/Intent;
    iget-object p1, p1, Lcom/ltwoo/estep/module/product/BannerListBean;->operateUrl:Ljava/lang/String;
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
    const-string v0, "android.intent.action.VIEW"
    invoke-direct { p2, v0, p1 }, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V
  .line 106
    invoke-virtual { p0, p2 }, Lcom/ltwoo/estep/module/product/ProductFragment;->startActivity(Landroid/content/Intent;)V
  :L1
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/product/ProductIndexBean;)V
  .registers 7
    if-eqz p1, :L0
  .line 78
    iget-object v0, p0, Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1;->this$0:Lcom/ltwoo/estep/module/product/ProductFragment;
  .line 79
    iget v1, p1, Lcom/ltwoo/estep/module/product/ProductIndexBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L0
  .line 80
    iget-object v1, p1, Lcom/ltwoo/estep/module/product/ProductIndexBean;->data:Lcom/ltwoo/estep/module/product/ProductIndexBean$DataBean;
    if-eqz v1, :L0
  .line 82
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/product/ProductFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/FragProductBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragProductBinding;->banner:Lcom/youth/banner/Banner;
    invoke-virtual { v1 }, Lcom/youth/banner/Banner;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v1
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/product/ProductFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/FragProductBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/FragProductBinding;->banner:Lcom/youth/banner/Banner;
    invoke-virtual { v2 }, Lcom/youth/banner/Banner;->getWidth()I
    move-result v2
    int-to-float v2, v2
    const v3, 1070050836
    div-float/2addr v2, v3
    float-to-int v2, v2
    iput v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 83
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/product/ProductFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/FragProductBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragProductBinding;->banner:Lcom/youth/banner/Banner;
  .line 84
    iget-object v2, p1, Lcom/ltwoo/estep/module/product/ProductIndexBean;->data:Lcom/ltwoo/estep/module/product/ProductIndexBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/product/ProductIndexBean$DataBean;->firstBannerList:Ljava/util/List;
    new-instance v3, Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1$_onNext$1$1;
    invoke-direct { v3, v2 }, Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1$_onNext$1$1;-><init>(Ljava/util/List;)V
    check-cast v3, Lcom/youth/banner/adapter/BannerAdapter;
    invoke-virtual { v1, v3 }, Lcom/youth/banner/Banner;->setAdapter(Lcom/youth/banner/adapter/BannerAdapter;)Lcom/youth/banner/Banner;
    move-result-object v1
  .line 95
    move-object v2, v0
    check-cast v2, Landroidx/lifecycle/LifecycleOwner;
    invoke-virtual { v1, v2 }, Lcom/youth/banner/Banner;->addBannerLifecycleObserver(Landroidx/lifecycle/LifecycleOwner;)Lcom/youth/banner/Banner;
    move-result-object v1
  .line 96
    new-instance v2, Lcom/youth/banner/indicator/CircleIndicator;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/product/ProductFragment;->requireContext()Landroid/content/Context;
    move-result-object v3
    invoke-direct { v2, v3 }, Lcom/youth/banner/indicator/CircleIndicator;-><init>(Landroid/content/Context;)V
    check-cast v2, Lcom/youth/banner/indicator/Indicator;
    invoke-virtual { v1, v2 }, Lcom/youth/banner/Banner;->setIndicator(Lcom/youth/banner/indicator/Indicator;)Lcom/youth/banner/Banner;
    move-result-object v1
  .line 97
    new-instance v2, Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1$$ExternalSyntheticLambda0;
    invoke-direct { v2, v0 }, Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/product/ProductFragment;)V
    invoke-virtual { v1, v2 }, Lcom/youth/banner/Banner;->setOnBannerListener(Lcom/youth/banner/listener/OnBannerListener;)Lcom/youth/banner/Banner;
  .line 110
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/product/ProductFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/FragProductBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragProductBinding;->rvProductCate:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v2, Lcom/ltwoo/estep/module/product/ProductFragment$CateAdapter;
    iget-object v3, p1, Lcom/ltwoo/estep/module/product/ProductIndexBean;->data:Lcom/ltwoo/estep/module/product/ProductIndexBean$DataBean;
    iget-object v3, v3, Lcom/ltwoo/estep/module/product/ProductIndexBean$DataBean;->categoryList:Ljava/util/List;
    const-string v4, "categoryList"
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-direct { v2, v0, v3 }, Lcom/ltwoo/estep/module/product/ProductFragment$CateAdapter;-><init>(Lcom/ltwoo/estep/module/product/ProductFragment;Ljava/util/List;)V
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v1, v2 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 111
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/product/ProductFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/FragProductBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragProductBinding;->rvProductList:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v2, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;
    iget-object p1, p1, Lcom/ltwoo/estep/module/product/ProductIndexBean;->data:Lcom/ltwoo/estep/module/product/ProductIndexBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/product/ProductIndexBean$DataBean;->secondBannerList:Ljava/util/List;
    const-string v3, "secondBannerList"
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-direct { v2, v0, p1 }, Lcom/ltwoo/estep/module/product/ProductFragment$IndexListAdapter;-><init>(Lcom/ltwoo/estep/module/product/ProductFragment;Ljava/util/List;)V
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v1, v2 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  :L0
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 68
    check-cast p1, Lcom/ltwoo/estep/module/product/ProductIndexBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1;->_onNext(Lcom/ltwoo/estep/module/product/ProductIndexBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
