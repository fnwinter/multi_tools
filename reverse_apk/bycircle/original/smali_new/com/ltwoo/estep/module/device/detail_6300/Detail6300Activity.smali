.class public final Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "Detail6300Activity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$Companion;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDetail6300Activity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Detail6300Activity.kt\ncom/ltwoo/estep/module/device/detail_6300/Detail6300Activity\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,467:1\n1586#2:468\n1661#2,3:469\n777#2:472\n873#2,2:473\n*S KotlinDebug\n*F\n+ 1 Detail6300Activity.kt\ncom/ltwoo/estep/module/device/detail_6300/Detail6300Activity\n*L\n298#1:468\n298#1:469,3\n299#1:472\n299#1:473,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u000e\n\u0002\u0008\t\u0018\u0000 &2\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001&B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0011\u001a\u00020\u0012H\u0016J\u0008\u0010\u0013\u001a\u00020\u0012H\u0016J\u0008\u0010\u0014\u001a\u00020\u0012H\u0016J\u0008\u0010\u0015\u001a\u00020\u0012H\u0002J\u0008\u0010\u0016\u001a\u00020\u0012H\u0002J\u0008\u0010\u0017\u001a\u00020\u0012H\u0002J\u0008\u0010\u0018\u001a\u00020\u0012H\u0002J\u0008\u0010\u0019\u001a\u00020\u0012H\u0002J\u0008\u0010\u001a\u001a\u00020\u0012H\u0002J\u0008\u0010\u001b\u001a\u00020\u0012H\u0002J\u0010\u0010\u001c\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u001eH\u0002J\u0010\u0010\u001f\u001a\u00020\u00122\u0006\u0010 \u001a\u00020\u000eH\u0002J\u0010\u0010!\u001a\u00020\u001e2\u0006\u0010 \u001a\u00020\u000eH\u0002J\u0010\u0010\"\u001a\u00020\u00122\u0006\u0010#\u001a\u00020\u000eH\u0002J\u0006\u0010$\u001a\u00020\u0012J\u0008\u0010%\u001a\u00020\u0012H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010\u00a8\u0006'"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;",
    "<init>",
    "()V",
    "needBinding",
    "",
    "oldNumOfTurns",
    "",
    "oldDataTime",
    "gsPollingJob",
    "Lkotlinx/coroutines/Job;",
    "batteryObserve",
    "Landroidx/lifecycle/MutableLiveData;",
    "",
    "getBatteryObserve",
    "()Landroidx/lifecycle/MutableLiveData;",
    "initData",
    "",
    "initView",
    "finish",
    "step1_readFirmware",
    "step1_readBattery",
    "step1_registerBatteryNotify",
    "startGsPolling",
    "stopGsPolling",
    "step2_openNordic",
    "step3_openPower",
    "parseGsReply",
    "body",
    "",
    "applyPowerOffset",
    "offset",
    "formatOffset",
    "updateOffsetTrack",
    "progress",
    "addEquipment",
    "initListener",
    "Companion",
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

.field public final static Companion:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$Companion;

.field private final static OFFSET_MAX:I = 20

.field private final static OFFSET_MIN:I = -20

.field private final batteryObserve:Landroidx/lifecycle/MutableLiveData;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/lifecycle/MutableLiveData<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private gsPollingJob:Lkotlinx/coroutines/Job;

.field private needBinding:Z

.field private oldDataTime:F

.field private oldNumOfTurns:F

.method public static synthetic $r8$lambda$0NZAiEU774e8FEYPeIeEJWof2NI(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->initListener$lambda$3(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$9fdvNN4lNOrVG40HiAMOpDnihac(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Z
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->initView$lambda$0(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Z
    move-result p0
    return p0
.end method

.method public static synthetic $r8$lambda$B9Cu2Ar3wfLR5HEtUpplUS3oh0Q(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$HF6XwiQxBc2nZOH\u002d\u002dpD5qdbjCT8(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Ljava/lang/Integer;)Lkotlin/Unit;
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Ljava/lang/Integer;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$NMoECnmhUK7LfEvpTLnjyPT_m10([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->step2_openNordic$lambda$2$0([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$TPfNSU50jFZ13PJK_Ti3nla2aHs(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;[B)Lkotlin/Unit;
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->step2_openNordic$lambda$2(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;[B)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$ZsLL8WUJSAqd1pHSzQErfd_WQDc(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$_jiTogXV69N2hC7\u002d9NLcb\u002dddVuQ(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Lcom/clj/fastble/exception/BleException;)Lkotlin/Unit;
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->step2_openNordic$lambda$1(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Lcom/clj/fastble/exception/BleException;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$xyxhcfBIKssMxcGxwi8Fqls4RgQ(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Lkotlin/Unit;
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->step2_openNordic$lambda$0(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->Companion:Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$Companion;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 55
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 70
    new-instance v0, Landroidx/lifecycle/MutableLiveData;
    invoke-direct { v0 }, Landroidx/lifecycle/MutableLiveData;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->batteryObserve:Landroidx/lifecycle/MutableLiveData;
    return-void
.end method

.method public final static synthetic access$formatOffset(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;I)Ljava/lang/String;
  .registers 2
  .line 55
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->formatOffset(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
  .registers 1
  .line 55
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    return-object p0
.end method

.method public final static synthetic access$getNeedBinding$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Z
  .registers 1
  .line 55
    iget-boolean p0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->needBinding:Z
    return p0
.end method

.method public final static synthetic access$getOldDataTime$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)F
  .registers 1
  .line 55
    iget p0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->oldDataTime:F
    return p0
.end method

.method public final static synthetic access$getOldNumOfTurns$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)F
  .registers 1
  .line 55
    iget p0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->oldNumOfTurns:F
    return p0
.end method

.method public final static synthetic access$setOldDataTime$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;F)V
  .registers 2
  .line 55
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->oldDataTime:F
    return-void
.end method

.method public final static synthetic access$setOldNumOfTurns$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;F)V
  .registers 2
  .line 55
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->oldNumOfTurns:F
    return-void
.end method

.method public final static synthetic access$startGsPolling(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 1
  .line 55
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->startGsPolling()V
    return-void
.end method

.method public final static synthetic access$step1_readBattery(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 1
  .line 55
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->step1_readBattery()V
    return-void
.end method

.method public final static synthetic access$step1_registerBatteryNotify(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 1
  .line 55
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->step1_registerBatteryNotify()V
    return-void
.end method

.method public final static synthetic access$step2_openNordic(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 1
  .line 55
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->step2_openNordic()V
    return-void
.end method

.method public final static synthetic access$step3_openPower(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 1
  .line 55
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->step3_openPower()V
    return-void
.end method

.method public final static synthetic access$updateOffsetTrack(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;I)V
  .registers 2
  .line 55
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->updateOffsetTrack(I)V
    return-void
.end method

.method private final applyPowerOffset(I)V
  .registers 4
    const/16 v0, -20
    const/16 v1, 20
  .line 321
    invoke-static { p1, v0, v1 }, Lkotlin/ranges/RangesKt;->coerceIn(III)I
    move-result p1
  .line 322
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->sbPowerOffset:Landroidx/appcompat/widget/AppCompatSeekBar;
    add-int/lit8 v1, p1, 20
    invoke-virtual { v0, v1 }, Landroidx/appcompat/widget/AppCompatSeekBar;->setProgress(I)V
  .line 323
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvPowerOffset:Landroid/widget/TextView;
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->formatOffset(I)Ljava/lang/String;
    move-result-object p1
    check-cast p1, Ljava/lang/CharSequence;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method private final formatOffset(I)Ljava/lang/String;
  .registers 5
  .line 327
    const-string v0, "%"
    if-lez p1, :L0
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "+"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
    if-gez p1, :L1
  .line 328
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L1
  .line 329
    const-string p1, "0%"
    return-object p1
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
  .registers 2
  .line 387
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Ljava/lang/Integer;)Lkotlin/Unit;
  .registers 6
  .line 405
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "%"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 407
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/16 v1, 100
    if-le v0, v1, :L0
  .line 408
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_charging:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L5
  :L0
  .line 410
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/16 v1, 81
    if-gt v1, v0, :L1
    const/16 v2, 101
    if-ge v0, v2, :L1
  .line 411
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_100:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L5
  :L1
  .line 413
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/16 v2, 61
    if-gt v2, v0, :L2
    if-ge v0, v1, :L2
  .line 414
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_75:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L5
  :L2
  .line 416
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/16 v1, 31
    if-gt v1, v0, :L3
    if-ge v0, v2, :L3
  .line 417
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_50:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L5
  :L3
  .line 419
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/4 v2, 5
    const-string v3, "loadAnimation(...)"
    if-gt v2, v0, :L4
    if-ge v0, v1, :L4
  .line 420
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_battery_30:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 421
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 422
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    goto :L5
  :L4
  .line 424
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    if-ltz p1, :L5
    const/4 v0, 6
    if-ge p1, v0, :L5
  .line 425
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_battery_25:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 426
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 427
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  :L5
  .line 430
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
  .registers 4
  .line 433
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/device/detail_6300/DeviceManage6300Activity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "version"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initListener$lambda$3(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
  .registers 4
  .line 437
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 438
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 439
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_tip_img:I
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$5$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$5$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 462
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static initView$lambda$0(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Z
  .registers 1
  .line 81
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
    const/4 p0, 0
    return p0
.end method

.method private final parseGsReply(Ljava/lang/String;)V
  .registers 9
  .line 296
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { p1 }, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    move-object v0, p1
    check-cast v0, Ljava/lang/CharSequence;
    const/4 p1, 1
  .line 297
    new-array v1, p1, [Ljava/lang/String;
    const-string v2, ","
    const/4 v6, 0
    aput-object v2, v1, v6
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/lang/Iterable;
  .line 468
    new-instance v1, Ljava/util/ArrayList;
    const/16 v2, 10
    invoke-static { v0, v2 }, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I
    move-result v2
    invoke-direct { v1, v2 }, Ljava/util/ArrayList;-><init>(I)V
    check-cast v1, Ljava/util/Collection;
  .line 469
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
  .line 470
    check-cast v2, Ljava/lang/String;
  .line 298
    check-cast v2, Ljava/lang/CharSequence;
    invoke-static { v2 }, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
  .line 470
    invoke-interface { v1, v2 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
  .line 471
    check-cast v1, Ljava/util/List;
  .line 468
    check-cast v1, Ljava/lang/Iterable;
  .line 472
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    check-cast v0, Ljava/util/Collection;
  .line 473
    invoke-interface { v1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    move-object v3, v2
    check-cast v3, Ljava/lang/String;
  .line 299
    check-cast v3, Ljava/lang/CharSequence;
    invoke-interface { v3 }, Ljava/lang/CharSequence;->length()I
    move-result v3
    if-lez v3, :L2
  .line 473
    invoke-interface { v0, v2 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    goto :L2
  :L3
  .line 474
    check-cast v0, Ljava/util/List;
  .line 300
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 3
    if-ne v1, v2, :L4
  .line 301
    invoke-interface { v0, v6 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-static { v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v1
    rsub-int/lit8 v1, v1, 100
  .line 302
    invoke-interface { v0, v6 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
  .line 303
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v3
    check-cast v3, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v3, v3, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvBalanceLeft:Landroid/widget/TextView;
    sget-object v4, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;
    int-to-float v1, v1
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-static { v4, p1 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object v4
    const-string v5, "%.1f%%"
    invoke-static { v5, v4 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
    const-string v6, "format(...)"
    invoke-static { v4, v6 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v4, Ljava/lang/CharSequence;
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 304
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v3
    check-cast v3, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v3, v3, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvBalanceRight:Landroid/widget/TextView;
    sget-object v4, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;
    int-to-float v2, v2
    invoke-static { v2 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    invoke-static { v4, p1 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object v4
    invoke-static { v5, v4 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
    invoke-static { v4, v6 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v4, Ljava/lang/CharSequence;
    invoke-virtual { v3, v4 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 305
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v3
    check-cast v3, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v3, v3, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->balanceRing:Lcom/ltwoo/estep/view/BalanceRingView;
    invoke-virtual { v3, v1, v2 }, Lcom/ltwoo/estep/view/BalanceRingView;->setRatios(FF)V
  .line 307
    invoke-interface { v0, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    invoke-static { p1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p1
    const/4 v1, 2
  .line 308
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  .line 309
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvSmoothnessLeft:Landroid/widget/TextView;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "%"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 310
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvSmoothnessRight:Landroid/widget/TextView;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v1, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 311
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->smoothnessRingLeft:Lcom/ltwoo/estep/view/CircleProgressView;
    int-to-float p1, p1
    invoke-virtual { v1, p1 }, Lcom/ltwoo/estep/view/CircleProgressView;->setProgress(F)V
  .line 312
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->smoothnessRingRight:Lcom/ltwoo/estep/view/CircleProgressView;
    int-to-float v0, v0
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/view/CircleProgressView;->setProgress(F)V
  :L4
    return-void
.end method

.method private final startGsPolling()V
  .registers 9
  .line 181
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->gsPollingJob:Lkotlinx/coroutines/Job;
    const/4 v1, 0
    if-eqz v0, :L0
    const/4 v2, 1
    invoke-static { v0, v1, v2, v1 }, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V
  :L0
  .line 182
    move-object v0, p0
    check-cast v0, Landroidx/lifecycle/LifecycleOwner;
    invoke-static { v0 }, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;
    move-result-object v0
    move-object v2, v0
    check-cast v2, Lkotlinx/coroutines/CoroutineScope;
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;
    invoke-direct { v0, v1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$startGsPolling$1;-><init>(Lkotlin/coroutines/Continuation;)V
    move-object v5, v0
    check-cast v5, Lkotlin/jvm/functions/Function2;
    const/4 v6, 3
    const/4 v7, 0
    const/4 v3, 0
    const/4 v4, 0
    invoke-static/range { v2 .. v7 }, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->gsPollingJob:Lkotlinx/coroutines/Job;
    return-void
.end method

.method private final step1_readBattery()V
  .registers 6
  .line 134
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
  .line 135
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
  .line 136
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->getBATTERY()Ljava/util/UUID;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
  .line 137
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->getBATTERY()Ljava/util/UUID;
    move-result-object v3
    invoke-static { v3 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v3
  .line 138
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_readBattery$1;
    invoke-direct { v4, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_readBattery$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    check-cast v4, Lcom/clj/fastble/callback/BleReadCallback;
  .line 134
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/clj/fastble/BleManager;->read(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleReadCallback;)V
    return-void
.end method

.method private final step1_readFirmware()V
  .registers 6
  .line 113
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
  .line 114
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
  .line 115
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->getDEVICE_INFO()Ljava/util/UUID;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
  .line 116
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->getFIRMWARE_REVISION()Ljava/util/UUID;
    move-result-object v3
    invoke-static { v3 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v3
  .line 117
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_readFirmware$1;
    invoke-direct { v4, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_readFirmware$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    check-cast v4, Lcom/clj/fastble/callback/BleReadCallback;
  .line 113
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/clj/fastble/BleManager;->read(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleReadCallback;)V
    return-void
.end method

.method private final step1_registerBatteryNotify()V
  .registers 6
  .line 154
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
  .line 155
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
  .line 156
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->getBATTERY()Ljava/util/UUID;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
  .line 157
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->getBATTERY()Ljava/util/UUID;
    move-result-object v3
    invoke-static { v3 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v3
  .line 158
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_registerBatteryNotify$1;
    invoke-direct { v4, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step1_registerBatteryNotify$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    check-cast v4, Lcom/clj/fastble/callback/BleNotifyCallback;
  .line 154
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/clj/fastble/BleManager;->notify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleNotifyCallback;)V
    return-void
.end method

.method private final step2_openNordic()V
  .registers 8
  .line 201
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda1;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda2;
    invoke-direct { v3, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    const/16 v5, 8
    const/4 v6, 0
    const/4 v4, 0
    invoke-static/range { v0 .. v6 }, Lcom/ltwoo/estep/ble/BleTool;->openNotify$default(Lcom/ltwoo/estep/ble/BleTool;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method private final static step2_openNordic$lambda$0(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Lkotlin/Unit;
  .registers 8
  .line 202
    const-string v0, "NORDIC notify success"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccess"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 203
    move-object v0, p0
    check-cast v0, Landroidx/lifecycle/LifecycleOwner;
    invoke-static { v0 }, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;
    move-result-object v0
    move-object v1, v0
    check-cast v1, Lkotlinx/coroutines/CoroutineScope;
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step2_openNordic$1$1;
    const/4 v2, 0
    invoke-direct { v0, p0, v2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step2_openNordic$1$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Lkotlin/coroutines/Continuation;)V
    move-object v4, v0
    check-cast v4, Lkotlin/jvm/functions/Function2;
    const/4 v5, 3
    const/4 v6, 0
    const/4 v3, 0
    invoke-static/range { v1 .. v6 }, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;
  .line 214
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static step2_openNordic$lambda$1(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Lcom/clj/fastble/exception/BleException;)Lkotlin/Unit;
  .registers 2
  .line 216
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->step3_openPower()V
  .line 217
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static step2_openNordic$lambda$2(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;[B)Lkotlin/Unit;
  .registers 3
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 218
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda4;
    invoke-direct { v0, p1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda4;-><init>([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->runOnUiThread(Ljava/lang/Runnable;)V
  .line 236
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static step2_openNordic$lambda$2$0([BLcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 9
  .line 219
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccessChar"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 220
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object p0
    const-string v0, "bytesToHex(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v1
    const-string/jumbo p0, "toUpperCase(...)"
    invoke-static { v1, p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v5, 4
    const/4 v6, 0
  .line 221
    const-string v2, " "
    const-string v3, ""
    const/4 v4, 0
    invoke-static/range { v1 .. v6 }, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->hexToUtf8(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 223
    move-object p0, v0
    check-cast p0, Ljava/lang/CharSequence;
    const-string v1, "cp:"
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v6, 0
    const/4 v2, 2
    const/4 v3, 0
    invoke-static { p0, v1, v6, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 224
    check-cast p1, Landroid/content/Context;
    const-string/jumbo p0, "\u529f\u7387\u504f\u79fb\u8bbe\u7f6e\u6210\u529f"
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 225
    sget-object p0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const-string p1, "gp"
    invoke-static { p0, p1, v3, v2, v3 }, Lcom/ltwoo/estep/ble/BleTool;->sendTxt$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;ILjava/lang/Object;)V
    return-void
  :L0
  .line 227
    const-string v1, "gp:"
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { p0, v1, v6, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
    const/4 v4, 4
    const/4 v5, 0
  .line 228
    const-string v1, "gp:"
    const-string v2, ""
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    check-cast p0, Ljava/lang/CharSequence;
    invoke-static { p0 }, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object p0
    if-eqz p0, :L1
    invoke-virtual { p0 }, Ljava/lang/Integer;->intValue()I
    move-result v6
  :L1
  .line 229
    invoke-direct { p1, v6 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->applyPowerOffset(I)V
    return-void
  :L2
  .line 231
    const-string v1, "gs:"
    move-object v4, v1
    check-cast v4, Ljava/lang/CharSequence;
    invoke-static { p0, v4, v6, v2, v3 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L3
  .line 232
    invoke-static { v0, v1, v3, v2, v3 }, Lkotlin/text/StringsKt;->substringAfter$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->parseGsReply(Ljava/lang/String;)V
  :L3
    return-void
.end method

.method private final step3_openPower()V
  .registers 6
  .line 243
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
  .line 244
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
  .line 245
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->getT2_kinetic()Ljava/util/UUID;
    move-result-object v2
    invoke-static { v2 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
  .line 246
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->INSTANCE:Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->getT2_kinetic()Ljava/util/UUID;
    move-result-object v3
    invoke-static { v3 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v3
  .line 247
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step3_openPower$1;
    invoke-direct { v4, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$step3_openPower$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    check-cast v4, Lcom/clj/fastble/callback/BleNotifyCallback;
  .line 243
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/clj/fastble/BleManager;->notify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleNotifyCallback;)V
    return-void
.end method

.method private final stopGsPolling()V
  .registers 4
  .line 192
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->gsPollingJob:Lkotlinx/coroutines/Job;
    const/4 v1, 0
    if-eqz v0, :L0
    const/4 v2, 1
    invoke-static { v0, v1, v2, v1 }, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V
  :L0
  .line 193
    iput-object v1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->gsPollingJob:Lkotlinx/coroutines/Job;
    return-void
.end method

.method private final updateOffsetTrack(I)V
  .registers 5
  .line 338
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->vOffsetGradient:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    const-string v1, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;
  .line 339
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->vOffsetGray:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v2
    invoke-static { v2, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;
    int-to-float v1, p1
  .line 340
    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F
    rsub-int/lit8 p1, p1, 40
    int-to-float p1, p1
  .line 341
    iput p1, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F
  .line 342
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->vOffsetGradient:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->requestLayout()V
  .line 343
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->vOffsetGray:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->requestLayout()V
    return-void
.end method

.method public final addEquipment()V
  .registers 5
  .line 350
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 351
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { v2 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v2
    const-string v3, "snNumber"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 353
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    const-string/jumbo v3, "version"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 354
    sget-object v2, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/InstructChar;->getCHAR_DEVICE_ID()Ljava/lang/String;
    move-result-object v2
    const-string v3, "deviceId"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 355
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v2
    if-eqz v2, :L0
    invoke-virtual { v2 }, Lcom/clj/fastble/data/BleDevice;->getMac()Ljava/lang/String;
    move-result-object v2
    if-nez v2, :L1
  :L0
    const-string v2, ""
  :L1
    const-string v3, "mac"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 356
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    invoke-interface { v1, v0 }, Lcom/ltwoo/estep/api/ApiService;->addEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 357
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 358
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 359
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$addEquipment$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$addEquipment$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public finish()V
  .registers 3
  .line 90
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->stopGsPolling()V
  .line 91
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getInstance()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isShow()Z
    move-result v0
    if-eqz v0, :L0
  .line 92
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  :L0
  .line 94
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->needBinding:Z
    if-eqz v0, :L1
  .line 95
    const-class v0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
  :L1
  .line 98
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->clearCharacterCallback(Lcom/clj/fastble/data/BleDevice;)V
  .line 99
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result v0
    if-eqz v0, :L2
  .line 100
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->disconnect(Lcom/clj/fastble/data/BleDevice;)V
  :L2
  .line 102
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->reset()V
  .line 103
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->reset()V
  .line 104
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->finish()V
    return-void
.end method

.method public final getBatteryObserve()Landroidx/lifecycle/MutableLiveData;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Landroidx/lifecycle/MutableLiveData<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 70
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->batteryObserve:Landroidx/lifecycle/MutableLiveData;
    return-object v0
.end method

.method public initData()V
  .registers 5
  .line 73
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "needBinding"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->needBinding:Z
  .line 74
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->topBar:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    const-string v1, "L-TWOO Power Meter"
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 76
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvAntID:Landroid/widget/TextView;
    sget-object v1, Lcom/ltwoo/estep/utils/AntDeviceIdUtils;->INSTANCE:Lcom/ltwoo/estep/utils/AntDeviceIdUtils;
    sget-object v2, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v2
    if-eqz v2, :L0
    invoke-virtual { v2 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L0
    const/4 v3, 6
    invoke-static { v2, v3 }, Lkotlin/text/StringsKt;->takeLast(Ljava/lang/String;I)Ljava/lang/String;
    move-result-object v2
    if-nez v2, :L1
  :L0
    const-string v2, ""
  :L1
    invoke-virtual { v1, v2 }, Lcom/ltwoo/estep/utils/AntDeviceIdUtils;->antDeviceNumberForDisplay(Ljava/lang/String;)I
    move-result v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 387
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->topBar:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda5;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda5;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 390
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->sbPowerOffset:Landroidx/appcompat/widget/AppCompatSeekBar;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$2;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    check-cast v1, Landroid/widget/SeekBar$OnSeekBarChangeListener;
    invoke-virtual { v0, v1 }, Landroidx/appcompat/widget/AppCompatSeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V
  .line 404
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->batteryObserve:Landroidx/lifecycle/MutableLiveData;
    move-object v1, p0
    check-cast v1, Landroidx/lifecycle/LifecycleOwner;
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda6;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda6;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$sam$androidx_lifecycle_Observer$0;
    invoke-direct { v3, v2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$sam$androidx_lifecycle_Observer$0;-><init>(Lkotlin/jvm/functions/Function1;)V
    check-cast v3, Landroidx/lifecycle/Observer;
    invoke-virtual { v0, v1, v3 }, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V
  .line 432
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivManage:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda7;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda7;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 435
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvCalibration:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda8;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda8;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 3
  .line 80
    sget v0, Lcom/ltwoo/estep/R$string;->loading:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda3;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda3;-><init>()V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .line 85
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->step1_readFirmware()V
    return-void
.end method
