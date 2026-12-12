.class public final Lcom/ltwoo/estep/module/product/ProductListActivity$getCate$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "ProductListActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/product/ProductListActivity;->getCate()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/product/CategoriesByConditionBean;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nProductListActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ProductListActivity.kt\ncom/ltwoo/estep/module/product/ProductListActivity$getCate$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,137:1\n1863#2,2:138\n1#3:140\n*S KotlinDebug\n*F\n+ 1 ProductListActivity.kt\ncom/ltwoo/estep/module/product/ProductListActivity$getCate$1\n*L\n111#1:138,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/product/ProductListActivity$getCate$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/product/CategoriesByConditionBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/product/ProductListActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/product/ProductListActivity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/product/ProductListActivity$getCate$1;->this$0:Lcom/ltwoo/estep/module/product/ProductListActivity;
  .line 95
    check-cast p1, Landroid/content/Context;
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/product/CategoriesByConditionBean;)V
  .registers 8
    if-eqz p1, :L4
  .line 105
    iget-object v0, p0, Lcom/ltwoo/estep/module/product/ProductListActivity$getCate$1;->this$0:Lcom/ltwoo/estep/module/product/ProductListActivity;
  .line 106
    iget v1, p1, Lcom/ltwoo/estep/module/product/CategoriesByConditionBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L4
  .line 107
    iget-object v1, p1, Lcom/ltwoo/estep/module/product/CategoriesByConditionBean;->data:Ljava/util/List;
    const-string v2, "data"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v1, Ljava/util/Collection;
    invoke-interface { v1 }, Ljava/util/Collection;->isEmpty()Z
    move-result v1
    if-nez v1, :L4
  .line 108
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    check-cast v1, Ljava/util/List;
  .line 111
    iget-object p1, p1, Lcom/ltwoo/estep/module/product/CategoriesByConditionBean;->data:Ljava/util/List;
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/Iterable;
  .line 138
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/module/product/CategoriesByConditionBean$DataBean;
  .line 112
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getLayoutInflater()Landroid/view/LayoutInflater;
    move-result-object v3
    sget v4, Lcom/ltwoo/estep/R$layout;->item_product_type:I
    const/4 v5, 0
    invoke-virtual { v3, v4, v5 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;
    move-result-object v3
  .line 113
    sget v4, Lcom/ltwoo/estep/R$id;->content_1:I
    invoke-virtual { v3, v4 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L1
    iget-object v5, v2, Lcom/ltwoo/estep/module/product/CategoriesByConditionBean$DataBean;->categoryName:Ljava/lang/String;
    check-cast v5, Ljava/lang/CharSequence;
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L1
  .line 114
    sget v4, Lcom/ltwoo/estep/R$id;->content_2:I
    invoke-virtual { v3, v4 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v4
    check-cast v4, Landroid/widget/TextView;
    if-eqz v4, :L2
    iget-object v5, v2, Lcom/ltwoo/estep/module/product/CategoriesByConditionBean$DataBean;->speedClass:Ljava/lang/String;
    check-cast v5, Ljava/lang/CharSequence;
    invoke-virtual { v4, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L2
  .line 115
    invoke-static { v0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->access$getBinding(Lcom/ltwoo/estep/module/product/ProductListActivity;)Lcom/ltwoo/estep/databinding/ActProductListBinding;
    move-result-object v4
    iget-object v4, v4, Lcom/ltwoo/estep/databinding/ActProductListBinding;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v4, v3 }, Lcom/angcyo/tablayout/DslTabLayout;->addView(Landroid/view/View;)V
  .line 116
    new-instance v3, Lcom/ltwoo/estep/module/product/ProductListFragment;
    iget v2, v2, Lcom/ltwoo/estep/module/product/CategoriesByConditionBean$DataBean;->id:I
    invoke-direct { v3, v2 }, Lcom/ltwoo/estep/module/product/ProductListFragment;-><init>(I)V
    invoke-interface { v1, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L3
  .line 119
    invoke-static { v0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->access$getBinding(Lcom/ltwoo/estep/module/product/ProductListActivity;)Lcom/ltwoo/estep/databinding/ActProductListBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActProductListBinding;->productVp:Landroidx/viewpager/widget/ViewPager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object v2
    new-instance v3, Lcom/ltwoo/estep/module/product/ProductListActivity$getCate$1$_onNext$1$2;
    invoke-direct { v3, v1, v2 }, Lcom/ltwoo/estep/module/product/ProductListActivity$getCate$1$_onNext$1$2;-><init>(Ljava/util/List;Landroidx/fragment/app/FragmentManager;)V
    check-cast v3, Landroidx/viewpager/widget/PagerAdapter;
    invoke-virtual { p1, v3 }, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
  .line 128
    invoke-static { v0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->access$getBinding(Lcom/ltwoo/estep/module/product/ProductListActivity;)Lcom/ltwoo/estep/databinding/ActProductListBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActProductListBinding;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 v1, 0
    invoke-virtual { p1, v1 }, Lcom/angcyo/tablayout/DslTabLayout;->getChildAt(I)Landroid/view/View;
    move-result-object p1
    if-eqz p1, :L4
    const/4 v1, 1
    invoke-virtual { v0, p1, v1 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->updateTabView(Landroid/view/View;Z)V
  :L4
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 95
    check-cast p1, Lcom/ltwoo/estep/module/product/CategoriesByConditionBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/product/ProductListActivity$getCate$1;->_onNext(Lcom/ltwoo/estep/module/product/CategoriesByConditionBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
