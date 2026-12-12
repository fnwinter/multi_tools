.class public Lcom/ltwoo/estep/module/dfu/DfuUtils;
.super Ljava/lang/Object;
.source "DfuUtils.java"

.field private static dfuUtils:Lcom/ltwoo/estep/module/dfu/DfuUtils;

.field private serviceController:Lno/nordicsemi/android/dfu/DfuServiceController;

.field private starter:Lno/nordicsemi/android/dfu/DfuServiceInitiator;

.method public constructor <init>()V
  .registers 1
  .line 14
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getInstance()Lcom/ltwoo/estep/module/dfu/DfuUtils;
  .catchall { :L0 .. :L3 } :L2
  .registers 2
  .line 21
    sget-object v0, Lcom/ltwoo/estep/module/dfu/DfuUtils;->dfuUtils:Lcom/ltwoo/estep/module/dfu/DfuUtils;
    if-nez v0, :L4
  .line 22
    const-class v0, Lcom/ltwoo/estep/module/dfu/DfuUtils;
    monitor-enter v0
  :L0
  .line 23
    sget-object v1, Lcom/ltwoo/estep/module/dfu/DfuUtils;->dfuUtils:Lcom/ltwoo/estep/module/dfu/DfuUtils;
    if-nez v1, :L1
  .line 24
    new-instance v1, Lcom/ltwoo/estep/module/dfu/DfuUtils;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/dfu/DfuUtils;-><init>()V
    sput-object v1, Lcom/ltwoo/estep/module/dfu/DfuUtils;->dfuUtils:Lcom/ltwoo/estep/module/dfu/DfuUtils;
  :L1
  .line 27
    monitor-exit v0
    goto :L4
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
  :L4
  .line 29
    sget-object v0, Lcom/ltwoo/estep/module/dfu/DfuUtils;->dfuUtils:Lcom/ltwoo/estep/module/dfu/DfuUtils;
    return-object v0
.end method

.method private isDfuServiceRunning(Landroid/content/Context;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mContext"
    }
  .end annotation
  .registers 4
  .line 76
    const-string v0, "activity"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/app/ActivityManager;
    const v0, 2147483647
  .line 77
    invoke-virtual { p1, v0 }, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/ActivityManager$RunningServiceInfo;
  .line 78
    const-class v1, Lcom/ltwoo/estep/module/dfu/DfuService;
    invoke-virtual { v1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
    iget-object v0, v0, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;
    invoke-virtual { v0 }, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p1, 1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method

.method public abortDevice(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mContext"
    }
  .end annotation
  .registers 2
  .line 65
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->isDfuServiceRunning(Landroid/content/Context;)Z
    move-result p1
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/DfuUtils;->serviceController:Lno/nordicsemi/android/dfu/DfuServiceController;
    if-eqz p1, :L0
  .line 66
    invoke-virtual { p1 }, Lno/nordicsemi/android/dfu/DfuServiceController;->abort()V
  :L0
    return-void
.end method

.method public dispose(Landroid/content/Context;Lno/nordicsemi/android/dfu/DfuProgressListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mContext",
      "dfuProgressListener"
    }
  .end annotation
  .registers 4
  .line 87
    invoke-static { p1, p2 }, Lno/nordicsemi/android/dfu/DfuServiceListenerHelper;->unregisterProgressListener(Landroid/content/Context;Lno/nordicsemi/android/dfu/DfuProgressListener;)V
  .line 88
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->isDfuServiceRunning(Landroid/content/Context;)Z
    move-result p2
    if-eqz p2, :L0
  .line 89
    iget-object p2, p0, Lcom/ltwoo/estep/module/dfu/DfuUtils;->serviceController:Lno/nordicsemi/android/dfu/DfuServiceController;
    if-eqz p2, :L0
  .line 90
    invoke-virtual { p2 }, Lno/nordicsemi/android/dfu/DfuServiceController;->abort()V
  .line 91
    new-instance p2, Landroid/content/Intent;
    const-class v0, Lcom/ltwoo/estep/module/dfu/DfuService;
    invoke-direct { p2, p1, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-virtual { p1, p2 }, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
  :L0
  .line 94
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/DfuUtils;->starter:Lno/nordicsemi/android/dfu/DfuServiceInitiator;
    const/4 p2, 0
    if-eqz p1, :L1
  .line 95
    iput-object p2, p0, Lcom/ltwoo/estep/module/dfu/DfuUtils;->starter:Lno/nordicsemi/android/dfu/DfuServiceInitiator;
  :L1
  .line 97
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/DfuUtils;->serviceController:Lno/nordicsemi/android/dfu/DfuServiceController;
    if-eqz p1, :L2
  .line 98
    iput-object p2, p0, Lcom/ltwoo/estep/module/dfu/DfuUtils;->serviceController:Lno/nordicsemi/android/dfu/DfuServiceController;
  :L2
    return-void
.end method

.method public pauseDevice(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mContext"
    }
  .end annotation
  .registers 2
  .line 58
    invoke-direct { p0, p1 }, Lcom/ltwoo/estep/module/dfu/DfuUtils;->isDfuServiceRunning(Landroid/content/Context;)Z
    move-result p1
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/ltwoo/estep/module/dfu/DfuUtils;->serviceController:Lno/nordicsemi/android/dfu/DfuServiceController;
    if-eqz p1, :L0
  .line 59
    invoke-virtual { p1 }, Lno/nordicsemi/android/dfu/DfuServiceController;->pause()V
  :L0
    return-void
.end method

.method public setDfuProgressListener(Landroid/content/Context;Lno/nordicsemi/android/dfu/DfuProgressListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "mContext",
      "dfuProgressListener"
    }
  .end annotation
  .registers 3
  .line 33
    invoke-static { p1, p2 }, Lno/nordicsemi/android/dfu/DfuServiceListenerHelper;->registerProgressListener(Landroid/content/Context;Lno/nordicsemi/android/dfu/DfuProgressListener;)V
    return-void
.end method

.method public startUpdate(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "mContext",
      "deviceMac",
      "deviceName",
      "mDeviceZipFilePath"
    }
  .end annotation
  .registers 6
    if-nez p4, :L0
    return-void
  :L0
  .line 42
    invoke-static { p1 }, Lno/nordicsemi/android/dfu/DfuServiceInitiator;->createDfuNotificationChannel(Landroid/content/Context;)V
  .line 44
    new-instance v0, Lno/nordicsemi/android/dfu/DfuServiceInitiator;
    invoke-direct { v0, p2 }, Lno/nordicsemi/android/dfu/DfuServiceInitiator;-><init>(Ljava/lang/String;)V
  .line 45
    invoke-virtual { v0, p3 }, Lno/nordicsemi/android/dfu/DfuServiceInitiator;->setDeviceName(Ljava/lang/String;)Lno/nordicsemi/android/dfu/DfuServiceInitiator;
    move-result-object p2
    const/4 p3, 0
  .line 46
    invoke-virtual { p2, p3 }, Lno/nordicsemi/android/dfu/DfuServiceInitiator;->setKeepBond(Z)Lno/nordicsemi/android/dfu/DfuServiceInitiator;
    move-result-object p2
  .line 47
    invoke-virtual { p2, p3 }, Lno/nordicsemi/android/dfu/DfuServiceInitiator;->setForceDfu(Z)Lno/nordicsemi/android/dfu/DfuServiceInitiator;
    move-result-object p2
    const/4 v0, 2
  .line 48
    invoke-virtual { p2, v0 }, Lno/nordicsemi/android/dfu/DfuServiceInitiator;->setNumberOfRetries(I)Lno/nordicsemi/android/dfu/DfuServiceInitiator;
    move-result-object p2
  .line 49
    invoke-virtual { p2, p3 }, Lno/nordicsemi/android/dfu/DfuServiceInitiator;->setPacketsReceiptNotificationsEnabled(Z)Lno/nordicsemi/android/dfu/DfuServiceInitiator;
    move-result-object p2
    const/16 p3, 12
  .line 50
    invoke-virtual { p2, p3 }, Lno/nordicsemi/android/dfu/DfuServiceInitiator;->setPacketsReceiptNotificationsValue(I)Lno/nordicsemi/android/dfu/DfuServiceInitiator;
    move-result-object p2
    const/4 p3, 1
  .line 51
    invoke-virtual { p2, p3 }, Lno/nordicsemi/android/dfu/DfuServiceInitiator;->setUnsafeExperimentalButtonlessServiceInSecureDfuEnabled(Z)Lno/nordicsemi/android/dfu/DfuServiceInitiator;
    move-result-object p2
    iput-object p2, p0, Lcom/ltwoo/estep/module/dfu/DfuUtils;->starter:Lno/nordicsemi/android/dfu/DfuServiceInitiator;
  .line 52
    invoke-virtual { p2, p4 }, Lno/nordicsemi/android/dfu/DfuServiceInitiator;->setZip(Ljava/lang/String;)Lno/nordicsemi/android/dfu/DfuServiceInitiator;
  .line 53
    iget-object p2, p0, Lcom/ltwoo/estep/module/dfu/DfuUtils;->starter:Lno/nordicsemi/android/dfu/DfuServiceInitiator;
    const-class p3, Lcom/ltwoo/estep/module/dfu/DfuService;
    invoke-virtual { p2, p1, p3 }, Lno/nordicsemi/android/dfu/DfuServiceInitiator;->start(Landroid/content/Context;Ljava/lang/Class;)Lno/nordicsemi/android/dfu/DfuServiceController;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/module/dfu/DfuUtils;->serviceController:Lno/nordicsemi/android/dfu/DfuServiceController;
    return-void
.end method
