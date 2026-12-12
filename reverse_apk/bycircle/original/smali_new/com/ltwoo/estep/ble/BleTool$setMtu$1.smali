.class public final Lcom/ltwoo/estep/ble/BleTool$setMtu$1;
.super Lcom/clj/fastble/callback/BleMtuChangedCallback;
.source "BleTool.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/ble/BleTool;->setMtu(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/clj/fastble/data/BleDevice;I)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001f\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016\u00a8\u0006\t"
  }
  d2 = {
    "com/ltwoo/estep/ble/BleTool$setMtu$1",
    "Lcom/clj/fastble/callback/BleMtuChangedCallback;",
    "onSetMTUFailure",
    "",
    "exception",
    "Lcom/clj/fastble/exception/BleException;",
    "onMtuChanged",
    "mtu",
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

.field final synthetic $onSuccess:Lkotlin/jvm/functions/Function1;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function1<",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Lcom/clj/fastble/exception/BleException;",
      "Lkotlin/Unit;",
      ">;",
      "Lkotlin/jvm/functions/Function1<",
      "-",
      "Ljava/lang/Integer;",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$setMtu$1;->$onFailure:Lkotlin/jvm/functions/Function1;
    iput-object p2, p0, Lcom/ltwoo/estep/ble/BleTool$setMtu$1;->$onSuccess:Lkotlin/jvm/functions/Function1;
  .line 260
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleMtuChangedCallback;-><init>()V
    return-void
.end method

.method public onMtuChanged(I)V
  .registers 3
  .line 266
    iget-object v0, p0, Lcom/ltwoo/estep/ble/BleTool$setMtu$1;->$onSuccess:Lkotlin/jvm/functions/Function1;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v0, p1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public onSetMTUFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 3
    const-string v0, "exception"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 262
    iget-object v0, p0, Lcom/ltwoo/estep/ble/BleTool$setMtu$1;->$onFailure:Lkotlin/jvm/functions/Function1;
    invoke-interface { v0, p1 }, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method
