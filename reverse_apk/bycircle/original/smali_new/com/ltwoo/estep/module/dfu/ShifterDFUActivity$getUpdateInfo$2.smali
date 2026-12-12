.class public final Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$getUpdateInfo$2;
.super Lcom/ltwoo/estep/base/RxSubscriber;
.source "ShifterDFUActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->getUpdateInfo()V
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
    "com/ltwoo/estep/module/dfu/ShifterDFUActivity$getUpdateInfo$2",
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
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic $tempVersion:Lkotlin/jvm/internal/Ref$ObjectRef;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/internal/Ref$ObjectRef<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic this$0:Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;

.method constructor <init>(Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;Lkotlin/jvm/internal/Ref$ObjectRef;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;",
      "Lkotlin/jvm/internal/Ref$ObjectRef<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$getUpdateInfo$2;->this$0:Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;
    iput-object p2, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$getUpdateInfo$2;->$tempVersion:Lkotlin/jvm/internal/Ref$ObjectRef;
  .line 406
    check-cast p1, Landroid/content/Context;
    const/4 p2, 1
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/base/RxSubscriber;-><init>(Landroid/content/Context;Z)V
    return-void
.end method

.method protected _onError(Ljava/lang/String;)V
  .registers 2
    return-void
.end method

.method protected _onNext(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;)V
  .registers 8
    if-eqz p1, :L0
  .line 416
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$getUpdateInfo$2;->this$0:Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$getUpdateInfo$2;->$tempVersion:Lkotlin/jvm/internal/Ref$ObjectRef;
  .line 417
    iget v2, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->code:I
    const/16 v3, 200
    if-ne v2, v3, :L0
  .line 418
    iget-object v2, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    if-eqz v2, :L0
  .line 419
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->finish()V
  .line 420
    const-class v2, Lcom/ltwoo/estep/module/device/detail_2501/manage/SearchShifterActivity;
    const/4 v3, 2
    const/4 v4, 0
    const/4 v5, 0
    invoke-static { v2, v5, v3, v4 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->finishSpeciallyActivity$default(Ljava/lang/Class;ZILjava/lang/Object;)V
  .line 422
    new-instance v2, Landroid/content/Intent;
    move-object v3, v0
    check-cast v3, Landroid/content/Context;
    const-class v4, Lcom/ltwoo/estep/module/dfu/RDUpdateInfoActivity;
    invoke-direct { v2, v3, v4 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 423
    iget-object v3, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget-object v3, v3, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->content:Ljava/lang/String;
    const-string/jumbo v4, "updateContent"
    invoke-virtual { v2, v4, v3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v2
  .line 424
    iget-object v3, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget-object v3, v3, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->downUrl:Ljava/lang/String;
    const-string v4, "downUrl"
    invoke-virtual { v2, v4, v3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v2
  .line 425
    iget-object v3, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget v3, v3, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->updateType:I
    const-string/jumbo v4, "updateType"
    invoke-virtual { v2, v4, v3 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object v2
  .line 426
    iget-object v1, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    check-cast v1, Ljava/lang/String;
    const-string v3, "oldVersion"
    invoke-virtual { v2, v3, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
  .line 427
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;->data:Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean$DataBean;->version:Ljava/lang/String;
    const-string v2, "newVersion"
    invoke-virtual { v1, v2, p1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 421
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity;->startActivity(Landroid/content/Intent;)V
  :L0
    return-void
.end method

.method public bridge synthetic _onNext(Ljava/lang/Object;)V
  .registers 2
  .line 406
    check-cast p1, Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/dfu/ShifterDFUActivity$getUpdateInfo$2;->_onNext(Lcom/ltwoo/estep/module/device/detail_2601/manage/DeviceCheckUpdateBean;)V
    return-void
.end method

.method public onSubscribe(Lio/reactivex/rxjava3/disposables/Disposable;)V
  .registers 3
    const-string v0, "d"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method
