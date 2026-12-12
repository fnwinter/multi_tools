.class public Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;
.super Ljava/lang/Object;
.implements Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
.source "SkiaImageRegionDecoder.java"

.field private final static ASSET_PREFIX:Ljava/lang/String; = "file:///android_asset/"

.field private final static FILE_PREFIX:Ljava/lang/String; = "file://"

.field private final static RESOURCE_PREFIX:Ljava/lang/String; = "android.resource://"

.field private final bitmapConfig:Landroid/graphics/Bitmap$Config;

.field private decoder:Landroid/graphics/BitmapRegionDecoder;

.field private final decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;

.method public constructor <init>()V
  .registers 2
    const/4 v0, 0
  .line 49
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;-><init>(Landroid/graphics/Bitmap$Config;)V
    return-void
.end method

.method public constructor <init>(Landroid/graphics/Bitmap$Config;)V
  .registers 4
  .line 53
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 38
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>(Z)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
  .line 54
    invoke-static { }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPreferredBitmapConfig()Landroid/graphics/Bitmap$Config;
    move-result-object v0
    if-eqz p1, :L0
  .line 56
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    goto :L2
  :L0
    if-eqz v0, :L1
  .line 58
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    goto :L2
  :L1
  .line 60
    sget-object p1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
  :L2
    return-void
.end method

.method private getDecodeLock()Ljava/util/concurrent/locks/Lock;
  .registers 2
  .line 159
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { v0 }, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v0
    return-object v0
.end method

.method public decodeRegion(Landroid/graphics/Rect;I)Landroid/graphics/Bitmap;
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L2 .. :L4 } :L4
  .registers 4
  .line 115
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->getDecodeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L0
  .line 117
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoder:Landroid/graphics/BitmapRegionDecoder;
    if-eqz v0, :L3
    invoke-virtual { v0 }, Landroid/graphics/BitmapRegionDecoder;->isRecycled()Z
    move-result v0
    if-nez v0, :L3
  .line 118
    new-instance v0, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v0 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
  .line 119
    iput p2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
  .line 120
    iget-object p2, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    iput-object p2, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;
  .line 121
    iget-object p2, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoder:Landroid/graphics/BitmapRegionDecoder;
    invoke-virtual { p2, p1, v0 }, Landroid/graphics/BitmapRegionDecoder;->decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p1
  :L1
    if-eqz p1, :L2
  .line 130
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->getDecodeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object p2
    invoke-interface { p2 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    return-object p1
  :L2
  .line 123
    new-instance p1, Ljava/lang/RuntimeException;
    const-string p2, "Skia image decoder returned null bitmap - image format may not be supported"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
  .line 127
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string p2, "Cannot decode region after decoder has been recycled"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
    move-exception p1
  .line 130
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->getDecodeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object p2
    invoke-interface { p2 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw p1
.end method

.method public init(Landroid/content/Context;Landroid/net/Uri;)Landroid/graphics/Point;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .catch Ljava/lang/NumberFormatException; { :L3 .. :L4 } :L5
  .catchall { :L10 .. :L11 } :L14
  .catch Ljava/lang/Exception; { :L12 .. :L13 } :L13
  .catch Ljava/lang/Exception; { :L15 .. :L16 } :L16
  .registers 10
  .line 67
    invoke-virtual { p2 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v0
  .line 68
    const-string v1, "android.resource://"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    const/4 v2, 1
    const/4 v3, 0
    if-eqz v1, :L7
  .line 70
    invoke-virtual { p2 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object v0
  .line 71
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 72
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    goto :L1
  :L0
  .line 74
    invoke-virtual { p1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
  .line 75
    invoke-virtual { v1, v0 }, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;
    move-result-object v1
  :L1
  .line 79
    invoke-virtual { p2 }, Landroid/net/Uri;->getPathSegments()Ljava/util/List;
    move-result-object p2
  .line 80
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result v4
    const/4 v5, 2
    if-ne v4, v5, :L2
  .line 81
    invoke-interface { p2, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    const-string v6, "drawable"
    invoke-virtual { v5, v6 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v5
    if-eqz v5, :L2
  .line 82
    invoke-interface { p2, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/String;
  .line 83
    invoke-virtual { v1, p2, v6, v0 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p2
    goto :L6
  :L2
    if-ne v4, v2, :L5
  .line 84
    invoke-interface { p2, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L5
  :L3
  .line 86
    invoke-interface { p2, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/String;
    invoke-static { p2 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result p2
  :L4
    goto :L6
  :L5
    move p2, v3
  :L6
  .line 91
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1, p2 }, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;
    move-result-object p1
    invoke-static { p1, v3 }, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;
    move-result-object p1
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoder:Landroid/graphics/BitmapRegionDecoder;
    goto :L13
  :L7
  .line 92
    const-string v1, "file:///android_asset/"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L8
  .line 93
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result p2
    invoke-virtual { v0, p2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p2
  .line 94
    invoke-virtual { p1 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object p1
    invoke-virtual { p1, p2, v2 }, Landroid/content/res/AssetManager;->open(Ljava/lang/String;I)Ljava/io/InputStream;
    move-result-object p1
    invoke-static { p1, v3 }, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;
    move-result-object p1
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoder:Landroid/graphics/BitmapRegionDecoder;
    goto :L13
  :L8
  .line 95
    const-string v1, "file://"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L9
  .line 96
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result p1
    invoke-virtual { v0, p1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/lang/String;Z)Landroid/graphics/BitmapRegionDecoder;
    move-result-object p1
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoder:Landroid/graphics/BitmapRegionDecoder;
    goto :L13
  :L9
    const/4 v0, 0
  :L10
  .line 100
    invoke-virtual { p1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p1
  .line 101
    invoke-virtual { p1, p2 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v0
  .line 102
    invoke-static { v0, v3 }, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;
    move-result-object p1
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoder:Landroid/graphics/BitmapRegionDecoder;
  :L11
    if-eqz v0, :L13
  :L12
  .line 105
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L13
  .line 109
    new-instance p1, Landroid/graphics/Point;
    iget-object p2, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoder:Landroid/graphics/BitmapRegionDecoder;
    invoke-virtual { p2 }, Landroid/graphics/BitmapRegionDecoder;->getWidth()I
    move-result p2
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoder:Landroid/graphics/BitmapRegionDecoder;
    invoke-virtual { v0 }, Landroid/graphics/BitmapRegionDecoder;->getHeight()I
    move-result v0
    invoke-direct { p1, p2, v0 }, Landroid/graphics/Point;-><init>(II)V
    return-object p1
  :L14
    move-exception p1
    if-eqz v0, :L16
  :L15
  .line 105
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L16
    throw p1
.end method

.method public declared-synchronized isReady()Z
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 2
    monitor-enter p0
  :L0
  .line 136
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoder:Landroid/graphics/BitmapRegionDecoder;
    if-eqz v0, :L2
    invoke-virtual { v0 }, Landroid/graphics/BitmapRegionDecoder;->isRecycled()Z
    move-result v0
  :L1
    if-nez v0, :L2
    const/4 v0, 1
    goto :L3
  :L2
    const/4 v0, 0
  :L3
    monitor-exit p0
    return v0
  :L4
    move-exception v0
  :L5
    monitor-exit p0
  :L6
    throw v0
.end method

.method public declared-synchronized recycle()V
  .catchall { :L0 .. :L1 } :L6
  .catchall { :L1 .. :L2 } :L4
  .catchall { :L2 .. :L3 } :L6
  .catchall { :L5 .. :L7 } :L6
  .registers 3
    monitor-enter p0
  :L0
  .line 141
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { v0 }, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L1
  .line 143
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoder:Landroid/graphics/BitmapRegionDecoder;
    invoke-virtual { v0 }, Landroid/graphics/BitmapRegionDecoder;->recycle()V
    const/4 v0, 0
  .line 144
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoder:Landroid/graphics/BitmapRegionDecoder;
  :L2
  .line 146
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { v0 }, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  :L3
  .line 148
    monitor-exit p0
    return-void
  :L4
    move-exception v0
  :L5
  .line 146
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { v1 }, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw v0
  :L6
    move-exception v0
    monitor-exit p0
  :L7
    throw v0
.end method
