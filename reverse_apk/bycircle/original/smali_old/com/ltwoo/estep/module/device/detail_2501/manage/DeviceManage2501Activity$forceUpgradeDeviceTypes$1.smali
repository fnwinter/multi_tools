.class public final Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$forceUpgradeDeviceTypes$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "DeviceManage2501Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->forceUpgradeDeviceTypes(Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDeviceManage2501Activity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeviceManage2501Activity.kt\ncom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$forceUpgradeDeviceTypes$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,908:1\n1863#2,2:909\n*S KotlinDebug\n*F\n+ 1 DeviceManage2501Activity.kt\ncom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$forceUpgradeDeviceTypes$1\n*L\n571#1:909,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$forceUpgradeDeviceTypes$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$forceUpgradeDeviceTypes$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
  .line 557
    check-cast p1, Landroid/content/Context;
    const/4 v0, 1
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean;)V
  .registers 12
    if-eqz p1, :L4
  .line 567
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$forceUpgradeDeviceTypes$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;
  .line 568
    iget v1, p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L4
  .line 569
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean;->data:Ljava/util/List;
    const-string v2, "data"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v1, Ljava/util/Collection;
    invoke-interface { v1 }, Ljava/util/Collection;->isEmpty()Z
    move-result v1
    if-nez v1, :L4
  .line 570
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 571
    iget-object v3, p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean;->data:Ljava/util/List;
    invoke-static { v3, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v3, Ljava/lang/Iterable;
  .line 909
    invoke-interface { v3 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L0
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L3
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean$DataBean;
  .line 572
    iget-object v4, v3, Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean$DataBean;->deviceType:Ljava/lang/String;
    const-string v5, "deviceType"
    invoke-static { v4, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v6, "2401"
    const/4 v7, 0
    const/4 v8, 2
    const/4 v9, 0
    invoke-static { v4, v6, v7, v8, v9 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v4
    if-nez v4, :L2
    iget-object v4, v3, Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean$DataBean;->deviceType:Ljava/lang/String;
    invoke-static { v4, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v5, "2404"
    invoke-static { v4, v5, v7, v8, v9 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L1
    goto :L2
  :L1
  .line 575
    iget-object v4, v3, Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean$DataBean;->deviceType:Ljava/lang/String;
    iget-object v3, v3, Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean$DataBean;->hardwareNum:Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v5, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    const-string v5, "-"
    invoke-virtual { v4, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L2
  .line 573
    iget-object v3, v3, Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean$DataBean;->deviceType:Ljava/lang/String;
    invoke-virtual { v1, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L3
  .line 579
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v2
  .line 580
    sget v3, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { v0, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;->getColor(I)I
    move-result v3
    invoke-virtual { v2, v3 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v2
  .line 581
    sget v3, Lcom/ltwoo/estep/R$layout;->dialog_first_aid:I
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$forceUpgradeDeviceTypes$1$_onNext$1$2;
    invoke-direct { v4, v1, v0, p1, v3 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$forceUpgradeDeviceTypes$1$_onNext$1$2;-><init>(Ljava/util/ArrayList;Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity;Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean;I)V
    check-cast v4, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v2, v4 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 602
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
  :L4
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 557
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/manage/DeviceManage2501Activity$forceUpgradeDeviceTypes$1;->_onNext(Lcom/ltwoo/estep/module/device/detail_2501/manage/forceUpgradeDeviceTypeListBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
