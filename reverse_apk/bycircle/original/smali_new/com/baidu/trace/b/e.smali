.class public final Lcom/baidu/trace/b/e;
.super Ljava/lang/Object;

.method private static a(Ljava/util/List;)D
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/model/LatLng;",
      ">;)D"
    }
  .end annotation
  .registers 8
    const-wide/16 v0, 0
    if-eqz p0, :L4
    invoke-interface { p0 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-eqz v2, :L0
    goto :L4
  :L0
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v2
    const/4 v3, 2
    if-ge v2, v3, :L1
    return-wide v0
  :L1
    const/4 v2, 0
    invoke-interface { p0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/baidu/trace/model/LatLng;
    const/4 v3, 1
  :L2
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v4
    if-ge v3, v4, :L4
    invoke-interface { p0, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/baidu/trace/model/LatLng;
    invoke-static { v4 }, Lcom/baidu/trace/b/g;->a(Lcom/baidu/trace/model/LatLng;)Z
    move-result v5
    if-eqz v5, :L3
    invoke-static { v2, v4 }, Lcom/baidu/trace/b/g;->a(Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/LatLng;)D
    move-result-wide v5
    add-double/2addr v0, v5
    move-object v2, v4
  :L3
    add-int/lit8 v3, v3, 1
    goto :L2
  :L4
    return-wide v0
.end method

.method private static a([BI)I
  .registers 8
    const/4 v0, 1
    invoke-static { p0, v0, v0 }, Lcom/baidu/trace/b/e;->a([BII)[B
    move-result-object v1
    invoke-static { v1 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v1
    add-int/2addr p1, v0
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v1, :L1
    invoke-static { p0, v0, p1 }, Lcom/baidu/trace/b/e;->a([BII)[B
    move-result-object v4
    invoke-static { v4 }, Lcom/baidu/trace/b/f;->a([B)I
    move-result v4
    add-int/lit8 p1, p1, 1
    add-int/2addr p1, v4
    const/4 v4, 2
    invoke-static { p0, v4, p1 }, Lcom/baidu/trace/b/e;->a([BII)[B
    move-result-object v5
    invoke-static { v5, v2 }, Lcom/baidu/trace/b/f;->a([BI)S
    move-result v5
    add-int/2addr p1, v4
    add-int/2addr p1, v5
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
    sub-int/2addr p1, v0
    return p1
.end method

.method private static a([BIS)Lcom/baidu/trace/model/LatLng;
  .registers 8
    add-int/lit8 v0, p1, 1
    const/4 v1, 2
    invoke-static { p0, v1, v0 }, Lcom/baidu/trace/b/e;->a([BII)[B
    move-result-object v0
    const/4 v1, 0
    invoke-static { v0, v1 }, Lcom/baidu/trace/b/f;->a([BI)S
    move-result v0
    if-le v0, p2, :L0
    if-lez p2, :L0
    const/4 p0, 0
    return-object p0
  :L0
    add-int/lit8 p2, p1, 8
    const/4 v0, 4
    invoke-static { p0, v0, p2 }, Lcom/baidu/trace/b/e;->a([BII)[B
    move-result-object p2
    invoke-static { p2, v0 }, Lcom/baidu/trace/b/f;->b([BI)J
    move-result-wide v1
    long-to-double v1, v1
    add-int/lit8 p1, p1, 12
    invoke-static { p0, v0, p1 }, Lcom/baidu/trace/b/e;->a([BII)[B
    move-result-object p0
    invoke-static { p0, v0 }, Lcom/baidu/trace/b/f;->b([BI)J
    move-result-wide p0
    long-to-double p0, p0
    new-instance p2, Lcom/baidu/trace/model/LatLng;
    const-wide v3, 4693401172847886336L
    div-double/2addr p0, v3
    div-double/2addr v1, v3
    invoke-direct { p2, p0, p1, v1, v2 }, Lcom/baidu/trace/model/LatLng;-><init>(DD)V
    return-object p2
.end method

.method private static a([BS)Lcom/baidu/trace/model/LatLng;
  .registers 6
    const/4 v0, 0
    aget-byte v0, p0, v0
    invoke-static { v0 }, Lcom/baidu/trace/b/f;->a(B)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 5
    const/4 v2, 4
    invoke-virtual { v0, v2, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    const-string v3, "1"
    invoke-virtual { v1, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L0
    const/4 p0, 0
    return-object p0
  :L0
    const/4 v1, 3
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
    const/4 v0, 1
    invoke-static { p0, v0 }, Lcom/baidu/trace/b/e;->a([BI)I
    move-result v1
    add-int/2addr v1, v0
    goto :L2
  :L1
    const/4 v1, 2
  :L2
    invoke-static { p0, v1, p1 }, Lcom/baidu/trace/b/e;->a([BIS)Lcom/baidu/trace/model/LatLng;
    move-result-object p0
    return-object p0
.end method

.method private static a(Ljava/util/ArrayList;S)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Lcom/baidu/trace/az$a;",
      ">;S)",
      "Ljava/util/List<",
      "Lcom/baidu/trace/model/LatLng;",
      ">;"
    }
  .end annotation
  .registers 6
    if-eqz p0, :L5
    invoke-virtual { p0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto :L5
  :L0
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    const/4 v1, 0
  :L1
    invoke-virtual { p0 }, Ljava/util/ArrayList;->size()I
    move-result v2
    if-ge v1, v2, :L4
    invoke-virtual { p0, v1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/baidu/trace/az$a;
    if-nez v2, :L2
    goto :L3
  :L2
    iget-object v2, v2, Lcom/baidu/trace/az$a;->b:[B
    if-eqz v2, :L3
    array-length v3, v2
    if-eqz v3, :L3
    invoke-static { v2 }, Lcom/baidu/trace/b/d;->a([B)V
    invoke-static { v2, p1 }, Lcom/baidu/trace/b/e;->a([BS)Lcom/baidu/trace/model/LatLng;
    move-result-object v2
    invoke-static { v2 }, Lcom/baidu/trace/b/g;->a(Lcom/baidu/trace/model/LatLng;)Z
    move-result v3
    if-eqz v3, :L3
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L3
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
    return-object v0
  :L5
    const/4 p0, 0
    return-object p0
.end method

.method public static a(Ljava/util/ArrayList;SLjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Lcom/baidu/trace/az$a;",
      ">;S",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/track/CacheTrackInfo;",
      ">;)V"
    }
  .end annotation
  .registers 12
    if-eqz p0, :L17
    invoke-virtual { p0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto/16 :L17
  :L0
    const/4 v0, 0
    const/4 v1, 0
    if-eqz p0, :L7
    invoke-virtual { p0 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v2
    if-eqz v2, :L1
    goto :L7
  :L1
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct { v3 }, Ljava/util/ArrayList;-><init>()V
    move v4, v0
  :L2
    invoke-virtual { p0 }, Ljava/util/ArrayList;->size()I
    move-result v5
    add-int/lit8 v5, v5, -1
    if-ge v4, v5, :L6
    invoke-virtual { p0, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/baidu/trace/az$a;
    if-nez v5, :L3
    goto :L5
  :L3
    add-int/lit8 v6, v4, 1
    invoke-virtual { p0, v6 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/baidu/trace/az$a;
    if-nez v6, :L4
    goto :L5
  :L4
    invoke-virtual { v3, v5 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    iget-object v5, v5, Lcom/baidu/trace/az$a;->a:Ljava/lang/String;
    iget-object v6, v6, Lcom/baidu/trace/az$a;->a:Ljava/lang/String;
    invoke-virtual { v5, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-nez v5, :L5
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct { v5 }, Ljava/util/ArrayList;-><init>()V
    invoke-virtual { v5, v3 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    invoke-virtual { v2, v5 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    invoke-virtual { v3 }, Ljava/util/ArrayList;->clear()V
  :L5
    add-int/lit8 v4, v4, 1
    goto :L2
  :L6
    invoke-virtual { p0 }, Ljava/util/ArrayList;->size()I
    move-result v4
    add-int/lit8 v4, v4, -1
    invoke-virtual { p0, v4 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/baidu/trace/az$a;
    invoke-virtual { v3, p0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    invoke-virtual { v2, v3 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L8
  :L7
    move-object v2, v1
  :L8
    if-eqz v2, :L17
    invoke-virtual { v2 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result p0
    if-eqz p0, :L9
    goto/16 :L17
  :L9
    move p0, v0
  :L10
    invoke-virtual { v2 }, Ljava/util/ArrayList;->size()I
    move-result v3
    if-ge p0, v3, :L17
    invoke-virtual { v2, p0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/ArrayList;
    if-eqz v3, :L16
    invoke-virtual { v3 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-nez v4, :L16
    if-eqz v3, :L13
    invoke-virtual { v3 }, Ljava/util/ArrayList;->isEmpty()Z
    move-result v4
    if-eqz v4, :L11
    goto :L13
  :L11
    new-instance v4, Lcom/baidu/trace/api/track/CacheTrackInfo;
    invoke-direct { v4 }, Lcom/baidu/trace/api/track/CacheTrackInfo;-><init>()V
    invoke-virtual { v3, v0 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/baidu/trace/az$a;
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v6
    add-int/lit8 v6, v6, -1
    invoke-virtual { v3, v6 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/baidu/trace/az$a;
    iget-object v7, v5, Lcom/baidu/trace/az$a;->a:Ljava/lang/String;
    iget-object v8, v6, Lcom/baidu/trace/az$a;->a:Ljava/lang/String;
    invoke-virtual { v7, v8 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v7
    if-nez v7, :L12
    goto :L13
  :L12
    iget-object v7, v5, Lcom/baidu/trace/az$a;->a:Ljava/lang/String;
    invoke-virtual { v4, v7 }, Lcom/baidu/trace/api/track/CacheTrackInfo;->setEntityName(Ljava/lang/String;)V
    iget-wide v7, v5, Lcom/baidu/trace/az$a;->c:J
    invoke-virtual { v4, v7, v8 }, Lcom/baidu/trace/api/track/CacheTrackInfo;->setStartTime(J)V
    iget-wide v5, v6, Lcom/baidu/trace/az$a;->c:J
    invoke-virtual { v4, v5, v6 }, Lcom/baidu/trace/api/track/CacheTrackInfo;->setEndTime(J)V
    invoke-virtual { v3 }, Ljava/util/ArrayList;->size()I
    move-result v5
    invoke-virtual { v4, v5 }, Lcom/baidu/trace/api/track/CacheTrackInfo;->setTotal(I)V
    invoke-static { v3, p1 }, Lcom/baidu/trace/b/e;->a(Ljava/util/ArrayList;S)Ljava/util/List;
    move-result-object v3
    invoke-static { v3 }, Lcom/baidu/trace/b/e;->a(Ljava/util/List;)D
    move-result-wide v5
    invoke-virtual { v4, v5, v6 }, Lcom/baidu/trace/api/track/CacheTrackInfo;->setCacheDistance(D)V
    goto :L14
  :L13
    move-object v4, v1
  :L14
    if-nez v4, :L15
    goto :L16
  :L15
    invoke-interface { p2, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L16
    add-int/lit8 p0, p0, 1
    goto :L10
  :L17
    return-void
.end method

.method private static a([BII)[B
  .registers 6
    const/4 v0, 0
    if-eqz p0, :L3
    array-length v1, p0
    if-lez v1, :L3
    if-lez p1, :L3
    if-gez p2, :L0
    goto :L3
  :L0
    new-array v1, p1, [B
  :L1
    if-ge v0, p1, :L2
    array-length v2, p0
    if-ge p2, v2, :L2
    aget-byte v2, p0, p2
    aput-byte v2, v1, v0
    add-int/lit8 v0, v0, 1
    add-int/lit8 p2, p2, 1
    goto :L1
  :L2
    return-object v1
  :L3
    new-array p0, v0, [B
    return-object p0
.end method
