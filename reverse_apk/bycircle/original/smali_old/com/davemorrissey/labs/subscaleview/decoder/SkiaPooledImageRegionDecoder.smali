.class public Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;
.super Ljava/lang/Object;
.implements Lcom/davemorrissey/labs/subscaleview/decoder/ImageRegionDecoder;
.source "SkiaPooledImageRegionDecoder.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
  }
.end annotation

.field private final static ASSET_PREFIX:Ljava/lang/String; = "file:///android_asset/"

.field private final static FILE_PREFIX:Ljava/lang/String; = "file://"

.field private final static RESOURCE_PREFIX:Ljava/lang/String; = "android.resource://"

.field private final static TAG:Ljava/lang/String; = "SkiaPooledImageRegionDecoder"

.field private static debug:Z = false

.field private final bitmapConfig:Landroid/graphics/Bitmap$Config;

.field private context:Landroid/content/Context;

.field private final decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;

.field private decoderPool:Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;

.field private fileLength:J

.field private final imageDimensions:Landroid/graphics/Point;

.field private final lazyInited:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private uri:Landroid/net/Uri;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 2
    const/4 v0, 0
  .line 83
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;-><init>(Landroid/graphics/Bitmap$Config;)V
    return-void
.end method

.method public constructor <init>(Landroid/graphics/Bitmap$Config;)V
  .registers 4
  .line 87
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 64
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;-><init>(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$1;)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderPool:Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
  .line 65
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>(Z)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    const-wide v0, 9223372036854775807L
  .line 76
    iput-wide v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->fileLength:J
  .line 77
    new-instance v0, Landroid/graphics/Point;
    const/4 v1, 0
    invoke-direct { v0, v1, v1 }, Landroid/graphics/Point;-><init>(II)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->imageDimensions:Landroid/graphics/Point;
  .line 78
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-direct { v0, v1 }, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->lazyInited:Ljava/util/concurrent/atomic/AtomicBoolean;
  .line 88
    invoke-static { }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->getPreferredBitmapConfig()Landroid/graphics/Bitmap$Config;
    move-result-object v0
    if-eqz p1, :L0
  .line 90
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    goto :L2
  :L0
    if-eqz v0, :L1
  .line 92
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    goto :L2
  :L1
  .line 94
    sget-object p1, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
  :L2
    return-void
.end method

.method static synthetic access$100(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;)Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
  .registers 1
  .line 58
    iget-object p0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderPool:Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
    return-object p0
.end method

.method static synthetic access$300(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;)J
  .registers 3
  .line 58
    iget-wide v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->fileLength:J
    return-wide v0
.end method

.method static synthetic access$400(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;Ljava/lang/String;)V
  .registers 2
  .line 58
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->debug(Ljava/lang/String;)V
    return-void
.end method

.method static synthetic access$500(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 1
  .line 58
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->initialiseDecoder()V
    return-void
.end method

.method private debug(Ljava/lang/String;)V
  .registers 3
  .line 469
    sget-boolean v0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->debug:Z
    if-eqz v0, :L0
  .line 470
    sget-object v0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->TAG:Ljava/lang/String;
    invoke-static { v0, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method private getNumCoresOldPhones()I
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 449
    new-instance v0, Ljava/io/File;
    const-string v1, "/sys/devices/system/cpu/"
    invoke-direct { v0, v1 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 450
    new-instance v1, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$1CpuFilter;
    invoke-direct { v1, p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$1CpuFilter;-><init>(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;)V
    invoke-virtual { v0, v1 }, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;
    move-result-object v0
  .line 451
    array-length v0, v0
  :L1
    return v0
  :L2
    const/4 v0, 1
    return v0
.end method

.method private getNumberOfCores()I
  .registers 2
  .line 430
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Runtime;->availableProcessors()I
    move-result v0
    return v0
.end method

.method private initialiseDecoder()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .catch Ljava/lang/NumberFormatException; { :L3 .. :L4 } :L5
  .catch Ljava/lang/Exception; { :L6 .. :L7 } :L7
  .catch Ljava/lang/Exception; { :L9 .. :L10 } :L10
  .catch Ljava/lang/Exception; { :L12 .. :L13 } :L13
  .catchall { :L15 .. :L16 } :L24
  .catch Ljava/lang/Exception; { :L16 .. :L17 } :L17
  .catchall { :L16 .. :L17 } :L24
  .catch Ljava/lang/Exception; { :L18 .. :L19 } :L19
  .catchall { :L21 .. :L22 } :L23
  .catch Ljava/lang/Exception; { :L25 .. :L26 } :L26
  .registers 11
  .line 159
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->uri:Landroid/net/Uri;
    invoke-virtual { v0 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v0
  .line 162
    const-string v1, "android.resource://"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    const/4 v2, 1
    const/4 v3, 0
    const-wide v4, 9223372036854775807L
    if-eqz v1, :L8
  .line 164
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->uri:Landroid/net/Uri;
    invoke-virtual { v0 }, Landroid/net/Uri;->getAuthority()Ljava/lang/String;
    move-result-object v0
  .line 165
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->context:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 166
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->context:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    goto :L1
  :L0
  .line 168
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->context:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
  .line 169
    invoke-virtual { v1, v0 }, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;
    move-result-object v1
  :L1
  .line 173
    iget-object v6, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->uri:Landroid/net/Uri;
    invoke-virtual { v6 }, Landroid/net/Uri;->getPathSegments()Ljava/util/List;
    move-result-object v6
  .line 174
    invoke-interface { v6 }, Ljava/util/List;->size()I
    move-result v7
    const/4 v8, 2
    if-ne v7, v8, :L2
  .line 175
    invoke-interface { v6, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/String;
    const-string v9, "drawable"
    invoke-virtual { v8, v9 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v8
    if-eqz v8, :L2
  .line 176
    invoke-interface { v6, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 177
    invoke-virtual { v1, v2, v9, v0 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result v0
    goto :L6
  :L2
    if-ne v7, v2, :L5
  .line 178
    invoke-interface { v6, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/CharSequence;
    invoke-static { v0 }, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L5
  :L3
  .line 180
    invoke-interface { v6, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  :L4
    goto :L6
  :L5
    move v0, v3
  :L6
  .line 185
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->context:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->openRawResourceFd(I)Landroid/content/res/AssetFileDescriptor;
    move-result-object v1
  .line 186
    invoke-virtual { v1 }, Landroid/content/res/AssetFileDescriptor;->getLength()J
    move-result-wide v4
  :L7
  .line 190
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->context:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;
    move-result-object v0
    invoke-static { v0, v3 }, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;
    move-result-object v0
    goto/16 :L20
  :L8
  .line 191
    const-string v1, "file:///android_asset/"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :L11
  .line 192
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
  :L9
  .line 194
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->context:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v1
    invoke-virtual { v1, v0 }, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    move-result-object v1
  .line 195
    invoke-virtual { v1 }, Landroid/content/res/AssetFileDescriptor;->getLength()J
    move-result-wide v4
  :L10
  .line 199
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->context:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v1
    invoke-virtual { v1, v0, v2 }, Landroid/content/res/AssetManager;->open(Ljava/lang/String;I)Ljava/io/InputStream;
    move-result-object v0
    invoke-static { v0, v3 }, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;
    move-result-object v0
    goto :L20
  :L11
  .line 200
    const-string v1, "file://"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L14
  .line 201
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1, v3 }, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/lang/String;Z)Landroid/graphics/BitmapRegionDecoder;
    move-result-object v1
  :L12
  .line 203
    new-instance v2, Ljava/io/File;
    invoke-direct { v2, v0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
  .line 204
    invoke-virtual { v2 }, Ljava/io/File;->exists()Z
    move-result v0
    if-eqz v0, :L13
  .line 205
    invoke-virtual { v2 }, Ljava/io/File;->length()J
    move-result-wide v4
  :L13
    move-object v0, v1
    goto :L20
  :L14
    const/4 v0, 0
  :L15
  .line 213
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->context:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v1
  .line 214
    iget-object v2, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->uri:Landroid/net/Uri;
    invoke-virtual { v1, v2 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v0
  .line 215
    invoke-static { v0, v3 }, Landroid/graphics/BitmapRegionDecoder;->newInstance(Ljava/io/InputStream;Z)Landroid/graphics/BitmapRegionDecoder;
    move-result-object v2
  :L16
  .line 217
    iget-object v3, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->uri:Landroid/net/Uri;
    const-string v6, "r"
    invoke-virtual { v1, v3, v6 }, Landroid/content/ContentResolver;->openAssetFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;
    move-result-object v1
    if-eqz v1, :L17
  .line 219
    invoke-virtual { v1 }, Landroid/content/res/AssetFileDescriptor;->getLength()J
    move-result-wide v4
  :L17
    if-eqz v0, :L19
  :L18
  .line 226
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L19
    move-object v0, v2
  :L20
  .line 231
    iput-wide v4, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->fileLength:J
  .line 232
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->imageDimensions:Landroid/graphics/Point;
    invoke-virtual { v0 }, Landroid/graphics/BitmapRegionDecoder;->getWidth()I
    move-result v2
    invoke-virtual { v0 }, Landroid/graphics/BitmapRegionDecoder;->getHeight()I
    move-result v3
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Point;->set(II)V
  .line 233
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { v1 }, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L21
  .line 235
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderPool:Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
    if-eqz v1, :L22
  .line 236
    invoke-static { v1, v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->access$600(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;Landroid/graphics/BitmapRegionDecoder;)V
  :L22
  .line 239
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { v0 }, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    return-void
  :L23
    move-exception v0
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { v1 }, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    throw v0
  :L24
    move-exception v1
    if-eqz v0, :L26
  :L25
  .line 226
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L26
    throw v1
.end method

.method private isLowMemory()Z
  .registers 3
  .line 458
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->context:Landroid/content/Context;
    const-string v1, "activity"
    invoke-virtual { v0, v1 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/ActivityManager;
    if-eqz v0, :L0
  .line 460
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;
    invoke-direct { v1 }, Landroid/app/ActivityManager$MemoryInfo;-><init>()V
  .line 461
    invoke-virtual { v0, v1 }, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V
  .line 462
    iget-boolean v0, v1, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z
    return v0
  :L0
    const/4 v0, 1
    return v0
.end method

.method private lazyInit()V
  .registers 5
  .line 127
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->lazyInited:Ljava/util/concurrent/atomic/AtomicBoolean;
    const/4 v1, 0
    const/4 v2, 1
    invoke-virtual { v0, v1, v2 }, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z
    move-result v0
    if-eqz v0, :L0
    iget-wide v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->fileLength:J
    const-wide v2, 9223372036854775807L
    cmp-long v0, v0, v2
    if-gez v0, :L0
  .line 128
    const-string v0, "Starting lazy init of additional decoders"
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->debug(Ljava/lang/String;)V
  .line 129
    new-instance v0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$1;
    invoke-direct { v0, p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$1;-><init>(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;)V
  .line 150
    invoke-virtual { v0 }, Ljava/lang/Thread;->start()V
  :L0
    return-void
.end method

.method public static setDebug(Z)V
  .registers 1
  .line 105
    sput-boolean p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->debug:Z
    return-void
.end method

.method protected allowAdditionalDecoder(IJ)Z
  .registers 8
    const/4 v0, 4
    const/4 v1, 0
    if-lt p1, v0, :L0
  .line 324
    const-string p1, "No additional decoders allowed, reached hard limit (4)"
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->debug(Ljava/lang/String;)V
    return v1
  :L0
    int-to-long v2, p1
    mul-long/2addr v2, p2
    const-wide/32 p2, 20971520
    cmp-long p2, v2, p2
    if-lez p2, :L1
  .line 327
    const-string p1, "No additional encoders allowed, reached hard memory limit (20Mb)"
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->debug(Ljava/lang/String;)V
    return v1
  :L1
  .line 329
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->getNumberOfCores()I
    move-result p2
    if-lt p1, p2, :L2
  .line 330
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p2, "No additional encoders allowed, limited by CPU cores ("
    invoke-direct { p1, p2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->getNumberOfCores()I
    move-result p2
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, ")"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->debug(Ljava/lang/String;)V
    return v1
  :L2
  .line 332
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->isLowMemory()Z
    move-result p2
    if-eqz p2, :L3
  .line 333
    const-string p1, "No additional encoders allowed, memory is low"
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->debug(Ljava/lang/String;)V
    return v1
  :L3
  .line 336
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "Additional decoder allowed, current count is "
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, ", estimated native memory "
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-wide/32 p2, 1048576
    div-long/2addr v2, p2
    invoke-virtual { p1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, "Mb"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->debug(Ljava/lang/String;)V
    const/4 p1, 1
    return p1
.end method

.method public decodeRegion(Landroid/graphics/Rect;I)Landroid/graphics/Bitmap;
  .catchall { :L2 .. :L3 } :L14
  .catchall { :L4 .. :L5 } :L9
  .catchall { :L6 .. :L7 } :L14
  .catchall { :L8 .. :L9 } :L9
  .catchall { :L10 .. :L14 } :L14
  .registers 5
  .line 253
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Decode region "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " on thread "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Thread;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->debug(Ljava/lang/String;)V
  .line 254
    invoke-virtual { p1 }, Landroid/graphics/Rect;->width()I
    move-result v0
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->imageDimensions:Landroid/graphics/Point;
    iget v1, v1, Landroid/graphics/Point;->x:I
    if-lt v0, v1, :L0
    invoke-virtual { p1 }, Landroid/graphics/Rect;->height()I
    move-result v0
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->imageDimensions:Landroid/graphics/Point;
    iget v1, v1, Landroid/graphics/Point;->y:I
    if-ge v0, v1, :L1
  :L0
  .line 255
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->lazyInit()V
  :L1
  .line 257
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { v0 }, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L2
  .line 259
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderPool:Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
    if-eqz v0, :L13
  .line 260
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->access$700(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;)Landroid/graphics/BitmapRegionDecoder;
    move-result-object v0
  :L3
    if-eqz v0, :L12
  :L4
  .line 263
    invoke-virtual { v0 }, Landroid/graphics/BitmapRegionDecoder;->isRecycled()Z
    move-result v1
    if-nez v1, :L12
  .line 264
    new-instance v1, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v1 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
  .line 265
    iput p2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
  .line 266
    iget-object p2, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->bitmapConfig:Landroid/graphics/Bitmap$Config;
    iput-object p2, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;
  .line 267
    invoke-virtual { v0, p1, v1 }, Landroid/graphics/BitmapRegionDecoder;->decodeRegion(Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object p1
  :L5
    if-eqz p1, :L8
    if-eqz v0, :L7
  :L6
  .line 275
    iget-object p2, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderPool:Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
    invoke-static { p2, v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->access$800(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;Landroid/graphics/BitmapRegionDecoder;)V
  :L7
  .line 281
    iget-object p2, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { p2 }, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;
    move-result-object p2
    invoke-interface { p2 }, Ljava/util/concurrent/locks/Lock;->unlock()V
    return-object p1
  :L8
  .line 269
    new-instance p1, Ljava/lang/RuntimeException;
    const-string p2, "Skia image decoder returned null bitmap - image format may not be supported"
    invoke-direct { p1, p2 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p1
  :L9
    move-exception p1
    if-eqz v0, :L11
  :L10
  .line 275
    iget-object p2, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderPool:Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
    invoke-static { p2, v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->access$800(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;Landroid/graphics/BitmapRegionDecoder;)V
  :L11
    throw p1
  :L12
    if-eqz v0, :L13
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderPool:Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
    invoke-static { p1, v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->access$800(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;Landroid/graphics/BitmapRegionDecoder;)V
  :L13
  .line 279
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string p2, "Cannot decode region after decoder has been recycled"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L14
    move-exception p1
  .line 281
    iget-object p2, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { p2 }, Ljava/util/concurrent/locks/ReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;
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
  .registers 3
  .line 116
    iput-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->context:Landroid/content/Context;
  .line 117
    iput-object p2, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->uri:Landroid/net/Uri;
  .line 118
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->initialiseDecoder()V
  .line 119
    iget-object p1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->imageDimensions:Landroid/graphics/Point;
    return-object p1
.end method

.method public declared-synchronized isReady()Z
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 2
    monitor-enter p0
  :L0
  .line 291
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderPool:Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
    if-eqz v0, :L2
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->access$900(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;)Z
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
  .line 300
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { v0 }, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->lock()V
  :L1
  .line 302
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderPool:Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
    if-eqz v0, :L2
  .line 303
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;->access$1000(Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;)V
    const/4 v0, 0
  .line 304
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderPool:Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder$DecoderPool;
  .line 305
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->context:Landroid/content/Context;
  .line 306
    iput-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->uri:Landroid/net/Uri;
  :L2
  .line 309
    iget-object v0, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
    invoke-interface { v0 }, Ljava/util/concurrent/locks/ReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/concurrent/locks/Lock;->unlock()V
  :L3
  .line 311
    monitor-exit p0
    return-void
  :L4
    move-exception v0
  :L5
  .line 309
    iget-object v1, p0, Lcom/davemorrissey/labs/subscaleview/decoder/SkiaPooledImageRegionDecoder;->decoderLock:Ljava/util/concurrent/locks/ReadWriteLock;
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
