.class public final Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "ConfigDetailFragment.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000,\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001\u0012B\u000f\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0004\u0008\u0005\u0010\u0006J\u0008\u0010\t\u001a\u00020\nH\u0016J\u0008\u0010\u000b\u001a\u00020\nH\u0016J\u0008\u0010\u000c\u001a\u00020\nH\u0016J\u001a\u0010\r\u001a\u00020\u00022\u0006\u0010\u000e\u001a\u00020\u000f2\u0008\u0010\u0010\u001a\u0004\u0018\u00010\u0011H\u0014R\u0011\u0010\u0003\u001a\u00020\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\u0013"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;",
    "bean",
    "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;",
    "<init>",
    "(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;)V",
    "getBean",
    "()Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;",
    "initView",
    "",
    "initListener",
    "lazyLoad",
    "onCreateViewBinding",
    "inflater",
    "Landroid/view/LayoutInflater;",
    "parent",
    "Landroid/view/ViewGroup;",
    "ValueListAdapter",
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

.field private final bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;

.method public static synthetic $r8$lambda$2zxXa_aPwZ0phpzb1FKUDWgI28E(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->initListener$lambda$0(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$dUrIQcOmcgVnFww1grlkan0p4gA(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;IIZZ)Lkotlin/Unit;
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->initListener$lambda$1(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;IIZZ)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;)V
  .registers 3
    const-string v0, "bean"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 33
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;Landroid/view/View;)V
  .registers 11
  .line 103
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getSpeed()I
    move-result p1
    new-instance v0, Lorg/json/JSONObject;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    const/4 v2, 0
    if-eqz v1, :L0
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v1
    goto :L1
  :L0
    move-object v1, v2
  :L1
    invoke-direct { v0, v1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v1, "speed"
    invoke-virtual { v0, v1 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v0
    if-eq p1, v0, :L2
  .line 104
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/Fragment;
    sget v0, Lcom/ltwoo/estep/R$string;->speed_mismatch:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
    return-void
  :L2
  .line 107
    move-object p1, p0
    check-cast p1, Landroidx/lifecycle/LifecycleOwner;
    invoke-static { p1 }, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;
    move-result-object p1
    move-object v3, p1
    check-cast v3, Lkotlinx/coroutines/CoroutineScope;
    new-instance p1, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;
    invoke-direct { p1, p0, v2 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$initListener$1$1;-><init>(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;Lkotlin/coroutines/Continuation;)V
    move-object v6, p1
    check-cast v6, Lkotlin/jvm/functions/Function2;
    const/4 v7, 3
    const/4 v8, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range { v3 .. v8 }, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;IIZZ)Lkotlin/Unit;
  .registers 9
    const/4 p3, -1
    if-eq p1, p3, :L10
  .line 117
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
    check-cast p1, Ljava/util/List;
  .line 119
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object p3
    const-string p4, ""
    invoke-static { p3, p4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p3
    if-nez p3, :L10
    const/4 p3, 0
    const/4 v0, 1
    if-ne p2, v0, :L3
  :L0
    const/4 p2, 3
    if-ge v0, p2, :L9
  .line 123
    new-instance p2, Lorg/json/JSONObject;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    if-eqz v1, :L1
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v1
    goto :L2
  :L1
    move-object v1, p3
  :L2
    invoke-direct { p2, v1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "f"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p2, v1 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p2
  .line 124
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v2
    invoke-direct { v1, v2, p2, p4 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-interface { p1, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
  .line 128
    new-instance p2, Lorg/json/JSONObject;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    if-eqz v1, :L4
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v1
    goto :L5
  :L4
    move-object v1, p3
  :L5
    invoke-direct { p2, v1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v1, "speed"
    invoke-virtual { p2, v1 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result p2
    if-gt v0, p2, :L9
  :L6
  .line 129
    new-instance v1, Lorg/json/JSONObject;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    if-eqz v2, :L7
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v2
    goto :L8
  :L7
    move-object v2, p3
  :L8
    invoke-direct { v1, v2 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "r"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 130
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;
    invoke-static { v0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v3
    invoke-direct { v2, v3, v1, p4 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-interface { p1, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    if-eq v0, p2, :L9
    add-int/lit8 v0, v0, 1
    goto :L6
  :L9
  .line 133
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p2
    check-cast p2, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object p2, p2, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->rvValue:Landroidx/recyclerview/widget/RecyclerView;
    new-instance p3, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter;
    invoke-direct { p3, p0, p1 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter;-><init>(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;Ljava/util/List;)V
    check-cast p3, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { p2, p3 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  :L10
  .line 137
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method public final getBean()Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
  .registers 2
  .line 33
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    return-object v0
.end method

.method public initListener()V
  .registers 5
  .line 102
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->btnOk:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 115
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    const-string v1, "dslTabLayout"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v1, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;)V
    const/4 v2, 1
    const/4 v3, 0
    invoke-static { v0, v3, v1, v2, v3 }, Lcom/angcyo/tablayout/DslTabLayout;->observeIndexChange$default(Lcom/angcyo/tablayout/DslTabLayout;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;ILjava/lang/Object;)V
    return-void
.end method

.method public initView()V
  .registers 12
  .line 35
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getHasFront()Z
    move-result v0
    const/16 v1, 8
    const/4 v2, 0
    if-eqz v0, :L0
  .line 36
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v0, v2 }, Lcom/angcyo/tablayout/DslTabLayout;->setVisibility(I)V
  .line 37
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->llAutoHalfGear:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 38
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->llGearProtect:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 39
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->llOneTouch:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v2 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    goto :L1
  :L0
  .line 41
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v0, v1 }, Lcom/angcyo/tablayout/DslTabLayout;->setVisibility(I)V
  .line 42
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->llAutoHalfGear:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 43
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->llGearProtect:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 44
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->llOneTouch:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  :L1
  .line 46
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    check-cast v0, Ljava/util/List;
  .line 47
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v3
    const-string v4, ""
    invoke-static { v3, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L30
  .line 48
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v3
    check-cast v3, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v3, v3, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->llData:Landroid/widget/LinearLayout;
    invoke-virtual { v3, v2 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 49
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v3
    check-cast v3, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v3, v3, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->tvNoData:Landroid/widget/TextView;
    invoke-virtual { v3, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 51
    new-instance v1, Lorg/json/JSONObject;
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    const/4 v5, 0
    if-eqz v3, :L2
    invoke-virtual { v3 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v3
    goto :L3
  :L2
    move-object v3, v5
  :L3
    invoke-direct { v1, v3 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v3, "speed"
    invoke-virtual { v1, v3 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v1
    const/4 v6, 1
    if-gt v6, v1, :L7
    move v7, v6
  :L4
  .line 52
    new-instance v8, Lorg/json/JSONObject;
    iget-object v9, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    if-eqz v9, :L5
    invoke-virtual { v9 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v9
    goto :L6
  :L5
    move-object v9, v5
  :L6
    invoke-direct { v8, v9 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    new-instance v9, Ljava/lang/StringBuilder;
    const-string v10, "r"
    invoke-direct { v9, v10 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v9, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual { v9 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    invoke-virtual { v8, v9 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
  .line 53
    new-instance v9, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;
    invoke-static { v7 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v10
    invoke-direct { v9, v10, v8, v4 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-interface { v0, v9 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    if-eq v7, v1, :L7
    add-int/lit8 v7, v7, 1
    goto :L4
  :L7
  .line 55
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->rvValue:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v7, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter;
    invoke-direct { v7, p0, v0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment$ValueListAdapter;-><init>(Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;Ljava/util/List;)V
    check-cast v7, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v1, v7 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 56
    new-instance v0, Lorg/json/JSONObject;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    if-eqz v1, :L8
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v1
    goto :L9
  :L8
    move-object v1, v5
  :L9
    invoke-direct { v0, v1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v1, "oneTouchShift"
    invoke-virtual { v0, v1 }, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L10
  .line 57
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->sbOneTouch:Lcom/kyleduo/switchbutton/SwitchButton;
    invoke-virtual { v0, v6 }, Lcom/kyleduo/switchbutton/SwitchButton;->setCheckedNoEvent(Z)V
  .line 58
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->sbOneTouch:Lcom/kyleduo/switchbutton/SwitchButton;
    sget v1, Lcom/ltwoo/estep/R$drawable;->switch_thumb:I
    invoke-virtual { v0, v1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setThumbDrawableRes(I)V
    goto :L11
  :L10
  .line 60
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->sbOneTouch:Lcom/kyleduo/switchbutton/SwitchButton;
    invoke-virtual { v0, v2 }, Lcom/kyleduo/switchbutton/SwitchButton;->setCheckedNoEvent(Z)V
  .line 61
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->sbOneTouch:Lcom/kyleduo/switchbutton/SwitchButton;
    sget v1, Lcom/ltwoo/estep/R$drawable;->switch_thumb_2:I
    invoke-virtual { v0, v1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setThumbDrawableRes(I)V
  :L11
  .line 64
    new-instance v0, Lorg/json/JSONObject;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    if-eqz v1, :L12
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v1
    goto :L13
  :L12
    move-object v1, v5
  :L13
    invoke-direct { v0, v1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v1, "gearProtect"
    invoke-virtual { v0, v1 }, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L14
  .line 65
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->swGearProtect:Lcom/kyleduo/switchbutton/SwitchButton;
    invoke-virtual { v0, v6 }, Lcom/kyleduo/switchbutton/SwitchButton;->setCheckedNoEvent(Z)V
  .line 66
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->swGearProtect:Lcom/kyleduo/switchbutton/SwitchButton;
    sget v1, Lcom/ltwoo/estep/R$drawable;->switch_thumb:I
    invoke-virtual { v0, v1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setThumbDrawableRes(I)V
    goto :L15
  :L14
  .line 68
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->swGearProtect:Lcom/kyleduo/switchbutton/SwitchButton;
    invoke-virtual { v0, v2 }, Lcom/kyleduo/switchbutton/SwitchButton;->setCheckedNoEvent(Z)V
  .line 69
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->swGearProtect:Lcom/kyleduo/switchbutton/SwitchButton;
    sget v1, Lcom/ltwoo/estep/R$drawable;->switch_thumb_2:I
    invoke-virtual { v0, v1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setThumbDrawableRes(I)V
  :L15
  .line 72
    new-instance v0, Lorg/json/JSONObject;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    if-eqz v1, :L16
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v1
    goto :L17
  :L16
    move-object v1, v5
  :L17
    invoke-direct { v0, v1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v1, "autoHalfGear"
    invoke-virtual { v0, v1 }, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L18
  .line 73
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->swAutoHalfGear:Lcom/kyleduo/switchbutton/SwitchButton;
    invoke-virtual { v0, v6 }, Lcom/kyleduo/switchbutton/SwitchButton;->setCheckedNoEvent(Z)V
  .line 74
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->swAutoHalfGear:Lcom/kyleduo/switchbutton/SwitchButton;
    sget v1, Lcom/ltwoo/estep/R$drawable;->switch_thumb:I
    invoke-virtual { v0, v1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setThumbDrawableRes(I)V
    goto :L19
  :L18
  .line 76
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->swAutoHalfGear:Lcom/kyleduo/switchbutton/SwitchButton;
    invoke-virtual { v0, v2 }, Lcom/kyleduo/switchbutton/SwitchButton;->setCheckedNoEvent(Z)V
  .line 77
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->swAutoHalfGear:Lcom/kyleduo/switchbutton/SwitchButton;
    sget v1, Lcom/ltwoo/estep/R$drawable;->switch_thumb_2:I
    invoke-virtual { v0, v1 }, Lcom/kyleduo/switchbutton/SwitchButton;->setThumbDrawableRes(I)V
  :L19
  .line 80
    new-instance v0, Lorg/json/JSONObject;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    if-eqz v1, :L20
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v1
    goto :L21
  :L20
    move-object v1, v5
  :L21
    invoke-direct { v0, v1 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    const-string v1, "continuousShiftLevel"
    invoke-virtual { v0, v1 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L28
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v1
    packed-switch v1, :L31
    goto :L28
  :L22
    const-string v1, "02"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L23
    goto :L28
  :L23
  .line 88
    sget v0, Lcom/ltwoo/estep/R$string;->high_txt:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getString(I)Ljava/lang/String;
    move-result-object v4
    goto :L28
  :L24
  .line 80
    const-string v1, "01"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L25
    goto :L28
  :L25
  .line 85
    sget v0, Lcom/ltwoo/estep/R$string;->middle_txt:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getString(I)Ljava/lang/String;
    move-result-object v4
    goto :L28
  :L26
  .line 80
    const-string v1, "00"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L27
    goto :L28
  :L27
  .line 82
    sget v0, Lcom/ltwoo/estep/R$string;->low_txt:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getString(I)Ljava/lang/String;
    move-result-object v4
  :L28
  .line 80
    invoke-static { v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  .line 92
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->tvShiftSpeed:Landroid/widget/TextView;
    check-cast v4, Ljava/lang/CharSequence;
    invoke-virtual { v0, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 94
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->tvSpeed:Landroid/widget/TextView;
    new-instance v1, Lorg/json/JSONObject;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->bean:Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    if-eqz v2, :L29
    invoke-virtual { v2 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getJsonValue()Ljava/lang/String;
    move-result-object v5
  :L29
    invoke-direct { v1, v5 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v3 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
  :L30
  .line 96
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->llData:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
  .line 97
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->tvNoData:Landroid/widget/TextView;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setVisibility(I)V
    return-void
  :L31
  .packed-switch 1536
    :L26
    :L24
    :L22
  .end packed-switch
.end method

.method public lazyLoad()V
  .registers 1
    return-void
.end method

.method public bridge synthetic onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
  .registers 3
  .line 33
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 148
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragConfigDetailBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method
