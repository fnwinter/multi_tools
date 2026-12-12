.class public final Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_registerBatteryNotify$1;
.super Lcom/clj/fastble/callback/BleNotifyCallback;
.source "Detail6300Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->step1_registerBatteryNotify()V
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
    "com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_registerBatteryNotify$1",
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
    3,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;

.method public static synthetic $r8$lambda$TdOiJPDd0jd\u002dNEQgCD_MRmfY3NE([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_registerBatteryNotify$1;->onCharacteristicChanged$lambda$0([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_registerBatteryNotify$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
  .line 158
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleNotifyCallback;-><init>()V
    return-void
.end method

.method private final static onCharacteristicChanged$lambda$0([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 3
  .line 168
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object p0
    const-string v0, "bytesToHex(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
    const-string/jumbo v0, "toUpperCase(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 169
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBatteryObserve()Landroidx/lifecycle/MutableLiveData;
    move-result-object p1
    const/16 v0, 16
    invoke-static { v0 }, Lkotlin/text/CharsKt;->checkRadix(I)I
    move-result v0
    invoke-static { p0, v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result p0
    invoke-static { p0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-virtual { p1, p0 }, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V
    return-void
.end method

.method public onCharacteristicChanged([B)V
  .registers 4
  .line 167
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_registerBatteryNotify$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_registerBatteryNotify$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_registerBatteryNotify$1$$ExternalSyntheticLambda0;-><init>([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method public onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
  .line 163
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_registerBatteryNotify$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$step2_openNordic(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    return-void
.end method

.method public onNotifySuccess()V
  .registers 2
  .line 160
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_registerBatteryNotify$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$step2_openNordic(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    return-void
.end method
