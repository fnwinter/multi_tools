.class public final Lcom/baidu/trace/a/c;
.super Landroid/content/BroadcastReceiver;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Landroid/content/BroadcastReceiver;-><init>()V
    return-void
.end method

.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
  .registers 15
    if-eqz p1, :L16
    if-nez p2, :L0
    goto/16 :L16
  :L0
    invoke-virtual { p2 }, Landroid/content/Intent;->getAction()Ljava/lang/String;
    move-result-object p2
    const-string v0, "android.net.conn.CONNECTIVITY_CHANGE"
    invoke-virtual { v0, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
    const-string v0, "com.baidu.trace.action.SOCKET_RECONNECT"
    invoke-virtual { v0, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L16
  :L1
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p2
    const-string v0, "connectivity"
    invoke-virtual { p2, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Landroid/net/ConnectivityManager;
    if-nez p2, :L2
    goto/16 :L16
  :L2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    const/high16 v2, -32768
    const/4 v3, 0
    const/4 v4, 1
    if-lt v0, v1, :L9
    invoke-virtual { p2 }, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;
    move-result-object v0
    invoke-virtual { p2, v0 }, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;
    move-result-object p2
    if-eqz p2, :L11
    const/16 v0, 12
    invoke-virtual { p2, v0 }, Landroid/net/NetworkCapabilities;->hasCapability(I)Z
    move-result v0
    if-eqz v0, :L11
    invoke-virtual { p2, v4 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v0
    invoke-virtual { p2, v3 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v1
    const/4 v5, 3
    invoke-virtual { p2, v5 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v6
    const/4 v7, 6
    invoke-virtual { p2, v7 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v8
    const/4 v9, 4
    invoke-virtual { p2, v9 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result v10
    const/4 v11, 5
    invoke-virtual { p2, v11 }, Landroid/net/NetworkCapabilities;->hasTransport(I)Z
    move-result p2
    if-eqz v0, :L3
    move p2, v4
    move v5, p2
    goto :L12
  :L3
    if-eqz v1, :L4
    move v5, v3
    goto :L10
  :L4
    if-eqz v6, :L5
    goto :L10
  :L5
    if-eqz v8, :L6
    move p2, v4
    move v5, v7
    goto :L12
  :L6
    if-eqz v10, :L7
    move p2, v4
    move v5, v9
    goto :L12
  :L7
    if-eqz p2, :L8
    move p2, v4
    move v5, v11
    goto :L12
  :L8
    move v5, v2
    goto :L10
  :L9
    invoke-virtual { p2 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object p2
    if-eqz p2, :L11
    invoke-virtual { p2 }, Landroid/net/NetworkInfo;->isConnected()Z
    move-result v0
    if-eqz v0, :L11
    invoke-virtual { p2 }, Landroid/net/NetworkInfo;->isAvailable()Z
    move-result v0
    if-eqz v0, :L11
    invoke-virtual { p2 }, Landroid/net/NetworkInfo;->getType()I
    move-result v5
  :L10
    move p2, v4
    goto :L12
  :L11
    move v5, v2
    move p2, v3
  :L12
    if-eqz p2, :L15
    invoke-static { }, Lcom/baidu/trace/a/d;->h()Z
    move-result p2
    if-eqz p2, :L13
    invoke-static { }, Lcom/baidu/trace/b/g;->b()J
    move-result-wide v0
    invoke-static { }, Lcom/baidu/trace/a/d;->i()J
    move-result-wide v6
    sub-long/2addr v0, v6
    const-wide/16 v6, 60
    cmp-long p2, v0, v6
    if-lez p2, :L13
    invoke-static { v3 }, Lcom/baidu/trace/a/d;->a(Z)V
  :L13
    invoke-static { v5 }, Lcom/baidu/trace/a/d;->a(I)Z
    move-result p2
    if-nez p2, :L14
    invoke-static { p1 }, Lcom/baidu/trace/a/d;->a(Landroid/content/Context;)Z
    move-result p1
    if-eqz p1, :L16
  :L14
    invoke-static { }, Lcom/baidu/trace/a/d;->h()Z
    move-result p1
    if-nez p1, :L16
    invoke-static { v5 }, Lcom/baidu/trace/a/d;->b(I)V
    invoke-static { v4 }, Lcom/baidu/trace/a/d;->a(Z)V
    invoke-static { }, Lcom/baidu/trace/b/g;->b()J
    move-result-wide p1
    invoke-static { p1, p2 }, Lcom/baidu/trace/a/d;->a(J)V
    invoke-static { }, Lcom/baidu/trace/a/d;->a()Lcom/baidu/trace/a/d;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/baidu/trace/a/d;->d()V
    return-void
  :L15
    invoke-static { v2 }, Lcom/baidu/trace/a/d;->b(I)V
  :L16
    return-void
.end method
