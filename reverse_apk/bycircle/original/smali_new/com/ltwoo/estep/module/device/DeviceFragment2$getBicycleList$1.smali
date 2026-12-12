.class public final Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "DeviceFragment2.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/DeviceFragment2;->getBicycleList()V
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
  value = "SMAP\nDeviceFragment2.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeviceFragment2.kt\ncom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1092:1\n1915#2,2:1093\n*S KotlinDebug\n*F\n+ 1 DeviceFragment2.kt\ncom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1\n*L\n1027#1:1093,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;

.method constructor <init>(Lcom/ltwoo/estep/module/device/DeviceFragment2;Landroid/content/Context;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    const/4 p1, 0
  .line 1010
    invoke-direct { p0, p2, p1 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/bicycle/BicycleListBean;)V
  .registers 5
    if-eqz p1, :L4
  .line 1019
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
  .line 1020
    iget v1, p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L3
  .line 1021
    iget-object v1, p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean;->data:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-eqz v1, :L0
  .line 1022
    move-object v1, v0
    check-cast v1, Landroidx/fragment/app/Fragment;
    const-string/jumbo v2, "\u6682\u65e0\u5355\u8f66\u53ef\u9009"
    invoke-static { v1, v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  :L0
  .line 1025
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getBikeList$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->clear()V
  .line 1026
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getBikeStrList$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Ljava/util/ArrayList;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/util/ArrayList;->clear()V
  .line 1027
    iget-object p1, p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean;->data:Ljava/util/List;
    const-string v1, "data"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/Iterable;
  .line 1093
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
  .line 1028
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getBikeList$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Ljava/util/List;
    move-result-object v2
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-interface { v2, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 1029
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$getBikeStrList$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;)Ljava/util/ArrayList;
    move-result-object v2
    iget-object v1, v1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->name:Ljava/lang/String;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
  .line 1032
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 1033
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->requireContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getColor(I)I
    move-result v1
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 1034
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_menu:I
    new-instance v2, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2;
    invoke-direct { v2, v0, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1$_onNext$1$2;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment2;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 1059
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
  :L3
  .line 1061
    check-cast v0, Landroidx/fragment/app/Fragment;
    iget-object p1, p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean;->msg:Ljava/lang/String;
    const-string v1, "msg"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  :L4
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 1010
    check-cast p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$getBicycleList$1;->_onNext(Lcom/ltwoo/estep/module/bicycle/BicycleListBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
