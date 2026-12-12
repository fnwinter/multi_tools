.class Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
.super Ljava/lang/Object;
.source "SkiaPooledImageRegionDecoder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "DecoderPool"
.end annotation

.field private final available:Ljava/util/concurrent/Semaphore;

.field private final decoders:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Landroid/graphics/BitmapRegionDecoder;",
      "Ljava/lang/Boolean;",
      ">;"
    }
  .end annotation
.end field

.method private constructor <init>()V
  .registers 4
  .line 344
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 345
    new-instance v0, Ljava/util/concurrent/Semaphore;
    const/4 v1, 0
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Ljava/util/concurrent/Semaphore;-><init>(IZ)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->available:Ljava/util/concurrent/Semaphore;
  .line 346
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->decoders:Ljava/util/Map;
    return-void
.end method

.method synthetic constructor <init>(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$1;)V
  .registers 2
  .line 344
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;-><init>()V
    return-void
.end method

.method static synthetic access$1000(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;)V
  .registers 1
  .line 344
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->recycle()V
    return-void
.end method

.method static synthetic access$200(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;)I
  .registers 1
  .line 344
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->size()I
    move-result p0
    return p0
.end method

.method static synthetic access$600(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;Landroid/graphics/BitmapRegionDecoder;)V
  .registers 2
  .line 344
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->add(Landroid/graphics/BitmapRegionDecoder;)V
    return-void
.end method

.method static synthetic access$700(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;)Landroid/graphics/BitmapRegionDecoder;
  .registers 1
  .line 344
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->acquire()Landroid/graphics/BitmapRegionDecoder;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$800(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;Landroid/graphics/BitmapRegionDecoder;)V
  .registers 2
  .line 344
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->release(Landroid/graphics/BitmapRegionDecoder;)V
    return-void
.end method

.method static synthetic access$900(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;)Z
  .registers 1
  .line 344
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->isEmpty()Z
    move-result p0
    return p0
.end method

.method private acquire()Landroid/graphics/BitmapRegionDecoder;
  .registers 2
  .line 366
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->available:Ljava/util/concurrent/Semaphore;
    invoke-virtual { v0 }, Ljava/util/concurrent/Semaphore;->acquireUninterruptibly()V
  .line 367
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->getNextAvailable()Landroid/graphics/BitmapRegionDecoder;
    move-result-object v0
    return-object v0
.end method

.method private declared-synchronized add(Landroid/graphics/BitmapRegionDecoder;)V
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
  :L0
  .line 383
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->decoders:Ljava/util/Map;
    const/4 v1, 0
    invoke-static { v1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v1
    invoke-interface { v0, p1, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 384
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->available:Ljava/util/concurrent/Semaphore;
    invoke-virtual { p1 }, Ljava/util/concurrent/Semaphore;->release()V
  :L1
  .line 385
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method private declared-synchronized getNextAvailable()Landroid/graphics/BitmapRegionDecoder;
  .catchall { :L0 .. :L2 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 4
    monitor-enter p0
  :L0
  .line 403
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->decoders:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 404
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Boolean;
    invoke-virtual { v2 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v2
    if-nez v2, :L1
    const/4 v0, 1
  .line 405
    invoke-static { v0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v0
    invoke-interface { v1, v0 }, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;
  .line 406
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/BitmapRegionDecoder;
  :L2
    monitor-exit p0
    return-object v0
  :L3
  .line 409
    monitor-exit p0
    const/4 v0, 0
    return-object v0
  :L4
    move-exception v0
  :L5
    monitor-exit p0
  :L6
    throw v0
.end method

.method private declared-synchronized isEmpty()Z
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 352
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->decoders:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->isEmpty()Z
    move-result v0
  :L1
    monitor-exit p0
    return v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method

.method private declared-synchronized markAsUnused(Landroid/graphics/BitmapRegionDecoder;)Z
  .catchall { :L0 .. :L2 } :L5
  .catchall { :L6 .. :L7 } :L5
  .registers 6
    monitor-enter p0
  :L0
  .line 413
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->decoders:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 414
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    if-ne p1, v3, :L1
  .line 415
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
    if-eqz p1, :L3
  .line 416
    invoke-static { v2 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    invoke-interface { v1, p1 }, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;
  :L2
  .line 417
    monitor-exit p0
    const/4 p1, 1
    return p1
  :L3
  .line 419
    monitor-exit p0
    return v2
  :L4
  .line 423
    monitor-exit p0
    return v2
  :L5
    move-exception p1
  :L6
    monitor-exit p0
  :L7
    throw p1
.end method

.method private declared-synchronized recycle()V
  .catchall { :L0 .. :L1 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 3
    monitor-enter p0
  :L0
  .line 395
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->decoders:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->isEmpty()Z
    move-result v0
    if-nez v0, :L2
  .line 396
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->acquire()Landroid/graphics/BitmapRegionDecoder;
    move-result-object v0
  .line 397
    invoke-virtual { v0 }, Landroid/graphics/BitmapRegionDecoder;->recycle()V
  .line 398
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->decoders:Ljava/util/Map;
    invoke-interface { v1, v0 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    goto :L0
  :L2
  .line 400
    monitor-exit p0
    return-void
  :L3
    move-exception v0
  :L4
    monitor-exit p0
  :L5
    throw v0
.end method

.method private release(Landroid/graphics/BitmapRegionDecoder;)V
  .registers 2
  .line 374
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->markAsUnused(Landroid/graphics/BitmapRegionDecoder;)Z
    move-result p1
    if-eqz p1, :L0
  .line 375
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->available:Ljava/util/concurrent/Semaphore;
    invoke-virtual { p1 }, Ljava/util/concurrent/Semaphore;->release()V
  :L0
    return-void
.end method

.method private declared-synchronized size()I
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 2
    monitor-enter p0
  :L0
  .line 359
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->decoders:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->size()I
    move-result v0
  :L1
    monitor-exit p0
    return v0
  :L2
    move-exception v0
  :L3
    monitor-exit p0
  :L4
    throw v0
.end method
