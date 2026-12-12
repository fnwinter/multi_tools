.class public final Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;
.super Lcom/ltwoo/estep/base/BaseBindingActivity;
.source "Detail2606Activity.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/ltwoo/estep/base/BaseBindingActivity<",
    "Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000F\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0011\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0003\u0010\u0004J\u0008\u0010\u0018\u001a\u00020\u000fH\u0002J\u0008\u0010\u0019\u001a\u00020\u001aH\u0002J\u001e\u0010\u001b\u001a\u00020\u001a2\u0006\u0010\u001c\u001a\u00020\r2\u000c\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u001eH\u0016J\u0008\u0010\u001f\u001a\u00020\u001aH\u0002J\u0008\u0010 \u001a\u00020\u001aH\u0002J\u0010\u0010!\u001a\u00020\u001a2\u0006\u0010\"\u001a\u00020#H\u0007J\u0008\u0010$\u001a\u00020\u001aH\u0017J\u0008\u0010%\u001a\u00020\u001aH\u0016J\u0008\u0010&\u001a\u00020\u001aH\u0016J\u0008\u0010'\u001a\u00020\u001aH\u0014J\u0008\u0010(\u001a\u00020\u001aH\u0016R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u000e\u0010\u000b\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0019\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0014\u00a2\u0006\n\n\u0002\u0010\u0017\u001a\u0004\u0008\u0015\u0010\u0016\u00a8\u0006)"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;",
    "Lcom/ltwoo/estep/base/BaseBindingActivity;",
    "Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;",
    "<init>",
    "()V",
    "titleStr",
    "",
    "getTitleStr",
    "()Ljava/lang/String;",
    "setTitleStr",
    "(Ljava/lang/String;)V",
    "dbcId",
    "bikeGear",
    "",
    "needBinding",
    "",
    "dmId",
    "isBack",
    "currentGear",
    "PERMISSION",
    "",
    "getPERMISSION",
    "()[Ljava/lang/String;",
    "[Ljava/lang/String;",
    "hasPermission",
    "checkPermission",
    "",
    "onPermissionsDenied",
    "requestCode",
    "perms",
    "",
    "setLog",
    "android11CheckExternalStorageManager",
    "onGetMessage",
    "event",
    "Lcom/ltwoo/estep/module/device/detail_2601/event/SetGearEvent;",
    "initData",
    "initView",
    "initListener",
    "onDestroy",
    "finish",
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

.field private final PERMISSION:[Ljava/lang/String;

.field private bikeGear:I

.field private currentGear:I

.field private dbcId:Ljava/lang/String;

.field private dmId:Ljava/lang/String;

.field private isBack:Z

.field private needBinding:Z

.field private titleStr:Ljava/lang/String;

.method public static synthetic $r8$lambda$52X0f9SfAHtcLkyPOkK91yvPitA([BLcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->initView$lambda$2$0([BLcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;)V
    return-void
.end method

.method public static synthetic $r8$lambda$7hf80JVJjG6_OV9bijMEcsMa5E8(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;Landroid/view/View;)V
    return-void
.end method

.method public static synthetic $r8$lambda$E8qcrQACu00t2fneEErP0jvG61Q()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->initView$lambda$0$1()V
    return-void
.end method

.method public static synthetic $r8$lambda$JJo08cWvg\u002dOvrfo3c8KA4tgpm0s(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;[B)Lkotlin/Unit;
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->initView$lambda$2(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;[B)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$JY5JbytlA35pz\u002dLgiT9G2eBW3W4(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;IIZZ)Lkotlin/Unit;
  .registers 5
    invoke-static { p0, p1, p2, p3, p4 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;IIZZ)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$MwZkEkFOQrKQE3LJvXWoctdeJ94(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;)Lkotlin/Unit;
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->initView$lambda$0(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$VCOz2llj5_zUEkmrtHZJO54Hwzw()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->initView$lambda$2$0$1()V
    return-void
.end method

.method public static synthetic $r8$lambda$X3W0IdtnVadhxVu10SqQgALjuoA(Lcom/clj/fastble/exception/BleException;)Lkotlin/Unit;
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->initView$lambda$1(Lcom/clj/fastble/exception/BleException;)Lkotlin/Unit;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$exu6WApMglC_9EclTOHp6fQlL4s()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->initView$lambda$0$0()V
    return-void
.end method

.method public static synthetic $r8$lambda$j50cW5K2Nw77i8PgigOw2cnQw5Y()V
  .registers 0
    invoke-static { }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->initView$lambda$2$0$0()V
    return-void
.end method

.method public static synthetic $r8$lambda$wuz2yNG8jvsnPfEdOxdwI5MlTuc(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;Landroid/view/View;)V
  .registers 2
    invoke-static { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;Landroid/view/View;)V
    return-void
.end method

.method public constructor <init>()V
  .registers 4
  .line 30
    invoke-direct { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;-><init>()V
  .line 32
    const-string v0, ""
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->titleStr:Ljava/lang/String;
  .line 33
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->dbcId:Ljava/lang/String;
  .line 36
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->dmId:Ljava/lang/String;
    const/4 v0, 1
  .line 37
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->isBack:Z
  .line 38
    iput v0, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->currentGear:I
  .line 41
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"
    aput-object v2, v0, v1
  .line 40
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->PERMISSION:[Ljava/lang/String;
    return-void
.end method

.method private final android11CheckExternalStorageManager()V
  .registers 2
  .line 71
    invoke-static { }, Lcom/ltwoo/estep/utils/ExtensionsKt;->isAndroid11()Z
    move-result v0
    if-eqz v0, :L1
  .line 72
    invoke-static { }, Landroid/os/Environment;->isExternalStorageManager()Z
    move-result v0
    if-eqz v0, :L0
  .line 78
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->setLog()V
  :L0
    return-void
  :L1
  .line 81
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->setLog()V
    return-void
.end method

.method private final checkPermission()V
  .registers 5
  .line 51
    move-object v0, p0
    check-cast v0, Landroid/app/Activity;
    sget v1, Lcom/ltwoo/estep/R$string;->requires_the_following_permissions:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->PERMISSION:[Ljava/lang/String;
    array-length v3, v2
    invoke-static { v2, v3 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [Ljava/lang/String;
    const/4 v3, 0
    invoke-static { v0, v1, v3, v2 }, Lpub/devrel/easypermissions/EasyPermissions;->requestPermissions(Landroid/app/Activity;Ljava/lang/String;I[Ljava/lang/String;)V
    return-void
.end method

.method private final hasPermission()Z
  .registers 4
  .line 44
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->PERMISSION:[Ljava/lang/String;
    array-length v2, v1
    invoke-static { v1, v2 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [Ljava/lang/String;
    invoke-static { v0, v1 }, Lpub/devrel/easypermissions/EasyPermissions;->hasPermissions(Landroid/content/Context;[Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method private final static initListener$lambda$0(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;IIZZ)Lkotlin/Unit;
  .registers 5
    const/4 p3, -1
    if-eq p1, p3, :L3
    const/4 p1, 1
    if-eqz p2, :L1
    if-eq p2, p1, :L0
    goto :L2
  :L0
    const/4 p1, 0
  .line 331
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->isBack:Z
    goto :L2
  :L1
  .line 328
    iput-boolean p1, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->isBack:Z
  :L2
  .line 334
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    invoke-virtual { p0, p2 }, Lcom/ltwoo/estep/view/ViewPagerForScrollView;->setCurrentItem(I)V
  :L3
  .line 336
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initListener$lambda$1(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;Landroid/view/View;)V
  .registers 4
  .line 339
    new-instance p1, Landroid/content/Intent;
    move-object v0, p0
    check-cast v0, Landroid/content/Context;
    const-class v1, Lcom/ltwoo/estep/module/device/detail_2606/DeviceManage2606Activity;
    invoke-direct { p1, v0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 340
    const-string v0, "dmId"
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->dmId:Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 341
    const-string v0, "dbcId"
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->dbcId:Ljava/lang/String;
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 342
    const-string v0, "bikeGear"
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->bikeGear:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p1
  .line 343
    const-string v0, "currentGear"
    iget v1, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->currentGear:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;
    move-result-object p1
  .line 344
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "defaultGear"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L0
    const-string v0, ""
  :L0
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 345
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
    invoke-virtual { v0 }, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "version"
    invoke-virtual { p1, v1, v0 }, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p1
  .line 338
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method private final static initListener$lambda$2(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;Landroid/view/View;)V
  .registers 2
  .line 349
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->finish()V
    return-void
.end method

.method private final static initView$lambda$0(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;)Lkotlin/Unit;
  .registers 3
  .line 138
    const-string v0, "notify success"
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccess"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 139
    iget-boolean p0, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->needBinding:Z
    const-wide/16 v0, 100
    if-eqz p0, :L0
  .line 140
    new-instance p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda5;
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda5;-><init>()V
    invoke-static { p0, v0, v1 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    goto :L1
  :L0
  .line 147
    new-instance p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda6;
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda6;-><init>()V
    invoke-static { p0, v0, v1 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
  :L1
  .line 151
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initView$lambda$0$0()V
  .registers 6
  .line 141
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
  .line 142
    sget-object v1, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_FLAG()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_4244()Ljava/lang/String;
    move-result-object v2
    sget-object v3, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { v3 }, Lcom/ltwoo/estep/ble/InstructChar;->getCHAR_DEVICE_ID()Ljava/lang/String;
    move-result-object v3
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v4, "464646464646"
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "6D76"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
  .line 141
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method private final static initView$lambda$0$1()V
  .registers 6
  .line 148
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_47560040BF()Ljava/lang/String;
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

.method private final static initView$lambda$1(Lcom/clj/fastble/exception/BleException;)Lkotlin/Unit;
  .registers 1
  .line 153
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initView$lambda$2(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;[B)Lkotlin/Unit;
  .registers 3
    const-string v0, "data"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 154
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda4;
    invoke-direct { v0, p1, p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda4;-><init>([BLcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;)V
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->runOnUiThread(Ljava/lang/Runnable;)V
  .line 320
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object p0
.end method

.method private final static initView$lambda$2$0([BLcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;)V
  .registers 11
  .line 155
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object v0
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "onSuccessChar"
    invoke-static { v1, v0 }, Lcom/blankj/utilcode/util/LogUtils;->eTag(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 156
    invoke-static { p0 }, Lcom/ltwoo/estep/ble/ByteTransformUtil;->bytesToHex([B)Ljava/lang/String;
    move-result-object p0
    const-string v0, "bytesToHex(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p0, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p0
    const-string/jumbo v0, "toUpperCase(...)"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 159
    sget-object v0, Lcom/ltwoo/estep/ble/InstructChar;->INSTANCE:Lcom/ltwoo/estep/ble/InstructChar;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_FLAG()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "464646464646424407"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
    const/4 v2, 2
    const/4 v3, 0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    const-string v4, "00"
    const-string v5, "substring(...)"
    const/16 v6, 16
    if-eqz v0, :L0
  .line 160
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result p1
    add-int/lit8 p1, p1, -18
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    sub-int/2addr v0, v6
    invoke-virtual { p0, p1, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 161
    invoke-static { p0, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L25
  .line 163
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_47560040BF()Ljava/lang/String;
    move-result-object p1
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
  :L0
  .line 168
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, "554201"
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    const-string v7, "notify"
    if-eqz v0, :L1
  .line 169
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L1
  .line 172
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, "474202"
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L7
  .line 173
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 6
    sub-int/2addr v0, v1
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    add-int/lit8 v2, v2, -4
    invoke-virtual { p0, v0, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v6 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result p0
  .line 174
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->batteryTxt:Landroid/widget/TextView;
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "%"
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v0, 80
    if-le p0, v0, :L2
  .line 177
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_100:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto/16 :L6
  :L2
    const/16 v0, 61
    if-gt v0, p0, :L3
    const/16 v2, 81
    if-ge p0, v2, :L3
  .line 180
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_75:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L6
  :L3
    const/16 v2, 31
    if-gt v2, p0, :L4
    if-ge p0, v0, :L4
  .line 183
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget p1, Lcom/ltwoo/estep/R$drawable;->ic_battery_50:I
    invoke-virtual { p0, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
    goto :L6
  :L4
    const/4 v0, 5
  .line 185
    const-string v3, "loadAnimation(...)"
    if-gt v0, p0, :L5
    if-ge p0, v2, :L5
  .line 186
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_battery_30:I
    invoke-virtual { p0, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 187
    move-object p0, p1
    check-cast p0, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { p0, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p0
    invoke-static { p0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 188
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
    goto :L6
  :L5
    if-ltz p0, :L6
    if-ge p0, v1, :L6
  .line 191
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p0
    check-cast p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object p0, p0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    sget v0, Lcom/ltwoo/estep/R$drawable;->ic_battery_25:I
    invoke-virtual { p0, v0 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 192
    move-object p0, p1
    check-cast p0, Landroid/content/Context;
    sget v0, Lcom/ltwoo/estep/R$anim;->big_to_small:I
    invoke-static { p0, v0 }, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;
    move-result-object p0
    invoke-static { p0, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 193
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivBattery:Landroid/widget/ImageView;
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->startAnimation(Landroid/view/animation/Animation;)V
  :L6
  .line 198
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object p0
    sget-object p1, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { p1 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_474F0040BF()Ljava/lang/String;
    move-result-object p1
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v4, 6
    const/4 v5, 0
    const/4 v2, 0
    const/4 v3, 0
    invoke-static/range { v0 .. v5 }, Lcom/ltwoo/estep/ble/BleTool;->sendInstruct$default(Lcom/ltwoo/estep/ble/BleTool;Ljava/lang/String;Lcom/clj/fastble/callback/BleWriteCallback;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
  .line 201
    new-instance p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda10;
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda10;-><init>()V
    const-wide/16 v0, 200
    invoke-static { p0, v0, v1 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
  :L7
  .line 207
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, "475406"
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L9
  .line 208
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    sub-int/2addr v0, v6
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -14
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 209
    iget v1, p1, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->bikeGear:I
    if-nez v1, :L8
  .line 210
    invoke-static { v0, v6 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v0
    iput v0, p1, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->bikeGear:I
  :L8
  .line 212
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L9
  .line 216
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, "474C07"
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L10
  .line 217
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L10
  .line 221
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, "4B4507"
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L11
  .line 222
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    sub-int/2addr v0, v6
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -14
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 223
    iget v1, p1, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->bikeGear:I
    invoke-static { v0, v6 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v0
    sub-int/2addr v1, v0
    iput v1, p1, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->currentGear:I
  .line 224
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L11
  .line 228
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, "4B5507"
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-nez v0, :L26
  .line 230
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, "4B4407"
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L12
    goto/16 :L26
  :L12
  .line 237
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, "475606"
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L13
  .line 238
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    add-int/lit8 v0, v0, -12
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -10
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 239
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v1
    add-int/lit8 v1, v1, -14
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    add-int/lit8 v2, v2, -12
    invoke-virtual { p0, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 240
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    sub-int/2addr v2, v6
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v3
    add-int/lit8 v3, v3, -14
    invoke-virtual { p0, v2, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 242
    invoke-virtual { p1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object p1
    check-cast p1, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object p1, p1, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->deviceVersion:Landroid/widget/TextView;
  .line 243
    invoke-static { v2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v2
    invoke-static { v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v1
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    new-instance v3, Ljava/lang/StringBuilder;
    const-string/jumbo v4, "v"
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, "."
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
  .line 242
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 245
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L13
  .line 249
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "474B01"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L14
  .line 250
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L14
  .line 254
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "534B04"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L15
  .line 255
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L15
  .line 259
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "535406"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-nez v0, :L25
  .line 264
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "474707"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L16
  .line 265
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L16
  .line 269
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "4B4307"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-nez v0, :L25
  .line 274
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "434607"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-nez v0, :L24
  .line 276
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "434207"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L17
    goto/16 :L24
  :L17
  .line 281
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "4B5104"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L18
  .line 282
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L18
  .line 286
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "4B5304"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L19
  .line 287
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L19
  .line 291
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "524404"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L20
  .line 292
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L20
  .line 296
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "4751"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L21
  .line 297
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L21
  .line 300
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "4354"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L22
  .line 301
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L22
  .line 305
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "474F"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L23
  .line 306
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
  :L23
  .line 310
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getANSWER_HEAD()Ljava/lang/String;
    move-result-object v0
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct { v6 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, "5254"
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0, v1, v2, v3 }, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L25
    const/16 v0, 20
    const/16 v1, 22
  .line 311
    invoke-virtual { p0, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-static { p0, v4 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L25
  .line 312
    sget p0, Lcom/ltwoo/estep/R$string;->loading:I
    invoke-virtual { p1, p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getString(I)Ljava/lang/String;
    move-result-object p0
    check-cast p0, Ljava/lang/CharSequence;
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .line 313
    new-instance p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda1;
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda1;-><init>()V
    const-wide/16 v0, 1000
    invoke-static { p0, v0, v1 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThreadDelayed(Ljava/lang/Runnable;J)V
    return-void
  :L24
  .line 277
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
  :L25
    return-void
  :L26
  .line 231
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    iget v1, p1, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->bikeGear:I
  .line 232
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    sub-int/2addr v2, v6
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v3
    add-int/lit8 v3, v3, -14
    invoke-virtual { p0, v2, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 231
    invoke-static { v2, v6 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result v2
    invoke-virtual { v0, v1, v2 }, Lcom/ltwoo/estep/ble/BleTool;->changeHardwareGear2ShowGear(II)I
    move-result v0
    iput v0, p1, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->currentGear:I
  .line 233
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object p1
    new-instance v0, Lcom/ltwoo/estep/ble/BleAnswerEvent;
    invoke-direct { v0, v7, p0 }, Lcom/ltwoo/estep/ble/BleAnswerEvent;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    return-void
.end method

.method private final static initView$lambda$2$0$0()V
  .registers 6
  .line 202
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_4B430040BF()Ljava/lang/String;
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

.method private final static initView$lambda$2$0$1()V
  .registers 6
  .line 314
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-static { }, Lcom/ltwoo/estep/ble/InstructChar;->getSEND_HEAD()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/ltwoo/estep/ble/Command_2601;->INSTANCE:Lcom/ltwoo/estep/ble/Command_2601;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/ble/Command_2601;->getC_4B450040BF()Ljava/lang/String;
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

.method private final setLog()V
  .registers 3
  .line 60
    invoke-static { }, Lcom/blankj/utilcode/util/LogUtils;->getConfig()Lcom/blankj/utilcode/util/LogUtils$Config;
    move-result-object v0
  .line 61
    invoke-static { }, Lcom/blankj/utilcode/util/PathUtils;->getExternalStoragePath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->setDir(Ljava/lang/String;)Lcom/blankj/utilcode/util/LogUtils$Config;
    move-result-object v0
    const/4 v1, 0
  .line 62
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->setBorderSwitch(Z)Lcom/blankj/utilcode/util/LogUtils$Config;
    move-result-object v0
  .line 63
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->setLogHeadSwitch(Z)Lcom/blankj/utilcode/util/LogUtils$Config;
    move-result-object v0
    const/4 v1, 1
  .line 64
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->setLog2FileSwitch(Z)Lcom/blankj/utilcode/util/LogUtils$Config;
    move-result-object v0
    const/4 v1, 3
  .line 65
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->setSaveDays(I)Lcom/blankj/utilcode/util/LogUtils$Config;
    move-result-object v0
    const/4 v1, 6
  .line 66
    invoke-virtual { v0, v1 }, Lcom/blankj/utilcode/util/LogUtils$Config;->setConsoleFilter(I)Lcom/blankj/utilcode/util/LogUtils$Config;
    return-void
.end method

.method public finish()V
  .registers 3
  .line 360
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->getInstance()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->isShow()Z
    move-result v0
    if-eqz v0, :L0
  .line 361
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->dismiss()V
  :L0
  .line 363
    const-class v0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ActivityUtils;->isActivityExistsInStack(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L1
  .line 364
    const-class v0, Lcom/ltwoo/estep/module/device/find_device/FindDeviceActivity;
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ActivityUtils;->finishActivity(Ljava/lang/Class;)V
  :L1
  .line 366
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->clearCharacterCallback(Lcom/clj/fastble/data/BleDevice;)V
  .line 367
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->isConnected(Lcom/clj/fastble/data/BleDevice;)Z
    move-result v0
    if-eqz v0, :L2
  .line 368
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/clj/fastble/BleManager;->disconnect(Lcom/clj/fastble/data/BleDevice;)V
  :L2
  .line 370
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->reset()V
  .line 372
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->finish()V
    return-void
.end method

.method public final getPERMISSION()[Ljava/lang/String;
  .registers 2
  .line 40
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->PERMISSION:[Ljava/lang/String;
    return-object v0
.end method

.method public final getTitleStr()Ljava/lang/String;
  .registers 2
  .line 32
    iget-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->titleStr:Ljava/lang/String;
    return-object v0
.end method

.method public initData()V
  .registers 9
  .line 93
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getEnvironment()Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;->DEBUG:Lcom/ltwoo/estep/AppConfig$EnvironmentEnum;
    if-ne v0, v1, :L1
  .line 94
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->hasPermission()Z
    move-result v0
    if-nez v0, :L0
  .line 95
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->checkPermission()V
    goto :L1
  :L0
  .line 97
    invoke-direct { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->android11CheckExternalStorageManager()V
  :L1
  .line 102
    sget-object v0, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/ble/BleTool;->getMBleDevice()Lcom/clj/fastble/data/BleDevice;
    move-result-object v0
    if-eqz v0, :L2
    invoke-virtual { v0 }, Lcom/clj/fastble/data/BleDevice;->getName()Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L3
  :L2
    const-string v0, "000000"
  :L3
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->titleStr:Ljava/lang/String;
  .line 103
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->tvTitle:Landroid/widget/TextView;
    sget v1, Lcom/ltwoo/estep/R$string;->device_detail_title:I
    invoke-virtual { p0, v1 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getString(I)Ljava/lang/String;
    move-result-object v1
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->titleStr:Ljava/lang/String;
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result v3
    add-int/lit8 v3, v3, -6
    iget-object v4, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->titleStr:Ljava/lang/String;
    invoke-virtual { v4 }, Ljava/lang/String;->length()I
    move-result v4
    invoke-virtual { v2, v3, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    const-string v3, "substring(...)"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, "-"
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 104
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->deviceName:Landroid/widget/TextView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string v2, "model"
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L4
    goto :L5
  :L4
    const-string v1, "ES-E6002"
  :L5
    check-cast v1, Ljava/lang/CharSequence;
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 105
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v1, "dbcId"
    invoke-virtual { v0, v1 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-string v2, "0"
    if-nez v0, :L6
    move-object v0, v2
  :L6
    iput-object v0, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->dbcId:Ljava/lang/String;
  .line 106
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v3, "dmId"
    invoke-virtual { v0, v3 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L7
    goto :L8
  :L7
    move-object v2, v0
  :L8
    iput-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->dmId:Ljava/lang/String;
  .line 107
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->tvSn:Landroid/widget/TextView;
    iget-object v2, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->titleStr:Ljava/lang/String;
    check-cast v2, Ljava/lang/CharSequence;
    invoke-virtual { v0, v2 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 108
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v2, "needBinding"
    const/4 v4, 0
    invoke-virtual { v0, v2, v4 }, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z
    move-result v0
    iput-boolean v0, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->needBinding:Z
  .line 109
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getIntent()Landroid/content/Intent;
    move-result-object v0
    const-string v5, "bikeGear"
    invoke-virtual { v0, v5, v4 }, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    move-result v0
    iput v0, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->bikeGear:I
  .line 111
    new-instance v0, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;
    invoke-direct { v0 }, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;-><init>()V
  .line 112
    new-instance v6, Landroid/os/Bundle;
    invoke-direct { v6 }, Landroid/os/Bundle;-><init>()V
  .line 113
    iget v7, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->bikeGear:I
    invoke-virtual { v6, v5, v7 }, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
  .line 114
    iget-object v5, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->dbcId:Ljava/lang/String;
    invoke-virtual { v6, v1, v5 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
  .line 115
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getIntent()Landroid/content/Intent;
    move-result-object v1
    const-string v5, "defaultGear"
    invoke-virtual { v1, v5 }, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-nez v1, :L9
    const-string v1, ""
  :L9
    invoke-virtual { v6, v5, v1 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
  .line 116
    iget-boolean v1, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->needBinding:Z
    invoke-virtual { v6, v2, v1 }, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V
  .line 117
    iget-object v1, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->dmId:Ljava/lang/String;
    invoke-virtual { v6, v3, v1 }, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
  .line 118
    invoke-virtual { v0, v6 }, Lcom/ltwoo/estep/module/device/detail_2606/RearDerailleur2606Fragment;->setArguments(Landroid/os/Bundle;)V
  .line 119
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2606/Shifter2606Fragment;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/device/detail_2606/Shifter2606Fragment;-><init>()V
    const/4 v2, 2
  .line 121
    new-array v2, v2, [Lcom/ltwoo/estep/base/BaseBindingFragment;
    aput-object v0, v2, v4
    const/4 v0, 1
    aput-object v1, v2, v0
    invoke-static { v2 }, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
  .line 122
    sget-object v1, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;->Companion:Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v2
    check-cast v2, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object v2, v2, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    const-string/jumbo v3, "vpCtrl"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v2, Landroidx/viewpager/widget/ViewPager;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v3
    check-cast v3, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object v3, v3, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    const/4 v5, 4
    const/4 v6, 0
    const/4 v4, 0
    invoke-static/range { v1 .. v6 }, Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;->install$default(Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;ILjava/lang/Object;)Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;
  .line 123
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v1
    check-cast v1, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object v1, v1, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->vpCtrl:Lcom/ltwoo/estep/view/ViewPagerForScrollView;
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;
    move-result-object v2
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$initData$1;
    invoke-direct { v3, v0, v2 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$initData$1;-><init>(Ljava/util/List;Landroidx/fragment/app/FragmentManager;)V
    check-cast v3, Landroidx/viewpager/widget/PagerAdapter;
    invoke-virtual { v1, v3 }, Lcom/ltwoo/estep/view/ViewPagerForScrollView;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V
    return-void
.end method

.method public initListener()V
  .registers 5
  .line 324
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->dslTabLayout:Lcom/angcyo/tablayout/DslTabLayout;
    if-eqz v0, :L0
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda0;-><init>(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;)V
    const/4 v2, 1
    const/4 v3, 0
    invoke-static { v0, v3, v1, v2, v3 }, Lcom/angcyo/tablayout/DslTabLayout;->observeIndexChange$default(Lcom/angcyo/tablayout/DslTabLayout;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;ILjava/lang/Object;)V
  :L0
  .line 337
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->ivManage:Landroid/widget/ImageView;
    check-cast v0, Landroid/view/View;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda2;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda2;-><init>(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;)V
    const-wide/16 v2, 1000
    invoke-static { v0, v2, v3, v1 }, Lcom/blankj/utilcode/util/ClickUtils;->applySingleDebouncing(Landroid/view/View;JLandroid/view/View$OnClickListener;)V
  .line 348
    invoke-virtual { p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getBinding()Landroidx/viewbinding/ViewBinding;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/Act2601DeviceDetailBinding;->include:Lcom/ltwoo/estep/databinding/TopBarBinding;
    iget-object v0, v0, Lcom/ltwoo/estep/databinding/TopBarBinding;->ivBack:Landroid/widget/ImageView;
    new-instance v1, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda3;
    invoke-direct { v1, p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda3;-><init>(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;)V
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public initView()V
  .registers 9
  .line 135
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V
  .line 136
    sget v0, Lcom/ltwoo/estep/R$string;->loading:I
    invoke-virtual { p0, v0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->getString(I)Ljava/lang/String;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .line 137
    sget-object v1, Lcom/ltwoo/estep/ble/BleTool;->INSTANCE:Lcom/ltwoo/estep/ble/BleTool;
    new-instance v2, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda7;
    invoke-direct { v2, p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda7;-><init>(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;)V
    new-instance v3, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda8;
    invoke-direct { v3 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda8;-><init>()V
    new-instance v4, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda9;
    invoke-direct { v4, p0 }, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity$$ExternalSyntheticLambda9;-><init>(Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;)V
    const/16 v6, 8
    const/4 v7, 0
    const/4 v5, 0
    invoke-static/range { v1 .. v7 }, Lcom/ltwoo/estep/ble/BleTool;->openNotify$default(Lcom/ltwoo/estep/ble/BleTool;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lcom/clj/fastble/data/BleDevice;ILjava/lang/Object;)V
    return-void
.end method

.method protected onDestroy()V
  .registers 2
  .line 354
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    invoke-virtual { v0, p0 }, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V
  .line 355
    invoke-static { }, Lcom/clj/fastble/BleManager;->getInstance()Lcom/clj/fastble/BleManager;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/clj/fastble/BleManager;->destroy()V
  .line 356
    invoke-super { p0 }, Lcom/ltwoo/estep/base/BaseBindingActivity;->onDestroy()V
    return-void
.end method

.method public final onGetMessage(Lcom/ltwoo/estep/module/device/detail_2601/event/SetGearEvent;)V
  .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
    threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
  .end annotation
  .registers 3
    const-string v0, "event"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 87
    iget p1, p1, Lcom/ltwoo/estep/module/device/detail_2601/event/SetGearEvent;->gear:I
    iput p1, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->bikeGear:I
    return-void
.end method

.method public onPermissionsDenied(ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 3
    const-string p1, "perms"
    invoke-static { p2, p1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    return-void
.end method

.method public final setTitleStr(Ljava/lang/String;)V
  .registers 3
    const-string v0, "<set-?>"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 32
    iput-object p1, p0, Lcom/ltwoo/estep/module/device/detail_2606/Detail2606Activity;->titleStr:Ljava/lang/String;
    return-void
.end method
