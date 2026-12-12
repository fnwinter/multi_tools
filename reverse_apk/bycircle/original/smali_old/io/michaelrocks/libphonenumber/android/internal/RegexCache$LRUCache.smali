.class Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;
.super Ljava/lang/Object;
.source "RegexCache.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lio/michaelrocks/libphonenumber/android/internal/RegexCache;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "LRUCache"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<K:",
    "Ljava/lang/Object;",
    "V:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field private map:Ljava/util/LinkedHashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/LinkedHashMap<",
      "TK;TV;>;"
    }
  .end annotation
.end field

.field private size:I

.method public constructor <init>(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "size"
    }
  .end annotation
  .registers 5
  .line 55
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 56
    iput p1, p0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;->size:I
  .line 58
    new-instance v0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache$1;
    mul-int/lit8 p1, p1, 4
    div-int/lit8 p1, p1, 3
    const/4 v1, 1
    add-int/2addr p1, v1
    const/high16 v2, 16192
    invoke-direct { v0, p0, p1, v2, v1 }, Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache$1;-><init>(Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;IFZ)V
    iput-object v0, p0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;->map:Ljava/util/LinkedHashMap;
    return-void
.end method

.method static synthetic access$000(Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;)I
  .registers 1
  .line 49
    iget p0, p0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;->size:I
    return p0
.end method

.method public declared-synchronized containsKey(Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "key"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TK;)Z"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 75
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;->map:Ljava/util/LinkedHashMap;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z
    move-result p1
  :L1
    monitor-exit p0
    return p1
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized get(Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "key"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TK;)TV;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 67
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;->map:Ljava/util/LinkedHashMap;
    invoke-virtual { v0, p1 }, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
  :L1
    monitor-exit p0
    return-object p1
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized put(Ljava/lang/Object;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "key",
      "value"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TK;TV;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
  :L0
  .line 71
    iget-object v0, p0, Lio/michaelrocks/libphonenumber/android/internal/RegexCache$LRUCache;->map:Ljava/util/LinkedHashMap;
    invoke-virtual { v0, p1, p2 }, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
  .line 72
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method
