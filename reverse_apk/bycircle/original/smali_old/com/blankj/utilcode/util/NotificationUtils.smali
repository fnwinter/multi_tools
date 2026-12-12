.class public Lcom/blankj/utilcode/util/NotificationUtils;
.super Ljava/lang/Object;
.source "NotificationUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;,
    Lcom/blankj/utilcode/util/NotificationUtils$Importance;
  }
.end annotation

.field public final static IMPORTANCE_DEFAULT:I = 3

.field public final static IMPORTANCE_HIGH:I = 4

.field public final static IMPORTANCE_LOW:I = 2

.field public final static IMPORTANCE_MIN:I = 1

.field public final static IMPORTANCE_NONE:I = 0

.field public final static IMPORTANCE_UNSPECIFIED:I = -1000

.method public constructor <init>()V
  .registers 1
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static areNotificationsEnabled()Z
  .registers 1
  .line 51
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { v0 }, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/core/app/NotificationManagerCompat;->areNotificationsEnabled()Z
    move-result v0
    return v0
.end method

.method public static cancel(I)V
  .registers 2
  .line 133
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { v0 }, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroidx/core/app/NotificationManagerCompat;->cancel(I)V
    return-void
.end method

.method public static cancel(Ljava/lang/String;I)V
  .registers 3
  .line 124
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { v0 }, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;
    move-result-object v0
    invoke-virtual { v0, p0, p1 }, Landroidx/core/app/NotificationManagerCompat;->cancel(Ljava/lang/String;I)V
    return-void
.end method

.method public static cancelAll()V
  .registers 1
  .line 140
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { v0 }, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;
    move-result-object v0
    invoke-virtual { v0 }, Landroidx/core/app/NotificationManagerCompat;->cancelAll()V
    return-void
.end method

.method public static getNotification(Lcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;Lcom/blankj/utilcode/util/Utils$Consumer;)Landroid/app/Notification;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "Landroidx/core/app/NotificationCompat$Builder;",
      ">;)",
      "Landroid/app/Notification;"
    }
  .end annotation
  .registers 4
  .line 101
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    const-string v1, "notification"
    invoke-virtual { v0, v1 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/NotificationManager;
  .line 103
    invoke-virtual { p0 }, Lcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;->getNotificationChannel()Landroid/app/NotificationChannel;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V
  .line 106
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-direct { v0, v1 }, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V
  .line 108
    invoke-static { p0 }, Lcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;->access$000(Lcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;)Landroid/app/NotificationChannel;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/app/NotificationChannel;->getId()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Landroidx/core/app/NotificationCompat$Builder;->setChannelId(Ljava/lang/String;)Landroidx/core/app/NotificationCompat$Builder;
    if-eqz p1, :L0
  .line 111
    invoke-interface { p1, v0 }, Lcom/blankj/utilcode/util/Utils$Consumer;->accept(Ljava/lang/Object;)V
  :L0
  .line 114
    invoke-virtual { v0 }, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;
    move-result-object p0
    return-object p0
.end method

.method private static invokePanels(Ljava/lang/String;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 163
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    const-string v1, "statusbar"
    invoke-virtual { v0, v1 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
  .line 165
    const-string v1, "android.app.StatusBarManager"
    invoke-static { v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v1
    const/4 v2, 0
  .line 166
    new-array v3, v2, [Ljava/lang/Class;
    invoke-virtual { v1, p0, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object p0
  .line 167
    new-array v1, v2, [Ljava/lang/Object;
    invoke-virtual { p0, v0, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    goto :L3
  :L2
    move-exception p0
  .line 169
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    return-void
.end method

.method public static notify(ILcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;Lcom/blankj/utilcode/util/Utils$Consumer;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "Landroidx/core/app/NotificationCompat$Builder;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 83
    invoke-static { v0, p0, p1, p2 }, Lcom/blankj/utilcode/util/NotificationUtils;->notify(Ljava/lang/String;ILcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;Lcom/blankj/utilcode/util/Utils$Consumer;)V
    return-void
.end method

.method public static notify(ILcom/blankj/utilcode/util/Utils$Consumer;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "Landroidx/core/app/NotificationCompat$Builder;",
      ">;)V"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 61
    sget-object v1, Lcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;->DEFAULT_CHANNEL_CONFIG:Lcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;
    invoke-static { v0, p0, v1, p1 }, Lcom/blankj/utilcode/util/NotificationUtils;->notify(Ljava/lang/String;ILcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;Lcom/blankj/utilcode/util/Utils$Consumer;)V
    return-void
.end method

.method public static notify(Ljava/lang/String;ILcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;Lcom/blankj/utilcode/util/Utils$Consumer;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "I",
      "Lcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "Landroidx/core/app/NotificationCompat$Builder;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 95
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { v0 }, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;
    move-result-object v0
    invoke-static { p2, p3 }, Lcom/blankj/utilcode/util/NotificationUtils;->getNotification(Lcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;Lcom/blankj/utilcode/util/Utils$Consumer;)Landroid/app/Notification;
    move-result-object p2
    invoke-virtual { v0, p0, p1, p2 }, Landroidx/core/app/NotificationManagerCompat;->notify(Ljava/lang/String;ILandroid/app/Notification;)V
    return-void
.end method

.method public static notify(Ljava/lang/String;ILcom/blankj/utilcode/util/Utils$Consumer;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "I",
      "Lcom/blankj/utilcode/util/Utils$Consumer<",
      "Landroidx/core/app/NotificationCompat$Builder;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 72
    sget-object v0, Lcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;->DEFAULT_CHANNEL_CONFIG:Lcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;
    invoke-static { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/NotificationUtils;->notify(Ljava/lang/String;ILcom/blankj/utilcode/util/NotificationUtils$ChannelConfig;Lcom/blankj/utilcode/util/Utils$Consumer;)V
    return-void
.end method

.method public static setNotificationBarVisibility(Z)V
  .registers 1
    if-eqz p0, :L0
  .line 153
    const-string p0, "expandNotificationsPanel"
    goto :L1
  :L0
  .line 155
    const-string p0, "collapsePanels"
  :L1
  .line 157
    invoke-static { p0 }, Lcom/blankj/utilcode/util/NotificationUtils;->invokePanels(Ljava/lang/String;)V
    return-void
.end method
