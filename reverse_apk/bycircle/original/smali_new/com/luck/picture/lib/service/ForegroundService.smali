.class public Lcom/luck/picture/lib/service/ForegroundService;
.super Landroid/app/Service;
.source "ForegroundService.java"

.field private final static CHANNEL_ID:Ljava/lang/String;

.field private final static CHANNEL_NAME:Ljava/lang/String; = "com.luck.picture.lib"

.field private final static NOTIFICATION_ID:I = 1

.field private static isForegroundServiceIng:Z

.method static constructor <clinit>()V
  .registers 2
  .line 28
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "com.luck.picture.lib."
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-class v1, Lcom/luck/picture/lib/service/ForegroundService;
    invoke-virtual { v1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/luck/picture/lib/service/ForegroundService;->CHANNEL_ID:Ljava/lang/String;
    const/4 v0, 0
  .line 31
    sput-boolean v0, Lcom/luck/picture/lib/service/ForegroundService;->isForegroundServiceIng:Z
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 27
    invoke-direct { p0 }, Landroid/app/Service;-><init>()V
    return-void
.end method

.method private createForegroundNotification()Landroid/app/Notification;
  .registers 7
  .line 65
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isMaxN()Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    const/4 v0, 4
    goto :L1
  :L0
    move v0, v1
  :L1
  .line 68
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isO()Z
    move-result v2
    const/4 v3, 1
    if-eqz v2, :L2
  .line 69
    new-instance v2, Landroid/app/NotificationChannel;
    sget-object v4, Lcom/luck/picture/lib/service/ForegroundService;->CHANNEL_ID:Ljava/lang/String;
    const-string v5, "com.luck.picture.lib"
    invoke-direct { v2, v4, v5, v0 }, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V
    const v0, -16776961
  .line 70
    invoke-virtual { v2, v0 }, Landroid/app/NotificationChannel;->setLightColor(I)V
  .line 71
    invoke-virtual { v2 }, Landroid/app/NotificationChannel;->canBypassDnd()Z
  .line 72
    invoke-virtual { v2, v3 }, Landroid/app/NotificationChannel;->setBypassDnd(Z)V
  .line 73
    invoke-virtual { v2, v1 }, Landroid/app/NotificationChannel;->setLockscreenVisibility(I)V
  .line 74
    const-string v0, "notification"
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/service/ForegroundService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
  .line 75
    invoke-virtual { v0, v2 }, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
  :L2
  .line 77
    invoke-static { }, Lcom/luck/picture/lib/config/SelectorProviders;->getInstance()Lcom/luck/picture/lib/config/SelectorProviders;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/luck/picture/lib/config/SelectorProviders;->getSelectorConfig()Lcom/luck/picture/lib/config/SelectorConfig;
    move-result-object v0
  .line 78
    iget v0, v0, Lcom/luck/picture/lib/config/SelectorConfig;->chooseMode:I
    invoke-static { }, Lcom/luck/picture/lib/config/SelectMimeType;->ofAudio()I
    move-result v1
    if-ne v0, v1, :L3
  .line 79
    sget v0, Lcom/luck/picture/lib/R$string;->ps_use_sound:I
    goto :L4
  :L3
    sget v0, Lcom/luck/picture/lib/R$string;->ps_use_camera:I
  :L4
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/service/ForegroundService;->getString(I)Ljava/lang/String;
    move-result-object v0
  .line 80
    new-instance v1, Landroidx/core/app/NotificationCompat$Builder;
    sget-object v2, Lcom/luck/picture/lib/service/ForegroundService;->CHANNEL_ID:Ljava/lang/String;
    invoke-direct { v1, p0, v2 }, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    sget v2, Lcom/luck/picture/lib/R$drawable;->ps_ic_trans_1px:I
  .line 81
    invoke-virtual { v1, v2 }, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;
    move-result-object v1
  .line 82
    invoke-direct { p0 }, Lcom/luck/picture/lib/service/ForegroundService;->getAppName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;
    move-result-object v1
  .line 83
    invoke-virtual { v1, v0 }, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;
    move-result-object v0
  .line 84
    invoke-virtual { v0, v3 }, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;
    move-result-object v0
  .line 85
    invoke-virtual { v0 }, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;
    move-result-object v0
    return-object v0
.end method

.method private getAppName()Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 90
    invoke-virtual { p0 }, Lcom/luck/picture/lib/service/ForegroundService;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/luck/picture/lib/service/ForegroundService;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    move-result-object v0
  .line 91
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/service/ForegroundService;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
    move-exception v0
  .line 93
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  .line 95
    const-string v0, ""
    return-object v0
.end method

.method public static startForegroundService(Landroid/content/Context;Z)V
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L3
  .registers 3
  :L0
  .line 105
    sget-boolean v0, Lcom/luck/picture/lib/service/ForegroundService;->isForegroundServiceIng:Z
    if-nez v0, :L4
    if-eqz p1, :L4
  .line 106
    new-instance p1, Landroid/content/Intent;
    const-class v0, Lcom/luck/picture/lib/service/ForegroundService;
    invoke-direct { p1, p0, v0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 107
    invoke-static { }, Lcom/luck/picture/lib/utils/SdkVersionUtils;->isO()Z
    move-result v0
    if-eqz v0, :L1
  .line 108
    invoke-virtual { p0, p1 }, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    return-void
  :L1
  .line 110
    invoke-virtual { p0, p1 }, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
  :L2
    return-void
  :L3
    move-exception p0
  .line 114
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L4
    return-void
.end method

.method public static stopService(Landroid/content/Context;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 125
    sget-boolean v0, Lcom/luck/picture/lib/service/ForegroundService;->isForegroundServiceIng:Z
    if-eqz v0, :L3
  .line 126
    new-instance v0, Landroid/content/Intent;
    const-class v1, Lcom/luck/picture/lib/service/ForegroundService;
    invoke-direct { v0, p0, v1 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
  .line 127
    invoke-virtual { p0, v0 }, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
  :L1
    return-void
  :L2
    move-exception p0
  .line 130
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
  .registers 2
    const/4 p1, 0
    return-object p1
.end method

.method public onCreate()V
  .registers 3
  .line 40
    invoke-super { p0 }, Landroid/app/Service;->onCreate()V
  .line 41
    invoke-direct { p0 }, Lcom/luck/picture/lib/service/ForegroundService;->createForegroundNotification()Landroid/app/Notification;
    move-result-object v0
    const/4 v1, 1
  .line 42
    invoke-virtual { p0, v1, v0 }, Lcom/luck/picture/lib/service/ForegroundService;->startForeground(ILandroid/app/Notification;)V
    return-void
.end method

.method public onDestroy()V
  .registers 2
    const/4 v0, 0
  .line 53
    sput-boolean v0, Lcom/luck/picture/lib/service/ForegroundService;->isForegroundServiceIng:Z
    const/4 v0, 1
  .line 54
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/service/ForegroundService;->stopForeground(Z)V
  .line 55
    invoke-super { p0 }, Landroid/app/Service;->onDestroy()V
    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
  .registers 5
    const/4 v0, 1
  .line 47
    sput-boolean v0, Lcom/luck/picture/lib/service/ForegroundService;->isForegroundServiceIng:Z
  .line 48
    invoke-super { p0, p1, p2, p3 }, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I
    move-result p1
    return p1
.end method
