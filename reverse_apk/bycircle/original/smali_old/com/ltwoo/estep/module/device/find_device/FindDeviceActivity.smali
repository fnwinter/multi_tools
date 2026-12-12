.class public final Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "FindDeviceActivity.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;,
    Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;,
    Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$WhenMappings;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;",
    ">;"
  }
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nFindDeviceActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 FindDeviceActivity.kt\ncom/ltwoo/estep/module/device/find_device/FindDeviceActivity\n+ 2 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,856:1\n37#2:857\n36#2,3:858\n37#2:861\n36#2,3:862\n*S KotlinDebug\n*F\n+ 1 FindDeviceActivity.kt\ncom/ltwoo/estep/module/device/find_device/FindDeviceActivity\n*L\n126#1:857\n126#1:858,3\n133#1:861\n133#1:862,3\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000h\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010!\n\u0002\u0010\u000e\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010 \n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u000f\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001:\u000289B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0010\u0010\u001c\u001a\u00020\u001d2\u0006\u0010\u001e\u001a\u00020\u001fH\u0007J\u0008\u0010 \u001a\u00020\u001dH\u0016J\u0008\u0010!\u001a\u00020\u001dH\u0016J\u001e\u0010\"\u001a\u00020\u001d2\u0006\u0010#\u001a\u00020\u001a2\u000c\u0010$\u001a\u0008\u0012\u0004\u0012\u00020\r0%H\u0016J\u0008\u0010&\u001a\u00020\u001dH\u0002J\u0008\u0010'\u001a\u00020\u001dH\u0016J\u0008\u0010(\u001a\u00020\u001dH\u0014J\u001a\u0010)\u001a\u00020\u001d2\u0006\u0010*\u001a\u00020+2\u0008\u0008\u0002\u0010,\u001a\u00020\rH\u0002J\u001a\u0010-\u001a\u00020\u001d2\u0006\u0010*\u001a\u00020+2\u0008\u0008\u0002\u0010,\u001a\u00020\rH\u0002J\u0008\u0010.\u001a\u00020\u001dH\u0002J\u000e\u0010/\u001a\u00020\u001d2\u0006\u0010*\u001a\u00020+J\u000e\u00100\u001a\u00020\u001d2\u0006\u0010*\u001a\u00020+J\u0006\u00101\u001a\u00020\u001dJ\u0016\u00102\u001a\u00020\u001d2\u0006\u00103\u001a\u00020\u001a2\u0006\u00104\u001a\u00020\rJ\u0010\u00105\u001a\u00020\u001d2\u0006\u0010*\u001a\u00020+H\u0002J\u0006\u00106\u001a\u00020\u001dJ\u0008\u00107\u001a\u00020\u001dH\u0002R\u0012\u0010\u0005\u001a\u00060\u0006R\u00020\u0000X\u0082.\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0007\u001a\u0012\u0012\u0004\u0012\u00020\t0\u0008j\u0008\u0012\u0004\u0012\u00020\t`\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R \u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\"\u0004\u0008\u0010\u0010\u0011R\u001c\u0010\u0012\u001a\u0010\u0012\u000c\u0012\n \u0015*\u0004\u0018\u00010\u00140\u00140\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0016\u001a\u0012\u0012\u0004\u0012\u00020\r0\u0008j\u0008\u0012\u0004\u0012\u00020\r`\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0019\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006:"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;",
    "<init>",
    "()V",
    "mDeviceAdapter",
    "Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;",
    "bindDeviceList",
    "Ljava/util/ArrayList;",
    "Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;",
    "Lkotlin/collections/ArrayList;",
    "PERMISSION",
    "",
    "",
    "getPERMISSION",
    "()Ljava/util/List;",
    "setPERMISSION",
    "(Ljava/util/List;)V",
    "enableBluetooth",
    "Landroidx/activity/result/ActivityResultLauncher;",
    "Landroid/content/Intent;",
    "kotlin.jvm.PlatformType",
    "bikeStrList",
    "bikeList",
    "Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;",
    "deviceHandle",
    "",
    "bikeId",
    "onGetMessage",
    "",
    "event",
    "Lcom/ltwoo/estep/module/device/find_device/BindToBikeEvent;",
    "initData",
    "initView",
    "onPermissionsGranted",
    "requestCode",
    "perms",
    "",
    "dialogLocationPermissionTip",
    "initListener",
    "onDestroy",
    "connect",
    "bleDevice",
    "Lcom/clj/fastble/data/BleDevice;",
    "password",
    "gotoDetail",
    "startScan",
    "isBinding",
    "getDeviceId",
    "getBicycleList",
    "batchMoveEquipment",
    "bicycleId",
    "snNumber",
    "showPasswordDialog",
    "showConnectFailDialog",
    "getEquipmentList",
    "DeviceAdapter",
    "OnDeviceClickListener",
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

.field private PERMISSION:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private bikeId:I

.field private bikeList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/ltwoo/estep/module/bicycle/BicycleListBean$DataBean;",
      ">;"
    }
  .end annotation
.end field

.field private bikeStrList:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private bindDeviceList:Ljava/util/ArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/ArrayList<",
      "Lcom/ltwoo/estep/module/device/find_device/BoundDeviceBean;",
      ">;"
    }
  .end annotation
.end field

.field private deviceHandle:I

.field private final enableBluetooth:Landroidx/activity/result/ActivityResultLauncher;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/activity/result/ActivityResultLauncher<",
      "Landroid/content/Intent;",
      ">;"
    }
  .end annotation
.end field

.field private mDeviceAdapter:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;

.method public static synthetic $r8$lambda$jLhIe_k3_mahvJR7BMy85nPBMoc(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->initListener$lambda$2(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
    return-void
.end method

.method public static synthetic $r8$lambda$pbwtuzOVsfA0FcK5Qqct8\u002d3FZDI(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Landroidx/activity/result/ActivityResult;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->enableBluetooth$lambda$0(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Landroidx/activity/result/ActivityResult;)V
    return-void
.end method

.method public static synthetic $r8$lambda$ry4nCWldCo3_Ofdch1o6cq8ndYc(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->initListener$lambda$1(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 4
  .line 74
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 76
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->bindDeviceList:Ljava/util/ArrayList;
    const/4 v0, 2
  .line 80
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android.permission.ACCESS_FINE_LOCATION"
    aput-object v2, v0, v1
    const/4 v1, 1
  .line 81
    const-string v2, "android.permission.ACCESS_COARSE_LOCATION"
    aput-object v2, v0, v1
  .line 79
    invoke-static { v0 }, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->PERMISSION:Ljava/util/List;
  .line 86
    new-instance v0, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;
    invoke-direct { v0 }, Landroidx/activity/result/contract/ActivityResultContracts$StartActivityForResult;-><init>()V
    check-cast v0, Landroidx/activity/result/contract/ActivityResultContract;
    new-instance v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)V
    invoke-virtual { p0, v0, v1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->registerForActivityResult(Landroidx/activity/result/contract/ActivityResultContract;Landroidx/activity/result/ActivityResultCallback;)Landroidx/activity/result/ActivityResultLauncher;
    move-result-object v0
    const-string v1, "registerForActivityResult(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->enableBluetooth:Landroidx/activity/result/ActivityResultLauncher;
  .line 95
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->bikeStrList:Ljava/util/ArrayList;
  .line 96
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    check-cast v0, Ljava/util/List;
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->bikeList:Ljava/util/List;
    return-void
.end method

.method public final static synthetic access$connect(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
  .registers 3
  .line 74
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->connect(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$getBikeList$p(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)Ljava/util/List;
  .registers 1
  .line 74
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->bikeList:Ljava/util/List;
    return-object p0
.end method

.method public final static synthetic access$getBikeStrList$p(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)Ljava/util/ArrayList;
  .registers 1
  .line 74
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->bikeStrList:Ljava/util/ArrayList;
    return-object p0
.end method

.method public final static synthetic access$getBindDeviceList$p(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)Ljava/util/ArrayList;
  .registers 1
  .line 74
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->bindDeviceList:Ljava/util/ArrayList;
    return-object p0
.end method

.method public final static synthetic access$getBinding(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
  .registers 1
  .line 74
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    return-object p0
.end method

.method public final static synthetic access$getMDeviceAdapter$p(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;
  .registers 1
  .line 74
    iget-object p0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->mDeviceAdapter:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;
    return-object p0
.end method

.method public final static synthetic access$gotoDetail(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
  .registers 3
  .line 74
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->gotoDetail(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
    return-void
.end method

.method public final static synthetic access$showPasswordDialog(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;)V
  .registers 2
  .line 74
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->showPasswordDialog(Lcom/clj/fastble/data/BleDevice;)V
    return-void
.end method

.method private final connect(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
  .registers 5
  .line 235
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1;
    invoke-direct { v1, p0, p2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$connect$1;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Ljava/lang/String;)V
    check-cast v1, Lcom/clj/fastble/callback/BleGattCallback;
    invoke-virtual { v0, p1, v1 }, Lcom/clj/fastble/BleManager;->connect(Lcom/clj/fastble/data/BleDevice;Lcom/clj/fastble/callback/BleGattCallback;)Landroid/bluetooth/BluetoothGatt;
    return-void
.end method

.method static synthetic connect$default(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;ILjava/lang/Object;)V
  .registers 5
    and-int/lit8 p3, p3, 2
    if-eqz p3, :L0
  .line 234
    const-string p2, ""
  :L0
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->connect(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
    return-void
.end method

.method private final dialogLocationPermissionTip()V
  .registers 4
  .line 156
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 157
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 158
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip:I
    new-instance v2, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$dialogLocationPermissionTip$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$dialogLocationPermissionTip$1;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 176
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final static enableBluetooth$lambda$0(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Landroidx/activity/result/ActivityResult;)V
  .registers 4
  .line 87
    invoke-virtual { p1 }, Landroidx/activity/result/ActivityResult;->getResultCode()I
    move-result p1
    const/4 v0, -1
    if-ne p1, v0, :L0
  .line 88
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->smartLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { p0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->autoRefresh()Z
    goto :L1
  :L0
  .line 90
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$string;->enable_bluetooth_hint:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v0
    const-string v1, "getString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 91
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->finish()V
  :L1
    return-void
.end method

.method private final getEquipmentList()V
  .registers 3
  .line 832
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getEquipmentList(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 833
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 834
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 835
    new-instance v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getEquipmentList$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getEquipmentList$1;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method private final gotoDetail(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
  .registers 10
  .line 272
    sget-object v0, Lcom/ltwoo/estep/ble/DeviceType;->Companion:Lcom/ltwoo/estep/ble/DeviceType$Companion;
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object p1
    const-string v1, "getName(...)"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v1, 0
    const/4 v2, 2
    invoke-static { v0, p1, v1, v2, v1 }, Lcom/ltwoo/estep/ble/DeviceType$Companion;->getType$default(Lcom/ltwoo/estep/ble/DeviceType$Companion;Ljava/lang/String;Lcom/ltwoo/estep/ble/DeviceType;ILjava/lang/Object;)Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p1
  .line 273
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0, p1 }, Lcom/ltwoo/estep/ble/BleTool;->setDeviceType(Lcom/ltwoo/estep/ble/DeviceType;)V
  .line 274
    sget-object v0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$WhenMappings;->$EnumSwitchMapping$0:[I
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/DeviceType;->ordinal()I
    move-result p1
    aget p1, v0, p1
    const-string v0, "464646464646"
    const-string v1, "password"
    const-string v3, "464646"
    const/4 v4, 0
    const-string v5, "needBinding"
    const/4 v6, 1
    packed-switch p1, :L21
    goto/16 :L20
  :L0
  .line 365
    sget-object p1, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { p1, v3 }, Lcom/ltwoo/estep/ble/InstructChar;->setCHAR_DEVICE_ID(Ljava/lang/String;)V
  .line 366
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L1
    move v4, v6
  :L1
  .line 368
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v2, Lcom/ltwoo/estep/module/device/detail_2402/Detail2402Activity;
    invoke-direct { p1, v0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 369
    invoke-virtual { p1, v5, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p1
  .line 370
    invoke-virtual { p1, v1, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 367
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startActivity(Landroid/content/Intent;)V
    goto/16 :L20
  :L2
  .line 359
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object p2, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, p2, :L3
    move v4, v6
  :L3
  .line 360
    new-instance p1, Landroid/content/Intent;
    move-object p2, p0
    check-cast p2, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/device/detail_6300/Detail6300Activity;
    invoke-direct { p1, p2, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 361
    invoke-virtual { p1, v5, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p1
  .line 360
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startActivity(Landroid/content/Intent;)V
    goto/16 :L20
  :L4
  .line 349
    sget-object p1, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { p1, v3 }, Lcom/ltwoo/estep/ble/InstructChar;->setCHAR_DEVICE_ID(Ljava/lang/String;)V
  .line 350
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L5
    move v4, v6
  :L5
  .line 352
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v2, Lcom/ltwoo/estep/module/device/detail_7402/Detail7402Activity;
    invoke-direct { p1, v0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 353
    invoke-virtual { p1, v5, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p1
  .line 354
    invoke-virtual { p1, v1, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 351
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startActivity(Landroid/content/Intent;)V
    goto/16 :L20
  :L6
  .line 340
    sget-object p1, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { p1, v3 }, Lcom/ltwoo/estep/ble/InstructChar;->setCHAR_DEVICE_ID(Ljava/lang/String;)V
  .line 341
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L7
    move v4, v6
  :L7
  .line 343
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v2, Lcom/ltwoo/estep/module/device/detail_2202/Detail2202Activity;
    invoke-direct { p1, v0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 344
    invoke-virtual { p1, v5, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p1
  .line 345
    invoke-virtual { p1, v1, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 342
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startActivity(Landroid/content/Intent;)V
    goto/16 :L20
  :L8
  .line 330
    sget-object p1, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { p1, v3 }, Lcom/ltwoo/estep/ble/InstructChar;->setCHAR_DEVICE_ID(Ljava/lang/String;)V
  .line 331
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L9
    move v4, v6
  :L9
  .line 333
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v2, Lcom/ltwoo/estep/module/device/detail_2201/Detail2201Activity;
    invoke-direct { p1, v0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 334
    invoke-virtual { p1, v5, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p1
  .line 335
    invoke-virtual { p1, v1, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 332
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startActivity(Landroid/content/Intent;)V
    goto/16 :L20
  :L10
  .line 320
    sget-object p1, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { p1, v3 }, Lcom/ltwoo/estep/ble/InstructChar;->setCHAR_DEVICE_ID(Ljava/lang/String;)V
  .line 321
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L11
    move v4, v6
  :L11
  .line 323
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v2, Lcom/ltwoo/estep/module/device/detail_2502/Detail2502Activity;
    invoke-direct { p1, v0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 324
    invoke-virtual { p1, v5, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p1
  .line 325
    invoke-virtual { p1, v1, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 322
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startActivity(Landroid/content/Intent;)V
    goto/16 :L20
  :L12
  .line 309
    sget-object p1, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { p1, v3 }, Lcom/ltwoo/estep/ble/InstructChar;->setCHAR_DEVICE_ID(Ljava/lang/String;)V
  .line 310
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L13
    move v4, v6
  :L13
  .line 312
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v2, Lcom/ltwoo/estep/module/device/detail_2504/Detail2504Activity;
    invoke-direct { p1, v0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 313
    invoke-virtual { p1, v5, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p1
  .line 314
    invoke-virtual { p1, v1, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 311
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startActivity(Landroid/content/Intent;)V
    goto/16 :L20
  :L14
  .line 299
    sget-object p1, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { p1, v3 }, Lcom/ltwoo/estep/ble/InstructChar;->setCHAR_DEVICE_ID(Ljava/lang/String;)V
  .line 300
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object v0, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, v0, :L15
    move v4, v6
  :L15
  .line 302
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v2, Lcom/ltwoo/estep/module/device/detail_2501/Detail2501Activity;
    invoke-direct { p1, v0, v2 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 303
    invoke-virtual { p1, v5, v4 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p1
  .line 304
    invoke-virtual { p1, v1, p2 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 301
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startActivity(Landroid/content/Intent;)V
    goto :L20
  :L16
  .line 288
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object p2, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, p2, :L17
    iget p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->deviceHandle:I
    if-eq p1, v2, :L17
  .line 290
    new-instance p1, Landroid/content/Intent;
    move-object p2, p0
    check-cast p2, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2606/AddDeviceInfo2606Activity;
    invoke-direct { p1, p2, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 291
    invoke-virtual { p1, v5, v6 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p1
  .line 289
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startActivity(Landroid/content/Intent;)V
    goto :L20
  :L17
  .line 294
    sget-object p1, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/ble/InstructChar;->setCHAR_DEVICE_ID(Ljava/lang/String;)V
  .line 295
    new-instance p1, Landroid/content/Intent;
    move-object p2, p0
    check-cast p2, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;
    invoke-direct { p1, p2, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startActivity(Landroid/content/Intent;)V
    goto :L20
  :L18
  .line 276
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object p1
    sget-object p2, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne p1, p2, :L19
    iget p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->deviceHandle:I
    if-eq p1, v2, :L19
  .line 278
    new-instance p1, Landroid/content/Intent;
    move-object p2, p0
    check-cast p2, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2601/add_device_info/AddDeviceInfo2601Activity;
    invoke-direct { p1, p2, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 279
    invoke-virtual { p1, v5, v6 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
    move-result-object p1
  .line 277
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startActivity(Landroid/content/Intent;)V
    goto :L20
  :L19
  .line 282
    sget-object p1, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { p1, v0 }, Lcom/ltwoo/estep/ble/InstructChar;->setCHAR_DEVICE_ID(Ljava/lang/String;)V
  .line 283
    new-instance p1, Landroid/content/Intent;
    move-object p2, p0
    check-cast p2, Landroid/content/Context;
    const-class v0, Lcom/ltwoo/estep/module/device/detail_2601/Detail2601Activity;
    invoke-direct { p1, p2, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startActivity(Landroid/content/Intent;)V
  :L20
    return-void
  :L21
  .packed-switch 1
    :L18
    :L16
    :L14
    :L14
    :L14
    :L12
    :L12
    :L10
    :L8
    :L6
    :L4
    :L4
    :L2
    :L0
  .end packed-switch
.end method

.method static synthetic gotoDetail$default(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;ILjava/lang/Object;)V
  .registers 5
    and-int/lit8 p3, p3, 2
    if-eqz p3, :L0
  .line 271
    const-string p2, ""
  :L0
    invoke-direct { p0, p1, p2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->gotoDetail(Lcom/clj/fastble/data/BleDevice;Ljava/lang/String;)V
    return-void
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Landroid/view/View;)V
  .registers 2
  .line 182
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->finish()V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/scwang/smart/refresh/layout/api/RefreshLayout;)V
  .registers 3
    const-string v0, "it"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 184
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->startScan()V
    return-void
.end method

.method private final showPasswordDialog(Lcom/clj/fastble/data/BleDevice;)V
  .registers 5
  .line 775
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 776
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 777
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_input_password:I
    new-instance v2, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1;
    invoke-direct { v2, p0, p1, v1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showPasswordDialog$1;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object p1
  .line 808
    invoke-virtual { p1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method

.method private final startScan()V
  .registers 6
  .line 379
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    invoke-static { v0 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isLocServiceEnable(Landroid/content/Context;)Z
    move-result v1
    const-string v2, "getString(...)"
    if-nez v1, :L0
  .line 380
    sget v1, Lcom/ltwoo/estep/R$string;->open_the_location_service:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 381
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->smartLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
  :L0
  .line 384
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/clj/fastble/BleManager;->isBlueEnable()Z
    move-result v1
    if-nez v1, :L1
  .line 385
    sget v1, Lcom/ltwoo/estep/R$string;->enable_bluetooth_hint:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { v0, v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 386
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->smartLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    invoke-virtual { v0 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->finishRefresh()Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
    return-void
  :L1
  .line 389
    new-instance v0, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;
    invoke-direct { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;-><init>()V
    const/4 v1, 1
  .line 391
    new-array v2, v1, [Ljava/lang/String;
    const/4 v3, 0
    const-string v4, "LT"
    aput-object v4, v2, v3
    invoke-virtual { v0, v1, v2 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;->setDeviceName(Z[Ljava/lang/String;)Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;
    move-result-object v1
    const-wide/16 v2, 8000
  .line 392
    invoke-virtual { v1, v2, v3 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;->setScanTimeOut(J)Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;
  .line 394
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v1
    invoke-virtual { v0 }, Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;->build()Lcom/clj/fastble/scan/BleScanRuleConfig;
    move-result-object v0
    invoke-virtual { v1, v0 }, Lcom/clj/fastble/BleManager;->initScanRule(Lcom/clj/fastble/scan/BleScanRuleConfig;)V
  .line 395
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$startScan$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$startScan$1;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)V
    check-cast v1, Lcom/clj/fastble/callback/BleScanCallback;
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->scan(Lcom/clj/fastble/callback/BleScanCallback;)V
    return-void
.end method

.method public final batchMoveEquipment(ILjava/lang/String;)V
  .registers 6
    const-string v0, "snNumber"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 742
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    if-eqz p1, :L0
  .line 744
    move-object v1, v0
    check-cast v1, Ljava/util/Map;
    const-string v2, "bicycleTagId"
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    invoke-interface { v1, v2, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
  .line 746
    move-object p1, v0
    check-cast p1, Ljava/util/Map;
    const-string v1, "snNumberContent"
    invoke-interface { p1, v1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 747
    sget-object p1, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object p1
    invoke-interface { p1, v0 }, Lcom/ltwoo/estep/api/ApiService;->batchMoveEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 748
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 749
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object p1
  .line 750
    new-instance p2, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$batchMoveEquipment$1;
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$batchMoveEquipment$1;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)V
    check-cast p2, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { p1, p2 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final getBicycleList()V
  .registers 3
  .line 717
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->listBicycleTag(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 718
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 719
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 720
    new-instance v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getBicycleList$1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getBicycleList$1;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final getDeviceId(Lcom/clj/fastble/data/BleDevice;)V
  .registers 4
    const-string v0, "bleDevice"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 690
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->getDeviceId(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 691
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 692
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 693
    new-instance v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getDeviceId$1;
    invoke-direct { v1, p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$getDeviceId$1;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method public final getPERMISSION()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 79
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->PERMISSION:Ljava/util/List;
    return-object v0
.end method

.method public initData()V
  .registers 3
  .line 106
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->search_for_devices:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 107
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "bindDeviceList"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;
    move-result-object v0
    if-nez v0, :L0
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  :L0
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->bindDeviceList:Ljava/util/ArrayList;
  .line 108
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isAndroid12()Z
    move-result v0
    if-eqz v0, :L1
  .line 109
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->PERMISSION:Ljava/util/List;
    const-string v1, "android.permission.BLUETOOTH_SCAN"
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 110
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->PERMISSION:Ljava/util/List;
    const-string v1, "android.permission.BLUETOOTH_CONNECT"
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
  .line 112
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getAppState()Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$AppStateEnum;->ONLINE_LOGIN:Lcom/ltwoo/estep/AppConfig$AppStateEnum;
    if-ne v0, v1, :L2
  .line 113
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getEquipmentList()V
  .line 114
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getBicycleList()V
  :L2
    return-void
.end method

.method public initListener()V
  .registers 3
  .line 181
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$$ExternalSyntheticLambda1;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$$ExternalSyntheticLambda1;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 184
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->smartLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    new-instance v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)V
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setOnRefreshListener(Lcom/scwang/smart/refresh/layout/listener/OnRefreshListener;)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .line 185
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->smartLayout:Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Lcom/scwang/smart/refresh/layout/SmartRefreshLayout;->setEnableLoadMore(Z)Lcom/scwang/smart/refresh/layout/api/RefreshLayout;
  .line 186
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->mDeviceAdapter:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;
    if-nez v0, :L0
    const-string v0, "mDeviceAdapter"
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v0, 0
  :L0
    new-instance v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$initListener$3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$initListener$3;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;)V
    check-cast v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;
    invoke-virtual { v0, v1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;->setOnDeviceClickListener(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$OnDeviceClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 6
  .line 121
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->rvDevice:Landroidx/recyclerview/widget/RecyclerView;
    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;
    move-object v2, p0
    check-cast v2, Landroid/content/Context;
    invoke-direct { v1, v2 }, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V
  .line 122
    new-instance v0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    check-cast v1, Ljava/util/List;
    invoke-direct { v0, p0, v1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Ljava/util/List;)V
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->mDeviceAdapter:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;
  .line 123
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/ActFindDeviceBinding;->rvDevice:Landroidx/recyclerview/widget/RecyclerView;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->mDeviceAdapter:Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$DeviceAdapter;
    if-nez v1, :L0
    const-string v1, "mDeviceAdapter"
    invoke-static { v1 }, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V
    const/4 v1, 0
  :L0
    check-cast v1, Landroidx/recyclerview/widget/RecyclerView$Adapter;
    invoke-virtual { v0, v1 }, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
  .line 126
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->PERMISSION:Ljava/util/List;
    check-cast v0, Ljava/util/Collection;
    const/4 v1, 0
  .line 860
    new-array v3, v1, [Ljava/lang/String;
    invoke-interface { v0, v3 }, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v0
  .line 126
    check-cast v0, [Ljava/lang/String;
    array-length v3, v0
    invoke-static { v0, v3 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/String;
    invoke-static { v2, v0 }, Lpub/devrel/easypermissions/EasyPermissions;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
  .line 127
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->enableBluetooth:Landroidx/activity/result/ActivityResultLauncher;
    new-instance v1, Landroid/content/Intent;
    const-string v2, "android.bluetooth.adapter.action.REQUEST_ENABLE"
    invoke-direct { v1, v2 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L3
  :L1
    const/4 v0, 1
  .line 128
    new-array v0, v0, [Ljava/lang/String;
    const-string v3, "android.permission.ACCESS_FINE_LOCATION"
    aput-object v3, v0, v1
    invoke-static { v2, v0 }, Lpub/devrel/easypermissions/EasyPermissions;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L2
  .line 130
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->dialogLocationPermissionTip()V
    goto :L3
  :L2
  .line 133
    move-object v0, p0
    check-cast v0, Landroid/app/Activity;
    sget v2, Lcom/ltwoo/estep/R$string;->android_12_ble_permission_hint:I
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object v2
    iget-object v3, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->PERMISSION:Ljava/util/List;
    check-cast v3, Ljava/util/Collection;
  .line 864
    new-array v4, v1, [Ljava/lang/String;
    invoke-interface { v3, v4 }, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v3
  .line 133
    check-cast v3, [Ljava/lang/String;
    array-length v4, v3
    invoke-static { v3, v4 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object v3
    check-cast v3, [Ljava/lang/String;
    invoke-static { v0, v2, v1, v3 }, Lpub/devrel/easypermissions/EasyPermissions;->requestPermissions(Landroid/app/Activity;Ljava/lang/String;I[Ljava/lang/String;)V
  :L3
    return-void
.end method

.method public final isBinding(Lcom/clj/fastble/data/BleDevice;)V
  .registers 6
    const-string v0, "bleDevice"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 569
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getService()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    const/4 v1, 1
    new-array v1, v1, [Lkotlin/Pair;
    const-string v2, "snNumber"
    invoke-virtual { p1 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v3
    invoke-static { v2, v3 }, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;
    move-result-object v2
    const/4 v3, 0
    aput-object v2, v1, v3
    invoke-static { v1 }, Lkotlin/collections/MapsKt;->hashMapOf([Lkotlin/Pair;)Ljava/util/HashMap;
    move-result-object v1
    invoke-interface { v0, v1 }, Lcom/ltwoo/estep/api/ApiService;->isBindingEquipment(Ljava/util/HashMap;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 570
    invoke-static { }, Lio/reactivex/rxjava3/schedulers/Schedulers;->io()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 571
    invoke-static { }, Lio/reactivex/rxjava3/android/schedulers/AndroidSchedulers;->mainThread()Lio/reactivex/rxjava3/core/Scheduler;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->observeOn(Lio/reactivex/rxjava3/core/Scheduler;)Lio/reactivex/rxjava3/core/Observable;
    move-result-object v0
  .line 572
    new-instance v1, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$isBinding$1;
    invoke-direct { v1, p0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$isBinding$1;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;Lcom/clj/fastble/data/BleDevice;)V
    check-cast v1, Lio/reactivex/rxjava3/core/Observer;
    invoke-virtual { v0, v1 }, Lio/reactivex/rxjava3/core/Observable;->subscribe(Lio/reactivex/rxjava3/core/Observer;)V
    return-void
.end method

.method protected onDestroy()V
  .registers 3
  .line 227
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/BleManager;->disconnectAllDevice()V
  .line 228
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/BleManager;->getScanSate()Lcom/clj/fastble/data/BleScanState;
    move-result-object v0
    sget-object v1, Lcom/clj/fastble/data/BleScanState;->STATE_SCANNING:Lcom/clj/fastble/data/BleScanState;
    if-ne v0, v1, :L0
  .line 229
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/BleManager;->cancelScan()V
  :L0
  .line 231
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
    return-void
.end method

.method public final onGetMessage(Lcom/ltwoo/estep/module/device/find_device/BindToBikeEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 4
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 103
    iget v0, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->bikeId:I
    iget-object p1, p1, Lcom/ltwoo/estep/module/device/find_device/BindToBikeEvent;->sn:Ljava/lang/String;
    const-string v1, "sn"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { p0, v0, p1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->batchMoveEquipment(ILjava/lang/String;)V
    return-void
.end method

.method public onPermissionsGranted(ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const-string v0, "perms"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 139
    invoke-super { p0, p1, p2 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onPermissionsGranted(ILjava/util/List;)V
    if-nez p1, :L0
  .line 140
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->PERMISSION:Ljava/util/List;
    check-cast p1, Ljava/util/Collection;
    invoke-interface { p2, p1 }, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z
    move-result p1
    if-eqz p1, :L0
  .line 141
    iget-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->enableBluetooth:Landroidx/activity/result/ActivityResultLauncher;
    new-instance p2, Landroid/content/Intent;
    const-string v0, "android.bluetooth.adapter.action.REQUEST_ENABLE"
    invoke-direct { p2, v0 }, Landroid/content/Intent;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p2 }, Landroidx/activity/result/ActivityResultLauncher;->launch(Ljava/lang/Object;)V
    goto :L3
  :L0
  .line 143
    const-string p1, "android.permission.ACCESS_FINE_LOCATION"
    invoke-interface { p2, p1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L1
  .line 144
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->dialogLocationPermissionTip()V
  :L1
  .line 146
    const-string p1, "android.permission.BLUETOOTH_SCAN"
    invoke-interface { p2, p1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L2
  .line 147
    const-string p1, "android.permission.BLUETOOTH_CONNECT"
    invoke-interface { p2, p1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L3
  :L2
  .line 148
    move-object p1, p0
    check-cast p1, Landroid/content/Context;
    sget p2, Lcom/ltwoo/estep/R$string;->android_12_ble_permission_hint:I
    invoke-virtual { p0, p2 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getString(I)Ljava/lang/String;
    move-result-object p2
    const-string v0, "getString(...)"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p1, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 149
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->finish()V
  :L3
    return-void
.end method

.method public final setPERMISSION(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 79
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->PERMISSION:Ljava/util/List;
    return-void
.end method

.method public final showConnectFailDialog()V
  .registers 4
  .line 813
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->build()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 814
    sget v1, Lcom/ltwoo/estep/R$color;->dialogMaskColor:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;->getColor(I)I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setMaskColor(I)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 815
    sget v1, Lcom/ltwoo/estep/R$layout;->dialog_tip_2:I
    new-instance v2, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showConnectFailDialog$1;
    invoke-direct { v2, p0, v1 }, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity$showConnectFailDialog$1;-><init>(Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;I)V
    check-cast v2, Lcom/kongzue/dialogx/interfaces/OnBindView;
    invoke-virtual { v0, v2 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->setCustomView(Lcom/kongzue/dialogx/interfaces/OnBindView;)Lcom/kongzue/dialogx/dialogs/CustomDialog;
    move-result-object v0
  .line 828
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/CustomDialog;->show()Lcom/kongzue/dialogx/dialogs/CustomDialog;
    return-void
.end method
