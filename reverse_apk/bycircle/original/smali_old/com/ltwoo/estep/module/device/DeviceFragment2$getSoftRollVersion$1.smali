.class public final Lcom/ltwoo/estep/module/device/DeviceFragment2$getSoftRollVersion$1;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "DeviceFragment2.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/DeviceFragment2;->getSoftRollVersion(Ljava/lang/String;Ljava/lang/String;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/RxSubscriber<",
    "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\n\u0012\u0006\u0012\u0004\u0018\u00010\u00020\u0001J\u0012\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0014J\u0010\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00042\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0002H\u0015\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/DeviceFragment2$getSoftRollVersion$1",
    "Lcom/ltwoo/estep/base/RxSubscriber;",
    "Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;",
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

.field final synthetic $srVersion:Ljava/lang/String;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;

.method constructor <init>(Lcom/ltwoo/estep/module/device/DeviceFragment2;Ljava/lang/String;Landroid/content/Context;)V
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$getSoftRollVersion$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    iput-object p2, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$getSoftRollVersion$1;->$srVersion:Ljava/lang/String;
    const/4 p1, 0
  .line 895
    invoke-direct { p0, p3, p1 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;)V
  .registers 10
    if-eqz p1, :L0
  .line 905
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$getSoftRollVersion$1;->this$0:Lcom/ltwoo/estep/module/device/DeviceFragment2;
    iget-object v5, p0, Lcom/ltwoo/estep/module/device/DeviceFragment2$getSoftRollVersion$1;->$srVersion:Ljava/lang/String;
  .line 906
    iget v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->code:I
    const/16 v2, 200
    if-ne v1, v2, :L0
  .line 907
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    if-eqz v1, :L0
  .line 909
    new-instance v7, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget-object v2, v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->content:Ljava/lang/String;
  .line 910
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget-object v3, v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->downUrl:Ljava/lang/String;
  .line 911
    iget-object v1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget v4, v1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->updateType:I
  .line 913
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget-object v6, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->version:Ljava/lang/String;
    move-object v1, v7
  .line 909
    invoke-direct/range { v1 .. v6 }, Lcom/ltwoo/estep/module/device/DeviceUpdateBean;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    invoke-static { v0, v7 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$setDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment2;Lcom/ltwoo/estep/module/device/DeviceUpdateBean;)V
  .line 915
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment2;->access$hasBlePermission(Lcom/ltwoo/estep/module/device/DeviceFragment2;)V
  :L0
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 895
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment2$getSoftRollVersion$1;->_onNext(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
