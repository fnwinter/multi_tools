.class Lcom/baidu/bbalbscesium/j/d$b;
.super Ljava/lang/Object;
.source ""

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/bbalbscesium/j/d;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "b"
.end annotation

.field private a:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Lcom/baidu/bbalbscesium/j/d$a;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>()V
  .registers 2
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/baidu/bbalbscesium/j/d$b;->a:Ljava/util/Map;
    return-void
.end method

.method public a()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/bbalbscesium/j/d$a;",
      ">;"
    }
  .end annotation
  .registers 8
    new-instance v0, Ljava/util/ArrayList;
    iget-object v1, p0, Lcom/baidu/bbalbscesium/j/d$b;->a:Ljava/util/Map;
    invoke-interface { v1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    new-instance v1, Lcom/baidu/bbalbscesium/j/d$b$a;
    invoke-direct { v1, p0 }, Lcom/baidu/bbalbscesium/j/d$b$a;-><init>(Lcom/baidu/bbalbscesium/j/d$b;)V
    invoke-static { v0, v1 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    new-instance v1, Ljava/util/ArrayList;
    const/4 v2, 6
    invoke-direct { v1, v2 }, Ljava/util/ArrayList;-><init>(I)V
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v3
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(II)I
    move-result v2
    const/4 v3, 0
  :L0
    if-ge v3, v2, :L2
    invoke-interface { v0, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/util/Map$Entry;
    invoke-interface { v4 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/Integer;
    invoke-virtual { v5 }, Ljava/lang/Integer;->intValue()I
    move-result v5
    const/4 v6, 1
    if-le v5, v6, :L1
    invoke-interface { v4 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v1, v4 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
    return-object v1
.end method

.method public a(Lcom/baidu/bbalbscesium/j/d$a;)V
  .registers 4
    iget-object v0, p0, Lcom/baidu/bbalbscesium/j/d$b;->a:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    const/4 v1, 1
    if-nez v0, :L0
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    goto :L1
  :L0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    add-int/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
  :L1
    iget-object v1, p0, Lcom/baidu/bbalbscesium/j/d$b;->a:Ljava/util/Map;
    invoke-interface { v1, p1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method
