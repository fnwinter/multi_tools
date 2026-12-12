.class final Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$awaitFrontConfirmed$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "DeviceConfig2501.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->awaitFrontConfirmed(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
  c = "com.ltwoo.estep.module.device.detail_2501.DeviceConfig2501"
  f = "DeviceConfig2501.kt"
  i = {
    0,
    0
  }
  l = {
    250
  }
  m = "awaitFrontConfirmed"
  n = {
    "deferred",
    "timeoutMs"
  }
  nl = {
    251
  }
  s = {
    "L$0",
    "J$0"
  }
  v = 2
.end annotation

.field J$0:J

.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;

.method constructor <init>(Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;Lkotlin/coroutines/Continuation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;",
      "Lkotlin/coroutines/Continuation<",
      "-",
      "Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$awaitFrontConfirmed$1;",
      ">;)V"
    }
  .end annotation
  .registers 3
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$awaitFrontConfirmed$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-direct { p0, p2 }, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V
    return-void
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 5
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$awaitFrontConfirmed$1;->result:Ljava/lang/Object;
    iget p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$awaitFrontConfirmed$1;->label:I
    const/high16 v0, -32768
    or-int/2addr p1, v0
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$awaitFrontConfirmed$1;->label:I
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501$awaitFrontConfirmed$1;->this$0:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    const-wide/16 v0, 0
    move-object v2, p0
    check-cast v2, Lkotlin/coroutines/Continuation;
    invoke-virtual { p1, v0, v1, v2 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->awaitFrontConfirmed(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method
