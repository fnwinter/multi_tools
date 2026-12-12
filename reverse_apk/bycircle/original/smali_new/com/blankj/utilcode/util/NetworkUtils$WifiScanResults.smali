.class public final Lcom/blankj/utilcode/util/NetworkUtils$WifiScanResults;
.super Ljava/lang/Object;
.source "NetworkUtils.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/blankj/utilcode/util/NetworkUtils;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "WifiScanResults"
.end annotation

.field private allResults:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;"
    }
  .end annotation
.end field

.field private filterResults:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 1028
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 1025
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/blankj/utilcode/util/NetworkUtils$WifiScanResults;->allResults:Ljava/util/List;
  .line 1026
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/blankj/utilcode/util/NetworkUtils$WifiScanResults;->filterResults:Ljava/util/List;
    return-void
.end method

.method static synthetic access$500(Lcom/blankj/utilcode/util/NetworkUtils$WifiScanResults;)Ljava/util/List;
  .registers 1
  .line 1023
    iget-object p0, p0, Lcom/blankj/utilcode/util/NetworkUtils$WifiScanResults;->allResults:Ljava/util/List;
    return-object p0
.end method

.method private static filterScanResult(Ljava/util/List;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;)",
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;"
    }
  .end annotation
  .registers 5
    if-eqz p0, :L5
  .line 1045
    invoke-interface { p0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto :L5
  :L0
  .line 1048
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v1
    invoke-direct { v0, v1 }, Ljava/util/LinkedHashMap;-><init>(I)V
  .line 1049
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/net/wifi/ScanResult;
  .line 1050
    iget-object v2, v1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;
    invoke-static { v2 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v2
    if-eqz v2, :L2
    goto :L1
  :L2
  .line 1053
    iget-object v2, v1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;
    invoke-virtual { v0, v2 }, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/net/wifi/ScanResult;
    if-eqz v2, :L3
  .line 1054
    iget v2, v2, Landroid/net/wifi/ScanResult;->level:I
    iget v3, v1, Landroid/net/wifi/ScanResult;->level:I
    if-lt v2, v3, :L3
    goto :L1
  :L3
  .line 1057
    iget-object v2, v1, Landroid/net/wifi/ScanResult;->SSID:Ljava/lang/String;
    invoke-virtual { v0, v2, v1 }, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L1
  :L4
  .line 1059
    new-instance p0, Ljava/util/ArrayList;
    invoke-virtual { v0 }, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;
    move-result-object v0
    invoke-direct { p0, v0 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    return-object p0
  :L5
  .line 1046
    new-instance p0, Ljava/util/ArrayList;
    invoke-direct { p0 }, Ljava/util/ArrayList;-><init>()V
    return-object p0
.end method

.method public getAllResults()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1032
    iget-object v0, p0, Lcom/blankj/utilcode/util/NetworkUtils$WifiScanResults;->allResults:Ljava/util/List;
    return-object v0
.end method

.method public getFilterResults()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1036
    iget-object v0, p0, Lcom/blankj/utilcode/util/NetworkUtils$WifiScanResults;->filterResults:Ljava/util/List;
    return-object v0
.end method

.method public setAllResults(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Landroid/net/wifi/ScanResult;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 1040
    iput-object p1, p0, Lcom/blankj/utilcode/util/NetworkUtils$WifiScanResults;->allResults:Ljava/util/List;
  .line 1041
    invoke-static { p1 }, Lcom/blankj/utilcode/util/NetworkUtils$WifiScanResults;->filterScanResult(Ljava/util/List;)Ljava/util/List;
    move-result-object p1
    iput-object p1, p0, Lcom/blankj/utilcode/util/NetworkUtils$WifiScanResults;->filterResults:Ljava/util/List;
    return-void
.end method
