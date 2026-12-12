.class public final Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$getCloudConfig$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "MultiConfigActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->getCloudConfig()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/DeviceConfigBean;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nMultiConfigActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MultiConfigActivity.kt\ncom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$getCloudConfig$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,182:1\n1915#2,2:183\n*S KotlinDebug\n*F\n+ 1 MultiConfigActivity.kt\ncom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$getCloudConfig$1\n*L\n150#1:183,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/multi_config/MultiConfigActivity$getCloudConfig$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/DeviceConfigBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$getCloudConfig$1;->this$0:Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;
  .line 134
    check-cast p1, Landroid/content/Context;
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/DeviceConfigBean;)V
  .registers 10
    if-eqz p1, :L4
  .line 143
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$getCloudConfig$1;->this$0:Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;
  .line 144
    iget v1, p1, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/DeviceConfigBean;->code:I
    const/16 v2, 200
    if-eq v1, v2, :L1
    const/16 v2, 202
    if-eq v1, v2, :L0
  .line 165
    move-object p1, v0
    check-cast p1, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$string;->binding_device_failed_hint:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L0
  .line 162
    check-cast v0, Landroid/content/Context;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/DeviceConfigBean;->msg:Ljava/lang/String;
    const-string v1, "msg"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
    return-void
  :L1
  .line 147
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/DeviceConfigBean;->data:Ljava/util/List;
    const-string v2, "data"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->setList(Ljava/util/List;)V
  .line 148
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->access$getMFragments$p(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/util/ArrayList;->clear()V
  .line 149
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->access$getBinding(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { v1 }, Lcom/angcyo/tablayout/DslTabLayout;->removeAllViews()V
  .line 150
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/DeviceConfigBean;->data:Ljava/util/List;
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/Iterable;
  .line 183
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
  .line 151
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->access$getMFragments$p(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)Ljava/util/ArrayList;
    move-result-object v2
    new-instance v3, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-direct { v3, v1 }, Lcom/ltwoo/estep/module/device/multi_config/ConfigDetailFragment;-><init>(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;)V
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 152
    new-instance v2, Landroid/widget/TextView;
    move-object v3, v0
    check-cast v3, Landroid/content/Context;
    invoke-direct { v2, v3 }, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const/16 v3, 17
  .line 153
    invoke-virtual { v2, v3 }, Landroid/widget/TextView;->setGravity(I)V
  .line 154
    invoke-virtual { v1 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->getName()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 155
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->access$getBinding(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;
    move-result-object v1
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    check-cast v2, Landroid/view/View;
    invoke-virtual { v1, v2 }, Lcom/angcyo/tablayout/DslTabLayout;->addView(Landroid/view/View;)V
    goto :L2
  :L3
  .line 157
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->access$getBinding(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;->vpConfig:Landroidx/viewpager/widget/ViewPager;
    new-instance v1, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$MyPagerAdapter;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object v2
    const-string v3, "getSupportFragmentManager(...)"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-direct { v1, v0, v2 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$MyPagerAdapter;-><init>(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;Landroidx/fragment/app/FragmentManager;)V
    check-cast v1, Landroidx/viewpager/widget/PagerAdapter;
    invoke-virtual { p1, v1 }, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
  .line 158
    sget-object v2, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->Companion:Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->access$getBinding(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;
    move-result-object p1
    iget-object v3, p1, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;->vpConfig:Landroidx/viewpager/widget/ViewPager;
    const-string/jumbo p1, "vpConfig"
    invoke-static { v3, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->access$getBinding(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;
    move-result-object p1
    iget-object v4, p1, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 v6, 4
    const/4 v7, 0
    const/4 v5, 0
    invoke-static/range { v2 .. v7 }, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;->install$default(Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;ILjava/lang/Object;)Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;
  :L4
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 134
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/DeviceConfigBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$getCloudConfig$1;->_onNext(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/DeviceConfigBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
