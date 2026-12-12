.class public final Lcom/baidu/trace/aa;
.super Ljava/lang/Object;

.field protected static a:I = 16

.field private b:Landroid/net/wifi/WifiManager;

.field private c:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;"
    }
  .end annotation
.end field

.field private d:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;"
    }
  .end annotation
.end field

.field private e:J

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;)V
  .registers 3
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const-string/jumbo v0, "wifi"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/net/wifi/WifiManager;
    iput-object p1, p0, Lcom/baidu/trace/aa;->b:Landroid/net/wifi/WifiManager;
    return-void
.end method

.method protected final a(Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Lcom/baidu/trace/bo;",
      ">;)V"
    }
  .end annotation
  .registers 13
    iget-object v0, p0, Lcom/baidu/trace/aa;->b:Landroid/net/wifi/WifiManager;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->startScan()Z
    iget-object v0, p0, Lcom/baidu/trace/aa;->b:Landroid/net/wifi/WifiManager;
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
  :L0
    iget-object v0, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    const/4 v1, 0
    const/4 v2, 1
    if-eqz v0, :L6
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-gtz v0, :L1
    goto :L6
  :L1
    iget-object v0, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    sub-int/2addr v0, v2
    move v3, v2
  :L2
    if-lez v0, :L6
    if-eqz v3, :L6
    move v3, v1
    move v4, v3
  :L3
    if-ge v4, v0, :L5
    iget-object v5, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    invoke-interface { v5, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroid/net/wifi/ScanResult;
    iget v5, v5, Landroid/net/wifi/ScanResult;->level:I
    iget-object v6, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    add-int/lit8 v7, v4, 1
    invoke-interface { v6, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Landroid/net/wifi/ScanResult;
    iget v6, v6, Landroid/net/wifi/ScanResult;->level:I
    if-ge v5, v6, :L4
    iget-object v3, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    invoke-interface { v3, v7 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/net/wifi/ScanResult;
    iget-object v5, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    invoke-interface { v5, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Landroid/net/wifi/ScanResult;
    invoke-interface { v5, v7, v6 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    iget-object v5, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    invoke-interface { v5, v4, v3 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    move v3, v2
  :L4
    move v4, v7
    goto :L3
  :L5
    add-int/lit8 v0, v0, -1
    goto :L2
  :L6
    iget-object v0, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    iget-object v3, p0, Lcom/baidu/trace/aa;->d:Ljava/util/List;
    invoke-static { v0, v3 }, Lcom/baidu/trace/b/g;->a(Ljava/util/List;Ljava/util/List;)Z
    move-result v0
    const-wide/16 v3, 0
    const/4 v5, 0
    if-eqz v0, :L9
    invoke-static { }, Lcom/baidu/trace/b/g;->b()J
    move-result-wide v6
    iget-wide v8, p0, Lcom/baidu/trace/aa;->e:J
    sub-long/2addr v6, v8
    cmp-long v0, v6, v3
    if-ltz v0, :L9
    const-wide/16 v8, 30
    cmp-long v0, v6, v8
    if-lez v0, :L7
    goto :L9
  :L7
    iget-object v0, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    if-eqz v0, :L8
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    iput-object v5, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
  :L8
    iget-object v0, p0, Lcom/baidu/trace/aa;->d:Ljava/util/List;
    iput-object v0, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    goto :L11
  :L9
    iget-object v0, p0, Lcom/baidu/trace/aa;->d:Ljava/util/List;
    if-eqz v0, :L10
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    iput-object v5, p0, Lcom/baidu/trace/aa;->d:Ljava/util/List;
  :L10
    iget-object v0, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    iput-object v0, p0, Lcom/baidu/trace/aa;->d:Ljava/util/List;
    invoke-static { }, Lcom/baidu/trace/b/g;->b()J
    move-result-wide v6
    iput-wide v6, p0, Lcom/baidu/trace/aa;->e:J
  :L11
    iget-object v0, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    if-nez v0, :L12
    goto/16 :L25
  :L12
    sget v6, Lcom/baidu/trace/aa;->a:I
    if-eqz v6, :L13
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    sget v6, Lcom/baidu/trace/aa;->a:I
    if-le v0, v6, :L13
    goto :L14
  :L13
    iget-object v0, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v6
  :L14
    move v0, v1
  :L15
    if-ge v0, v6, :L25
    new-instance v7, Lcom/baidu/trace/bo;
    invoke-direct { v7 }, Lcom/baidu/trace/bo;-><init>()V
    iget-object v8, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    invoke-interface { v8, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Landroid/net/wifi/ScanResult;
    iget-object v8, v8, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;
    invoke-static { v8 }, Lcom/baidu/trace/b/f;->b(Ljava/lang/String;)[B
    move-result-object v8
    iput-object v8, v7, Lcom/baidu/trace/bo;->a:[B
    iget-object v8, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    invoke-interface { v8, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Landroid/net/wifi/ScanResult;
    iget v8, v8, Landroid/net/wifi/ScanResult;->level:I
    invoke-static { v8 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v8
    invoke-virtual { v8 }, Ljava/lang/Integer;->byteValue()B
    move-result v8
    iput-byte v8, v7, Lcom/baidu/trace/bo;->b:B
    iget-object v8, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    invoke-interface { v8, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Landroid/net/wifi/ScanResult;
    iget-object v8, v8, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;
    invoke-static { v8 }, Lcom/baidu/trace/b/f;->a(Ljava/lang/String;)[B
    move-result-object v8
    iput-object v8, v7, Lcom/baidu/trace/bo;->c:[B
    iget-object v8, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    invoke-interface { v8, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Landroid/net/wifi/ScanResult;
    iget-object v8, v8, Landroid/net/wifi/ScanResult;->capabilities:Ljava/lang/String;
    if-eqz v8, :L17
    const-string v9, "WPA"
    invoke-virtual { v8, v9 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v9
    if-nez v9, :L16
    const-string/jumbo v9, "wpa"
    invoke-virtual { v8, v9 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v9
    if-nez v9, :L16
    const-string v9, "WEP"
    invoke-virtual { v8, v9 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v9
    if-nez v9, :L16
    const-string/jumbo v9, "wep"
    invoke-virtual { v8, v9 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v8
    if-eqz v8, :L17
  :L16
    iput-byte v2, v7, Lcom/baidu/trace/bo;->d:B
    goto :L18
  :L17
    iput-byte v1, v7, Lcom/baidu/trace/bo;->d:B
  :L18
    iget-wide v8, p0, Lcom/baidu/trace/aa;->e:J
    cmp-long v8, v8, v3
    if-eqz v8, :L19
    invoke-static { }, Lcom/baidu/trace/b/g;->b()J
  :L19
    iget-object v8, p0, Lcom/baidu/trace/aa;->b:Landroid/net/wifi/WifiManager;
    if-eqz v8, :L21
    invoke-virtual { v8 }, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;
    move-result-object v8
    if-eqz v8, :L21
    invoke-virtual { v8 }, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;
    move-result-object v8
    invoke-static { v8 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v9
    if-eqz v9, :L20
    goto :L21
  :L20
    const-string v9, "\""
    invoke-virtual { v8, v9 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v10
    if-eqz v10, :L22
    invoke-virtual { v8, v9 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v9
    if-eqz v9, :L22
    invoke-virtual { v8 }, Ljava/lang/String;->length()I
    move-result v9
    sub-int/2addr v9, v2
    invoke-virtual { v8, v2, v9 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v8
    goto :L22
  :L21
    move-object v8, v5
  :L22
    iget-object v9, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    invoke-interface { v9, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Landroid/net/wifi/ScanResult;
    iget-object v9, v9, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;
    invoke-static { v8 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v10
    if-nez v10, :L23
    invoke-virtual { v8, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L23
    iput-byte v2, v7, Lcom/baidu/trace/bo;->e:B
    goto :L24
  :L23
    iput-byte v1, v7, Lcom/baidu/trace/bo;->e:B
  :L24
    invoke-virtual { p1, v7 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto/16 :L15
  :L25
    return-void
.end method

.method protected final a()Z
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/aa;->b:Landroid/net/wifi/WifiManager;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z
    move-result v0
    if-nez v0, :L2
    iget-object v0, p0, Lcom/baidu/trace/aa;->b:Landroid/net/wifi/WifiManager;
    invoke-virtual { v0 }, Landroid/net/wifi/WifiManager;->isScanAlwaysAvailable()Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
    return v0
  :L1
    return v1
  :L2
    return v0
.end method

.method protected final b()V
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    iput-object v1, p0, Lcom/baidu/trace/aa;->c:Ljava/util/List;
  :L0
    iget-object v0, p0, Lcom/baidu/trace/aa;->d:Ljava/util/List;
    if-eqz v0, :L1
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    iput-object v1, p0, Lcom/baidu/trace/aa;->d:Ljava/util/List;
  :L1
    return-void
.end method
