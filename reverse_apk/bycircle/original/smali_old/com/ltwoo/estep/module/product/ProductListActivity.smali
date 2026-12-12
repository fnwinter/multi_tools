.class public final Lcom/ltwoo/estep/module/product/ProductListActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "ProductListActivity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActProductListBinding;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nProductListActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ProductListActivity.kt\ncom/ltwoo/estep/module/product/ProductListActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,137:1\n1#2:138\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0005\u001a\u00020\u0006H\u0016J\u0016\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bJ\u0008\u0010\u000c\u001a\u00020\u0006H\u0016J\u0008\u0010\r\u001a\u00020\u0006H\u0016J\u0008\u0010\u000e\u001a\u00020\u0006H\u0002\u00a8\u0006\u000f"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/product/ProductListActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActProductListBinding;",
    "<init>",
    "()V",
    "initData",
    "",
    "updateTabView",
    "tab",
    "Landroid/view/View;",
    "isSelected",
    "",
    "initView",
    "initListener",
    "getCate",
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

.method public static synthetic $r8$lambda$EdcbdYy3dMdDrBZ5s_IG3Tbk6Dg(Lcom/ltwoo/estep/module/product/ProductListActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->initListener$lambda$0(Lcom/ltwoo/estep/module/product/ProductListActivity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$w88kdy9\u002dvsyzsQgAdusM7dfiGbg(Lcom/ltwoo/estep/module/product/ProductListActivity;IIZZ)Lkotlin/Unit;
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->initListener$lambda$3(Lcom/ltwoo/estep/module/product/ProductListActivity;IIZZ)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public constructor <init>()V
  .registers 1
  .line 27
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/product/ProductListActivity;)Lcom/ltwoo/estep/databinding/ActProductListBinding;
  .registers 1
  .line 27
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActProductListBinding;
    return-object p0
.end method

.method private final getCate()V
  .registers 6
  .line 90
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
  .line 91
    new-array v1, v1, [Lkotlin/Pair;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getIntent()Landroid/content/Intent;
    move-result-object v2
    const-string v3, "cateId"
    const/4 v4, 0
    invoke-virtual { v2, v3, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    const-string v3, "pId"
    invoke-static { v3, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    aput-object v2, v1, v4
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
  .line 90
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getCategoriesByCondition(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 93
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 94
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 95
    new-instance v1, Lcom/ltwoo/estep/module/product/ProductListActivity$getCate$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity$getCate$1;-><init>(Lcom/ltwoo/estep/module/product/ProductListActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/product/ProductListActivity;Landroid/view/View;)V
  .registers 2
  .line 63
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$3(Lcom/ltwoo/estep/module/product/ProductListActivity;IIZZ)Lkotlin/Unit;
  .registers 5
    const/4 p3, -1
    if-eq p1, p3, :L1
  .line 67
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p3
    check-cast p3, Lcom/ltwoo/estep/databinding/ActProductListBinding;
    iget-object p3, p3, Lcom/ltwoo/estep/databinding/ActProductListBinding;->productVp:Landroidx/viewpager/widget/ViewPager;
    invoke-virtual { p3, p2 }, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V
  .line 68
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    check-cast p2, Lcom/ltwoo/estep/databinding/ActProductListBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/ActProductListBinding;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p2, p1 }, Lcom/angcyo/tablayout/DslTabLayout;->getChildAt(I)Landroid/view/View;
    move-result-object p1
    if-eqz p1, :L0
    const/4 p2, 0
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->updateTabView(Landroid/view/View;Z)V
  :L0
  .line 69
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActProductListBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActProductListBinding;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p1 }, Lcom/angcyo/tablayout/DslTabLayout;->getCurrentItemView()Landroid/view/View;
    move-result-object p1
    if-eqz p1, :L1
    const/4 p2, 1
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->updateTabView(Landroid/view/View;Z)V
  :L1
  .line 71
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method public initData()V
  .registers 5
  .line 31
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getWindow()Landroid/view/Window;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v1
    invoke-static { v0, v1 }, Landroidx/core/view/WindowCompat;->getInsetsController(Landroid/view/Window;Landroid/view/View;)Landroidx/core/view/WindowInsetsControllerCompat;
    move-result-object v0
    const-string v1, "getInsetsController(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v1, 1
  .line 32
    invoke-virtual { v0, v1 }, Landroidx/core/view/WindowInsetsControllerCompat;->setAppearanceLightStatusBars(Z)V
  .line 33
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getWindow()Landroid/view/Window;
    move-result-object v2
    sget v3, Lcom/ltwoo/estep/R$color;->productPrimary:I
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getColor(I)I
    move-result v3
    invoke-virtual { v2, v3 }, Landroid/view/Window;->setStatusBarColor(I)V
  .line 35
    invoke-virtual { v0, v1 }, Landroidx/core/view/WindowInsetsControllerCompat;->setAppearanceLightNavigationBars(Z)V
  .line 37
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActProductListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActProductListBinding;->top:Lcom/ltwoo/estep/databinding/ProductTopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ProductTopBarBinding;->tvTitle:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string v2, "title"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 62
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActProductListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActProductListBinding;->top:Lcom/ltwoo/estep/databinding/ProductTopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ProductTopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/product/ProductListActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/product/ProductListActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 65
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActProductListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActProductListBinding;->tabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    new-instance v1, Lcom/ltwoo/estep/module/product/ProductListActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/product/ProductListActivity;)V
    const/4 v2, 1
    const/4 v3, 0
    invoke-static { v0, v3, v1, v2, v3 }, Lcom/angcyo/tablayout/DslTabLayout;->observeIndexChange$default(Lcom/angcyo/tablayout/DslTabLayout;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;ILjava/lang/Object;)V
  .line 72
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActProductListBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActProductListBinding;->productVp:Landroidx/viewpager/widget/ViewPager;
    new-instance v1, Lcom/ltwoo/estep/module/product/ProductListActivity$initListener$3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity$initListener$3;-><init>(Lcom/ltwoo/estep/module/product/ProductListActivity;)V
    check-cast v1, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
    invoke-virtual { v0, v1 }, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
  .line 58
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/product/ProductListActivity;->getCate()V
    return-void
.end method

.method public final updateTabView(Landroid/view/View;Z)V
  .registers 6
    const-string v0, "tab"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 42
    sget v0, Lcom/ltwoo/estep/R$id;->ll:I
    invoke-virtual { p1, v0 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    if-eqz p2, :L2
  .line 45
    sget p2, Lcom/ltwoo/estep/R$id;->content_1:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    if-eqz p2, :L0
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    sget v2, Lcom/ltwoo/estep/R$color;->white:I
    invoke-static { v1, v2 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v1
    invoke-virtual { p2, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  :L0
  .line 46
    sget p2, Lcom/ltwoo/estep/R$id;->content_2:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/TextView;
    if-eqz p1, :L1
    move-object p2, p0
    check-cast p2, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$color;->white:I
    invoke-static { p2, v1 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p2
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  :L1
  .line 47
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    sget p1, Lcom/ltwoo/estep/R$drawable;->product_type_shape_black:I
    invoke-virtual { v0, p1 }, Landroid/widget/LinearLayout;->setBackgroundResource(I)V
    goto :L5
  :L2
  .line 50
    sget p2, Lcom/ltwoo/estep/R$id;->content_1:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p2
    check-cast p2, Landroid/widget/TextView;
    if-eqz p2, :L3
    move-object v1, p0
    check-cast v1, Landroid/content/Context;
    sget v2, Lcom/ltwoo/estep/R$color;->black:I
    invoke-static { v1, v2 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v1
    invoke-virtual { p2, v1 }, Landroid/widget/TextView;->setTextColor(I)V
  :L3
  .line 51
    sget p2, Lcom/ltwoo/estep/R$id;->content_2:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object p1
    check-cast p1, Landroid/widget/TextView;
    if-eqz p1, :L4
    move-object p2, p0
    check-cast p2, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$color;->black:I
    invoke-static { p2, v1 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p2
    invoke-virtual { p1, p2 }, Landroid/widget/TextView;->setTextColor(I)V
  :L4
  .line 52
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    sget p1, Lcom/ltwoo/estep/R$drawable;->product_type_shape_gery:I
    invoke-virtual { v0, p1 }, Landroid/widget/LinearLayout;->setBackgroundResource(I)V
  :L5
    return-void
.end method
