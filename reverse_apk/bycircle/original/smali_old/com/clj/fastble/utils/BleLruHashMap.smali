.class public Lcom/clj/fastble/utils/BleLruHashMap;
.super Ljava/util/LinkedHashMap;
.source "BleLruHashMap.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<K:",
    "Ljava/lang/Object;",
    "V:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/util/LinkedHashMap<",
    "TK;TV;>;"
  }
.end annotation

.field private final MAX_SIZE:I

.method public constructor <init>(I)V
  .registers 6
    int-to-double v0, p1
    const-wide/high16 v2, 16360
    div-double/2addr v0, v2
  .line 13
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    double-to-int v0, v0
    const/4 v1, 1
    add-int/2addr v0, v1
    const/high16 v2, 16192
    invoke-direct { p0, v0, v2, v1 }, Ljava/util/LinkedHashMap;-><init>(IFZ)V
  .line 14
    iput p1, p0, Lcom/clj/fastble/utils/BleLruHashMap;->MAX_SIZE:I
    return-void
.end method

.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
  .registers 4
  .line 19
    invoke-virtual { p0 }, Lcom/clj/fastble/utils/BleLruHashMap;->size()I
    move-result v0
    iget v1, p0, Lcom/clj/fastble/utils/BleLruHashMap;->MAX_SIZE:I
    if-le v0, v1, :L0
    invoke-interface { p1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    instance-of v0, v0, Lcom/clj/fastble/bluetooth/BleBluetooth;
    if-eqz v0, :L0
  .line 20
    invoke-interface { p1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/clj/fastble/bluetooth/BleBluetooth;
    invoke-virtual { p1 }, Lcom/clj/fastble/bluetooth/BleBluetooth;->disconnect()V
  :L0
  .line 22
    invoke-virtual { p0 }, Lcom/clj/fastble/utils/BleLruHashMap;->size()I
    move-result p1
    iget v0, p0, Lcom/clj/fastble/utils/BleLruHashMap;->MAX_SIZE:I
    if-le p1, v0, :L1
    const/4 p1, 1
    goto :L2
  :L1
    const/4 p1, 0
  :L2
    return p1
.end method

.method public toString()Ljava/lang/String;
  .registers 5
  .line 27
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 28
    invoke-virtual { p0 }, Lcom/clj/fastble/utils/BleLruHashMap;->entrySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Map$Entry;
  .line 29
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    filled-new-array { v3, v2 }, [Ljava/lang/Object;
    move-result-object v2
    const-string v3, "%s:%s "
    invoke-static { v3, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L0
  :L1
  .line 31
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
