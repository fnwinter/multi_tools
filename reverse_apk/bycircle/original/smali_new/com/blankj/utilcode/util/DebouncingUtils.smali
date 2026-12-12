.class public Lcom/blankj/utilcode/util/DebouncingUtils;
.super Ljava/lang/Object;
.source "DebouncingUtils.java"

.field private final static CACHE_SIZE:I = 64

.field private final static DEBOUNCING_DEFAULT_VALUE:J = 1000L

.field private final static KEY_MILLIS_MAP:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 2
  .line 24
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    const/16 v1, 64
    invoke-direct { v0, v1 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>(I)V
    sput-object v0, Lcom/blankj/utilcode/util/DebouncingUtils;->KEY_MILLIS_MAP:Ljava/util/Map;
    return-void
.end method

.method private constructor <init>()V
  .registers 3
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static clearIfNecessary(J)V
  .registers 5
  .line 77
    sget-object v0, Lcom/blankj/utilcode/util/DebouncingUtils;->KEY_MILLIS_MAP:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->size()I
    move-result v1
    const/16 v2, 64
    if-ge v1, v2, :L0
    goto :L2
  :L0
  .line 78
    invoke-interface { v0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
  .line 79
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 80
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Long;
  .line 81
    invoke-virtual { v1 }, Ljava/lang/Long;->longValue()J
    move-result-wide v1
    cmp-long v1, p0, v1
    if-ltz v1, :L1
  .line 82
    invoke-interface { v0 }, Ljava/util/Iterator;->remove()V
    goto :L1
  :L2
    return-void
.end method

.method public static isValid(Landroid/view/View;)Z
  .registers 3
    const-wide/16 v0, 1000
  .line 38
    invoke-static { p0, v0, v1 }, Lcom/blankj/utilcode/util/DebouncingUtils;->isValid(Landroid/view/View;J)Z
    move-result p0
    return p0
.end method

.method public static isValid(Landroid/view/View;J)Z
  .registers 3
  .line 49
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result p0
    invoke-static { p0 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p0
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/DebouncingUtils;->isValid(Ljava/lang/String;J)Z
    move-result p0
    return p0
.end method

.method public static isValid(Ljava/lang/String;J)Z
  .registers 8
  .line 60
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L3
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-ltz v0, :L2
  .line 66
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
  .line 67
    invoke-static { v0, v1 }, Lcom/blankj/utilcode/util/DebouncingUtils;->clearIfNecessary(J)V
  .line 68
    sget-object v2, Lcom/blankj/utilcode/util/DebouncingUtils;->KEY_MILLIS_MAP:Ljava/util/Map;
    invoke-interface { v2, p0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Long;
    if-eqz v3, :L1
  .line 69
    invoke-virtual { v3 }, Ljava/lang/Long;->longValue()J
    move-result-wide v3
    cmp-long v3, v0, v3
    if-ltz v3, :L0
    goto :L1
  :L0
    const/4 p0, 0
    return p0
  :L1
    add-long/2addr v0, p1
  .line 70
    invoke-static { v0, v1 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-interface { v2, p0, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/4 p0, 1
    return p0
  :L2
  .line 64
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "The duration is less than 0."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L3
  .line 61
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "The key is null."
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method
