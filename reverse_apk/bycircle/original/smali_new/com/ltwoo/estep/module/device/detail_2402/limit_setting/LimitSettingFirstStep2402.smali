.class public final Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "LimitSettingFirstStep2402.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0010\u001a\u00020\u0011H\u0016J\u0008\u0010\u0012\u001a\u00020\u0011H\u0016J\u0008\u0010\u0013\u001a\u00020\u0011H\u0002J\u0010\u0010\u0014\u001a\u00020\u00112\u0006\u0010\u0015\u001a\u00020\u0016H\u0007J\u0008\u0010\u0017\u001a\u00020\u0011H\u0016J\u0008\u0010\u0018\u001a\u00020\u0011H\u0014R\u001b\u0010\u0005\u001a\u00020\u00068FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\t\u0010\n\u001a\u0004\u0008\u0007\u0010\u0008R\u0017\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0019"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;",
    "<init>",
    "()V",
    "type",
    "",
    "getType",
    "()I",
    "type$delegate",
    "Lkotlin/Lazy;",
    "nextBtnObserve",
    "Landroidx/lifecycle/MutableLiveData;",
    "",
    "getNextBtnObserve",
    "()Landroidx/lifecycle/MutableLiveData;",
    "initData",
    "",
    "initView",
    "setNextBtnValue",
    "onEvent",
    "event",
    "Lcom/ltwoo/estep/ble/BleAnswerEvent;",
    "initListener",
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

.field private final nextBtnObserve:Landroidx/lifecycle/MutableLiveData;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/lifecycle/MutableLiveData<",
      "Ljava/lang/Boolean;",
      ">;"
    }
  .end annotation
.end field

.field private final type$delegate:Lkotlin/Lazy;

.method public static synthetic $r8$lambda$EmkG9ExLu_QKLO3iSQMdpfRXNvY(Landroid/view/View;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->initListener$lambda$4(Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$G7C_5g_KojxpsetoKGOa_nAR4F4(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;Ljava/lang/Boolean;)Lkotlin/Unit;
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;Ljava/lang/Boolean;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$UZowQOzGjPuzh8GfWwFiaFF\u002dggA(Landroid/view/View;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->initListener$lambda$3(Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$VRS_qizbSMFaiu0vwJOSWpGADuw(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ih0M6iy0_QU0nY_eb4bQ0gsoe_8(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;)I
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->type_delegate$lambda$0(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;)I
    move-result p0
    return p0
.end method

.method public static synthetic $r8$lambda$rlpsIEVNvka8naD2V4mKOeyXYYE()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->initView$lambda$0()V
    return-void
.end method

.method public static synthetic $r8$lambda$vDQ9_t3OMWckpKdrH_IYEJu_Cso(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 33
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 35
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;)V
    invoke-static { v0 }, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->type$delegate:Lkotlin/Lazy;
  .line 38
    new-instance v0, Landroidx/lifecycle/MutableLiveData;
    invoke-direct { v0 }, Landroidx/lifecycle/MutableLiveData;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->nextBtnObserve:Landroidx/lifecycle/MutableLiveData;
    return-void
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;Landroid/view/View;)V
  .registers 2
  .line 121
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;Landroid/view/View;)V
  .registers 4
  .line 123
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingSecondStep2402;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 124
    const-string/jumbo v0, "type"
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getType()I
    move-result v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p1
  .line 123
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;Ljava/lang/Boolean;)Lkotlin/Unit;
  .registers 4
  .line 128
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->tvNext:Landroid/widget/TextView;
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setEnabled(Z)V
  .line 129
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L0
  .line 130
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->tvNext:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->btn_confirm_shape:I
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 131
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->tvNext:Landroid/widget/TextView;
    check-cast p0, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$color;->white:I
    invoke-static { p0, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p0
    invoke-virtual { p1, p0 }, Landroid/widget/TextView;->setTextColor(I)V
    goto :L1
  :L0
  .line 133
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->tvNext:Landroid/widget/TextView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->btn_grey_shape_solid:I
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setBackgroundResource(I)V
  .line 134
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->tvNext:Landroid/widget/TextView;
    check-cast p0, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$color;->textDisable:I
    invoke-static { p0, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p0
    invoke-virtual { p1, p0 }, Landroid/widget/TextView;->setTextColor(I)V
  :L1
  .line 136
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initListener$lambda$3(Landroid/view/View;)V
  .registers 9
    const-wide/16 v0, 15
  .line 139
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/VibrateUtils;->vibrate(J)V
  .line 140
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_000101()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const/4 v6, 6
    const/4 v7, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range { v2 .. v7 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method private final static initListener$lambda$4(Landroid/view/View;)V
  .registers 9
    const-wide/16 v0, 15
  .line 143
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/VibrateUtils;->vibrate(J)V
  .line 144
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object p0
    sget-object v0, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_010101()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const/4 v6, 6
    const/4 v7, 0
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range { v2 .. v7 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method private final static initView$lambda$0()V
  .registers 6
  .line 70
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD_2501()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2501;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2501;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2501;->getC_1100()Ljava/lang/String;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method private final setNextBtnValue()V
  .registers 6
  .line 82
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getType()I
    move-result v0
    const/4 v1, 0
    const/4 v2, 2
    const/4 v3, 1
    if-eqz v0, :L4
    if-eq v0, v3, :L2
    if-eq v0, v2, :L0
    return-void
  :L0
  .line 92
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->nextBtnObserve:Landroidx/lifecycle/MutableLiveData;
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFrontGearDisplay()Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v4
    if-ne v4, v2, :L1
    move v1, v3
  :L1
    invoke-static { v1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V
    return-void
  :L2
  .line 88
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->nextBtnObserve:Landroidx/lifecycle/MutableLiveData;
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFrontGearDisplay()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
    if-ne v2, v3, :L3
    move v1, v3
  :L3
    invoke-static { v1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V
    return-void
  :L4
  .line 84
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->nextBtnObserve:Landroidx/lifecycle/MutableLiveData;
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFrontGearDisplay()Ljava/lang/String;
    move-result-object v4
    invoke-static { v4 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v4
    if-ne v4, v2, :L5
    move v1, v3
  :L5
    invoke-static { v1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V
    return-void
.end method

.method private final static type_delegate$lambda$0(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;)I
  .registers 3
  .line 35
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getIntent()Landroid/content/Intent;
    move-result-object p0
    const-string/jumbo v0, "type"
    const/4 v1, 0
    invoke-virtual { p0, v0, v1 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public final getNextBtnObserve()Landroidx/lifecycle/MutableLiveData;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Landroidx/lifecycle/MutableLiveData<",
      "Ljava/lang/Boolean;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 38
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->nextBtnObserve:Landroidx/lifecycle/MutableLiveData;
    return-object v0
.end method

.method public final getType()I
  .registers 2
  .line 35
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->type$delegate:Lkotlin/Lazy;
    invoke-interface { v0 }, Lkotlin/Lazy;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Number;
    invoke-virtual { v0 }, Ljava/lang/Number;->intValue()I
    move-result v0
    return v0
.end method

.method public initData()V
  .registers 1
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 121
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->include11:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 122
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->tvNext:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 127
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->nextBtnObserve:Landroidx/lifecycle/MutableLiveData;
    move-object v1, p0
    check-cast v1, Landroidx/lifecycle/LifecycleOwner;
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda4;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;)V
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$sam$androidx_lifecycle_Observer$0;
    invoke-direct { v3, v2 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$sam$androidx_lifecycle_Observer$0;-><init>(Lkotlin/jvm/functions/Function1;)V
    check-cast v3, Landroidx/lifecycle/Observer;
    invoke-virtual { v0, v1, v3 }, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V
  .line 138
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->fdGearUp:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda5;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda5;-><init>()V
    const-wide/16 v2, 300
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 142
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->fdGearDown:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda6;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda6;-><init>()V
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 5
  .line 43
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 44
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    sget v1, Lcom/ltwoo/estep/R$anim;->limit_setting_twinkle:I
    invoke-static { v0, v1 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object v0
    const-string v1, "loadAnimation(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 45
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getType()I
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L2
    const/4 v3, 1
    if-eq v1, v3, :L1
    const/4 v3, 2
    if-eq v1, v3, :L0
    goto/16 :L3
  :L0
  .line 61
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->include11:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v3, Lcom/ltwoo/estep/R$string;->chain_limit:I
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 62
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->ivRdBigArrow:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 63
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->ivFdBigArrow:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 64
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->ivRdBigArrow:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  .line 65
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->ivFdBigArrow:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    goto/16 :L3
  :L1
  .line 54
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->include11:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v3, Lcom/ltwoo/estep/R$string;->low_limit:I
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 55
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->ivRdBigArrow:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 56
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->ivFdSmallArrow:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 57
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->ivRdBigArrow:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  .line 58
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->ivFdSmallArrow:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    goto :L3
  :L2
  .line 47
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->include11:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v3, Lcom/ltwoo/estep/R$string;->high_limit:I
    invoke-virtual { p0, v3 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getString(I)Ljava/lang/String;
    move-result-object v3
    check-cast v3, Ljava/lang/CharSequence;
    invoke-virtual { v1, v3 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 48
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->ivRdSmallArrow:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 49
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->ivFdBigArrow:Landroid/widget/ImageView;
    invoke-virtual { v1, v2 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 50
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->ivRdSmallArrow:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  .line 51
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->ivFdBigArrow:Landroid/widget/ImageView;
    invoke-virtual { v1, v0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  :L3
  .line 69
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda0;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402$$ExternalSyntheticLambda0;-><init>()V
    const-wide/16 v1, 200
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
  .line 74
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->rdGearUp:Landroid/widget/ImageView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 75
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->rdGearDown:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
  .line 76
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->tvBackGear:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 77
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->textView2:Landroid/widget/TextView;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
    return-void
.end method

.method protected onDestroy()V
  .registers 2
  .line 149
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
  .line 150
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
    return-void
.end method

.method public final onEvent(Lcom/ltwoo/estep/ble/BleAnswerEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 7
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 99
    iget-object v0, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->title:Ljava/lang/String;
    const-string v1, "notify"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 100
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 101
    iget-object p1, p1, Lcom/ltwoo/estep/ble/BleAnswerEvent;->content:Ljava/lang/String;
  .line 102
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD_2501()Ljava/lang/String;
    move-result-object v0
  .line 106
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    move-object v1, p1
    check-cast v1, Ljava/lang/CharSequence;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "11"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    const/4 v2, 2
    const/4 v3, 0
    const/4 v4, 0
    invoke-static { v1, v0, v4, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
  .line 107
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/16 v2, 18
    const/16 v3, 20
    invoke-virtual { p1, v2, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    const-string v2, "substring(...)"
    invoke-static { p1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Lcom/ltwoo/estep/ble/BleTool;->getRealData(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->setCurrentFrontGear(I)V
  .line 108
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->getFrontGearDisplay()Ljava/lang/String;
    move-result-object p1
  .line 109
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->tvFrontGear:Landroid/widget/TextView;
    move-object v1, p1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 110
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActLimitSettingFirstBinding;->gvFront:Lcom/ltwoo/estep/view/GearView;
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/view/GearView;->setSelectGear(I)V
  .line 111
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2402/limit_setting/LimitSettingFirstStep2402;->setNextBtnValue()V
  :L0
    return-void
.end method
