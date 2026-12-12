.class public final Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1$onWriteSuccess$1$onWriteSuccess$1;
.super Lcom/clj/fastble/callback/BleWriteCallback;
.source "BleTool.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1$onWriteSuccess$1;->onWriteSuccess(II[B)V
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
    "com/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1$onWriteSuccess$1$onWriteSuccess$1",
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

.field final synthetic $onSuccess:Lkotlin/jvm/functions/Function0;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function0<",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lkotlin/jvm/functions/Function0;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function0<",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1$onWriteSuccess$1$onWriteSuccess$1;->$onSuccess:Lkotlin/jvm/functions/Function0;
  .line 317
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleWriteCallback;-><init>()V
    return-void
.end method

.method public onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
  .line 322
    iget-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1$onWriteSuccess$1$onWriteSuccess$1;->$onSuccess:Lkotlin/jvm/functions/Function0;
    if-eqz p1, :L0
    invoke-interface { p1 }, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
  :L0
    return-void
.end method

.method public onWriteSuccess(II[B)V
  .registers 4
  .line 319
    iget-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$setOneTouchAndShiftSpeed$1$onWriteSuccess$1$onWriteSuccess$1;->$onSuccess:Lkotlin/jvm/functions/Function0;
    if-eqz p1, :L0
    invoke-interface { p1 }, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
  :L0
    return-void
.end method
