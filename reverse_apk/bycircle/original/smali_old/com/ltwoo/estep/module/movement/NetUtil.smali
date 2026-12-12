.class public Lcom/ltwoo/estep/module/movement/NetUtil;
.super Ljava/lang/Object;
.source "NetUtil.java"

.method public constructor <init>()V
  .registers 1
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static isNetworkAvailable(Landroid/content/Context;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L4 } :L6
  .registers 5
    const/4 v0, 0
  :L0
  .line 24
    const-string v1, "connectivity"
    invoke-virtual { p0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/net/ConnectivityManager;
    if-nez p0, :L1
    return v0
  :L1
  .line 30
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 29
    const/4 v3, 1
    if-lt v1, v2, :L3
  .line 31
    invoke-virtual { p0 }, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;
    move-result-object v1
  .line 32
    invoke-virtual { p0, v1 }, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;
    move-result-object p0
    if-eqz p0, :L2
    const/16 v1, 12
  .line 34
    invoke-virtual { p0, v1 }, Landroid/net/NetworkCapabilities;->hasCapability(I)Z
    move-result p0
    if-eqz p0, :L2
    move v0, v3
  :L2
    return v0
  :L3
  .line 37
    invoke-virtual { p0 }, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;
    move-result-object p0
    if-eqz p0, :L5
  .line 38
    invoke-virtual { p0 }, Landroid/net/NetworkInfo;->isConnected()Z
    move-result v1
    if-eqz v1, :L5
    invoke-virtual { p0 }, Landroid/net/NetworkInfo;->isAvailable()Z
    move-result p0
  :L4
    if-eqz p0, :L5
    return v3
  :L5
    return v0
  :L6
  .line 42
    const-string p0, "LTWOO_MOVEMENT"
    const-string v1, "current network is not available"
    invoke-static { p0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return v0
.end method
