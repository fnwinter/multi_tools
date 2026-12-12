.class public final Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$2;
.super Ljava/lang/Object;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.source "Detail6300Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->initListener()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0016J\u0012\u0010\n\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016J\u0012\u0010\u000b\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005H\u0016\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$2",
    "Landroid/widget/SeekBar$OnSeekBarChangeListener;",
    "onProgressChanged",
    "",
    "seekBar",
    "Landroid/widget/SeekBar;",
    "progress",
    "",
    "fromUser",
    "",
    "onStartTrackingTouch",
    "onStopTrackingTouch",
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
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$2;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
  .line 390
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
  .registers 5
  .line 392
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$2;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$getBinding(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvPowerOffset:Landroid/widget/TextView;
    iget-object p3, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$2;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    add-int/lit8 v0, p2, -20
    invoke-static { p3, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$formatOffset(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;I)Ljava/lang/String;
    move-result-object p3
    check-cast p3, Ljava/lang/CharSequence;
    invoke-virtual { p1, p3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 393
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$2;->this$0:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    invoke-static { p1, p2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->access$updateOffsetTrack(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;I)V
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
  .registers 2
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
  .registers 5
  .line 400
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    if-eqz p1, :L0
    invoke-virtual { p1 }, Landroid/widget/SeekBar;->getProgress()I
    move-result p1
    goto :L1
  :L0
    const/16 p1, 20
  :L1
    add-int/lit8 p1, p1, -20
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "cp:"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const/4 v1, 2
    const/4 v2, 0
    invoke-static { v0, p1, v2, v1, v2 }, Lcom/ltwoo/estep/ble/BleTool;->sendTxt$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;ILjava/lang/Object;)V
    return-void
.end method
