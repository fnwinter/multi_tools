.class public final Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1;
.super Lcom/clj/fastble/callback/BleNotifyCallback;
.source "DFUAndOTAUpdatingActivity.kt"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->initView()V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = null
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0012\u0010\u0004\u001a\u00020\u00032\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0016J\u0012\u0010\u0007\u001a\u00020\u00032\u0008\u0010\u0008\u001a\u0004\u0018\u00010\tH\u0017\u00a8\u0006\n"
  }
  d2 = {
    "com/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;

.method public static synthetic $r8$lambda$RxydzPsAt1J57FkHjk9UXKY3dH8([BLcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1;->onCharacteristicChanged$lambda$0([BLcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    return-void
.end method

.method constructor <init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .registers 2
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1;->this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
  .line 119
    invoke-direct { p0 }, Lcom/clj/fastble/callback/BleNotifyCallback;-><init>()V
    return-void
.end method

.method private final static onCharacteristicChanged$lambda$0([BLcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
  .registers 8
  .line 131
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccessChar"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 132
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object p0
    const-string v0, "bytesToHex(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
    const-string v0, "toUpperCase(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 133
    move-object v0, p0
    check-cast v0, Ljava/lang/CharSequence;
    const-string v1, "EEEEEE"
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v2, 0
    const/4 v3, 2
    const/4 v4, 0
    invoke-static { v0, v1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 134
    sget p0, Lcom/ltwoo/estep/R$string;->password_error:I
    invoke-virtual { p1, p0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->getString(I)Ljava/lang/String;
    move-result-object p0
    check-cast p0, Ljava/lang/CharSequence;
  .line 135
    sget-object v0, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->ERROR:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    const-wide/16 v1, 500
  .line 134
    invoke-static { p0, v0, v1, v2 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->show(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;J)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
  .line 135
    new-instance v0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1$onCharacteristicChanged$1$1;
    invoke-direct { v0, p1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1$onCharacteristicChanged$1$1;-><init>(Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    check-cast v0, Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setDialogLifecycleCallback(Lcom/kongzue/dialogx/interfaces/DialogLifecycleCallback;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    goto :L2
  :L0
  .line 142
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD_2501()Ljava/lang/String;
    move-result-object p1
  .line 145
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v5, "22"
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { v0, v1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    const-string v5, "notify"
    if-eqz v1, :L1
  .line 146
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v5, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto :L2
  :L1
  .line 150
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "23"
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { v0, p1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L2
  .line 151
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v5, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
  :L2
    return-void
.end method

.method public onCharacteristicChanged([B)V
  .registers 4
  .line 130
    iget-object v0, p0, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1;->this$0:Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;
    new-instance v1, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1$$ExternalSyntheticLambda0;
    invoke-direct { v1, p1, v0 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity$initView$1$$ExternalSyntheticLambda0;-><init>([BLcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/dfu/DFUAndOTAUpdatingActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method

.method public onNotifyFailure(Lcom/clj/fastble/exception/BleException;)V
  .registers 2
  .line 125
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
    return-void
.end method

.method public onNotifySuccess()V
  .registers 3
  .line 121
    const-string v0, "notify success"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccess"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
    return-void
.end method
