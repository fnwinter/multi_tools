.class public final Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$getFirmwareVersion$1$1;
.super Lcom/clj/fastble/callback/BleWriteCallback;
.source "Detail5500Activity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;->getFirmwareVersion()V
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
    "com/ltwoo/estep/module/device/detail_5500/Detail5500Activity$getFirmwareVersion$1$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$getFirmwareVersion$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
  .line 171
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleWriteCallback;-><init>()V
    return-void
.end method

.method public onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 3
  .line 176
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$getFirmwareVersion$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;->getTryCount()I
    move-result p1
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$getFirmwareVersion$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
    add-int/lit8 p1, p1, 1
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;->setTryCount(I)V
  .line 177
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity$getFirmwareVersion$1$1;->this$0:Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;->access$getFirmwareVersion(Lcom/ltwoo/estep/module/device/detail_5500/Detail5500Activity;)V
    return-void
.end method

.method public onWriteSuccess(II[B)V
  .registers 4
    return-void
.end method
