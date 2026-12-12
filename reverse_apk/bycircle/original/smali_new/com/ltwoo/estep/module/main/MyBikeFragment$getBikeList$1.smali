.class public final Lcom/ltwoo/estep/module/main/MyBikeFragment$getBikeList$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "MyBikeFragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBikeList()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/bicycle/BicycleListBean;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nMyBikeFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MyBikeFragment.kt\ncom/ltwoo/estep/module/main/MyBikeFragment$getBikeList$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,338:1\n1915#2,2:339\n*S KotlinDebug\n*F\n+ 1 MyBikeFragment.kt\ncom/ltwoo/estep/module/main/MyBikeFragment$getBikeList$1\n*L\n269#1:339,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/main/MyBikeFragment$getBikeList$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/bicycle/BicycleListBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/main/MyBikeFragment;

.method constructor <init>(Lcom/ltwoo/estep/module/main/MyBikeFragment;Landroid/content/Context;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment$getBikeList$1;->this$0:Lcom/ltwoo/estep/module/main/MyBikeFragment;
    const/4 p1, 0
  .line 253
    invoke-direct { p0, p2, p1 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/bicycle/BicycleListBean;)V
  .registers 10
    if-eqz p1, :L3
  .line 263
    iget-object v0, p0, Lcom/ltwoo/estep/module/main/MyBikeFragment$getBikeList$1;->this$0:Lcom/ltwoo/estep/module/main/MyBikeFragment;
  .line 264
    iget v1, p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L3
  .line 265
    iget-object v1, p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean;->data:Ljava/util/List;
    const-string v2, "data"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v1, Ljava/util/Collection;
    invoke-interface { v1 }, Ljava/util/Collection;->isEmpty()Z
    move-result v1
    if-nez v1, :L2
  .line 266
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->clGroup:Landroidx/constraintlayout/widget/Group;
    const/4 v3, 0
    invoke-virtual { v1, v3 }, Landroidx/constraintlayout/widget/Group;->setVisibility(I)V
  .line 267
    iget-object v1, p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean;->data:Ljava/util/List;
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v1, Ljava/util/Collection;
    invoke-static { v1 }, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->setBikeList(Ljava/util/List;)V
  .line 268
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout;->removeAllViews()V
  .line 269
    iget-object p1, p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean;->data:Ljava/util/List;
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/Iterable;
  .line 339
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    const/high16 v2, 16800
    const-string v4, "bicycleImg"
    if-eqz v1, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
  .line 270
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v5
    sget v6, Lcom/ltwoo/estep/R$layout;->item_home_bike:I
    const/4 v7, 0
    invoke-virtual { v5, v6, v7 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v5
  .line 271
    move-object v6, v0
    check-cast v6, Landroidx/fragment/app/Fragment;
    invoke-static { v6 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;
    move-result-object v6
  .line 272
    iget-object v1, v1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->bicycleImg:Ljava/lang/String;
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v6, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 275
    new-instance v4, Lcom/bumptech/glide/load/resource/bitmap/RoundedCorners;
    invoke-static { v2 }, Lcom/blankj/utilcode/util/ConvertUtils;->dp2px(F)I
    move-result v2
    invoke-direct { v4, v2 }, Lcom/bumptech/glide/load/resource/bitmap/RoundedCorners;-><init>(I)V
    check-cast v4, Lcom/bumptech/glide/load/Transformation;
  .line 274
    invoke-static { v4 }, Lcom/bumptech/glide/request/RequestOptions;->bitmapTransform(Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/RequestOptions;
    move-result-object v2
    check-cast v2, Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 273
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v1
  .line 277
    sget v2, Lcom/ltwoo/estep/R$id;->iv_content:I
    invoke-virtual { v5, v2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v2
    check-cast v2, Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 279
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v1, v5 }, Lcom/angcyo/tablayout/DslTabLayout;->addView(Landroid/view/View;)V
    goto :L0
  :L1
  .line 281
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBikeList()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->setCurrentBike(Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;)V
  .line 282
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->tvBikeName:Landroid/widget/TextView;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getCurrentBike()Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v1, v1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->name:Ljava/lang/String;
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { p1, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 283
    move-object p1, v0
    check-cast p1, Landroidx/fragment/app/Fragment;
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
  .line 284
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getCurrentBike()Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    iget-object v1, v1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->bicycleImg:Ljava/lang/String;
    invoke-static { v1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 287
    new-instance v1, Lcom/bumptech/glide/load/resource/bitmap/RoundedCorners;
    invoke-static { v2 }, Lcom/blankj/utilcode/util/ConvertUtils;->dp2px(F)I
    move-result v2
    invoke-direct { v1, v2 }, Lcom/bumptech/glide/load/resource/bitmap/RoundedCorners;-><init>(I)V
    check-cast v1, Lcom/bumptech/glide/load/Transformation;
  .line 286
    invoke-static { v1 }, Lcom/bumptech/glide/request/RequestOptions;->bitmapTransform(Lcom/bumptech/glide/load/Transformation;)Lcom/bumptech/glide/request/RequestOptions;
    move-result-object v1
    check-cast v1, Lcom/bumptech/glide/request/BaseRequestOptions;
  .line 285
    invoke-virtual { p1, v1 }, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
  .line 289
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->ivBike:Landroid/widget/ImageView;
    invoke-virtual { p1, v0 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    move-result-object p1
  .line 284
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    return-void
  :L2
  .line 291
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/main/MyBikeFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragMyBikeBinding;->clGroup:Landroidx/constraintlayout/widget/Group;
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Landroidx/constraintlayout/widget/Group;->setVisibility(I)V
  :L3
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 253
    check-cast p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/main/MyBikeFragment$getBikeList$1;->_onNext(Lcom/ltwoo/estep/module/bicycle/BicycleListBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
