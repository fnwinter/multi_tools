.class public final Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$notifyNordic$1;
.super Lcom/clj/fastble/callback/BleNotifyCallback;
.source "Detail6300Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->notifyNordic()V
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
    "com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$notifyNordic$1",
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

.method public static synthetic $r8$lambda$K8bQ5f24PjA4dAROPKgexYZ_sWE()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$notifyNordic$1;->onNotifySuccess$lambda$0()V
    return-void
.end method

.method public static synthetic $r8$lambda$RsBqT_l5heKPjTzc9aLmeUF4zXw([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$notifyNordic$1;->onCharacteristicChanged$lambda$1([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$notifyNordic$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
  .line 208
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleNotifyCallback;-><init>()V
    return-void
.end method

.method private final static onCharacteristicChanged$lambda$1([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 9
  .line 222
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccessChar"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 223
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object p0
    const-string v0, "bytesToHex(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v1
    const-string p0, "toUpperCase(...)"
    invoke-static { v1, p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v5, 4
    const/4 v6, 0
  .line 224
    const-string v2, " "
    const-string v3, ""
    const/4 v4, 0
    invoke-static/range { v1 .. v6 }, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->hexToUtf8(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 226
    move-object p0, v0
    check-cast p0, Ljava/lang/CharSequence;
    const-string v1, "cp:"
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v2, 0
    const/4 v3, 2
    const/4 v4, 0
    invoke-static { p0, v1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 227
    check-cast p1, Landroid/content/Context;
    const-string/jumbo p0, "\u589e\u76ca\u8bbe\u7f6e\u6210\u529f"
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 228
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const-string p1, "gp"
    invoke-static { p0, p1, v4, v3, v4 }, Lcom/ltwoo/estep/ble/BleTool;->sendTxt$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;ILjava/lang/Object;)V
    goto :L1
  :L0
  .line 230
    const-string v1, "gp:"
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { p0, v1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L1
  .line 231
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    move-result-object p0
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvGain:Landroid/widget/TextView;
    const/4 v4, 4
    const/4 v5, 0
    const-string v1, "gp:"
    const-string v2, ""
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    add-int/lit8 p1, p1, 100
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "%"
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { p0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L1
    return-void
.end method

.method private final static onNotifySuccess$lambda$0()V
  .registers 4
  .line 212
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 v1, 0
    const/4 v2, 2
    const-string v3, "gp"
    invoke-static { v0, v3, v1, v2, v1 }, Lcom/ltwoo/estep/ble/BleTool;->sendTxt$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;ILjava/lang/Object;)V
    return-void
.end method

.method public onCharacteristicChanged([B)V
  .registers 4
  .line 221
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$notifyNordic$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$notifyNordic$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$notifyNordic$1$$ExternalSyntheticLambda0;-><init>([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method public onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
    return-void
.end method

.method public onNotifySuccess()V
  .registers 4
  .line 210
    const-string v0, "NORDIC notify success"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccess"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 211
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$notifyNordic$1$$ExternalSyntheticLambda1;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$notifyNordic$1$$ExternalSyntheticLambda1;-><init>()V
    const-wide/16 v1, 200
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method
