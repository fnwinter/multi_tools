.class public Lcom/blankj/utilcode/util/MapUtils;
.super Ljava/lang/Object;
.source "MapUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/MapUtils$Transformer;,
    Lcom/blankj/utilcode/util/MapUtils$Closure;
  }
.end annotation

.method private constructor <init>()V
  .registers 3
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 24
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static forAllDo(Ljava/util/Map;Lcom/blankj/utilcode/util/MapUtils$Closure;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Map<",
      "TK;TV;>;",
      "Lcom/blankj/utilcode/util/MapUtils$Closure<",
      "TK;TV;>;)V"
    }
  .end annotation
  .registers 4
    if-eqz p0, :L2
    if-nez p1, :L0
    goto :L2
  :L0
  .line 140
    invoke-interface { p0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 141
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    invoke-interface { p1, v1, v0 }, Lcom/blankj/utilcode/util/MapUtils$Closure;->execute(Ljava/lang/Object;Ljava/lang/Object;)V
    goto :L1
  :L2
    return-void
.end method

.method public static isEmpty(Ljava/util/Map;)Z
  .registers 1
    if-eqz p0, :L1
  .line 104
    invoke-interface { p0 }, Ljava/util/Map;->size()I
    move-result p0
    if-nez p0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    return p0
  :L1
    const/4 p0, 1
    return p0
.end method

.method public static isNotEmpty(Ljava/util/Map;)Z
  .registers 1
  .line 116
    invoke-static { p0 }, Lcom/blankj/utilcode/util/MapUtils;->isEmpty(Ljava/util/Map;)Z
    move-result p0
    xor-int/lit8 p0, p0, 1
    return p0
.end method

.method public static varargs newHashMap([Landroid/util/Pair;)Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">([",
      "Landroid/util/Pair<",
      "TK;TV;>;)",
      "Ljava/util/HashMap<",
      "TK;TV;>;"
    }
  .end annotation
  .annotation runtime Ljava/lang/SafeVarargs;
  .end annotation
  .registers 6
  .line 41
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    if-eqz p0, :L4
  .line 42
    array-length v1, p0
    if-nez v1, :L0
    goto :L4
  :L0
  .line 45
    array-length v1, p0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, p0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 47
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;
    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;
    invoke-virtual { v0, v4, v3 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-object v0
.end method

.method public static varargs newHashTable([Landroid/util/Pair;)Ljava/util/Hashtable;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">([",
      "Landroid/util/Pair<",
      "TK;TV;>;)",
      "Ljava/util/Hashtable<",
      "TK;TV;>;"
    }
  .end annotation
  .annotation runtime Ljava/lang/SafeVarargs;
  .end annotation
  .registers 6
  .line 84
    new-instance v0, Ljava/util/Hashtable;
    invoke-direct { v0 }, Ljava/util/Hashtable;-><init>()V
    if-eqz p0, :L4
  .line 85
    array-length v1, p0
    if-nez v1, :L0
    goto :L4
  :L0
  .line 88
    array-length v1, p0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, p0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 90
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;
    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;
    invoke-virtual { v0, v4, v3 }, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-object v0
.end method

.method public static varargs newLinkedHashMap([Landroid/util/Pair;)Ljava/util/LinkedHashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">([",
      "Landroid/util/Pair<",
      "TK;TV;>;)",
      "Ljava/util/LinkedHashMap<",
      "TK;TV;>;"
    }
  .end annotation
  .annotation runtime Ljava/lang/SafeVarargs;
  .end annotation
  .registers 6
  .line 54
    new-instance v0, Ljava/util/LinkedHashMap;
    invoke-direct { v0 }, Ljava/util/LinkedHashMap;-><init>()V
    if-eqz p0, :L4
  .line 55
    array-length v1, p0
    if-nez v1, :L0
    goto :L4
  :L0
  .line 58
    array-length v1, p0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, p0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 60
    iget-object v4, v3, Landroid/util/Pair;->first:Ljava/lang/Object;
    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;
    invoke-virtual { v0, v4, v3 }, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-object v0
.end method

.method public static varargs newTreeMap(Ljava/util/Comparator;[Landroid/util/Pair;)Ljava/util/TreeMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Comparator<",
      "TK;>;[",
      "Landroid/util/Pair<",
      "TK;TV;>;)",
      "Ljava/util/TreeMap<",
      "TK;TV;>;"
    }
  .end annotation
  .annotation runtime Ljava/lang/SafeVarargs;
  .end annotation
  .registers 6
    if-eqz p0, :L5
  .line 71
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0, p0 }, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V
    if-eqz p1, :L4
  .line 72
    array-length p0, p1
    if-nez p0, :L0
    goto :L4
  :L0
  .line 75
    array-length p0, p1
    const/4 v1, 0
  :L1
    if-ge v1, p0, :L4
    aget-object v2, p1, v1
    if-nez v2, :L2
    goto :L3
  :L2
  .line 77
    iget-object v3, v2, Landroid/util/Pair;->first:Ljava/lang/Object;
    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;
    invoke-virtual { v0, v3, v2 }, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L3
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
    return-object v0
  :L5
  .line 69
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "comparator must not be null"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static varargs newUnmodifiableMap([Landroid/util/Pair;)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K:",
      "Ljava/lang/Object;",
      "V:",
      "Ljava/lang/Object;",
      ">([",
      "Landroid/util/Pair<",
      "TK;TV;>;)",
      "Ljava/util/Map<",
      "TK;TV;>;"
    }
  .end annotation
  .annotation runtime Ljava/lang/SafeVarargs;
  .end annotation
  .registers 1
  .line 36
    invoke-static { p0 }, Lcom/blankj/utilcode/util/MapUtils;->newHashMap([Landroid/util/Pair;)Ljava/util/HashMap;
    move-result-object p0
    invoke-static { p0 }, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;
    move-result-object p0
    return-object p0
.end method

.method public static size(Ljava/util/Map;)I
  .registers 1
    if-nez p0, :L0
    const/4 p0, 0
    return p0
  :L0
  .line 127
    invoke-interface { p0 }, Ljava/util/Map;->size()I
    move-result p0
    return p0
.end method

.method public static toString(Ljava/util/Map;)Ljava/lang/String;
  .registers 1
    if-nez p0, :L0
  .line 180
    const-string p0, "null"
    return-object p0
  :L0
  .line 181
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static transform(Ljava/util/Map;Lcom/blankj/utilcode/util/MapUtils$Transformer;)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<K1:",
      "Ljava/lang/Object;",
      "V1:",
      "Ljava/lang/Object;",
      "K2:",
      "Ljava/lang/Object;",
      "V2:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Map<",
      "TK1;TV1;>;",
      "Lcom/blankj/utilcode/util/MapUtils$Transformer<",
      "TK1;TV1;TK2;TV2;>;)",
      "Ljava/util/Map<",
      "TK2;TV2;>;"
    }
  .end annotation
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L1 } :L3
  .catch Ljava/lang/InstantiationException; { :L0 .. :L1 } :L2
  .registers 5
    const/4 v0, 0
    if-eqz p0, :L4
    if-nez p1, :L0
    goto :L4
  :L0
  .line 156
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->newInstance()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map;
  .line 157
    new-instance v2, Lcom/blankj/utilcode/util/MapUtils$1;
    invoke-direct { v2, p1, v1 }, Lcom/blankj/utilcode/util/MapUtils$1;-><init>(Lcom/blankj/utilcode/util/MapUtils$Transformer;Ljava/util/Map;)V
    invoke-static { p0, v2 }, Lcom/blankj/utilcode/util/MapUtils;->forAllDo(Ljava/util/Map;Lcom/blankj/utilcode/util/MapUtils$Closure;)V
  :L1
    return-object v1
  :L2
    move-exception p0
  .line 168
    invoke-virtual { p0 }, Ljava/lang/InstantiationException;->printStackTrace()V
    goto :L4
  :L3
    move-exception p0
  .line 166
    invoke-virtual { p0 }, Ljava/lang/IllegalAccessException;->printStackTrace()V
  :L4
    return-object v0
.end method
