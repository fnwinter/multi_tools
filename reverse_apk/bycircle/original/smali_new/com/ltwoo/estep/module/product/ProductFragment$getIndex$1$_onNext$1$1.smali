.class public final Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1$_onNext$1$1;
.super Lcom/youth/banner/adapter/BannerImageAdapter;
.source "ProductFragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1;->_onNext(Lcom/ltwoo/estep/module/product/ProductIndexBean;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/youth/banner/adapter/BannerImageAdapter<",
    "Lcom/ltwoo/estep/module/product/BannerListBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001J*\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u0006\u0010\u0007\u001a\u00020\u00022\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\tH\u0016\u00a8\u0006\u000b"
  }
  d2 = {
    "com/ltwoo/estep/module/product/ProductFragment$getIndex$1$_onNext$1$1",
    "Lcom/youth/banner/adapter/BannerImageAdapter;",
    "Lcom/ltwoo/estep/module/product/BannerListBean;",
    "onBindView",
    "",
    "holder",
    "Lcom/youth/banner/holder/BannerImageHolder;",
    "data",
    "position",
    "",
    "size",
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

.method constructor <init>(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/product/BannerListBean;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 84
    invoke-direct { p0, p1 }, Lcom/youth/banner/adapter/BannerImageAdapter;-><init>(Ljava/util/List;)V
    return-void
.end method

.method public onBindView(Lcom/youth/banner/holder/BannerImageHolder;Lcom/ltwoo/estep/module/product/BannerListBean;II)V
  .registers 5
    const-string p3, "data"
    invoke-static { p2, p3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    if-eqz p1, :L0
  .line 87
    iget-object p1, p1, Lcom/youth/banner/holder/BannerImageHolder;->imageView:Landroid/widget/ImageView;
    if-eqz p1, :L0
  .line 88
    move-object p3, p1
    check-cast p3, Landroid/view/View;
    invoke-static { p3 }, Lcom/bumptech/glide/Glide;->with(Landroid/view/View;)Lcom/bumptech/glide/RequestManager;
    move-result-object p3
  .line 89
    iget-object p2, p2, Lcom/ltwoo/estep/module/product/BannerListBean;->imageUrl:Ljava/lang/String;
    const-string p4, "imageUrl"
    invoke-static { p2, p4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p3, p2 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p2
  .line 90
    invoke-virtual { p2, p1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  :L0
    return-void
.end method

.method public bridge synthetic onBindView(Ljava/lang/Object;Ljava/lang/Object;II)V
  .registers 5
  .line 84
    check-cast p1, Lcom/youth/banner/holder/BannerImageHolder;
    check-cast p2, Lcom/ltwoo/estep/module/product/BannerListBean;
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/product/ProductFragment$getIndex$1$_onNext$1$1;->onBindView(Lcom/youth/banner/holder/BannerImageHolder;Lcom/ltwoo/estep/module/product/BannerListBean;II)V
    return-void
.end method
