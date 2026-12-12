.class public final Lcom/ltwoo/estep/ble/BleTool$setGearData$2;
.super Lcom/clj/fastble/callback/BleWriteCallback;
.source "BleTool.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/ble/BleTool;->setGearData(Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/ConfigJsonBean;ZLkotlin/jvm/functions/Function0;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nBleTool.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BleTool.kt\ncom/ltwoo/estep/ble/BleTool$setGearData$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,619:1\n1915#2,2:620\n*S KotlinDebug\n*F\n+ 1 BleTool.kt\ncom/ltwoo/estep/ble/BleTool$setGearData$2\n*L\n405#1:620,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000'\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\"\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008H\u0016J\u0012\u0010\t\u001a\u00020\u00032\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0016\u00a8\u0006\u000c"
  }
  d2 = {
    "com/ltwoo/estep/ble/BleTool$setGearData$2",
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

.field final synthetic $frontGearList:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;",
      ">;"
    }
  .end annotation
.end field

.field final synthetic $hasFront:Z

.field final synthetic $onSuccess:Lkotlin/jvm/functions/Function0;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lkotlin/jvm/functions/Function0<",
      "Lkotlin/Unit;",
      ">;"
    }
  .end annotation
.end field

.method public static synthetic $r8$lambda$0B6Vy6LRwwIVOjaA2AYspQi8uqM(Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/functions/Function0;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/ble/BleTool$setGearData$2;->onWriteSuccess$lambda$1(Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/functions/Function0;)V
    return-void
.end method

.method constructor <init>(ZLjava/util/ArrayList;Lkotlin/jvm/functions/Function0;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z",
      "Ljava/util/ArrayList<",
      "Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;",
      ">;",
      "Lkotlin/jvm/functions/Function0<",
      "Lkotlin/Unit;",
      ">;)V"
    }
  .end annotation
  .registers 4
    iput-boolean p1, p0, Lcom/ltwoo/estep/ble/BleTool$setGearData$2;->$hasFront:Z
    iput-object p2, p0, Lcom/ltwoo/estep/ble/BleTool$setGearData$2;->$frontGearList:Ljava/util/ArrayList;
    iput-object p3, p0, Lcom/ltwoo/estep/ble/BleTool$setGearData$2;->$onSuccess:Lkotlin/jvm/functions/Function0;
  .line 400
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleWriteCallback;-><init>()V
    return-void
.end method

.method private final static onWriteSuccess$lambda$1(Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/functions/Function0;)V
  .registers 8
  .line 410
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    iget-object p0, p0, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "240500"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance p0, Lcom/ltwoo/estep/ble/BleTool$setGearData$2$onWriteSuccess$2$1;
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/ble/BleTool$setGearData$2$onWriteSuccess$2$1;-><init>(Lkotlin/jvm/functions/Function0;)V
    move-object v2, p0
    check-cast v2, Lcom/clj/fastble/callback/BleWriteCallback;
    const/4 v4, 4
    const/4 v5, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method public onWriteFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
  .line 428
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
    return-void
.end method

.method public onWriteSuccess(II[B)V
  .registers 6
    const/4 p1, 1
  .line 402
    invoke-static { p3, p1 }, Lcom/clj/fastble/utils/HexUtil;->formatHexString([BZ)Ljava/lang/String;
    move-result-object p1
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object p1
    const-string p2, "onSuccessWhite"
    invoke-static { p2, p1 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 403
    iget-boolean p1, p0, Lcom/ltwoo/estep/ble/BleTool$setGearData$2;->$hasFront:Z
    if-eqz p1, :L2
  .line 404
    new-instance p1, Lkotlin/jvm/internal/Ref$ObjectRef;
    invoke-direct { p1 }, Lkotlin/jvm/internal/Ref$ObjectRef;-><init>()V
    const-string p2, ""
    iput-object p2, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
  .line 405
    iget-object p2, p0, Lcom/ltwoo/estep/ble/BleTool$setGearData$2;->$frontGearList:Ljava/util/ArrayList;
    check-cast p2, Ljava/lang/Iterable;
  .line 620
    invoke-interface { p2 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L0
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result p3
    if-eqz p3, :L1
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;
  .line 406
    iget-object v0, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    iget-object p3, p3, Lcom/ltwoo/estep/module/device/detail_2501/cloud_config/TempGearBean;->singleFineTuningValue:Ljava/lang/String;
    const-string v1, "singleFineTuningValue"
    invoke-static { p3, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p3 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p3
    invoke-static { p3 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object p3
    const-string/jumbo v1, "toHexString(...)"
    invoke-static { p3, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p3, v1 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p3
    const-string/jumbo v1, "toUpperCase(...)"
    invoke-static { p3, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v1, 4
    invoke-static { p3, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->addZeroForNum(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object p3
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p3
    iput-object p3, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    goto :L0
  :L1
  .line 408
    iget-object p2, p1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;
    check-cast p2, Ljava/lang/String;
    const-string p3, "setGearData2"
    invoke-static { p3, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 409
    iget-object p2, p0, Lcom/ltwoo/estep/ble/BleTool$setGearData$2;->$onSuccess:Lkotlin/jvm/functions/Function0;
    new-instance p3, Lcom/ltwoo/estep/ble/BleTool$setGearData$2$$ExternalSyntheticLambda0;
    invoke-direct { p3, p1, p2 }, Lcom/ltwoo/estep/ble/BleTool$setGearData$2$$ExternalSyntheticLambda0;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/functions/Function0;)V
    const-wide/16 p1, 100
    invoke-static { p3, p1, p2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
  :L2
  .line 422
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  .line 423
    iget-object p1, p0, Lcom/ltwoo/estep/ble/BleTool$setGearData$2;->$onSuccess:Lkotlin/jvm/functions/Function0;
    invoke-interface { p1 }, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    return-void
.end method
