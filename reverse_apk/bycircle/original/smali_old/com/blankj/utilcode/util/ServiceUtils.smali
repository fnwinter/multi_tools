.class public final Lcom/blankj/utilcode/util/ServiceUtils;
.super Ljava/lang/Object;
.source "ServiceUtils.java"

.method private constructor <init>()V
  .registers 3
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 27
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 194
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0, p0, p1, p2 }, Landroid/app/Application;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
  :L1
    goto :L3
  :L2
    move-exception p0
  .line 196
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    return-void
.end method

.method public static bindService(Ljava/lang/Class;Landroid/content/ServiceConnection;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;",
      "Landroid/content/ServiceConnection;",
      "I)V"
    }
  .end annotation
  .registers 5
  .line 171
    new-instance v0, Landroid/content/Intent;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-direct { v0, v1, p0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-static { v0, p1, p2 }, Lcom/blankj/utilcode/util/ServiceUtils;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)V
    return-void
.end method

.method public static bindService(Ljava/lang/String;Landroid/content/ServiceConnection;I)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 146
    invoke-static { p0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object p0
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/ServiceUtils;->bindService(Ljava/lang/Class;Landroid/content/ServiceConnection;I)V
  :L1
    goto :L3
  :L2
    move-exception p0
  .line 148
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    return-void
.end method

.method public static getAllRunningServices()Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 36
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    const-string v1, "activity"
    invoke-virtual { v0, v1 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/ActivityManager;
    const v1, 2147483647
  .line 37
    invoke-virtual { v0, v1 }, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;
    move-result-object v0
  .line 38
    new-instance v1, Ljava/util/HashSet;
    invoke-direct { v1 }, Ljava/util/HashSet;-><init>()V
    if-eqz v0, :L3
  .line 39
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v2
    if-nez v2, :L0
    goto :L3
  :L0
  .line 40
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/app/ActivityManager$RunningServiceInfo;
  .line 41
    iget-object v2, v2, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;
    invoke-virtual { v2 }, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
    return-object v1
  :L3
    const/4 v0, 0
    return-object v0
.end method

.method public static isServiceRunning(Ljava/lang/Class;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)Z"
    }
  .end annotation
  .registers 1
  .line 216
    invoke-virtual { p0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ServiceUtils;->isServiceRunning(Ljava/lang/String;)Z
    move-result p0
    return p0
.end method

.method public static isServiceRunning(Ljava/lang/String;)Z
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L4
  .registers 4
    const/4 v0, 0
  :L0
  .line 227
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    const-string v2, "activity"
    invoke-virtual { v1, v2 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/app/ActivityManager;
    const v2, 2147483647
  .line 228
    invoke-virtual { v1, v2 }, Landroid/app/ActivityManager;->getRunningServices(I)Ljava/util/List;
    move-result-object v1
    if-eqz v1, :L4
  .line 229
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v2
    if-nez v2, :L1
    goto :L4
  :L1
  .line 230
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/app/ActivityManager$RunningServiceInfo;
  .line 231
    iget-object v2, v2, Landroid/app/ActivityManager$RunningServiceInfo;->service:Landroid/content/ComponentName;
    invoke-virtual { v2 }, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
  :L3
    if-eqz v2, :L2
    const/4 p0, 1
    return p0
  :L4
    return v0
.end method

.method public static startService(Landroid/content/Intent;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
    const/16 v0, 32
  :L0
  .line 75
    invoke-virtual { p0, v0 }, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
  .line 77
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/app/Application;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
  :L1
    goto :L3
  :L2
    move-exception p0
  .line 82
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    return-void
.end method

.method public static startService(Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)V"
    }
  .end annotation
  .registers 3
  .line 65
    new-instance v0, Landroid/content/Intent;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-direct { v0, v1, p0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ServiceUtils;->startService(Landroid/content/Intent;)V
    return-void
.end method

.method public static startService(Ljava/lang/String;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 1
  :L0
  .line 53
    invoke-static { p0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ServiceUtils;->startService(Ljava/lang/Class;)V
  :L1
    goto :L3
  :L2
    move-exception p0
  .line 55
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
    return-void
.end method

.method public static stopService(Landroid/content/Intent;)Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 119
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/app/Application;->stopService(Landroid/content/Intent;)Z
    move-result p0
  :L1
    return p0
  :L2
    move-exception p0
  .line 121
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
    const/4 p0, 0
    return p0
.end method

.method public static stopService(Ljava/lang/Class;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)Z"
    }
  .end annotation
  .registers 3
  .line 108
    new-instance v0, Landroid/content/Intent;
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-direct { v0, v1, p0 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ServiceUtils;->stopService(Landroid/content/Intent;)Z
    move-result p0
    return p0
.end method

.method public static stopService(Ljava/lang/String;)Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 1
  :L0
  .line 94
    invoke-static { p0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ServiceUtils;->stopService(Ljava/lang/Class;)Z
    move-result p0
  :L1
    return p0
  :L2
    move-exception p0
  .line 96
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
    const/4 p0, 0
    return p0
.end method

.method public static unbindService(Landroid/content/ServiceConnection;)V
  .registers 2
  .line 206
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/app/Application;->unbindService(Landroid/content/ServiceConnection;)V
    return-void
.end method
