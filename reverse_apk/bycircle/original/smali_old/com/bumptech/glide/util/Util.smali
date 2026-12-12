.class public final Lcom/bumptech/glide/util/Util;
.super Ljava/lang/Object;
.source "Util.java"

.field private final static HASH_ACCUMULATOR:I = 17

.field private final static HASH_MULTIPLIER:I = 31

.field private final static HEX_CHAR_ARRAY:[C

.field private final static SHA_256_CHARS:[C

.field private static volatile mainThreadHandler:Landroid/os/Handler;

.method static constructor <clinit>()V
  .registers 1
  .line 22
    const-string v0, "0123456789abcdef"
    invoke-virtual { v0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/util/Util;->HEX_CHAR_ARRAY:[C
    const/16 v0, 64
  .line 24
    new-array v0, v0, [C
    sput-object v0, Lcom/bumptech/glide/util/Util;->SHA_256_CHARS:[C
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static assertBackgroundThread()V
  .registers 2
  .line 172
    invoke-static { }, Lcom/bumptech/glide/util/Util;->isOnBackgroundThread()Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 173
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "You must call this method on a background thread"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static assertMainThread()V
  .registers 2
  .line 165
    invoke-static { }, Lcom/bumptech/glide/util/Util;->isOnMainThread()Z
    move-result v0
    if-eqz v0, :L0
    return-void
  :L0
  .line 166
    new-instance v0, Ljava/lang/IllegalArgumentException;
    const-string v1, "You must call this method on the main thread"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static bothModelsNullEquivalentOrEquals(Ljava/lang/Object;Ljava/lang/Object;)Z
  .registers 3
    if-nez p0, :L2
    if-nez p1, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
  :L2
  .line 228
    instance-of v0, p0, Lcom/bumptech/glide/load/model/Model;
    if-eqz v0, :L3
  .line 229
    check-cast p0, Lcom/bumptech/glide/load/model/Model;
    invoke-interface { p0, p1 }, Lcom/bumptech/glide/load/model/Model;->isEquivalentTo(Ljava/lang/Object;)Z
    move-result p0
    return p0
  :L3
  .line 231
    invoke-virtual { p0, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p0
    return p0
.end method

.method public static bothNullOrEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
  .registers 2
    if-nez p0, :L1
    if-nez p1, :L0
    const/4 p0, 1
    goto :L2
  :L0
    const/4 p0, 0
    goto :L2
  :L1
  .line 221
    invoke-virtual { p0, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p0
  :L2
    return p0
.end method

.method private static bytesToHex([B[C)Ljava/lang/String;
  .registers 7
    const/4 v0, 0
  :L0
  .line 46
    array-length v1, p0
    if-ge v0, v1, :L1
  .line 47
    aget-byte v1, p0, v0
    and-int/lit16 v2, v1, 255
    mul-int/lit8 v3, v0, 2
  .line 48
    sget-object v4, Lcom/bumptech/glide/util/Util;->HEX_CHAR_ARRAY:[C
    ushr-int/lit8 v2, v2, 4
    aget-char v2, v4, v2
    aput-char v2, p1, v3
    add-int/lit8 v3, v3, 1
    and-int/lit8 v1, v1, 15
  .line 49
    aget-char v1, v4, v1
    aput-char v1, p1, v3
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 51
    new-instance p0, Ljava/lang/String;
    invoke-direct { p0, p1 }, Ljava/lang/String;-><init>([C)V
    return-object p0
.end method

.method public static createQueue(I)Ljava/util/Queue;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(I)",
      "Ljava/util/Queue<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 190
    new-instance v0, Ljava/util/ArrayDeque;
    invoke-direct { v0, p0 }, Ljava/util/ArrayDeque;-><init>(I)V
    return-object v0
.end method

.method public static getBitmapByteSize(IILandroid/graphics/Bitmap$Config;)I
  .registers 3
    mul-int/2addr p0, p1
  .line 101
    invoke-static { p2 }, Lcom/bumptech/glide/util/Util;->getBytesPerPixel(Landroid/graphics/Bitmap$Config;)I
    move-result p1
    mul-int/2addr p0, p1
    return p0
.end method

.method public static getBitmapByteSize(Landroid/graphics/Bitmap;)I
  .catch Ljava/lang/NullPointerException; { :L0 .. :L1 } :L2
  .registers 4
  .line 72
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result v0
    if-nez v0, :L3
  :L0
  .line 86
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getAllocationByteCount()I
    move-result p0
  :L1
    return p0
  :L2
  .line 93
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v0
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getRowBytes()I
    move-result p0
    mul-int/2addr v0, p0
    return v0
  :L3
  .line 73
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Cannot obtain size for recycled Bitmap: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "["
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  .line 77
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string/jumbo v2, "x"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  .line 79
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "] "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  .line 81
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;
    move-result-object p0
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static getBytesPerPixel(Landroid/graphics/Bitmap$Config;)I
  .registers 3
    if-nez p0, :L0
  .line 107
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
  :L0
  .line 111
    sget-object v0, Lcom/bumptech/glide/util/Util$1;->$SwitchMap$android$graphics$Bitmap$Config:[I
    invoke-virtual { p0 }, Landroid/graphics/Bitmap$Config;->ordinal()I
    move-result p0
    aget p0, v0, p0
    const/4 v0, 1
    if-eq p0, v0, :L2
    const/4 v0, 2
    if-eq p0, v0, :L2
    const/4 v1, 3
    if-eq p0, v1, :L2
    const/4 v0, 4
    if-eq p0, v0, :L1
    goto :L2
  :L1
    const/16 v0, 8
  :L2
    return v0
.end method

.method public static getSize(Landroid/graphics/Bitmap;)I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 1
  .line 63
    invoke-static { p0 }, Lcom/bumptech/glide/util/Util;->getBitmapByteSize(Landroid/graphics/Bitmap;)I
    move-result p0
    return p0
.end method

.method public static getSnapshot(Ljava/util/Collection;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/Collection<",
      "TT;>;)",
      "Ljava/util/List<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 206
    new-instance v0, Ljava/util/ArrayList;
    invoke-interface { p0 }, Ljava/util/Collection;->size()I
    move-result v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
  .line 207
    invoke-interface { p0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    if-eqz v1, :L0
  .line 209
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
    return-object v0
.end method

.method private static getUiThreadHandler()Landroid/os/Handler;
  .catchall { :L0 .. :L3 } :L2
  .registers 3
  .line 150
    sget-object v0, Lcom/bumptech/glide/util/Util;->mainThreadHandler:Landroid/os/Handler;
    if-nez v0, :L4
  .line 151
    const-class v0, Lcom/bumptech/glide/util/Util;
    monitor-enter v0
  :L0
  .line 152
    sget-object v1, Lcom/bumptech/glide/util/Util;->mainThreadHandler:Landroid/os/Handler;
    if-nez v1, :L1
  .line 153
    new-instance v1, Landroid/os/Handler;
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v2
    invoke-direct { v1, v2 }, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v1, Lcom/bumptech/glide/util/Util;->mainThreadHandler:Landroid/os/Handler;
  :L1
  .line 155
    monitor-exit v0
    goto :L4
  :L2
    move-exception v1
    monitor-exit v0
  :L3
    throw v1
  :L4
  .line 157
    sget-object v0, Lcom/bumptech/glide/util/Util;->mainThreadHandler:Landroid/os/Handler;
    return-object v0
.end method

.method public static hashCode(F)I
  .registers 2
    const/16 v0, 17
  .line 243
    invoke-static { p0, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(FI)I
    move-result p0
    return p0
.end method

.method public static hashCode(FI)I
  .registers 2
  .line 247
    invoke-static { p0 }, Ljava/lang/Float;->floatToIntBits(F)I
    move-result p0
    invoke-static { p0, p1 }, Lcom/bumptech/glide/util/Util;->hashCode(II)I
    move-result p0
    return p0
.end method

.method public static hashCode(I)I
  .registers 2
    const/16 v0, 17
  .line 235
    invoke-static { p0, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(II)I
    move-result p0
    return p0
.end method

.method public static hashCode(II)I
  .registers 2
    mul-int/lit8 p1, p1, 31
    add-int/2addr p1, p0
    return p1
.end method

.method public static hashCode(Ljava/lang/Object;I)I
  .registers 2
    if-nez p0, :L0
    const/4 p0, 0
    goto :L1
  :L0
  .line 251
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result p0
  :L1
    invoke-static { p0, p1 }, Lcom/bumptech/glide/util/Util;->hashCode(II)I
    move-result p0
    return p0
.end method

.method public static hashCode(Z)I
  .registers 2
    const/16 v0, 17
  .line 259
    invoke-static { p0, v0 }, Lcom/bumptech/glide/util/Util;->hashCode(ZI)I
    move-result p0
    return p0
.end method

.method public static hashCode(ZI)I
  .registers 2
  .line 255
    invoke-static { p0, p1 }, Lcom/bumptech/glide/util/Util;->hashCode(II)I
    move-result p0
    return p0
.end method

.method public static isOnBackgroundThread()Z
  .registers 1
  .line 184
    invoke-static { }, Lcom/bumptech/glide/util/Util;->isOnMainThread()Z
    move-result v0
    xor-int/lit8 v0, v0, 1
    return v0
.end method

.method public static isOnMainThread()Z
  .registers 2
  .line 179
    invoke-static { }, Landroid/os/Looper;->myLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-static { }, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v1
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method private static isValidDimension(I)Z
  .registers 2
    if-gtz p0, :L1
    const/high16 v0, -32768
    if-ne p0, v0, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method public static isValidDimensions(II)Z
  .registers 2
  .line 132
    invoke-static { p0 }, Lcom/bumptech/glide/util/Util;->isValidDimension(I)Z
    move-result p0
    if-eqz p0, :L0
    invoke-static { p1 }, Lcom/bumptech/glide/util/Util;->isValidDimension(I)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static postOnUiThread(Ljava/lang/Runnable;)V
  .registers 2
  .line 141
    invoke-static { }, Lcom/bumptech/glide/util/Util;->getUiThreadHandler()Landroid/os/Handler;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public static removeCallbacksOnUiThread(Ljava/lang/Runnable;)V
  .registers 2
  .line 146
    invoke-static { }, Lcom/bumptech/glide/util/Util;->getUiThreadHandler()Landroid/os/Handler;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    return-void
.end method

.method public static sha256BytesToHex([B)Ljava/lang/String;
  .catchall { :L0 .. :L2 } :L1
  .registers 2
  .line 34
    sget-object v0, Lcom/bumptech/glide/util/Util;->SHA_256_CHARS:[C
    monitor-enter v0
  :L0
  .line 35
    invoke-static { p0, v0 }, Lcom/bumptech/glide/util/Util;->bytesToHex([B[C)Ljava/lang/String;
    move-result-object p0
    monitor-exit v0
    return-object p0
  :L1
    move-exception p0
  .line 36
    monitor-exit v0
  :L2
    throw p0
.end method
