.class public final Lcom/ltwoo/estep/ble/BleTool$getGearData$3;
.super Landroid/os/CountDownTimer;
.source "BleTool.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/ble/BleTool;->getGearData()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0008\u0010\u0006\u001a\u00020\u0003H\u0016\u00a8\u0006\u0007"
  }
  d2 = {
    "com/ltwoo/estep/ble/BleTool$getGearData$3",
    "Landroid/os/CountDownTimer;",
    "onTick",
    "",
    "millisUntilFinished",
    "",
    "onFinish",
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

.field final synthetic $index:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic $timer:Lkotlin/jvm/internal/Ref$ObjectRef;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/internal/Ref$ObjectRef<",
      "Landroid/os/CountDownTimer;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic $timer2:Lkotlin/jvm/internal/Ref$ObjectRef;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/internal/Ref$ObjectRef<",
      "Landroid/os/CountDownTimer;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$ObjectRef;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/internal/Ref$IntRef;",
      "Lkotlin/jvm/internal/Ref$ObjectRef<",
      "Landroid/os/CountDownTimer;",
      ">;",
      "Lkotlin/jvm/internal/Ref$ObjectRef<",
      "Landroid/os/CountDownTimer;",
      ">;)V"
    }
  .end annotation
  .registers 6
    iput-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$getGearData$3;->$index:Lkotlin/jvm/internal/Ref$IntRef;
    iput-object p2, p0, Lcom/ltwoo/estep/ble/BleTool$getGearData$3;->$timer:Lkotlin/jvm/internal/Ref$ObjectRef;
    iput-object p3, p0, Lcom/ltwoo/estep/ble/BleTool$getGearData$3;->$timer2:Lkotlin/jvm/internal/Ref$ObjectRef;
    const-wide/32 p1, 2147483647
    const-wide/16 v0, 200
  .line 460
    invoke-direct { p0, p1, p2, v0, v1 }, Landroid/os/CountDownTimer;-><init>(JJ)V
    return-void
.end method

.method public onFinish()V
  .registers 1
    return-void
.end method

.method public onTick(J)V
  .registers 9
  .line 466
    iget-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$getGearData$3;->$index:Lkotlin/jvm/internal/Ref$IntRef;
    iget p1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    sget-object p2, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p2 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getSpeed()I
    move-result p2
    add-int/lit8 p2, p2, 1
    if-ne p1, p2, :L2
  .line 467
    iget-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$getGearData$3;->$timer:Lkotlin/jvm/internal/Ref$ObjectRef;
    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    check-cast p1, Landroid/os/CountDownTimer;
    if-eqz p1, :L0
    invoke-virtual { p1 }, Landroid/os/CountDownTimer;->cancel()V
  :L0
  .line 468
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getHasFront()Z
    move-result p1
    if-eqz p1, :L1
  .line 469
    iget-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$getGearData$3;->$timer2:Lkotlin/jvm/internal/Ref$ObjectRef;
    iget-object p1, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    check-cast p1, Landroid/os/CountDownTimer;
    if-eqz p1, :L1
    invoke-virtual { p1 }, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;
  :L1
    return-void
  :L2
  .line 473
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    iget-object p2, p0, Lcom/ltwoo/estep/ble/BleTool$getGearData$3;->$index:Lkotlin/jvm/internal/Ref$IntRef;
    iget p2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    const/16 v1, 16
    invoke-static { v1 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v1
    invoke-static { p2, v1 }, Ljava/lang/Integer;->toString(II)Ljava/lang/String;
    move-result-object p2
    const-string/jumbo v1, "toString(...)"
    invoke-static { p2, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p2, v1 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p2
    const-string/jumbo v1, "toUpperCase(...)"
    invoke-static { p2, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "1802000"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 474
    iget-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$getGearData$3;->$index:Lkotlin/jvm/internal/Ref$IntRef;
    iget p1, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    iget-object p2, p0, Lcom/ltwoo/estep/ble/BleTool$getGearData$3;->$index:Lkotlin/jvm/internal/Ref$IntRef;
    add-int/lit8 p1, p1, 1
    iput p1, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I
    return-void
.end method
