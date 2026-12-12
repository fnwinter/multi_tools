.class public final Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1;
.super Lcom/clj/fastble/callback/BleNotifyCallback;
.source "ShifterUpdateInfoActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->initData()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nShifterUpdateInfoActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ShifterUpdateInfoActivity.kt\ncom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1\n+ 2 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n*L\n1#1,216:1\n1179#2,2:217\n*S KotlinDebug\n*F\n+ 1 ShifterUpdateInfoActivity.kt\ncom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1\n*L\n104#1:217,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0012\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0016\u00a8\u0006\n"
  }
  d2 = {
    "com/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1",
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
    1,
    0
  }
  xi = 48
.end annotation

.field final synthetic this$0:Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;

.method public static synthetic $r8$lambda$BbRkyzl_OFOR9M\u002dyMKU7LJ54NUc(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1;->onNotifySuccess$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1;->this$0:Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
  .line 78
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleNotifyCallback;-><init>()V
    return-void
.end method

.method private final static onNotifySuccess$lambda$0(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
  .registers 5
  .line 83
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_0B00()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1$onNotifySuccess$1$1;
    invoke-direct { v2 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1$onNotifySuccess$1$1;-><init>()V
    check-cast v2, Lcom/clj/fastble/callback/BleWriteCallback;
  .line 91
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getMBle()Lcom/clj/fastble/data/BleDevice;
    move-result-object p0
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  .line 83
    invoke-virtual { v0, v1, v2, p0 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct(Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;)V
    return-void
.end method

.method public onCharacteristicChanged([B)V
  .registers 7
  .line 99
    invoke-static { p1 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object p1
    const-string v0, "bytesToHex(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    const-string v0, "toUpperCase(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 100
    move-object v0, p1
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "0B01"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v2, 2
    const/4 v3, 0
    const/4 v4, 0
    invoke-static { v0, v1, v4, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L2
  .line 101
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/16 v1, 18
    const/16 v2, 20
    invoke-virtual { p1, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    const-string v1, "substring(...)"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    const/4 v0, 3
  .line 103
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->addZeroForNum(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object p1
  .line 104
    check-cast p1, Ljava/lang/CharSequence;
  .line 217
    const-string v0, ""
  :L0
    invoke-interface { p1 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    if-ge v4, v2, :L1
    invoke-interface { p1, v4 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v2
  .line 105
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, "."
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
  .line 107
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1;->this$0:Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
    const/4 v2, 1
    invoke-virtual { v0, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "v"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$setOldVersion$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Ljava/lang/String;)V
  .line 108
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1;->this$0:Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
    invoke-static { p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getBinding(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;
    move-result-object p1
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActDeviceUpdateInfoBinding;->tvOldVersion:Landroid/widget/TextView;
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1;->this$0:Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
    sget v1, Lcom/ltwoo/estep/R$string;->current_version:I
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1;->this$0:Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
    invoke-static { v1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getOldVersion$p(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ": "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 109
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1;->this$0:Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "snNumber"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;->access$getSoftRollVersion(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;Ljava/lang/String;)V
  :L2
    return-void
.end method

.method public onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
    return-void
.end method

.method public onNotifySuccess()V
  .registers 5
  .line 80
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1;->this$0:Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, v0 }, Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity$initData$1$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/dfu/ShifterUpdateInfoActivity;)V
    const-wide/16 v2, 100
    invoke-static { v1, v2, v3 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method
