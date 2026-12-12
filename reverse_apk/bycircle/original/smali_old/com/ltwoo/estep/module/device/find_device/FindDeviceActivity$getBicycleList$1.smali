.class public final Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getBicycleList$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "FindDeviceActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getBicycleList()V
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
  value = "SMAP\nFindDeviceActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FindDeviceActivity.kt\ncom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getBicycleList$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,856:1\n1863#2,2:857\n*S KotlinDebug\n*F\n+ 1 FindDeviceActivity.kt\ncom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getBicycleList$1\n*L\n731#1:857,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/find_device/FindDeviceActivity$getBicycleList$1",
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
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)V
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getBicycleList$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
  .line 720
    check-cast p1, Landroid/content/Context;
    const/4 v0, 0
    invoke-direct { p0, p1, v0 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/bicycle/BicycleListBean;)V
  .registers 5
    if-eqz p1, :L1
  .line 729
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getBicycleList$1;->this$0:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
  .line 730
    iget v1, p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L1
  .line 731
    iget-object p1, p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean;->data:Ljava/util/List;
    const-string v1, "data"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Ljava/lang/Iterable;
  .line 857
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;
  .line 732
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->access$getBikeList$p(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)Ljava/util/List;
    move-result-object v2
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-interface { v2, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 733
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->access$getBikeStrList$p(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)Ljava/util/ArrayList;
    move-result-object v2
    iget-object v1, v1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;->name:Ljava/lang/String;
    invoke-virtual { v2, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 720
    check-cast p1, Lcom/ltwoo/estep/module/bicycle/BicycleListBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getBicycleList$1;->_onNext(Lcom/ltwoo/estep/module/bicycle/BicycleListBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
