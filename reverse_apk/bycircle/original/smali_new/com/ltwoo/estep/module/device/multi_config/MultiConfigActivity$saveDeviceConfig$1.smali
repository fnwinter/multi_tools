.class public final Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$saveDeviceConfig$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "MultiConfigActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->saveDeviceConfig(Ljava/lang/String;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/base/BaseBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/multi_config/MultiConfigActivity$saveDeviceConfig$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/base/BaseBean;",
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

.field final synthetic $index:I

.field final synthetic $title:Ljava/lang/String;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;ILjava/lang/String;)V
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$saveDeviceConfig$1;->this$0:Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;
    iput p2, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$saveDeviceConfig$1;->$index:I
    iput-object p3, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$saveDeviceConfig$1;->$title:Ljava/lang/String;
  .line 110
    check-cast p1, Landroid/content/Context;
    const/4 p2, 1
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/base/BaseBean;)V
  .registers 7
    if-eqz p1, :L0
  .line 120
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$saveDeviceConfig$1;->this$0:Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;
    iget v1, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$saveDeviceConfig$1;->$index:I
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$saveDeviceConfig$1;->$title:Ljava/lang/String;
  .line 121
    move-object v3, v0
    check-cast v3, Landroid/content/Context;
    iget-object p1, p1, Lcom/ltwoo/estep/base/BaseBean;->msg:Ljava/lang/String;
    const-string v4, "msg"
    invoke-static { p1, v4 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v3, p1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 122
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->getList()Ljava/util/List;
    move-result-object p1
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;
    invoke-virtual { p1, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;->setName(Ljava/lang/String;)V
  .line 123
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;->access$getBinding(Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity;)Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActMultiConfigBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    invoke-virtual { p1, v1 }, Lcom/angcyo/tablayout/DslTabLayout;->getChildAt(I)Landroid/view/View;
    move-result-object p1
    const-string v0, "null cannot be cast to non-null type android.widget.TextView"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast p1, Landroid/widget/TextView;
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { p1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L0
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 110
    check-cast p1, Lcom/ltwoo/estep/base/BaseBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/multi_config/MultiConfigActivity$saveDeviceConfig$1;->_onNext(Lcom/ltwoo/estep/base/BaseBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
