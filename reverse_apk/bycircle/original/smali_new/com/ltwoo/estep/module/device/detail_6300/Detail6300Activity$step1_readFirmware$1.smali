.class public final Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_readFirmware$1;
.super Lcom/clj/fastble/callback/BleReadCallback;
.source "Detail6300Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->step1_readFirmware()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0012\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016\u00a8\u0006\t"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_readFirmware$1",
    "Lcom/clj/fastble/callback/BleReadCallback;",
    "onReadSuccess",
    "",
    "data",
    "",
    "onReadFailure",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_readFirmware$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
  .line 117
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleReadCallback;-><init>()V
    return-void
.end method

.method public onReadFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
  .line 125
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_readFirmware$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$step1_readBattery(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    return-void
.end method

.method public onReadSuccess([B)V
  .registers 5
  .line 119
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_readFirmware$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    move-result-object v0
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
    new-instance v1, Ljava/lang/String;
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;
    invoke-direct { v1, p1, v2 }, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    const-string/jumbo p1, "v"
    invoke-virtual { p1, v1 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 120
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_readFirmware$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$getNeedBinding$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Z
    move-result p1
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_readFirmware$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->addEquipment()V
  :L0
  .line 121
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_readFirmware$1;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$step1_readBattery(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    return-void
.end method
