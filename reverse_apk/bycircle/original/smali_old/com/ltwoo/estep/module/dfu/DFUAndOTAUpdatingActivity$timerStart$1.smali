.class public final Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1;
.super Ljava/util/TimerTask;
.source "DFUAndOTAUpdatingActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->timerStart()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
  }
  d2 = {
    "com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1",
    "Ljava/util/TimerTask;",
    "run",
    "",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;

.method public static synthetic $r8$lambda$TcdSvgbt6tr2BM75OYNNGHAociQ(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1;->run$lambda$0(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1;->this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
  .line 373
    invoke-direct { p0 }, Ljava/util/TimerTask;-><init>()V
    return-void
.end method

.method private final static run$lambda$0(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .registers 5
  .line 383
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->access$getFilesResendNum$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)I
    move-result v0
    const/4 v1, 4
    if-ge v0, v1, :L0
  .line 384
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->access$getFilesResendNum$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)I
    move-result v1
    new-instance v2, Ljava/lang/StringBuilder;
    const-string/jumbo v3, "\u5c1d\u8bd5\u91cd\u53d1\uff1a"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string/jumbo v2, "\u6b21"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 385
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->access$getOtaArray$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)Ljava/util/ArrayList;
    move-result-object v0
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->access$getSendNum$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    const-string v1, "get(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, [B
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->access$getAddress$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)I
    move-result v1
    invoke-static { p0, v0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->access$sendByteInstruct(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;[BI)V
  .line 386
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->timerStart()V
    goto :L1
  :L0
  .line 388
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->timerCancel()V
  :L1
    return-void
.end method

.method public run()V
  .registers 3
  .line 375
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1;->this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->access$getFilesResendNum$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)I
    move-result v0
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1;->this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
    add-int/lit8 v0, v0, 1
    invoke-static { v1, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->access$setFilesResendNum$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;I)V
  .line 376
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1;->this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
    invoke-static { v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->access$getFilesResendNum$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)I
    move-result v0
    const/4 v1, 3
    if-le v0, v1, :L0
  .line 377
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1;->this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->access$setFilesResendNum$p(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;I)V
  .line 378
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1;->this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->timerCancel()V
  .line 379
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1;->this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
    const-string v1, "0x23"
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->access$showErrorDialog(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;Ljava/lang/String;)V
    return-void
  :L0
  .line 382
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1;->this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$timerStart$1$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method
