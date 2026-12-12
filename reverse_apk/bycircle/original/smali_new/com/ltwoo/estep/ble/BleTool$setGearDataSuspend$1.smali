.class final Lcom/ltwoo/estep/ble/BleTool$setGearDataSuspend$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "BleTool.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/ble/BleTool;->setGearDataSuspend(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 24
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  k = 3
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation
.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
  c = "com.ltwoo.estep.ble.BleTool"
  f = "BleTool.kt"
  i = {
    0,
    1,
    1,
    1
  }
  l = {
    443,
    620
  }
  m = "setGearDataSuspend"
  n = {
    "config",
    "config",
    "hasFront",
    "$i$f$suspendCancellableCoroutine"
  }
  nl = {
    444,
    630
  }
  s = {
    "L$0",
    "L$0",
    "Z$0",
    "I$0"
  }
  v = 2
.end annotation

.field I$0:I

.field L$0:Ljava/lang/Object;

.field Z$0:Z

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/ltwoo/estep/ble/BleTool;

.method constructor <init>(Lcom/ltwoo/estep/ble/BleTool;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/ltwoo/estep/ble/BleTool;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/ble/BleTool$setGearDataSuspend$1;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$setGearDataSuspend$1;->this$0:Lcom/ltwoo/estep/ble/BleTool;
    invoke-direct { p0, p2 }, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V
    return-void
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 4
    iput-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$setGearDataSuspend$1;->result:Ljava/lang/Object;
    iget p1, p0, Lcom/ltwoo/estep/ble/BleTool$setGearDataSuspend$1;->label:I
    const/high16 v0, -32768
    or-int/2addr p1, v0
    iput p1, p0, Lcom/ltwoo/estep/ble/BleTool$setGearDataSuspend$1;->label:I
    iget-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$setGearDataSuspend$1;->this$0:Lcom/ltwoo/estep/ble/BleTool;
    const/4 v0, 0
    move-object v1, p0
    check-cast v1, Lkotlin/coroutines/Continuation;
    invoke-virtual { p1, v0, v1 }, Lcom/ltwoo/estep/ble/BleTool;->setGearDataSuspend(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method
