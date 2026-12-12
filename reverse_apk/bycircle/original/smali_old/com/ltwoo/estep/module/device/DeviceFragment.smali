.class public final Lcom/ltwoo/estep/module/device/DeviceFragment;
.super Lcom/ltwoo/estep/base/BaseBindingFragment;
.source "DeviceFragment.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;,
    Lcom/ltwoo/estep/module/device/DeviceFragment$WhenMappings;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingFragment<",
    "Lcom/ltwoo/estep/databinding/FragDeviceBinding;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nDeviceFragment.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DeviceFragment.kt\ncom/ltwoo/estep/module/device/DeviceFragment\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,804:1\n1863#2,2:805\n*S KotlinDebug\n*F\n+ 1 DeviceFragment.kt\ncom/ltwoo/estep/module/device/DeviceFragment\n*L\n298#1:805,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000l\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\n\u0002\u0010\u000b\n\u0002\u0008\u0008\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u0001?B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0017\u001a\u00020\u0018H\u0002J\u0010\u0010\u001f\u001a\u00020\u00182\u0006\u0010 \u001a\u00020!H\u0007J\u0008\u0010\"\u001a\u00020\u0018H\u0002J\u0008\u0010#\u001a\u00020\u0018H\u0016J\u0008\u0010$\u001a\u00020\u0018H\u0016J\u0008\u0010%\u001a\u00020\u0018H\u0002J\u0008\u0010&\u001a\u00020\u0018H\u0016J\u0008\u0010'\u001a\u00020\u0018H\u0016J\u001a\u0010(\u001a\u00020\u00022\u0006\u0010)\u001a\u00020*2\u0008\u0010+\u001a\u0004\u0018\u00010,H\u0014J\u0008\u0010-\u001a\u00020\u0018H\u0016J\u000e\u0010.\u001a\u00020\u00182\u0006\u0010/\u001a\u00020\u0006J\u0016\u00100\u001a\u00020\u00182\u0006\u00101\u001a\u00020\u00062\u0006\u00102\u001a\u00020\u0006J\u000e\u00103\u001a\u00020\u00182\u0006\u00104\u001a\u00020\u0008J\u0006\u00105\u001a\u00020\u0018J\u0018\u00106\u001a\u00020\u00182\u0006\u00104\u001a\u00020\u00082\u0006\u00107\u001a\u000208H\u0002J\u0018\u00109\u001a\u00020\u00182\u0006\u0010:\u001a\u00020\u00062\u0006\u0010;\u001a\u00020\u0006H\u0002J\u0018\u0010<\u001a\u00020\u00182\u0006\u0010:\u001a\u00020\u00062\u0006\u0010=\u001a\u00020\u0006H\u0002J\u0008\u0010>\u001a\u00020\u0018H\u0002R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u0010\u000e\u001a\u00060\u000fR\u00020\u0000X\u0082.\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0010\u001a\u0010\u0012\u000c\u0012\n \u0012*\u0004\u0018\u00010\u00060\u00060\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0013\u001a\u0010\u0012\u000c\u0012\n \u0012*\u0004\u0018\u00010\u00060\u00060\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0014\u001a\u0010\u0012\u000c\u0012\n \u0012*\u0004\u0018\u00010\u00150\u00150\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001c\u0010\u0016\u001a\u0010\u0012\u000c\u0012\n \u0012*\u0004\u0018\u00010\u00060\u00060\u0011X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0019\u001a\u00020\u001aX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001b\u0010\u001c\"\u0004\u0008\u001d\u0010\u001e\u00a8\u0006@"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/DeviceFragment;",
    "Lcom/ltwoo/estep/base/BaseBindingFragment;",
    "Lcom/ltwoo/estep/databinding/FragDeviceBinding;",
    "<init>",
    "()V",
    "dbcId",
    "",
    "deviceBean",
    "Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;",
    "deviceUpdateBean",
    "Lcom/ltwoo/estep/module/device/DeviceUpdateBean;",
    "defaultGear",
    "bikeGear",
    "",
    "equipmentAdapter",
    "Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;",
    "requestBluetoothConnect",
    "Landroidx/activity/result/ActivityResultLauncher;",
    "kotlin.jvm.PlatformType",
    "requestBluetoothScan",
    "enableBluetooth",
    "Landroid/content/Intent;",
    "requestLocation",
    "searchDefaultGearDataAndConnectBle",
    "",
    "disConnectBleTime",
    "",
    "getDisConnectBleTime",
    "()J",
    "setDisConnectBleTime",
    "(J)V",
    "disConnectBleTimeEvent",
    "event",
    "Lcom/ltwoo/estep/module/device/detail_2601/event/DisConnectBleTimeEvent;",
    "getEquipmentList",
    "initView",
    "onStart",
    "clearAdapter",
    "onDestroy",
    "lazyLoad",
    "onCreateViewBinding",
    "inflater",
    "Landroid/view/LayoutInflater;",
    "parent",
    "Landroid/view/ViewGroup;",
    "initListener",
    "relieveEquipment",
    "sn",
    "customEquipmentName",
    "name",
    "id",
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

.field private dbcId:Ljava/lang/String;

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

.field private equipmentAdapter:Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;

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

.method public static synthetic $r8$lambda$E059RJUg4O0T3W_SI95OwuMj\u002d5s(Lcom/ltwoo/estep/module/device/DeviceFragment;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->initListener$lambda$10(Lcom/ltwoo/estep/module/device/DeviceFragment;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
    return-void
.end method

.method public static synthetic $r8$lambda$EoXXDdsclL7eFykOeD85EbYmYJ4(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->onStart$lambda$7(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
    return-void
.end method

.method public static synthetic $r8$lambda$I0WSMcv5LualBtR5oBWc0opXt8E(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/Boolean;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requestBluetoothScan$lambda$1(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/Boolean;)V
    return-void
.end method

.method public static synthetic $r8$lambda$JPGCiglg7\u002dHkKpMq4XmBYK1Bg9U(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroidx/activity/result/ActivityResult;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->enableBluetooth$lambda$2(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroidx/activity/result/ActivityResult;)V
    return-void
.end method

.method public static synthetic $r8$lambda$MWcYlMRzSyOk79H2NEmYThSghL0(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/Boolean;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requestLocation$lambda$3(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/Boolean;)V
    return-void
.end method

.method public static synthetic $r8$lambda$PN0EZeUMZwKj8WY7jwgUHleIUEM(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->initListener$lambda$9(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$XAO3HLtUntGngsbeUSBmkOw5nlk(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->onStart$lambda$7$lambda$4(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$cXdZ78NvyvNIorMHj4D3GYGvnWA(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/Boolean;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requestBluetoothConnect$lambda$0(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/Boolean;)V
    return-void
.end method

.method public static synthetic $r8$lambda$uXL9nrQT5vHRGHr_OUVPQx_y9Zg(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->onStart$lambda$7$lambda$6(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$wksePogUFX4HWIqIkyq86HSqiqo(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->onStart$lambda$7$lambda$5(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 4
  .line 74
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;-><init>()V
  .line 76
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->dbcId:Ljava/lang/String;
  .line 79
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->defaultGear:Ljava/lang/String;
  .line 85
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;
    invoke-direct { v0 }, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V
    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;
    new-instance v1, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda6;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda6;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
    invoke-virtual { p0, v0, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;
    move-result-object v0
    const-string v1, "registerForActivityResult(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->requestBluetoothConnect:Landroidx/activity/result/ActivityResultLauncher;
  .line 95
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;
    invoke-direct { v0 }, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V
    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;
    new-instance v2, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda7;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda7;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
    invoke-virtual { p0, v0, v2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;
    move-result-object v0
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->requestBluetoothScan:Landroidx/activity/result/ActivityResultLauncher;
  .line 109
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;
    invoke-direct { v0 }, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;-><init>()V
    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;
    new-instance v2, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda8;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda8;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
    invoke-virtual { p0, v0, v2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;
    move-result-object v0
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->enableBluetooth:Landroidx/activity/result/ActivityResultLauncher;
  .line 133
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;
    invoke-direct { v0 }, Landroidx/activity/result/contract/ActivityResultContracts$RequestPermission;-><init>()V
    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;
    new-instance v2, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda9;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda9;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
    invoke-virtual { p0, v0, v2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;
    move-result-object v0
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->requestLocation:Landroidx/activity/result/ActivityResultLauncher;
    return-void
.end method

.method public final static synthetic access$clearAdapter(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
  .registers 1
  .line 74
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->clearAdapter()V
    return-void
.end method

.method public final static synthetic access$getBikeGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)I
  .registers 1
  .line 74
    iget p0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->bikeGear:I
    return p0
.end method

.method public final static synthetic access$getDbcId$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Ljava/lang/String;
  .registers 1
  .line 74
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->dbcId:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$getDefaultGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Ljava/lang/String;
  .registers 1
  .line 74
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->defaultGear:Ljava/lang/String;
    return-object p0
.end method

.method public final static synthetic access$getDeviceBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .registers 1
  .line 74
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->deviceBean:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    return-object p0
.end method

.method public final static synthetic access$getDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
  .registers 1
  .line 74
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->deviceUpdateBean:Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    return-object p0
.end method

.method public final static synthetic access$getEquipmentAdapter$p(Lcom/ltwoo/estep/module/device/DeviceFragment;)Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;
  .registers 1
  .line 74
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->equipmentAdapter:Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;
    return-object p0
.end method

.method public final static synthetic access$getEquipmentList(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
  .registers 1
  .line 74
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getEquipmentList()V
    return-void
.end method

.method public final static synthetic access$getSoftRollTwoVersion(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 74
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getSoftRollTwoVersion(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$getSoftRollVersion(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 74
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getSoftRollVersion(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$hasBlePermission(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
  .registers 1
  .line 74
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->hasBlePermission()V
    return-void
.end method

.method public final static synthetic access$setBikeGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment;I)V
  .registers 2
  .line 74
    iput p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->bikeGear:I
    return-void
.end method

.method public final static synthetic access$setDefaultGear$p(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/String;)V
  .registers 2
  .line 74
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->defaultGear:Ljava/lang/String;
    return-void
.end method

.method public final static synthetic access$setDeviceBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
  .registers 2
  .line 74
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->deviceBean:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    return-void
.end method

.method public final static synthetic access$setDeviceUpdateBean$p(Lcom/ltwoo/estep/module/device/DeviceFragment;Lcom/ltwoo/estep/module/device/DeviceUpdateBean;)V
  .registers 2
  .line 74
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->deviceUpdateBean:Lcom/ltwoo/estep/module/device/DeviceUpdateBean;
    return-void
.end method

.method public final static synthetic access$showDeviceUpdateDialog(Lcom/ltwoo/estep/module/device/DeviceFragment;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Z)V
  .registers 3
  .line 74
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->showDeviceUpdateDialog(Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Z)V
    return-void
.end method

.method private final clearAdapter()V
  .registers 3
  .line 278
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->equipmentAdapter:Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;
    if-nez v0, :L0
    const-string v0, "equipmentAdapter"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
  :L0
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    check-cast v1, Ljava/util/List;
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;->submitList(Ljava/util/List;)V
    return-void
.end method

.method private final static enableBluetooth$lambda$2(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroidx/activity/result/ActivityResult;)V
  .registers 3
  .line 110
    invoke-virtual { p1 }, Landroidx/activity/result/ActivityResult;->getResultCode()I
    move-result p1
    const/4 v0, -1
    if-ne p1, v0, :L3
  .line 111
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isAndroid12()Z
    move-result p1
    const-string v0, "requireContext(...)"
    if-eqz p1, :L1
  .line 112
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object p1
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "android.permission.BLUETOOTH_SCAN"
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L0
  .line 114
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->requestBluetoothScan:Landroidx/activity/result/ActivityResultLauncher;
    invoke-virtual { p0, v0 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L4
  :L0
  .line 116
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->searchDefaultGearDataAndConnectBle()V
    goto :L4
  :L1
  .line 119
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object p1
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L2
  .line 120
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->requestLocation:Landroidx/activity/result/ActivityResultLauncher;
    invoke-virtual { p0, v0 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L4
  :L2
  .line 122
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->searchDefaultGearDataAndConnectBle()V
    goto :L4
  :L3
  .line 126
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/Fragment;
    sget v0, Lcom/ltwoo/estep/R$string;->enable_bluetooth_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  :L4
    return-void
.end method

.method private final getEquipmentList()V
  .registers 4
  .line 169
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getEquipmentList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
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
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    new-instance v2, Lcom/ltwoo/estep/module/device/DeviceFragment$getEquipmentList$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment$getEquipmentList$1;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/content/Context;)V
    check-cast v2, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final getSoftRollTwoVersion(Ljava/lang/String;Ljava/lang/String;)V
  .registers 6
  .line 749
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
  .line 750
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "snNumber"
    invoke-static { v2, p1 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object p1
    const/4 v2, 0
    aput-object p1, v1, v2
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object p1
  .line 749
    invoke-interface { v0, p1 }, Lcom/ltwoo/estep/api/ApiService;->getSoftRollTwoVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 752
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 753
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 754
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/device/DeviceFragment$getSoftRollTwoVersion$1;
    invoke-direct { v1, p0, p2, v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$getSoftRollTwoVersion$1;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/String;Landroid/content/Context;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final getSoftRollVersion(Ljava/lang/String;Ljava/lang/String;)V
  .registers 6
  .line 712
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 2
  .line 713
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
  .line 712
    invoke-interface { v0, p1 }, Lcom/ltwoo/estep/api/ApiService;->getSoftRollVersion(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 715
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 716
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 717
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/device/DeviceFragment$getSoftRollVersion$1;
    invoke-direct { v1, p0, p2, v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$getSoftRollVersion$1;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/String;Landroid/content/Context;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final hasBlePermission()V
  .registers 4
  .line 784
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "requireContext(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLocServiceEnable(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :L2
  .line 786
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isAndroid12()Z
    move-result v0
    const-string v2, "android.bluetooth.adapter.action.REQUEST_ENABLE"
    if-eqz v0, :L1
  .line 788
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v1, "android.permission.BLUETOOTH_CONNECT"
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
  .line 790
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->enableBluetooth:Landroidx/activity/result/ActivityResultLauncher;
    new-instance v1, Landroid/content/Intent;
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L3
  :L0
  .line 793
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->requestBluetoothConnect:Landroidx/activity/result/ActivityResultLauncher;
    invoke-virtual { v0, v1 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L3
  :L1
  .line 797
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->enableBluetooth:Landroidx/activity/result/ActivityResultLauncher;
    new-instance v1, Landroid/content/Intent;
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L3
  :L2
  .line 800
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/Fragment;
    sget v1, Lcom/ltwoo/estep/R$string;->open_the_location_service:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getString(I)Ljava/lang/String;
    move-result-object v1
    const-string v2, "getString(...)"
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  :L3
    return-void
.end method

.method private final static initListener$lambda$10(Lcom/ltwoo/estep/module/device/DeviceFragment;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 3
    const-string v0, "it"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 306
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L0
  .line 307
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->fragDeviceCl:Landroidx/constraintlayout/widget/ConstraintLayout;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setBackgroundResource(I)V
  .line 308
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    invoke-static { p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->tvUnLogin:Landroid/widget/TextView;
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setVisibility(I)V
  :L0
  .line 310
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getEquipmentList()V
    return-void
.end method

.method private final static initListener$lambda$9(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/view/View;)V
  .registers 6
  .line 297
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
  .line 298
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->equipmentAdapter:Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;
    if-nez v0, :L0
    const-string v0, "equipmentAdapter"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
  :L0
    invoke-virtual { v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;->getItems()Ljava/util/List;
    move-result-object v0
    check-cast v0, Ljava/lang/Iterable;
  .line 805
    invoke-interface { v0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
  .line 299
    new-instance v2, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;
    iget-object v3, v1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    iget-object v1, v1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->remarks:Ljava/lang/String;
    invoke-direct { v2, v3, v1 }, Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v2 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
  .line 301
    new-instance v0, Landroid/content/Intent;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    const-class v2, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-direct { v0, v1, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 302
    const-string v1, "bindDeviceList"
    invoke-virtual { v0, v1, p1 }, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;
    move-result-object p1
  .line 301
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static onStart$lambda$7(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
  .registers 8
  .line 214
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    const-string v1, "onStart"
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 215
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->isAdded()Z
    move-result v0
    if-eqz v0, :L4
  .line 216
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/ble/BleTool;->setMBleDevice(Lcom/clj/fastble/data/BleDevice;)V
  .line 217
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/module/device/DeviceFragment$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { v0 }, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ordinal()I
    move-result v0
    aget v0, v1, v0
    const/4 v1, 1
    const-string v2, ""
    const-string v3, "avatar"
    const-wide/16 v4, 1000
    const/4 v6, 0
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 3
    if-eq v0, v1, :L1
    const/4 v1, 4
    if-ne v0, v1, :L0
  .line 261
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->clearAdapter()V
  .line 262
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->tvUnLogin:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 263
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->tvUnLogin:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->offline:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 264
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/Fragment;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 265
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_logo:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 266
    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;
    invoke-direct { v1 }, Lcom/bumptech/glide/request/RequestOptions;-><init>()V
    invoke-virtual { v1 }, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 267
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->ivUserImg:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 269
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->fragDeviceCl:Landroidx/constraintlayout/widget/ConstraintLayout;
    sget v0, Lcom/ltwoo/estep/R$drawable;->none_device_bg:I
    invoke-virtual { p0, v0 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setBackgroundResource(I)V
    goto/16 :L4
  :L0
  .line 217
    new-instance p0, Lkotlin/NoWhenBranchMatchedException;
    invoke-direct { p0 }, Lkotlin/NoWhenBranchMatchedException;-><init>()V
    throw p0
  :L1
  .line 246
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->clearAdapter()V
  .line 247
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->tvUnLogin:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 248
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->tvUnLogin:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->offline:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 249
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/Fragment;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 250
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    invoke-virtual { v1, v3, v2 }, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 251
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_logo:I
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/RequestBuilder;
  .line 252
    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;
    invoke-direct { v1 }, Lcom/bumptech/glide/request/RequestOptions;-><init>()V
    invoke-virtual { v1 }, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 253
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->ivUserImg:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 254
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->llUnLogin:Landroid/widget/LinearLayout;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
    invoke-static { v0, v4, v5, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 257
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->fragDeviceCl:Landroidx/constraintlayout/widget/ConstraintLayout;
    sget v0, Lcom/ltwoo/estep/R$drawable;->none_device_bg:I
    invoke-virtual { p0, v0 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setBackgroundResource(I)V
    goto/16 :L4
  :L2
  .line 233
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->tvUnLogin:Landroid/widget/TextView;
    invoke-virtual { v0, v6 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 234
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->clearAdapter()V
  .line 235
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/Fragment;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 236
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_logo:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Integer;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 237
    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;
    invoke-direct { v1 }, Lcom/bumptech/glide/request/RequestOptions;-><init>()V
    invoke-virtual { v1 }, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 238
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->ivUserImg:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 239
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->llUnLogin:Landroid/widget/LinearLayout;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
    invoke-static { v0, v4, v5, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 242
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    invoke-static { p0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->fragDeviceCl:Landroidx/constraintlayout/widget/ConstraintLayout;
    sget v0, Lcom/ltwoo/estep/R$drawable;->none_device_bg:I
    invoke-virtual { p0, v0 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setBackgroundResource(I)V
    goto :L4
  :L3
  .line 219
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->tvUnLogin:Landroid/widget/TextView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setVisibility(I)V
  .line 220
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->fragDeviceCl:Landroidx/constraintlayout/widget/ConstraintLayout;
    invoke-virtual { v0, v6 }, Landroidx/constraintlayout/widget/ConstraintLayout;->setBackgroundResource(I)V
  .line 221
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getEquipmentList()V
  .line 222
    move-object v0, p0
    check-cast v0, Landroidx/fragment/app/Fragment;
    invoke-static { v0 }, Lcom/bumptech/glide/Glide;->with(Landroidx/fragment/app/Fragment;)Lcom/bumptech/glide/RequestManager;
    move-result-object v0
  .line 223
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v1
    invoke-virtual { v1, v3, v2 }, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getNetImg(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 224
    new-instance v1, Lcom/bumptech/glide/request/RequestOptions;
    invoke-direct { v1 }, Lcom/bumptech/glide/request/RequestOptions;-><init>()V
    invoke-virtual { v1 }, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object v0
  .line 225
    sget v1, Lcom/ltwoo/estep/R$drawable;->ic_logo:I
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/RequestBuilder;
  .line 226
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->ivUserImg:Landroid/widget/ImageView;
    invoke-virtual { v0, v1 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  .line 227
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->llUnLogin:Landroid/widget/LinearLayout;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
    invoke-static { v0, v4, v5, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  :L4
    return-void
.end method

.method private final static onStart$lambda$7$lambda$4(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/view/View;)V
  .registers 4
  .line 228
    new-instance p1, Landroid/content/Intent;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    const-class v1, Lcom/ltwoo/estep/module/mine/MineActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static onStart$lambda$7$lambda$5(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/view/View;)V
  .registers 4
  .line 240
    new-instance p1, Landroid/content/Intent;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    const-class v1, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static onStart$lambda$7$lambda$6(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/view/View;)V
  .registers 4
  .line 255
    new-instance p1, Landroid/content/Intent;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    const-class v1, Lcom/ltwoo/estep/module/mine/MineActivity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static requestBluetoothConnect$lambda$0(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/Boolean;)V
  .registers 3
  .line 86
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L0
  .line 88
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->enableBluetooth:Landroidx/activity/result/ActivityResultLauncher;
    new-instance p1, Landroid/content/Intent;
    const-string v0, "android.bluetooth.adapter.action.REQUEST_ENABLE"
    invoke-direct { p1, v0 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, p1 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L1
  :L0
  .line 90
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/Fragment;
    sget v0, Lcom/ltwoo/estep/R$string;->android_12_ble_permission_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  :L1
    return-void
.end method

.method private final static requestBluetoothScan$lambda$1(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/Boolean;)V
  .registers 3
  .line 96
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L1
  .line 98
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object p1
    const-string v0, "requireContext(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "android.permission.ACCESS_FINE_LOCATION"
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->hasPermission(Landroid/content/Context;Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L0
  .line 99
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->requestLocation:Landroidx/activity/result/ActivityResultLauncher;
    invoke-virtual { p0, v0 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L2
  :L0
  .line 101
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->searchDefaultGearDataAndConnectBle()V
    goto :L2
  :L1
  .line 104
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/Fragment;
    sget v0, Lcom/ltwoo/estep/R$string;->android_12_ble_permission_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  :L2
    return-void
.end method

.method private final static requestLocation$lambda$3(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/lang/Boolean;)V
  .registers 3
  .line 134
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L0
  .line 135
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->searchDefaultGearDataAndConnectBle()V
    goto :L1
  :L0
  .line 137
    move-object p1, p0
    check-cast p1, Landroidx/fragment/app/Fragment;
    sget v0, Lcom/ltwoo/estep/R$string;->opening_location_permission:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getString(I)Ljava/lang/String;
    move-result-object p0
    const-string v0, "getString(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroidx/fragment/app/Fragment;Ljava/lang/String;)V
  :L1
    return-void
.end method

.method private final searchDefaultGearDataAndConnectBle()V
  .registers 3
  .line 143
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getMAppDatabase()Lcom/ltwoo/estep/db/AppDatabase;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/ltwoo/estep/db/AppDatabase;->gearDataDao()Lcom/ltwoo/estep/db/GearDataDao;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  .line 144
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->deviceBean:Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;
    if-nez v1, :L0
    const-string v1, "deviceBean"
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v1, 0
  :L0
    iget v1, v1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->dmId:I
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/db/GearDataDao;->searchGearFromId(I)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
  .line 145
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
  .line 146
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Flowable;
    move-result-object v0
  .line 147
    new-instance v1, Lcom/ltwoo/estep/module/device/DeviceFragment$searchDefaultGearDataAndConnectBle$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$searchDefaultGearDataAndConnectBle$1;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
    check-cast v1, Lio/reactivex/rxjava3/functions/Consumer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Flowable;->subscribe(Lio/reactivex/rxjava3/functions/Consumer;)Lio/reactivex/rxjava3/disposables/Disposable;
    return-void
.end method

.method private final showDeviceUpdateDialog(Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;Z)V
  .registers 6
  .line 676
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 677
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 678
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_device_update_msg:I
    new-instance v2, Lcom/ltwoo/estep/module/device/DeviceFragment$showDeviceUpdateDialog$1;
    invoke-direct { v2, p2, p0, p1, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment$showDeviceUpdateDialog$1;-><init>(ZLcom/ltwoo/estep/module/device/DeviceFragment;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 705
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method public final connectDevice(Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
  .registers 7
    const-string v0, "item"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 501
    new-instance v0, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;
    invoke-direct { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;-><init>()V
    const/4 v1, 1
  .line 502
    new-array v2, v1, [Ljava/util/UUID;
    sget-object v3, Lcom/ltwoo/estep/ble/BleDefinedUUIDs$Service;->NORDIC_UART:Ljava/util/UUID;
    const/4 v4, 0
    aput-object v3, v2, v4
    invoke-virtual { v0, v2 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;->setServiceUuids([Ljava/util/UUID;)Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;
    move-result-object v0
  .line 503
    new-array v1, v1, [Ljava/lang/String;
    iget-object v2, p1, Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;->snNumber:Ljava/lang/String;
    aput-object v2, v1, v4
    invoke-virtual { v0, v4, v1 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;->setDeviceName(Z[Ljava/lang/String;)Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;
    move-result-object v0
    const-wide/16 v1, 10000
  .line 504
    invoke-virtual { v0, v1, v2 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;->setScanTimeOut(J)Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;
    move-result-object v0
  .line 505
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;->build()Lcom/clj/fastble/scan/BleScanRuleConfig;
    move-result-object v0
  .line 507
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v1
    invoke-virtual { v1, v0 }, Lcom/clj/fastble/BleManager;->initScanRule(Lcom/clj/fastble/scan/BleScanRuleConfig;)V
  .line 508
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;
    invoke-direct { v1, p0, p1 }, Lcom/ltwoo/estep/module/device/DeviceFragment$connectDevice$1;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;Lcom/ltwoo/estep/module/device/DeviceListBean$DataBean;)V
    check-cast v1, Lcom/clj/fastble/callback/BleScanAndConnectCallback;
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->scanAndConnect(Lcom/clj/fastble/callback/BleScanAndConnectCallback;)V
    return-void
.end method

.method public final customEquipmentName(Ljava/lang/String;Ljava/lang/String;)V
  .registers 7
    const-string v0, "name"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "id"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 464
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
  .line 465
    move-object v2, v1
    check-cast v2, Ljava/util/Map;
    const-string v3, "remarks"
    invoke-interface { v2, v3, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 466
    invoke-interface { v2, v0, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 467
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-interface { p1, v1 }, Lcom/ltwoo/estep/api/ApiService;->customEquipmentName(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 468
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 469
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 470
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object p2
    new-instance v0, Lcom/ltwoo/estep/module/device/DeviceFragment$customEquipmentName$1;
    invoke-direct { v0, p0, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment$customEquipmentName$1;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/content/Context;)V
    check-cast v0, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final disConnectBleTimeEvent(Lcom/ltwoo/estep/module/device/detail_2601/event/DisConnectBleTimeEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 4
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 165
    iget-wide v0, p1, Lcom/ltwoo/estep/module/device/detail_2601/event/DisConnectBleTimeEvent;->time:J
    iput-wide v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->disConnectBleTime:J
    return-void
.end method

.method public final getDisConnectBleTime()J
  .registers 3
  .line 161
    iget-wide v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->disConnectBleTime:J
    return-wide v0
.end method

.method public initListener()V
  .registers 5
  .line 296
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->ivAddDevice:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
    const-wide/16 v2, 200
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 305
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->refreshLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda4;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda4;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setOnRefreshListener(Lcom/scwang/smart/refresh/layout/listener/OnRefreshListener;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
.end method

.method public initView()V
  .registers 5
  .line 199
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 200
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->include9:Lcom/ltwoo/estep/databinding/MainTopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/MainTopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->my_devices_list:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 201
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->rvDevice:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 202
    new-instance v0, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    check-cast v1, Ljava/util/List;
    invoke-direct { v0, p0, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;Ljava/util/List;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->equipmentAdapter:Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;
  .line 203
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->rvDevice:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->equipmentAdapter:Lcom/ltwoo/estep/module/device/DeviceFragment$DeviceAdapter;
    if-nez v1, :L0
    const-string v1, "equipmentAdapter"
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v1, 0
  :L0
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 204
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->refreshLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setEnableLoadMore(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .line 205
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    const-string v2, "token"
    const-string v3, ""
    invoke-virtual { v0, v2, v3 }, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 206
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    check-cast v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->refreshLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setEnableRefresh(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  :L1
    return-void
.end method

.method public lazyLoad()V
  .registers 1
    return-void
.end method

.method public bridge synthetic onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Landroidx/viewbinding/ViewBinding;
  .registers 3
  .line 74
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    move-result-object p1
    check-cast p1, Landroidx/viewbinding/ViewBinding;
    return-object p1
.end method

.method protected onCreateViewBinding(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;)Lcom/ltwoo/estep/databinding/FragDeviceBinding;
  .registers 4
    const-string v0, "inflater"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
  .line 292
    invoke-static { p1, p2, v0 }, Lcom/ltwoo/estep/databinding/FragDeviceBinding;->inflate(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Z)Lcom/ltwoo/estep/databinding/FragDeviceBinding;
    move-result-object p1
    const-string p2, "inflate(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object p1
.end method

.method public onDestroy()V
  .registers 2
  .line 281
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->onDestroy()V
  .line 282
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
    return-void
.end method

.method public onStart()V
  .registers 4
  .line 211
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingFragment;->onStart()V
  .line 213
    new-instance v0, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda5;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$$ExternalSyntheticLambda5;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;)V
    const-wide/16 v1, 500
    invoke-static { v0, v1, v2 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
.end method

.method public final relieveEquipment(Ljava/lang/String;)V
  .registers 5
    const-string v0, "sn"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 426
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 427
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    const-string v2, "snNumber"
    invoke-interface { v1, v2, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 428
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/api/ApiService;->relieveEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 429
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 430
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 431
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/device/DeviceFragment$relieveEquipment$1;
    invoke-direct { v1, p0, v0 }, Lcom/ltwoo/estep/module/device/DeviceFragment$relieveEquipment$1;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;Landroid/content/Context;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final setDisConnectBleTime(J)V
  .registers 3
  .line 161
    iput-wide p1, p0, Lcom/ltwoo/estep/module/device/DeviceFragment;->disConnectBleTime:J
    return-void
.end method

.method public final showConnectFailDialog()V
  .registers 4
  .line 653
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 654
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/DeviceFragment;->requireContext()Landroid/content/Context;
    move-result-object v1
    sget v2, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 655
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip_2:I
    new-instance v2, Lcom/ltwoo/estep/module/device/DeviceFragment$showConnectFailDialog$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/device/DeviceFragment$showConnectFailDialog$1;-><init>(Lcom/ltwoo/estep/module/device/DeviceFragment;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 668
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method
