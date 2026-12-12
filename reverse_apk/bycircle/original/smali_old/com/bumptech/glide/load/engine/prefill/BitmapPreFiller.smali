.class public final Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;
.super Ljava/lang/Object;
.source "BitmapPreFiller.java"

.field private final bitmapPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;

.field private current:Lcom/bumptech/glide/load/engine/prefill/BitmapPreFillRunner;

.field private final defaultFormat:Lcom/bumptech/glide/load/DecodeFormat;

.field private final memoryCache:Lcom/bumptech/glide/load/engine/cache/MemoryCache;

.method public constructor <init>(Lcom/bumptech/glide/load/engine/cache/MemoryCache;Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Lcom/bumptech/glide/load/DecodeFormat;)V
  .registers 4
  .line 25
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 26
    iput-object p1, p0, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;->memoryCache:Lcom/bumptech/glide/load/engine/cache/MemoryCache;
  .line 27
    iput-object p2, p0, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;->bitmapPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;
  .line 28
    iput-object p3, p0, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;->defaultFormat:Lcom/bumptech/glide/load/DecodeFormat;
    return-void
.end method

.method private static getSizeInBytes(Lcom/bumptech/glide/load/engine/prefill/PreFillType;)I
  .registers 3
  .line 78
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/prefill/PreFillType;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/prefill/PreFillType;->getHeight()I
    move-result v1
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/engine/prefill/PreFillType;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object p0
    invoke-static { v0, v1, p0 }, Lcom/bumptech/glide/util/Util;->getBitmapByteSize(IILandroid/graphics/Bitmap$Config;)I
    move-result p0
    return p0
.end method

.method varargs generateAllocationOrder([Lcom/bumptech/glide/load/engine/prefill/PreFillType;)Lcom/bumptech/glide/load/engine/prefill/PreFillQueue;
  .registers 9
  .line 56
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;->memoryCache:Lcom/bumptech/glide/load/engine/cache/MemoryCache;
  .line 57
    invoke-interface { v0 }, Lcom/bumptech/glide/load/engine/cache/MemoryCache;->getMaxSize()J
    move-result-wide v0
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;->memoryCache:Lcom/bumptech/glide/load/engine/cache/MemoryCache;
    invoke-interface { v2 }, Lcom/bumptech/glide/load/engine/cache/MemoryCache;->getCurrentSize()J
    move-result-wide v2
    sub-long/2addr v0, v2
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;->bitmapPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;
    invoke-interface { v2 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;->getMaxSize()J
    move-result-wide v2
    add-long/2addr v0, v2
  .line 60
    array-length v2, p1
    const/4 v3, 0
    move v4, v3
    move v5, v4
  :L0
    if-ge v4, v2, :L1
    aget-object v6, p1, v4
  .line 61
    invoke-virtual { v6 }, Lcom/bumptech/glide/load/engine/prefill/PreFillType;->getWeight()I
    move-result v6
    add-int/2addr v5, v6
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
    long-to-float v0, v0
    int-to-float v1, v5
    div-float/2addr v0, v1
  .line 66
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
  .line 67
    array-length v2, p1
  :L2
    if-ge v3, v2, :L3
    aget-object v4, p1, v3
  .line 68
    invoke-virtual { v4 }, Lcom/bumptech/glide/load/engine/prefill/PreFillType;->getWeight()I
    move-result v5
    int-to-float v5, v5
    mul-float/2addr v5, v0
    invoke-static { v5 }, Ljava/lang/Math;->round(F)I
    move-result v5
  .line 69
    invoke-static { v4 }, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;->getSizeInBytes(Lcom/bumptech/glide/load/engine/prefill/PreFillType;)I
    move-result v6
  .line 70
    div-int/2addr v5, v6
  .line 71
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    invoke-interface { v1, v4, v5 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    add-int/lit8 v3, v3, 1
    goto :L2
  :L3
  .line 74
    new-instance p1, Lcom/bumptech/glide/load/engine/prefill/PreFillQueue;
    invoke-direct { p1, v1 }, Lcom/bumptech/glide/load/engine/prefill/PreFillQueue;-><init>(Ljava/util/Map;)V
    return-object p1
.end method

.method public varargs preFill([Lcom/bumptech/glide/load/engine/prefill/PreFillType$Builder;)V
  .registers 7
  .line 33
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;->current:Lcom/bumptech/glide/load/engine/prefill/BitmapPreFillRunner;
    if-eqz v0, :L0
  .line 34
    invoke-virtual { v0 }, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFillRunner;->cancel()V
  :L0
  .line 37
    array-length v0, p1
    new-array v0, v0, [Lcom/bumptech/glide/load/engine/prefill/PreFillType;
    const/4 v1, 0
  :L1
  .line 38
    array-length v2, p1
    if-ge v1, v2, :L5
  .line 39
    aget-object v2, p1, v1
  .line 40
    invoke-virtual { v2 }, Lcom/bumptech/glide/load/engine/prefill/PreFillType$Builder;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object v3
    if-nez v3, :L4
  .line 42
    iget-object v3, p0, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;->defaultFormat:Lcom/bumptech/glide/load/DecodeFormat;
    sget-object v4, Lcom/bumptech/glide/load/DecodeFormat;->PREFER_ARGB_8888:Lcom/bumptech/glide/load/DecodeFormat;
    if-ne v3, v4, :L2
  .line 43
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    goto :L3
  :L2
  .line 44
    sget-object v3, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;
  :L3
  .line 41
    invoke-virtual { v2, v3 }, Lcom/bumptech/glide/load/engine/prefill/PreFillType$Builder;->setConfig(Landroid/graphics/Bitmap$Config;)Lcom/bumptech/glide/load/engine/prefill/PreFillType$Builder;
  :L4
  .line 46
    invoke-virtual { v2 }, Lcom/bumptech/glide/load/engine/prefill/PreFillType$Builder;->build()Lcom/bumptech/glide/load/engine/prefill/PreFillType;
    move-result-object v2
    aput-object v2, v0, v1
    add-int/lit8 v1, v1, 1
    goto :L1
  :L5
  .line 49
    invoke-virtual { p0, v0 }, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;->generateAllocationOrder([Lcom/bumptech/glide/load/engine/prefill/PreFillType;)Lcom/bumptech/glide/load/engine/prefill/PreFillQueue;
    move-result-object p1
  .line 50
    new-instance v0, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFillRunner;
    iget-object v1, p0, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;->bitmapPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;
    iget-object v2, p0, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;->memoryCache:Lcom/bumptech/glide/load/engine/cache/MemoryCache;
    invoke-direct { v0, v1, v2, p1 }, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFillRunner;-><init>(Lcom/bumptech/glide/load/engine/bitmap_recycle/BitmapPool;Lcom/bumptech/glide/load/engine/cache/MemoryCache;Lcom/bumptech/glide/load/engine/prefill/PreFillQueue;)V
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/prefill/BitmapPreFiller;->current:Lcom/bumptech/glide/load/engine/prefill/BitmapPreFillRunner;
  .line 51
    invoke-static { v0 }, Lcom/bumptech/glide/util/Util;->postOnUiThread(Ljava/lang/Runnable;)V
    return-void
.end method
