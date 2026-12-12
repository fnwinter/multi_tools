.class public final Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1;
.super Lcom/clj/fastble/callback/BleNotifyCallback;
.source "Detail6300Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->openPowerNotify()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0012\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0017\u00a8\u0006\n"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1",
    "Lcom/clj/fastble/callback/BleNotifyCallback;",
    "onNotifySuccess",
    "",
    "onNotifyFailure",
    "exception",
    "Lcom/clj/fastble/exception/BleException;",
    "onCharacteristicChanged",
    "data",
    "",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;

.method public static synthetic $r8$lambda$O4C9wOdT4DzTdDC98rWqDDPw_Tk(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1;->onNotifySuccess$lambda$0(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$x4lL23Cv09v8e50fQ3EatxTakBI([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1;->onCharacteristicChanged$lambda$1([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
  .line 115
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleNotifyCallback;-><init>()V
    return-void
.end method

.method private final static onCharacteristicChanged$lambda$1([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 10
  .line 130
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccessChar"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 131
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object p0
    const-string v0, "bytesToHex(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
    const-string v0, "toUpperCase(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 132
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 v1, 4
    const/16 v2, 8
    invoke-virtual { p0, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    const-string v3, "substring(...)"
    invoke-static { v1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->toBigEndian(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 133
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/16 v4, 12
    invoke-virtual { p0, v2, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->toBigEndian(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    move-result v1
  .line 134
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/16 v5, 16
    invoke-virtual { p0, v4, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->toBigEndian(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v2, p0 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    move-result p0
  .line 139
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$getOldDataTime$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)F
    move-result v2
    cmpg-float v2, p0, v2
    const/4 v3, 1
    const v4, 65535
    const/4 v5, 0
    if-gez v2, :L0
    int-to-float v2, v4
    add-float/2addr p0, v2
    move v2, v3
    goto :L1
  :L0
    move v2, v5
  :L1
  .line 143
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$getOldNumOfTurns$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)F
    move-result v6
    cmpg-float v6, v1, v6
    if-gez v6, :L2
    int-to-float v5, v4
    add-float/2addr v1, v5
    goto :L3
  :L2
    move v3, v5
  :L3
  .line 147
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$getOldNumOfTurns$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)F
    move-result v5
    sub-float v5, v1, v5
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$getOldDataTime$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)F
    move-result v6
    sub-float v6, p0, v6
    div-float/2addr v5, v6
  .line 148
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    move-result-object v6
    iget-object v6, v6, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvPower:Landroid/widget/TextView;
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, " w"
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { v6, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 149
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvRpm:Landroid/widget/TextView;
    const/16 v6, 1024
    int-to-float v6, v6
    mul-float/2addr v5, v6
    const/16 v6, 60
    int-to-float v6, v6
    mul-float/2addr v5, v6
    float-to-int v5, v5
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    const-string v6, " rpm"
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    check-cast v5, Ljava/lang/CharSequence;
    invoke-virtual { v0, v5 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    if-eqz v2, :L4
    int-to-float v0, v4
    sub-float/2addr p0, v0
  :L4
    if-eqz v3, :L5
    int-to-float v0, v4
    sub-float/2addr v1, v0
  :L5
  .line 156
    invoke-static { p1, v1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$setOldNumOfTurns$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;F)V
  .line 157
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$setOldDataTime$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;F)V
    return-void
.end method

.method private final static onNotifySuccess$lambda$0(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 1
  .line 120
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$notifyNordic(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    return-void
.end method

.method public onCharacteristicChanged([B)V
  .registers 4
  .line 129
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1$$ExternalSyntheticLambda1;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1$$ExternalSyntheticLambda1;-><init>([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method public onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
    return-void
.end method

.method public onNotifySuccess()V
  .registers 5
  .line 117
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 118
    const-string v0, "notify success"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccess"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 119
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    const-wide/16 v2, 100
    invoke-static { v1, v2, v3 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method
