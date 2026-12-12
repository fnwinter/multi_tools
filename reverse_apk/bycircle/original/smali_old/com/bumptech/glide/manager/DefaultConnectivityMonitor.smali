.class final Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/manager/ConnectivityMonitor;
.source "DefaultConnectivityMonitor.java"

.field private final static TAG:Ljava/lang/String; = "ConnectivityMonitor"

.field private final connectivityReceiver:Landroid/content/BroadcastReceiver;

.field private final context:Landroid/content/Context;

.field isConnected:Z

.field private isRegistered:Z

.field final listener:Lcom/bumptech/glide/manager/ConnectivityMonitor$ConnectivityListener;

.method constructor <init>(Landroid/content/Context;Lcom/bumptech/glide/manager/ConnectivityMonitor$ConnectivityListener;)V
  .registers 4
  .line 46
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 30
    new-instance v0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor$1;
    invoke-direct { v0, p0 }, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor$1;-><init>(Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;)V
    iput-object v0, p0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->connectivityReceiver:Landroid/content/BroadcastReceiver;
  .line 47
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    iput-object p1, p0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->context:Landroid/content/Context;
  .line 48
    iput-object p2, p0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->listener:Lcom/bumptech/glide/manager/ConnectivityMonitor$ConnectivityListener;
    return-void
.end method

.method private register()V
  .catch Ljava/lang/SecurityException; { :L1 .. :L2 } :L3
  .registers 5
  .line 52
    iget-boolean v0, p0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->isRegistered:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 57
    iget-object v0, p0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->context:Landroid/content/Context;
    invoke-virtual { p0, v0 }, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->isConnected(Landroid/content/Context;)Z
    move-result v0
    iput-boolean v0, p0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->isConnected:Z
  :L1
  .line 60
    iget-object v0, p0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->context:Landroid/content/Context;
    iget-object v1, p0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->connectivityReceiver:Landroid/content/BroadcastReceiver;
    new-instance v2, Landroid/content/IntentFilter;
    const-string v3, "android.net.conn.CONNECTIVITY_CHANGE"
    invoke-direct { v2, v3 }, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;
    const/4 v0, 1
  .line 62
    iput-boolean v0, p0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->isRegistered:Z
  :L2
    goto :L4
  :L3
    move-exception v0
    const/4 v1, 5
  .line 65
    const-string v2, "ConnectivityMonitor"
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v1
    if-eqz v1, :L4
  .line 66
    const-string v1, "Failed to register"
    invoke-static { v2, v1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L4
    return-void
.end method

.method private unregister()V
  .registers 3
  .line 72
    iget-boolean v0, p0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->isRegistered:Z
    if-nez v0, :L0
    return-void
  :L0
  .line 76
    iget-object v0, p0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->context:Landroid/content/Context;
    iget-object v1, p0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->connectivityReceiver:Landroid/content/BroadcastReceiver;
    invoke-virtual { v0, v1 }, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    const/4 v0, 0
  .line 77
    iput-boolean v0, p0, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->isRegistered:Z
    return-void
.end method

.method isConnected(Landroid/content/Context;)Z
  .catch Ljava/lang/RuntimeException; { :L0 .. :L1 } :L4
  .registers 5
  .line 85
    const-string v0, "connectivity"
  .line 87
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/net/ConnectivityManager;
  .line 86
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/net/ConnectivityManager;
    const/4 v0, 1
  :L0
  .line 90
    invoke-virtual { p1 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object p1
  :L1
    if-eqz p1, :L2
  .line 101
    invoke-virtual { p1 }, Landroid/net/NetworkInfo;->isConnected()Z
    move-result p1
    if-eqz p1, :L2
    goto :L3
  :L2
    const/4 v0, 0
  :L3
    return v0
  :L4
    move-exception p1
    const/4 v1, 5
  .line 95
    const-string v2, "ConnectivityMonitor"
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v1
    if-eqz v1, :L5
  .line 96
    const-string v1, "Failed to determine connectivity status when connectivity changed"
    invoke-static { v2, v1, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L5
    return v0
.end method

.method public onDestroy()V
  .registers 1
    return-void
.end method

.method public onStart()V
  .registers 1
  .line 106
    invoke-direct { p0 }, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->register()V
    return-void
.end method

.method public onStop()V
  .registers 1
  .line 111
    invoke-direct { p0 }, Lcom/bumptech/glide/manager/DefaultConnectivityMonitor;->unregister()V
    return-void
.end method
