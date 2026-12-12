.class public final Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "Detail6300Activity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0008\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u000f\u001a\u00020\u0010H\u0016J\u0008\u0010\u0011\u001a\u00020\u0010H\u0016J\u0008\u0010\u0012\u001a\u00020\u0010H\u0016J\u0008\u0010\u0013\u001a\u00020\u0010H\u0002J\u0008\u0010\u0014\u001a\u00020\u0010H\u0002J\u0008\u0010\u0015\u001a\u00020\u0010H\u0002J\u0006\u0010\u0016\u001a\u00020\u0010J\u0008\u0010\u0017\u001a\u00020\u0010H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0017\u0010\n\u001a\u0008\u0012\u0004\u0012\u00020\u000c0\u000b\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u0018"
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
    "batteryObserve",
    "Landroidx/lifecycle/MutableLiveData;",
    "",
    "getBatteryObserve",
    "()Landroidx/lifecycle/MutableLiveData;",
    "initData",
    "",
    "initView",
    "finish",
    "openPowerNotify",
    "readAndNotifyBattery",
    "notifyNordic",
    "addEquipment",
    "initListener",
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

.field private final batteryObserve:Landroidx/lifecycle/MutableLiveData;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/lifecycle/MutableLiveData<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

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

.method public static synthetic $r8$lambda$h8VRRcRN7yacH5mg2Y1ul4SDW3s(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->initListener$lambda$4(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 49
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 55
    new-instance v0, Landroidx/lifecycle/MutableLiveData;
    invoke-direct { v0 }, Landroidx/lifecycle/MutableLiveData;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->batteryObserve:Landroidx/lifecycle/MutableLiveData;
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
  .registers 1
  .line 49
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    return-object p0
.end method

.method public final static synthetic access$getNeedBinding$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)Z
  .registers 1
  .line 49
    iget-boolean p0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->needBinding:Z
    return p0
.end method

.method public final static synthetic access$getOldDataTime$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)F
  .registers 1
  .line 49
    iget p0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->oldDataTime:F
    return p0
.end method

.method public final static synthetic access$getOldNumOfTurns$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)F
  .registers 1
  .line 49
    iget p0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->oldNumOfTurns:F
    return p0
.end method

.method public final static synthetic access$notifyNordic(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 1
  .line 49
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->notifyNordic()V
    return-void
.end method

.method public final static synthetic access$readAndNotifyBattery(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
  .registers 1
  .line 49
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->readAndNotifyBattery()V
    return-void
.end method

.method public final static synthetic access$setOldDataTime$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;F)V
  .registers 2
  .line 49
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->oldDataTime:F
    return-void
.end method

.method public final static synthetic access$setOldNumOfTurns$p(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;F)V
  .registers 2
  .line 49
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->oldNumOfTurns:F
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Ljava/lang/Integer;)Lkotlin/Unit;
  .registers 6
  .line 281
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
  .line 283
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/16 v1, 100
    if-le v0, v1, :L0
  .line 284
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_charging:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L5
  :L0
  .line 286
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/16 v1, 81
    if-gt v1, v0, :L1
    const/16 v2, 101
    if-ge v0, v2, :L1
  .line 287
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_100:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L5
  :L1
  .line 289
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/16 v2, 61
    if-gt v2, v0, :L2
    if-ge v0, v1, :L2
  .line 290
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_75:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L5
  :L2
  .line 292
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/16 v1, 31
    if-gt v1, v0, :L3
    if-ge v0, v2, :L3
  .line 293
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_50:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L5
  :L3
  .line 295
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/4 v2, 5
    const-string v3, "loadAnimation(...)"
    if-gt v2, v0, :L4
    if-ge v0, v1, :L4
  .line 296
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_battery_30:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 297
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 298
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    goto :L5
  :L4
  .line 300
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
    if-ltz p1, :L5
    const/4 v0, 6
    if-ge p1, v0, :L5
  .line 301
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_battery_25:I
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 302
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { p1, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 303
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  :L5
  .line 306
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
  .registers 4
  .line 309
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
    const-string v1, "version"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initListener$lambda$3(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
  .registers 4
  .line 313
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 314
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 315
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_tip_img:I
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$3$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 338
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static initListener$lambda$4(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;Landroid/view/View;)V
  .registers 4
  .line 344
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 345
    sget v0, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getColor(I)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 346
    sget v0, Lcom/ltwoo/estep/R$layout;->dialog_gain:I
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initListener$4$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;I)V
    check-cast v1, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { p1, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p0
  .line 379
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static initView$lambda$0(Lcom/kongzue/dialogx/dialogs/WaitDialog;)Z
  .registers 1
  .line 64
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
    const/4 p0, 0
    return p0
.end method

.method private final notifyNordic()V
  .registers 6
  .line 204
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
  .line 205
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
  .line 206
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
    invoke-virtual { v2 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v2
  .line 207
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->TX_CHARACTERISTIC:Ljava/util/UUID;
    invoke-virtual { v3 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v3
  .line 208
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$notifyNordic$1;
    invoke-direct { v4, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$notifyNordic$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    check-cast v4, Lcom/clj/fastble/callback/BleNotifyCallback;
  .line 204
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/clj/fastble/BleManager;->notify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleNotifyCallback;)V
    return-void
.end method

.method private final openPowerNotify()V
  .registers 6
  .line 111
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
  .line 112
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
  .line 113
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->T2_kinetic:Ljava/util/UUID;
    invoke-virtual { v2 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v2
  .line 114
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->T2_kinetic:Ljava/util/UUID;
    invoke-virtual { v3 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v3
  .line 115
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1;
    invoke-direct { v4, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$openPowerNotify$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    check-cast v4, Lcom/clj/fastble/callback/BleNotifyCallback;
  .line 111
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/clj/fastble/BleManager;->notify(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleNotifyCallback;)V
    return-void
.end method

.method private final readAndNotifyBattery()V
  .registers 6
  .line 164
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
  .line 165
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
  .line 166
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->BATTERY:Ljava/util/UUID;
    invoke-virtual { v2 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v2
  .line 167
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->BATTERY:Ljava/util/UUID;
    invoke-virtual { v3 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$readAndNotifyBattery$1;
    invoke-direct { v4, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$readAndNotifyBattery$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    check-cast v4, Lcom/clj/fastble/callback/BleReadCallback;
  .line 164
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/clj/fastble/BleManager;->read(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleReadCallback;)V
    return-void
.end method

.method public final addEquipment()V
  .registers 5
  .line 243
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 244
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
  .line 245
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "name"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 246
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
    invoke-virtual { v2 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v2
    const-string v3, "version"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 247
    sget-object v2, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/InstructChar;->getCHAR_DEVICE_ID()Ljava/lang/String;
    move-result-object v2
    const-string v3, "deviceId"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 248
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
  .line 249
    sget-object v1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v1
    invoke-interface { v1, v0 }, Lcom/ltwoo/estep/api/ApiService;->addEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 250
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 251
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 252
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$addEquipment$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$addEquipment$1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public finish()V
  .registers 3
  .line 92
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getInstance()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isShow()Z
    move-result v0
    if-eqz v0, :L0
  .line 93
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  :L0
  .line 95
    iget-boolean v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->needBinding:Z
    if-eqz v0, :L1
  .line 96
    const-class v0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
  :L1
  .line 99
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->clearCharacterCallback(Lcom/clj/fastble/data/BleDevice;)V
  .line 100
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result v0
    if-eqz v0, :L2
  .line 101
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->disconnect(Lcom/clj/fastble/data/BleDevice;)V
  :L2
  .line 103
    sget-object v0, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->INSTANCE:Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/detail_2501/DeviceConfig2501;->reset()V
  .line 104
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->reset()V
  .line 105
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
  .line 55
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->batteryObserve:Landroidx/lifecycle/MutableLiveData;
    return-object v0
.end method

.method public initData()V
  .registers 4
  .line 58
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "needBinding"
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->needBinding:Z
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 280
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->batteryObserve:Landroidx/lifecycle/MutableLiveData;
    move-object v1, p0
    check-cast v1, Landroidx/lifecycle/LifecycleOwner;
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda1;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$sam$androidx_lifecycle_Observer$0;
    invoke-direct { v3, v2 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$sam$androidx_lifecycle_Observer$0;-><init>(Lkotlin/jvm/functions/Function1;)V
    check-cast v3, Landroidx/lifecycle/Observer;
    invoke-virtual { v0, v1, v3 }, Landroidx/lifecycle/MutableLiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V
  .line 308
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->ivManage:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 311
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->tvCalibration:Landroid/widget/TextView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 342
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act6300DeviceDetailBinding;->llGain:Landroid/widget/LinearLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 6
  .line 63
    sget v0, Lcom/ltwoo/estep/R$string;->loading:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda0;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$$ExternalSyntheticLambda0;-><init>()V
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .line 67
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;->openPowerNotify()V
    const-wide/16 v0, 200
  .line 69
    invoke-static { v0, v1 }, Ljava/lang/Thread;->sleep(J)V
  .line 71
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
  .line 72
    sget-object v2, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->DEVICE_INFO:Ljava/util/UUID;
    invoke-virtual { v2 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v2
  .line 73
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Characteristic;->FIRMWARE_REVISION:Ljava/util/UUID;
    invoke-virtual { v3 }, Ljava/util/UUID;->toString()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initView$2;
    invoke-direct { v4, p0 }, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity$initView$2;-><init>(Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;)V
    check-cast v4, Lcom/clj/fastble/callback/BleReadCallback;
  .line 71
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/clj/fastble/BleManager;->read(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;Ljava/lang/String;Lcom/clj/fastble/callback/BleReadCallback;)V
    return-void
.end method
