.class public final Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "LimitSettingSecondStep2502.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$WhenMappings;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0007J\u0008\u0010\u0015\u001a\u00020\u0016H\u0002J\u0008\u0010\u0017\u001a\u00020\u0012H\u0016J\u0008\u0010\u0018\u001a\u00020\u0012H\u0016J\u0008\u0010\u0019\u001a\u00020\u0012H\u0016J\u0010\u0010\u001a\u001a\u00020\u00122\u0006\u0010\u0005\u001a\u00020\u001bH\u0002J\u0010\u0010\u001c\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u001bH\u0002J\u0008\u0010\u001e\u001a\u00020\u0012H\u0014R\u001b\u0010\u0005\u001a\u00020\u00068FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\t\u0010\n\u001a\u0004\u0008\u0007\u0010\u0008R\u001a\u0010\u000b\u001a\u00020\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\u001f"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;",
    "<init>",
    "()V",
    "type",
    "",
    "getType",
    "()I",
    "type$delegate",
    "Lkotlin/Lazy;",
    "limitValue",
    "",
    "getLimitValue",
    "()Ljava/lang/String;",
    "setLimitValue",
    "(Ljava/lang/String;)V",
    "onEvent",
    "",
    "event",
    "Lcom/ltwoo/estep/ble/BleAnswerEvent;",
    "canFineTuning",
    "",
    "initData",
    "initView",
    "initListener",
    "showIndicatorArrow",
    "Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;",
    "fineTuning",
    "controlType",
    "onDestroy",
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

.field private limitValue:Ljava/lang/String;

.field private final type$delegate:Lkotlin/Lazy;

.method public static synthetic $r8$lambda$EFCcYTTvDYBmKljfLtj92qt3PlU(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->initListener$lambda$3(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$HEt5HAOIoJbFZQUTtN6yJwdpaOI(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->showIndicatorArrow$lambda$1(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
    return-void
.end method

.method public static synthetic $r8$lambda$KzED8CYLaHj7wUxnmHTK89aTHIA(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->showIndicatorArrow$lambda$0(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
    return-void
.end method

.method public static synthetic $r8$lambda$LtlVN5XFxlCtBK9WYKfLKFh52Rc(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)I
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->type_delegate$lambda$0(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)I
    move-result p0
    return p0
.end method

.method public static synthetic $r8$lambda$Q7Rw5oMtEliFSglpQX7WGwYG5JA(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
    return-void
.end method

.method public static synthetic $r8$lambda$U6S8MjdckBO\u002d9C3RP7b7AkGKZ8Q(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$agwyf0Xlb9cl1gPESYTVlMoHs8o(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->initListener$lambda$5(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$iGN0A\u002dujhYB4vjhQPY2KFFTNM68(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$umdUJ9MXHfzLEHHe52EBJN_TUOU(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->initListener$lambda$4(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 29
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 31
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda2;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
    invoke-static { v0 }, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->type$delegate:Lkotlin/Lazy;
  .line 32
    const-string v0, "0"
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->limitValue:Ljava/lang/String;
    return-void
.end method

.method private final canFineTuning()Z
  .registers 6
  .line 100
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getType()I
    move-result v0
    const/4 v1, 0
    const/4 v2, 2
    const/4 v3, 1
    if-eqz v0, :L4
    if-eq v0, v3, :L2
    if-eq v0, v2, :L0
    goto :L5
  :L0
  .line 116
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getBackGearDisplay()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    if-ne v0, v3, :L1
  .line 117
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFrontGearDisplay()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    if-eq v0, v2, :L5
  :L1
    return v1
  :L2
  .line 109
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getBackGearDisplay()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    if-ne v0, v3, :L3
  .line 110
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFrontGearDisplay()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    if-eq v0, v3, :L5
  :L3
    return v1
  :L4
  .line 102
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getBackGearDisplay()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    sget-object v4, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v4 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getSpeed()I
    move-result v4
    if-ne v0, v4, :L6
  .line 103
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFrontGearDisplay()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    if-eq v0, v2, :L5
    goto :L6
  :L5
    return v3
  :L6
    return v1
.end method

.method private final fineTuning(Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;)V
  .registers 16
  .line 223
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->ordinal()I
    move-result p1
    aget p1, v0, p1
    const/4 v0, 2
    const/4 v1, 1
    if-eq p1, v1, :L4
    if-ne p1, v0, :L3
  .line 239
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getType()I
    move-result p1
    if-eqz p1, :L2
    if-eq p1, v1, :L1
    if-eq p1, v0, :L0
    goto/16 :L5
  :L0
  .line 247
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_3002()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_041D()Ljava/lang/String;
    move-result-object v1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const/4 v6, 6
    const/4 v7, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range { v2 .. v7 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
  :L1
  .line 244
    sget-object v8, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_3002()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_021D()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    const/4 v12, 6
    const/4 v13, 0
    const/4 v10, 0
    const/4 v11, 0
    invoke-static/range { v8 .. v13 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
  :L2
  .line 241
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_3002()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_001D()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
  :L3
  .line 223
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;
    invoke-direct { p1 }, Lkotlin/NoWhenBranchMatchedException;-><init>()V
    throw p1
  :L4
  .line 225
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getType()I
    move-result p1
    if-eqz p1, :L8
    if-eq p1, v1, :L7
    if-eq p1, v0, :L6
  :L5
    return-void
  :L6
  .line 233
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_3002()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_051D()Ljava/lang/String;
    move-result-object v1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const/4 v6, 6
    const/4 v7, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range { v2 .. v7 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
  :L7
  .line 230
    sget-object v8, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_3002()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_031D()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    const/4 v12, 6
    const/4 v13, 0
    const/4 v10, 0
    const/4 v11, 0
    invoke-static/range { v8 .. v13 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
  :L8
  .line 227
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_3002()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_011D()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;Landroid/view/View;)V
  .registers 2
  .line 170
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;Landroid/view/View;)V
  .registers 2
  .line 173
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->finish()V
  .line 174
    const-class p0, Lcom/ltwoo/estep/module/device/detail_2501/limit_setting/LimitSettingFirstStepActivity;
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
  .registers 3
    const-wide/16 v0, 15
  .line 178
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/VibrateUtils;->vibrate(J)V
  .line 179
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->REDUCE:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->showIndicatorArrow(Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;)V
  .line 180
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->REDUCE:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->fineTuning(Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;)V
    return-void
.end method

.method private final static initListener$lambda$3(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;Landroid/view/View;)V
  .registers 4
    const-wide/16 v0, 15
  .line 183
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/VibrateUtils;->vibrate(J)V
  .line 184
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->REDUCE:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->showIndicatorArrow(Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;)V
  .line 185
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->REDUCE:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->fineTuning(Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;)V
    return-void
.end method

.method private final static initListener$lambda$4(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
  .registers 3
    const-wide/16 v0, 15
  .line 188
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/VibrateUtils;->vibrate(J)V
  .line 189
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->ADD:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->showIndicatorArrow(Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;)V
  .line 190
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->ADD:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    invoke-direct { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->fineTuning(Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;)V
    return-void
.end method

.method private final static initListener$lambda$5(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;Landroid/view/View;)V
  .registers 4
    const-wide/16 v0, 15
  .line 193
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/VibrateUtils;->vibrate(J)V
  .line 194
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->ADD:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->showIndicatorArrow(Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;)V
  .line 195
    sget-object p1, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->ADD:Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->fineTuning(Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;)V
    return-void
.end method

.method private final showIndicatorArrow(Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;)V
  .registers 5
  .line 202
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2501/fragment/FineTuningControlType;->ordinal()I
    move-result p1
    aget p1, v0, p1
    const/4 v0, 1
    const-wide/16 v1, 300
    if-eq p1, v0, :L1
    const/4 v0, 2
    if-ne p1, v0, :L0
  .line 210
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->limitLeftArrow:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->left_indicator_arrow:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 211
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda1;
    invoke-direct { p1, p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
    invoke-static { p1, v1, v2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
  :L0
  .line 202
    new-instance p1, Lkotlin/NoWhenBranchMatchedException;
    invoke-direct { p1 }, Lkotlin/NoWhenBranchMatchedException;-><init>()V
    throw p1
  :L1
  .line 204
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->limitRightArrow:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->right_indicator_arrow:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 205
    new-instance p1, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda0;
    invoke-direct { p1, p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
    invoke-static { p1, v1, v2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method

.method private final static showIndicatorArrow$lambda$0(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
  .registers 2
  .line 206
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->limitRightArrow:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->right_indicator_arrow_2:I
    invoke-virtual { p0, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
    return-void
.end method

.method private final static showIndicatorArrow$lambda$1(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
  .registers 2
  .line 212
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->limitLeftArrow:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->left_indicator_arrow_2:I
    invoke-virtual { p0, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
    return-void
.end method

.method private final static type_delegate$lambda$0(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)I
  .registers 3
  .line 31
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getIntent()Landroid/content/Intent;
    move-result-object p0
    const-string/jumbo v0, "type"
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public final getLimitValue()Ljava/lang/String;
  .registers 2
  .line 32
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->limitValue:Ljava/lang/String;
    return-object v0
.end method

.method public final getType()I
  .registers 2
  .line 31
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->type$delegate:Lkotlin/Lazy;
    invoke-interface { v0 }, Lkotlin/Lazy;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Number;
    invoke-virtual { v0 }, Ljava/lang/Number;->intValue()I
    move-result v0
    return v0
.end method

.method public initData()V
  .registers 15
  .line 125
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getType()I
    move-result v0
    if-eqz v0, :L2
    const/4 v1, 1
    if-eq v0, v1, :L1
    const/4 v1, 2
    if-eq v0, v1, :L0
    goto/16 :L3
  :L0
  .line 133
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_3002()Ljava/lang/String;
    move-result-object v1
    sget-object v3, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_F21D()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const/4 v6, 6
    const/4 v7, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range { v2 .. v7 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    goto :L3
  :L1
  .line 130
    sget-object v8, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_3002()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_F11D()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    const/4 v12, 6
    const/4 v13, 0
    const/4 v10, 0
    const/4 v11, 0
    invoke-static/range { v8 .. v13 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    goto :L3
  :L2
  .line 127
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_3002()Ljava/lang/String;
    move-result-object v2
    sget-object v3, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_F01D()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  :L3
  .line 136
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->sbLimit:Landroidx/appcompat/widget/AppCompatSeekBar;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroidx/appcompat/widget/AppCompatSeekBar;->setEnabled(Z)V
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 169
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->include12:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 172
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->tvFinish:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 177
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->ivReduce:Lcom/ltwoo/estep/view/LongClickImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda5;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda5;-><init>(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
    const-wide/16 v2, 200
    invoke-virtual { v0, v1, v2, v3 }, Lcom/ltwoo/estep/view/LongClickImageView;->setLongClickRepeatListener(Lcom/ltwoo/estep/view/LongClickImageView$LongClickRepeatListener;J)V
  .line 182
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->ivReduce:Lcom/ltwoo/estep/view/LongClickImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda6;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda6;-><init>(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/view/LongClickImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 187
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->ivAdd:Lcom/ltwoo/estep/view/LongClickImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda7;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda7;-><init>(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
    invoke-virtual { v0, v1, v2, v3 }, Lcom/ltwoo/estep/view/LongClickImageView;->setLongClickRepeatListener(Lcom/ltwoo/estep/view/LongClickImageView$LongClickRepeatListener;J)V
  .line 192
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->ivAdd:Lcom/ltwoo/estep/view/LongClickImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda8;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502$$ExternalSyntheticLambda8;-><init>(Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;)V
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/view/LongClickImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 3
  .line 140
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 141
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getType()I
    move-result v0
    if-eqz v0, :L1
    const/4 v1, 1
    if-eq v0, v1, :L0
  .line 158
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->include12:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->chain_limit:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 159
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 160
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_fd_limit_setting_3:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 161
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->ivLimitSettingImg:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 162
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->tvLimitSettingTip:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->limit_setting_second_txt:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
  :L0
  .line 150
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->include12:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->low_limit:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 151
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 152
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_fd_limit_setting:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 153
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->ivLimitSettingImg:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 154
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->tvLimitSettingTip:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->limit_setting_second_txt:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
  :L1
  .line 143
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->include12:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->high_limit:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 144
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/FragmentActivity;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/FragmentActivity;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 145
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_fd_limit_setting_2:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 146
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->ivLimitSettingImg:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 147
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->tvLimitSettingTip:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->limit_setting_second_txt_2:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method protected onDestroy()V
  .registers 7
  .line 254
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 255
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_3002()Ljava/lang/String;
    move-result-object v2
    sget-object v3, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_FE1D()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 256
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
    return-void
.end method

.method public final onEvent(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 12
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 38
    iget-object v0, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->title:Ljava/lang/String;
    const-string v1, "notify"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
  .line 39
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 40
    iget-object p1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    const-string v0, "content"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    const-string/jumbo v0, "toUpperCase(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 41
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD_2501()Ljava/lang/String;
    move-result-object v0
  .line 43
    move-object v1, p1
    check-cast v1, Ljava/lang/CharSequence;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "11"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    const/4 v3, 0
    const/4 v4, 2
    const/4 v5, 0
    invoke-static { v1, v2, v3, v4, v5 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L0
  .line 44
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->canFineTuning()Z
    move-result p1
    if-nez p1, :L6
  .line 45
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->finish()V
    return-void
  :L0
  .line 50
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v6, "09"
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-static { v1, v2, v3, v4, v5 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L1
  .line 51
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->canFineTuning()Z
    move-result p1
    if-nez p1, :L6
  .line 52
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->finish()V
    return-void
  :L1
  .line 57
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v6, "1D"
    invoke-virtual { v2, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-static { v1, v2, v3, v4, v5 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v2
    const/16 v6, 26
    const/16 v7, 34
    const/16 v8, 30
    const-string v9, "substring(...)"
    if-eqz v2, :L4
  .line 58
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getType()I
    move-result v0
    if-eqz v0, :L3
    const/4 v1, 1
    if-eq v0, v1, :L2
  .line 69
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/16 v1, 38
    invoke-virtual { p1, v7, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->limitValue:Ljava/lang/String;
  .line 70
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_3002()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_0518()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
  :L2
  .line 64
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1, v6, v8 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->limitValue:Ljava/lang/String;
  .line 65
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_3002()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_0418()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
  :L3
  .line 60
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1, v8, v7 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->limitValue:Ljava/lang/String;
  .line 61
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p1
    sget-object v1, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_3002()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2502;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2502;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2502;->getC_0318()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
  :L4
  .line 75
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "18"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v1, v0, v3, v4, v5 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
    const/16 v0, 18
    const/16 v1, 20
  .line 76
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "01"
    invoke-static { v0, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
    const/16 v0, 22
  .line 77
    invoke-virtual { p1, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v3, "03"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L5
  .line 78
    invoke-virtual { p1, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v3, "04"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L5
  .line 79
    invoke-virtual { p1, v1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v2, "05"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L6
  :L5
  .line 81
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1, v8, v7 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 82
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { p1, v0, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v9 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 83
    invoke-static { v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
    new-instance v3, Ljava/lang/StringBuilder;
    const-string/jumbo v4, "\u5fae\u8c03\u533a\u95f4\u6700\u5927\u503c\uff1a"
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "   \u5fae\u8c03\u533a\u95f4\u6700\u5c0f\u503c\uff1a"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const-string/jumbo v3, "\u524d\u62e8\u5fae\u8c03\u533a\u95f4"
    invoke-static { v3, v2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 84
    invoke-static { v3, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 85
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->sbLimit:Landroidx/appcompat/widget/AppCompatSeekBar;
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/AppCompatSeekBar;->setMin(I)V
  .line 86
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->sbLimit:Landroidx/appcompat/widget/AppCompatSeekBar;
    invoke-static { v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/AppCompatSeekBar;->setMax(I)V
  .line 87
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->tvFrontLimitValue:Landroid/widget/TextView;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->limitValue:Ljava/lang/String;
    check-cast v0, Ljava/lang/CharSequence;
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 88
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLimitSettingSecondBinding;->sbLimit:Landroidx/appcompat/widget/AppCompatSeekBar;
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->limitValue:Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroidx/appcompat/widget/AppCompatSeekBar;->setProgress(I)V
  :L6
    return-void
.end method

.method public final setLimitValue(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 32
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2502/LimitSettingSecondStep2502;->limitValue:Ljava/lang/String;
    return-void
.end method
