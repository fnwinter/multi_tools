.class public final Lcom/ltwoo/estep/module/product/ProductDetailActivity$getDetail$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "ProductDetailActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/product/ProductDetailActivity;->getDetail()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/product/ProductDetailBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/product/ProductDetailActivity$getDetail$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/product/ProductDetailBean;",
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
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/product/ProductDetailActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/product/ProductDetailActivity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/product/ProductDetailActivity$getDetail$1;->this$0:Lcom/ltwoo/estep/module/product/ProductDetailActivity;
  .line 57
    check-cast p1, Landroid/content/Context;
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/product/ProductDetailBean;)V
  .registers 6
    if-eqz p1, :L0
  .line 67
    iget-object v0, p0, Lcom/ltwoo/estep/module/product/ProductDetailActivity$getDetail$1;->this$0:Lcom/ltwoo/estep/module/product/ProductDetailActivity;
  .line 68
    iget v1, p1, Lcom/ltwoo/estep/module/product/ProductDetailBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L0
  .line 69
    iget-object v1, p1, Lcom/ltwoo/estep/module/product/ProductDetailBean;->data:Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean;
    if-eqz v1, :L0
  .line 70
    move-object v1, v0
    check-cast v1, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v1
  .line 71
    iget-object v2, p1, Lcom/ltwoo/estep/module/product/ProductDetailBean;->data:Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean;->imageUrl:Ljava/lang/String;
    const-string v3, "imageUrl"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 72
    invoke-static { v0 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity;->access$getBinding(Lcom/ltwoo/estep/module/product/ProductDetailActivity;)Lcom/ltwoo/estep/databinding/ActProductDetailBinding;
    move-result-object v2
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;->productDetailImg:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 74
    invoke-static { v0 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity;->access$getBinding(Lcom/ltwoo/estep/module/product/ProductDetailActivity;)Lcom/ltwoo/estep/databinding/ActProductDetailBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;->productDetailTitle:Landroid/widget/TextView;
    iget-object v2, p1, Lcom/ltwoo/estep/module/product/ProductDetailBean;->data:Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean;
    iget-object v2, v2, Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean;->productName:Ljava/lang/String;
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 75
    invoke-static { v0 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity;->access$getBinding(Lcom/ltwoo/estep/module/product/ProductDetailActivity;)Lcom/ltwoo/estep/databinding/ActProductDetailBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActProductDetailBinding;->rvSpec:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v2, Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter;
    iget-object p1, p1, Lcom/ltwoo/estep/module/product/ProductDetailBean;->data:Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/product/ProductDetailBean$DataBean;->specificationList:Ljava/util/List;
    const-string v3, "specificationList"
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-direct { v2, v0, p1 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity$SpecAdapter;-><init>(Lcom/ltwoo/estep/module/product/ProductDetailActivity;Ljava/util/List;)V
    check-cast v2, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v1, v2 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  :L0
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 57
    check-cast p1, Lcom/ltwoo/estep/module/product/ProductDetailBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/product/ProductDetailActivity$getDetail$1;->_onNext(Lcom/ltwoo/estep/module/product/ProductDetailBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
