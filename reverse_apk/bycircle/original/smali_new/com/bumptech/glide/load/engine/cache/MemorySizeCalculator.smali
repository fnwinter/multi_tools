.class public final Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;
.super Ljava/lang/Object;
.source "MemorySizeCalculator.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$DisplayMetricsScreenDimensions;,
    Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;,
    Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$ScreenDimensions;
  }
.end annotation

.field final static BYTES_PER_ARGB_8888_PIXEL:I = 4

.field private final static LOW_MEMORY_BYTE_ARRAY_POOL_DIVISOR:I = 2

.field private final static TAG:Ljava/lang/String; = "MemorySizeCalculator"

.field private final arrayPoolSize:I

.field private final bitmapPoolSize:I

.field private final context:Landroid/content/Context;

.field private final memoryCacheSize:I

.method constructor <init>(Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;)V
  .registers 8
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 36
    iget-object v0, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->context:Landroid/content/Context;
    iput-object v0, p0, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->context:Landroid/content/Context;
  .line 39
    iget-object v0, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->activityManager:Landroid/app/ActivityManager;
    invoke-static { v0 }, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->isLowMemoryDevice(Landroid/app/ActivityManager;)Z
    move-result v0
    if-eqz v0, :L0
  .line 40
    iget v0, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->arrayPoolSizeBytes:I
    div-int/lit8 v0, v0, 2
    goto :L1
  :L0
  .line 41
    iget v0, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->arrayPoolSizeBytes:I
  :L1
    iput v0, p0, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->arrayPoolSize:I
  .line 42
    iget-object v1, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->activityManager:Landroid/app/ActivityManager;
    iget v2, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->maxSizeMultiplier:F
    iget v3, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->lowMemoryMaxSizeMultiplier:F
  .line 43
    invoke-static { v1, v2, v3 }, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->getMaxSize(Landroid/app/ActivityManager;FF)I
    move-result v1
  .line 46
    iget-object v2, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->screenDimensions:Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$ScreenDimensions;
    invoke-interface { v2 }, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$ScreenDimensions;->getWidthPixels()I
    move-result v2
  .line 47
    iget-object v3, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->screenDimensions:Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$ScreenDimensions;
    invoke-interface { v3 }, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$ScreenDimensions;->getHeightPixels()I
    move-result v3
    mul-int/2addr v2, v3
    mul-int/lit8 v2, v2, 4
    int-to-float v2, v2
  .line 50
    iget v3, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->bitmapPoolScreens:F
    mul-float/2addr v3, v2
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
  .line 52
    iget v4, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->memoryCacheScreens:F
    mul-float/2addr v2, v4
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    sub-int v4, v1, v0
    add-int v5, v2, v3
    if-gt v5, v4, :L2
  .line 56
    iput v2, p0, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->memoryCacheSize:I
  .line 57
    iput v3, p0, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->bitmapPoolSize:I
    goto :L3
  :L2
    int-to-float v2, v4
  .line 59
    iget v3, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->bitmapPoolScreens:F
    iget v4, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->memoryCacheScreens:F
    add-float/2addr v3, v4
    div-float/2addr v2, v3
  .line 60
    iget v3, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->memoryCacheScreens:F
    mul-float/2addr v3, v2
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
    iput v3, p0, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->memoryCacheSize:I
  .line 61
    iget v3, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->bitmapPoolScreens:F
    mul-float/2addr v2, v3
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    iput v2, p0, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->bitmapPoolSize:I
  :L3
    const/4 v2, 3
  .line 64
    const-string v3, "MemorySizeCalculator"
    invoke-static { v3, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v2
    if-eqz v2, :L6
  .line 65
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v4, "Calculation complete, Calculated memory cache size: "
    invoke-direct { v2, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v4, p0, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->memoryCacheSize:I
  .line 69
    invoke-direct { p0, v4 }, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->toMb(I)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v4, ", pool size: "
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    iget v4, p0, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->bitmapPoolSize:I
  .line 71
    invoke-direct { p0, v4 }, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->toMb(I)Ljava/lang/String;
    move-result-object v4
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v4, ", byte array size: "
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
  .line 73
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->toMb(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ", memory class limited? "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    if-le v5, v1, :L4
    const/4 v2, 1
    goto :L5
  :L4
    const/4 v2, 0
  :L5
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ", max size: "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 77
    invoke-direct { p0, v1 }, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->toMb(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", memoryClass: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->activityManager:Landroid/app/ActivityManager;
  .line 79
    invoke-virtual { v1 }, Landroid/app/ActivityManager;->getMemoryClass()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", isLowMemoryDevice: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object p1, p1, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator$Builder;->activityManager:Landroid/app/ActivityManager;
  .line 81
    invoke-static { p1 }, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->isLowMemoryDevice(Landroid/app/ActivityManager;)Z
    move-result p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 65
    invoke-static { v3, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L6
    return-void
.end method

.method private static getMaxSize(Landroid/app/ActivityManager;FF)I
  .registers 5
  .line 102
    invoke-virtual { p0 }, Landroid/app/ActivityManager;->getMemoryClass()I
    move-result v0
    const/high16 v1, 16
    mul-int/2addr v0, v1
  .line 103
    invoke-static { p0 }, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->isLowMemoryDevice(Landroid/app/ActivityManager;)Z
    move-result p0
    int-to-float v0, v0
    if-eqz p0, :L0
    move p1, p2
  :L0
    mul-float/2addr v0, p1
  .line 104
    invoke-static { v0 }, Ljava/lang/Math;->round(F)I
    move-result p0
    return p0
.end method

.method static isLowMemoryDevice(Landroid/app/ActivityManager;)Z
  .registers 1
  .line 119
    invoke-virtual { p0 }, Landroid/app/ActivityManager;->isLowRamDevice()Z
    move-result p0
    return p0
.end method

.method private toMb(I)Ljava/lang/String;
  .registers 5
  .line 109
    iget-object v0, p0, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->context:Landroid/content/Context;
    int-to-long v1, p1
    invoke-static { v0, v1, v2 }, Landroid/text/format/Formatter;->formatFileSize(Landroid/content/Context;J)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getArrayPoolSizeInBytes()I
  .registers 2
  .line 97
    iget v0, p0, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->arrayPoolSize:I
    return v0
.end method

.method public getBitmapPoolSize()I
  .registers 2
  .line 92
    iget v0, p0, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->bitmapPoolSize:I
    return v0
.end method

.method public getMemoryCacheSize()I
  .registers 2
  .line 87
    iget v0, p0, Lcom/bumptech/glide/load/engine/cache/MemorySizeCalculator;->memoryCacheSize:I
    return v0
.end method
