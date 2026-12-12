.class public final Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$setWireDistanceToDevice$1$1;
.super Lcom/clj/fastble/callback/BleWriteCallback;
.source "RearDerailleur2601Fragment.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->setWireDistanceToDevice(Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$SetWireDistanceAdapter;IZ)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016J\u0012\u0010\t\u001a\u00020\u00032\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$setWireDistanceToDevice$1$1",
    "Lcom/clj/fastble/callback/BleWriteCallback;",
    "onWriteSuccess",
    "",
    "current",
    "",
    "total",
    "justWrite",
    "",
    "onWriteFailure",
    "exception",
    "Lcom/clj/fastble/exception/BleException;",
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

.field final synthetic $i:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic $needFinishActivity:Z

.field final synthetic $result:I

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;

.method constructor <init>(Lkotlin/jvm/internal/Ref$IntRef;IZLcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;)V
  .registers 5
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$setWireDistanceToDevice$1$1;->$i:Lkotlin/jvm/internal/Ref$IntRef;
    iput p2, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$setWireDistanceToDevice$1$1;->$result:I
    iput-boolean p3, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$setWireDistanceToDevice$1$1;->$needFinishActivity:Z
    iput-object p4, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$setWireDistanceToDevice$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;
  .line 690
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleWriteCallback;-><init>()V
    return-void
.end method

.method public onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
  .line 709
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
    return-void
.end method

.method public onWriteSuccess(II[B)V
  .registers 6
    const/4 p1, 1
  .line 692
    invoke-static { p3, p1 }, Lcom/clj/fastble/utils/HexUtil;->formatHexString([BZ)Ljava/lang/String;
    move-result-object p2
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    const-string p3, "onSuccessWhite"
    invoke-static { p3, p2 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 693
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$setWireDistanceToDevice$1$1;->$i:Lkotlin/jvm/internal/Ref$IntRef;
    iget p2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    iget p3, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$setWireDistanceToDevice$1$1;->$result:I
    sub-int/2addr p3, p1
    if-ne p2, p3, :L1
  .line 694
    const-string p2, "setWireDistanceToDevice"
    invoke-static { p2 }, Lcom/ltwoo/estep/utils/RxTimerUtil;->cancel(Ljava/lang/String;)V
  .line 695
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 696
    iget-boolean p2, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$setWireDistanceToDevice$1$1;->$needFinishActivity:Z
    if-eqz p2, :L1
  .line 697
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p2
    new-instance p3, Lcom/ltwoo/estep/module/device/detail_2601/event/DisConnectBleTimeEvent;
    sget-object v0, Lcom/ltwoo/estep/AppConfig;->INSTANCE:Lcom/ltwoo/estep/AppConfig;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/AppConfig;->getSysTime()J
    move-result-wide v0
    invoke-direct { p3, v0, v1 }, Lcom/ltwoo/estep/module/device/detail_2601/event/DisConnectBleTimeEvent;-><init>(J)V
    invoke-virtual { p2, p3 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
  .line 698
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object p2
    sget-object p3, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object p3
    invoke-virtual { p2, p3 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result p2
    if-eqz p2, :L0
  .line 699
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object p2
    sget-object p3, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p3 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object p3
    invoke-virtual { p2, p3 }, Lcom/clj/fastble/BleManager;->disconnect(Lcom/clj/fastble/data/BleDevice;)V
  :L0
  .line 701
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$setWireDistanceToDevice$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;
    move-object p3, p2
    check-cast p3, Landroidx/fragment/app/Fragment;
    sget v0, Lcom/ltwoo/estep/R$string;->success:I
    invoke-virtual { p2, v0 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->getString(I)Ljava/lang/String;
    move-result-object p2
    const-string v0, "getString(...)"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p3, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  .line 702
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$setWireDistanceToDevice$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment;->requireActivity()Landroidx/fragment/app/FragmentActivity;
    move-result-object p2
    invoke-virtual { p2 }, Landroidx/fragment/app/FragmentActivity;->finish()V
  :L1
  .line 705
    iget-object p2, p0, Lcom/ltwoo/estep/module/device/detail_2601/fragment/RearDerailleur2601Fragment$setWireDistanceToDevice$1$1;->$i:Lkotlin/jvm/internal/Ref$IntRef;
    iget p3, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    add-int/2addr p3, p1
    iput p3, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    return-void
.end method
