.class public final Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$getFirmwareVersion$1$1;
.super Lcom/clj/fastble/callback/BleWriteCallback;
.source "Detail2202Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->getFirmwareVersion()V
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
    "com/ltwoo/estep/module/device/detail_2202/Detail2202Activity$getFirmwareVersion$1$1",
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
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$getFirmwareVersion$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
  .line 152
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleWriteCallback;-><init>()V
    return-void
.end method

.method public onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 3
  .line 158
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$getFirmwareVersion$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->getTryCount()I
    move-result p1
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$getFirmwareVersion$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
    add-int/lit8 p1, p1, 1
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->setTryCount(I)V
  .line 159
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity$getFirmwareVersion$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;->access$getFirmwareVersion(Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;)V
    return-void
.end method

.method public onWriteSuccess(II[B)V
  .registers 10
  .line 154
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object p2, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { p2 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_0B00()Ljava/lang/String;
    move-result-object p2
    new-instance p3, Ljava/lang/StringBuilder;
    invoke-direct { p3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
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
    return-void
.end method
