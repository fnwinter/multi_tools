.class public final Lcom/ltwoo/estep/ble/BleTool$openNotify$1;
.super Lcom/clj/fastble/callback/BleNotifyCallback;
.source "BleTool.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/ble/BleTool;->openNotify(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/clj/fastble/data/BleDevice;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0012\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0016\u00a8\u0006\n"
  }
  d2 = {
    "com/ltwoo/estep/ble/BleTool$openNotify$1",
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

.field final synthetic $onChanged:Lkotlin/jvm/functions/Function1;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function1<",
      "[B",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic $onFailure:Lkotlin/jvm/functions/Function1;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function1<",
      "Lcom/clj/fastble/exception/BleException;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic $onSuccess:Lkotlin/jvm/functions/Function0;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function0<",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function0<",
      "Lkotlin/Unit;",
      ">;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Lcom/clj/fastble/exception/BleException;",
      "Lkotlin/Unit;",
      ">;",
      "Lkotlin/jvm/functions/Function1<",
      "-[B",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$openNotify$1;->$onSuccess:Lkotlin/jvm/functions/Function0;
    iput-object p2, p0, Lcom/ltwoo/estep/ble/BleTool$openNotify$1;->$onFailure:Lkotlin/jvm/functions/Function1;
    iput-object p3, p0, Lcom/ltwoo/estep/ble/BleTool$openNotify$1;->$onChanged:Lkotlin/jvm/functions/Function1;
  .line 241
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleNotifyCallback;-><init>()V
    return-void
.end method

.method public onCharacteristicChanged([B)V
  .registers 3
  .line 251
    iget-object v0, p0, Lcom/ltwoo/estep/ble/BleTool$openNotify$1;->$onChanged:Lkotlin/jvm/functions/Function1;
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-interface { v0, p1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 3
  .line 247
    iget-object v0, p0, Lcom/ltwoo/estep/ble/BleTool$openNotify$1;->$onFailure:Lkotlin/jvm/functions/Function1;
    invoke-interface { v0, p1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public onNotifySuccess()V
  .registers 2
  .line 243
    iget-object v0, p0, Lcom/ltwoo/estep/ble/BleTool$openNotify$1;->$onSuccess:Lkotlin/jvm/functions/Function0;
    invoke-interface { v0 }, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    return-void
.end method
