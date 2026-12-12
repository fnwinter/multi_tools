.class public final Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "BicycleDetailActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$DeviceAdapter;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000P\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0008\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001/B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0014\u001a\u00020\u0015H\u0002J\u0008\u0010\u0016\u001a\u00020\u0015H\u0016J\u0008\u0010\u0017\u001a\u00020\u0015H\u0016J\u0008\u0010\u0018\u001a\u00020\u0015H\u0016J\u0008\u0010\u0019\u001a\u00020\u0015H\u0002J\u0016\u0010 \u001a\u00020\u00152\u0006\u0010!\u001a\u00020\n2\u0006\u0010\"\u001a\u00020\nJ\u000e\u0010#\u001a\u00020\u00152\u0006\u0010$\u001a\u00020\u0006J\u0006\u0010%\u001a\u00020\u0015J\u0018\u0010&\u001a\u00020\u00152\u0006\u0010$\u001a\u00020\u00062\u0006\u0010'\u001a\u00020(H\u0002J\u0018\u0010)\u001a\u00020\u00152\u0006\u0010*\u001a\u00020\n2\u0006\u0010+\u001a\u00020\nH\u0002J\u0018\u0010,\u001a\u00020\u00152\u0006\u0010*\u001a\u00020\n2\u0006\u0010-\u001a\u00020\nH\u0002J\u0008\u0010.\u001a\u00020\u0015H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001c\u0010\r\u001a\u0010\u0012\u000c\u0012\n \u000f*\u0004\u0018\u00010\n0\n0\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0010\u001a\u0010\u0012\u000c\u0012\n \u000f*\u0004\u0018\u00010\n0\n0\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0011\u001a\u0010\u0012\u000c\u0012\n \u000f*\u0004\u0018\u00010\u00120\u00120\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0013\u001a\u0010\u0012\u000c\u0012\n \u000f*\u0004\u0018\u00010\n0\n0\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u001a\u001a\u00020\u001bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001c\u0010\u001d\"\u0004\u0008\u001e\u0010\u001f\u00a8\u00060"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;",
    "<init>",
    "()V",
    "deviceBean",
    "Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;",
    "deviceUpdateBean",
    "Lcom/ltwoo/estep/module/device/DeviceUpdateBean;",
    "defaultGear",
    "",
    "bikeGear",
    "",
    "requestBluetoothConnect",
    "Landroidx/activity/result/ActivityResultLauncher;",
    "kotlin.jvm.PlatformType",
    "requestBluetoothScan",
    "enableBluetooth",
    "Landroid/content/Intent;",
    "requestLocation",
    "searchDefaultGearDataAndConnectBle",
    "",
    "initData",
    "initView",
    "initListener",
    "getBikeList",
    "disConnectBleTime",
    "",
    "getDisConnectBleTime",
    "()J",
    "setDisConnectBleTime",
    "(J)V",
    "removeEquipment",
    "eId",
    "bicycleTagId",
    "connectDevice",
    "item",
    "showConnectFailDialog",
    "showDeviceUpdateDialog",
    "isForceUpdate",
    "",
    "getSoftRollVersion",
    "snNumber",
    "srVersion",
    "getSoftRollTwoVersion",
    "oldVersion",
    "hasBlePermission",
    "DeviceAdapter",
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

.field private bikeGear:I

.field private defaultGear:Ljava/lang/String;

.field private deviceBean:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;

.field private deviceUpdateBean:Lcom/ltwoo/estep/module/device/DeviceUpdateBean;

.field private disConnectBleTime:J

.field private final enableBluetooth:Landroidx/activity/result/ActivityResultLauncher;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/activity/result/ActivityResultLauncher<",
      "Landroid/content/Intent;",
      ">;"
    }
  .end annotation
.end field

.field private final requestBluetoothConnect:Landroidx/activity/result/ActivityResultLauncher;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/activity/result/ActivityResultLauncher<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private final requestBluetoothScan:Landroidx/activity/result/ActivityResultLauncher;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/activity/result/ActivityResultLauncher<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private final requestLocation:Landroidx/activity/result/ActivityResultLauncher;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/activity/result/ActivityResultLauncher<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method public static synthetic $r8$lambda$8dWl229eRoubtIMKOlSJJRtFFCQ(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/Boolean;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->requestBluetoothScan$lambda$1(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/Boolean;)V
    return-void
.end method

.method public static synthetic $r8$lambda$JlhNv\u002dRWXnp3ZmzrO6jRO5CI6CE(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Landroidx/activity/result/ActivityResult;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->enableBluetooth$lambda$2(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Landroidx/activity/result/ActivityResult;)V
    return-void
.end method

.method public static synthetic $r8$lambda$bHTau8nvhE7mrFWo\u002d3sUkP6Y9B4(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/Boolean;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->requestBluetoothConnect$lambda$0(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/Boolean;)V
    return-void
.end method

.method public static synthetic $r8$lambda$erM9tcY18pGPN0NrEfJbEgnvqPk(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/Boolean;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->requestLocation$lambda$3(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/Boolean;)V
    return-void
.end method

.method public static synthetic $r8$lambda$uKrt9XdoOY4Q_5Nd7eEQ0FArJ58(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->initListener$lambda$4(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 4
  .line 67
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 70
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->defaultGear:Ljava/lang/String;
  .line 76
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;
    invoke-direct { v0 }, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V
    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;
    new-instance v1, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)V
    invoke-virtual { p0, v0, v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;
    move-result-object v0
    const-string v1, "registerForActivityResult(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->requestBluetoothConnect:Landroidx/activity/result/ActivityResultLauncher;
  .line 86
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;
    invoke-direct { v0 }, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V
    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;
    new-instance v2, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$$ExternalSyntheticLambda1;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)V
    invoke-virtual { p0, v0, v2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;
    move-result-object v0
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->requestBluetoothScan:Landroidx/activity/result/ActivityResultLauncher;
  .line 100
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;
    invoke-direct { v0 }, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;-><init>()V
    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;
    new-instance v2, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$$ExternalSyntheticLambda2;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)V
    invoke-virtual { p0, v0, v2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;
    move-result-object v0
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->enableBluetooth:Landroidx/activity/result/ActivityResultLauncher;
  .line 124
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;
    invoke-direct { v0 }, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V
    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;
    new-instance v2, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$$ExternalSyntheticLambda3;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)V
    invoke-virtual { p0, v0, v2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;
    move-result-object v0
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->requestLocation:Landroidx/activity/result/ActivityResultLauncher;
    return-void
.end method

.method public final static synthetic access$getBikeGear$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)I
  .registers 1
  .line 67
    iget p0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->bikeGear:I
    return p0
.end method

.method public final static synthetic access$getBikeList(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)V
  .registers 1
  .line 67
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getBikeList()V
    return-void
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;
  .registers 1
  .line 67
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;
    return-object p0
.end method

.method public final static synthetic access$getDefaultGear$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)Ljava/lang/String;
  .registers 1
  .line 67
    iget-object p0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->defaultGear:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$getDeviceBean$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .registers 1
  .line 67
    iget-object p0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->deviceBean:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    return-object p0
.end method

.method public final static synthetic access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
  .registers 1
  .line 67
    iget-object p0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->deviceUpdateBean:Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    return-object p0
.end method

.method public final static synthetic access$getSoftRollTwoVersion(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 67
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getSoftRollTwoVersion(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$getSoftRollVersion(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 67
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getSoftRollVersion(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$hasBlePermission(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)V
  .registers 1
  .line 67
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->hasBlePermission()V
    return-void
.end method

.method public final static synthetic access$setBikeGear$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;I)V
  .registers 2
  .line 67
    iput p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->bikeGear:I
    return-void
.end method

.method public final static synthetic access$setDefaultGear$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/String;)V
  .registers 2
  .line 67
    iput-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->defaultGear:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setDeviceBean$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
  .registers 2
  .line 67
    iput-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->deviceBean:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    return-void
.end method

.method public final static synthetic access$setDeviceUpdateBean$p(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceUpdateBean;)V
  .registers 2
  .line 67
    iput-object p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->deviceUpdateBean:Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    return-void
.end method

.method public final static synthetic access$showDeviceUpdateDialog(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Z)V
  .registers 3
  .line 67
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->showDeviceUpdateDialog(Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Z)V
    return-void
.end method

.method private final static enableBluetooth$lambda$2(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Landroidx/activity/result/ActivityResult;)V
  .registers 3
  .line 101
    invoke-virtual { p1 }, Landroidx/activity/result/ActivityResult;->getResultCode()I
    move-result p1
    const/4 v0, -1
    if-ne p1, v0, :L3
  .line 102
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isAndroid12()Z
    move-result p1
    if-eqz p1, :L1
  .line 103
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    const-string v0, "android.permission.BLUETOOTH_SCAN"
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L0
  .line 105
    iget-object p0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->requestBluetoothScan:Landroidx/activity/result/ActivityResultLauncher;
    invoke-virtual { p0, v0 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L4
  :L0
  .line 107
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->searchDefaultGearDataAndConnectBle()V
    goto :L4
  :L1
  .line 110
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L2
  .line 111
    iget-object p0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->requestLocation:Landroidx/activity/result/ActivityResultLauncher;
    invoke-virtual { p0, v0 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L4
  :L2
  .line 113
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->searchDefaultGearDataAndConnectBle()V
    goto :L4
  :L3
  .line 117
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->enable_bluetooth_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L4
    return-void
.end method

.method private final getBikeList()V
  .registers 5
  .line 167
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
  .line 168
    new-array v1, v1, [Lkotlin/Pair;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getIntent()Landroid/content/Intent;
    move-result-object v2
    const-string v3, "bicycleId"
    invoke-virtual { v2, v3 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    const-string v3, "id"
    invoke-static { v3, v2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 0
    aput-object v2, v1, v3
  .line 167
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getBicycleTagById(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 170
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 171
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 172
    new-instance v1, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$getBikeList$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$getBikeList$1;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final getSoftRollTwoVersion(Ljava/lang/String;Ljava/lang/String;)V
  .registers 6
  .line 579
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
  .line 580
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "snNumber"
    invoke-static { v2, p1 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v2, 0
    aput-object p1, v1, v2
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object p1
  .line 579
    invoke-interface { v0, p1 }, Lcom/ltwoo/estep/api/ApiService;->getSoftRollTwoVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 582
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 583
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 584
    new-instance v0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$getSoftRollTwoVersion$1;
    invoke-direct { v0, p0, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$getSoftRollTwoVersion$1;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/String;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final getSoftRollVersion(Ljava/lang/String;Ljava/lang/String;)V
  .registers 6
  .line 541
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 2
  .line 542
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "snNumber"
    invoke-static { v2, p1 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v2, 0
    aput-object p1, v1, v2
    const-string p1, "srVersion"
    invoke-static { p1, p2 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v2, 1
    aput-object p1, v1, v2
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object p1
  .line 541
    invoke-interface { v0, p1 }, Lcom/ltwoo/estep/api/ApiService;->getSoftRollVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 544
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 545
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 546
    new-instance v0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$getSoftRollVersion$1;
    invoke-direct { v0, p0, p2 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$getSoftRollVersion$1;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/String;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final hasBlePermission()V
  .registers 4
  .line 615
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    invoke-static { v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLocServiceEnable(Landroid/content/Context;)Z
    move-result v1
    if-eqz v1, :L2
  .line 617
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isAndroid12()Z
    move-result v1
    const-string v2, "android.bluetooth.adapter.action.REQUEST_ENABLE"
    if-eqz v1, :L1
  .line 619
    const-string v1, "android.permission.BLUETOOTH_CONNECT"
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
  .line 621
    iget-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->enableBluetooth:Landroidx/activity/result/ActivityResultLauncher;
    new-instance v1, Landroid/content/Intent;
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L3
  :L0
  .line 624
    iget-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->requestBluetoothConnect:Landroidx/activity/result/ActivityResultLauncher;
    invoke-virtual { v0, v1 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L3
  :L1
  .line 628
    iget-object v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->enableBluetooth:Landroidx/activity/result/ActivityResultLauncher;
    new-instance v1, Landroid/content/Intent;
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L3
  :L2
  .line 631
    sget v1, Lcom/ltwoo/estep/R$string;->open_the_location_service:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "getString(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L3
    return-void
.end method

.method private final static initListener$lambda$4(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Landroid/view/View;)V
  .registers 2
  .line 159
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->finish()V
    return-void
.end method

.method private final static requestBluetoothConnect$lambda$0(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/Boolean;)V
  .registers 3
  .line 77
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L0
  .line 79
    iget-object p0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->enableBluetooth:Landroidx/activity/result/ActivityResultLauncher;
    new-instance p1, Landroid/content/Intent;
    const-string v0, "android.bluetooth.adapter.action.REQUEST_ENABLE"
    invoke-direct { p1, v0 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, p1 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L1
  :L0
  .line 81
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->android_12_ble_permission_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L1
    return-void
.end method

.method private final static requestBluetoothScan$lambda$1(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/Boolean;)V
  .registers 3
  .line 87
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L1
  .line 89
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L0
  .line 90
    iget-object p0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->requestLocation:Landroidx/activity/result/ActivityResultLauncher;
    invoke-virtual { p0, v0 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L2
  :L0
  .line 92
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->searchDefaultGearDataAndConnectBle()V
    goto :L2
  :L1
  .line 95
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->android_12_ble_permission_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L2
    return-void
.end method

.method private final static requestLocation$lambda$3(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Ljava/lang/Boolean;)V
  .registers 3
  .line 125
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L0
  .line 126
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->searchDefaultGearDataAndConnectBle()V
    goto :L1
  :L0
  .line 128
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->opening_location_permission:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  :L1
    return-void
.end method

.method private final searchDefaultGearDataAndConnectBle()V
  .registers 3
  .line 134
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getMAppDatabase()Lcom/ltwoo/estep/db/AppDatabase;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/ltwoo/estep/db/AppDatabase;->gearDataDao()Lcom/ltwoo/estep/db/GearDataDao;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  .line 135
    iget-object v1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->deviceBean:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    if-nez v1, :L0
    const-string v1, "deviceBean"
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v1, 0
  :L0
    iget v1, v1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->dmId:I
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/db/GearDataDao;->searchGearFromId(I)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
  .line 136
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
  .line 137
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
  .line 138
    new-instance v1, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$searchDefaultGearDataAndConnectBle$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$searchDefaultGearDataAndConnectBle$1;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/functions/Consumer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;
    return-void
.end method

.method private final showDeviceUpdateDialog(Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Z)V
  .registers 6
  .line 484
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 485
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 486
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_device_update_msg:I
    new-instance v2, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1;
    invoke-direct { v2, p2, p0, p1, v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showDeviceUpdateDialog$1;-><init>(ZLcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 534
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public final connectDevice(Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
  .registers 7
    const-string v0, "item"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 318
    new-instance v0, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;
    invoke-direct { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;-><init>()V
    const/4 v1, 1
  .line 319
    new-array v2, v1, [Ljava/util/UUID;
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
    const/4 v4, 0
    aput-object v3, v2, v4
    invoke-virtual { v0, v2 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;->setServiceUuids([Ljava/util/UUID;)Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;
    move-result-object v0
  .line 320
    new-array v1, v1, [Ljava/lang/String;
    iget-object v2, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    aput-object v2, v1, v4
    invoke-virtual { v0, v4, v1 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;->setDeviceName(Z[Ljava/lang/String;)Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;
    move-result-object v0
    const-wide/16 v1, 10000
  .line 321
    invoke-virtual { v0, v1, v2 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;->setScanTimeOut(J)Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;
    move-result-object v0
  .line 322
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;->build()Lcom/clj/fastble/scan/BleScanRuleConfig;
    move-result-object v0
  .line 324
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v1
    invoke-virtual { v1, v0 }, Lcom/clj/fastble/BleManager;->initScanRule(Lcom/clj/fastble/scan/BleScanRuleConfig;)V
  .line 325
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;
    invoke-direct { v1, p0, p1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$connectDevice$1;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
    check-cast v1, Lcom/clj/fastble/callback/BleScanAndConnectCallback;
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->scanAndConnect(Lcom/clj/fastble/callback/BleScanAndConnectCallback;)V
    return-void
.end method

.method public final getDisConnectBleTime()J
  .registers 3
  .line 191
    iget-wide v0, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->disConnectBleTime:J
    return-wide v0
.end method

.method public initData()V
  .registers 4
  .line 151
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string v2, "title"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 159
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActBicycleDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 1
  .line 155
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getBikeList()V
    return-void
.end method

.method public final removeEquipment(Ljava/lang/String;Ljava/lang/String;)V
  .registers 7
    const-string v0, "eId"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v1, "bicycleTagId"
    invoke-static { p2, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 278
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2 }, Ljava/util/HashMap;-><init>()V
  .line 279
    move-object v3, v2
    check-cast v3, Ljava/util/Map;
    invoke-interface { v3, v0, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 280
    invoke-interface { v3, v1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 281
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-interface { p1, v2 }, Lcom/ltwoo/estep/api/ApiService;->removeEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 282
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 283
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 284
    new-instance p2, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$removeEquipment$1;
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$removeEquipment$1;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;)V
    check-cast p2, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final setDisConnectBleTime(J)V
  .registers 3
  .line 191
    iput-wide p1, p0, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->disConnectBleTime:J
    return-void
.end method

.method public final showConnectFailDialog()V
  .registers 4
  .line 461
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 462
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 463
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip_2:I
    new-instance v2, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showConnectFailDialog$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity$showConnectFailDialog$1;-><init>(Lcom/ltwoo/estep/module/bicycle/BicycleDetailActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 476
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method
