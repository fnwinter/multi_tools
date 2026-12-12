.class public Lcom/yalantis/ucrop/util/BitmapLoadUtils;
.super Ljava/lang/Object;
.source "BitmapLoadUtils.java"

.field private final static CONTENT_SCHEME:Ljava/lang/String; = "content"

.field private final static MAX_BITMAP_SIZE:I = 104857600

.field private final static TAG:Ljava/lang/String; = "BitmapLoadUtils"

.method public constructor <init>()V
  .registers 1
  .line 29
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 6
  .line 59
    iget v0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I
  .line 60
    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    const/4 v1, 1
    if-gt v0, p2, :L0
    if-le p0, p1, :L1
  :L0
  .line 66
    div-int v2, v0, v1
    if-gt v2, p2, :L2
    div-int v2, p0, v1
    if-le v2, p1, :L1
    goto :L2
  :L1
    return v1
  :L2
    mul-int/lit8 v1, v1, 2
    goto :L0
.end method

.method public static calculateMaxBitmapSize(Landroid/content/Context;)I
  .registers 8
  .line 232
    const-string v0, "window"
    invoke-virtual { p0, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Landroid/view/WindowManager;
  .line 235
    new-instance v0, Landroid/graphics/Point;
    invoke-direct { v0 }, Landroid/graphics/Point;-><init>()V
    if-eqz p0, :L0
  .line 238
    invoke-interface { p0 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object p0
  .line 239
    invoke-virtual { p0, v0 }, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V
  :L0
  .line 242
    iget p0, v0, Landroid/graphics/Point;->x:I
  .line 243
    iget v0, v0, Landroid/graphics/Point;->y:I
    int-to-double v1, p0
    const-wide/high16 v3, 16384
  .line 246
    invoke-static { v1, v2, v3, v4 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v1
    int-to-double v5, v0
    invoke-static { v5, v6, v3, v4 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v3
    add-double/2addr v1, v3
    invoke-static { v1, v2 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    double-to-int p0, v0
  .line 249
    new-instance v0, Landroid/graphics/Canvas;
    invoke-direct { v0 }, Landroid/graphics/Canvas;-><init>()V
  .line 250
    invoke-virtual { v0 }, Landroid/graphics/Canvas;->getMaximumBitmapWidth()I
    move-result v1
    invoke-virtual { v0 }, Landroid/graphics/Canvas;->getMaximumBitmapHeight()I
    move-result v0
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
    if-lez v0, :L1
  .line 252
    invoke-static { p0, v0 }, Ljava/lang/Math;->min(II)I
    move-result p0
  :L1
  .line 256
    invoke-static { }, Lcom/yalantis/ucrop/util/EglUtils;->getMaxTextureSize()I
    move-result v0
    if-lez v0, :L2
  .line 258
    invoke-static { p0, v0 }, Ljava/lang/Math;->min(II)I
    move-result p0
  :L2
  .line 261
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "maxBitmapSize: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "BitmapLoadUtils"
    invoke-static { v1, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return p0
.end method

.method public static checkSize(Landroid/graphics/Bitmap;Landroid/graphics/BitmapFactory$Options;)Z
  .registers 7
    const/4 v0, 0
    if-eqz p0, :L0
  .line 154
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getByteCount()I
    move-result p0
    goto :L1
  :L0
    move p0, v0
  :L1
    int-to-long v1, p0
  .line 155
    invoke-static { }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->getTotalMemory()J
    move-result-wide v3
    cmp-long p0, v1, v3
    if-lez p0, :L2
  .line 156
    iget p0, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    mul-int/lit8 p0, p0, 2
    iput p0, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    const/4 p0, 1
    return p0
  :L2
    return v0
.end method

.method public static close(Ljava/io/Closeable;)V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L1
  .registers 2
    if-eqz p0, :L1
  .line 267
    instance-of v0, p0, Ljava/io/Closeable;
    if-eqz v0, :L1
  :L0
  .line 269
    invoke-interface { p0 }, Ljava/io/Closeable;->close()V
  :L1
    return-void
.end method

.method public static computeSize(II)I
  .registers 8
  .line 81
    rem-int/lit8 v0, p0, 2
    const/4 v1, 1
    if-ne v0, v1, :L0
    add-int/lit8 p0, p0, 1
  :L0
  .line 82
    rem-int/lit8 v0, p1, 2
    if-ne v0, v1, :L1
    add-int/lit8 p1, p1, 1
  :L1
  .line 84
    invoke-static { p0, p1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 85
    invoke-static { p0, p1 }, Ljava/lang/Math;->min(II)I
    move-result p0
    int-to-float p0, p0
    int-to-float p1, v0
    div-float/2addr p0, p1
    const/high16 p1, 16256
    cmpg-float p1, p0, p1
    const-wide/high16 v2, 16354
    if-gtz p1, :L5
    float-to-double v4, p0
    cmpl-double p1, v4, v2
    if-lez p1, :L5
    const/16 p0, 1664
    if-ge v0, p0, :L2
    return v1
  :L2
    const/16 p0, 4990
    if-ge v0, p0, :L3
    const/4 p0, 2
    return p0
  :L3
    if-le v0, p0, :L4
    const/16 p0, 10240
    if-ge v0, p0, :L4
    const/4 p0, 4
    return p0
  :L4
  .line 96
    div-int/lit16 v0, v0, 1280
    return v0
  :L5
    float-to-double p0, p0
    cmpg-double v2, p0, v2
    if-gtz v2, :L8
    const-wide/high16 v2, 16352
    cmpl-double v2, p0, v2
    if-lez v2, :L8
  .line 99
    div-int/lit16 v0, v0, 1280
    if-nez v0, :L6
    goto :L7
  :L6
    move v1, v0
  :L7
    return v1
  :L8
    int-to-double v0, v0
    const-wide/high16 v2, 16532
    div-double/2addr v2, p0
    div-double/2addr v0, v2
  .line 101
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide p0
    double-to-int p0, p0
    return p0
.end method

.method public static decodeBitmapInBackground(Landroid/content/Context;Landroid/net/Uri;Landroid/net/Uri;IILcom/yalantis/ucrop/callback/BitmapLoadCallback;)V
  .registers 14
  .line 40
    new-instance v7, Lcom/yalantis/ucrop/task/BitmapLoadTask;
    move-object v0, v7
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    move v4, p3
    move v5, p4
    move-object v6, p5
    invoke-direct/range { v0 .. v6 }, Lcom/yalantis/ucrop/task/BitmapLoadTask;-><init>(Landroid/content/Context;Landroid/net/Uri;Landroid/net/Uri;IILcom/yalantis/ucrop/callback/BitmapLoadCallback;)V
    sget-object p0, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;
    const/4 p1, 0
    new-array p1, p1, [Ljava/lang/Void;
  .line 41
    invoke-virtual { v7, p0, p1 }, Lcom/yalantis/ucrop/task/BitmapLoadTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;
    return-void
.end method

.method public static exifToDegrees(I)I
  .registers 1
    packed-switch p0, :L4
    const/4 p0, 0
    goto :L3
  :L0
    const/16 p0, 270
    goto :L3
  :L1
    const/16 p0, 90
    goto :L3
  :L2
    const/16 p0, 180
  :L3
    return p0
  :L4
  .packed-switch 3
    :L2
    :L2
    :L1
    :L1
    :L0
    :L0
  .end packed-switch
.end method

.method public static exifToTranslation(I)I
  .registers 2
    const/4 v0, 2
    if-eq p0, v0, :L0
    const/4 v0, 7
    if-eq p0, v0, :L0
    const/4 v0, 4
    if-eq p0, v0, :L0
    const/4 v0, 5
    if-eq p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, -1
  :L1
    return p0
.end method

.method public static getExifOrientation(Landroid/content/Context;Landroid/net/Uri;)I
  .catch Ljava/io/IOException; { :L0 .. :L2 } :L3
  .registers 5
    const/4 v0, 0
  :L0
  .line 175
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    invoke-virtual { p0, p1 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p0
    if-nez p0, :L1
    return v0
  :L1
  .line 179
    new-instance v1, Lcom/yalantis/ucrop/util/ImageHeaderParser;
    invoke-direct { v1, p0 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;-><init>(Ljava/io/InputStream;)V
    invoke-virtual { v1 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->getOrientation()I
    move-result v0
  .line 180
    invoke-static { p0 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  :L2
    goto :L4
  :L3
    move-exception p0
  .line 182
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "getExifOrientation: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string v1, "BitmapLoadUtils"
    invoke-static { v1, p1, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L4
    return v0
.end method

.method public static getMaxImageSize(Landroid/content/Context;Landroid/net/Uri;)[I
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .catch Ljava/lang/OutOfMemoryError; { :L6 .. :L7 } :L12
  .catch Ljava/io/IOException; { :L6 .. :L7 } :L11
  .catchall { :L7 .. :L8 } :L10
  .catch Ljava/lang/OutOfMemoryError; { :L8 .. :L11 } :L12
  .catch Ljava/io/IOException; { :L8 .. :L11 } :L11
  .registers 11
  .line 113
    const-string v0, "BitmapLoadUtils"
    invoke-virtual { p1 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/yalantis/ucrop/util/FileUtils;->isHasHttp(Ljava/lang/String;)Z
    move-result v1
    const/4 v2, 0
    if-eqz v1, :L0
  .line 114
    filled-new-array { v2, v2 }, [I
    move-result-object p0
    return-object p0
  :L0
  .line 116
    new-instance v1, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v1 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v3, 1
  .line 117
    iput-boolean v3, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
    const/4 v4, 0
  :L1
  .line 119
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v5
    invoke-virtual { v5, p1 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v5
  .line 120
    invoke-static { v5, v4, v1 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  .line 121
    iget v5, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    iget v6, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    invoke-static { v5, v6 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->computeSize(II)I
    move-result v5
    iput v5, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
  :L2
    goto :L4
  :L3
    move-exception v5
  .line 123
    invoke-virtual { v5 }, Ljava/lang/Exception;->printStackTrace()V
  :L4
  .line 125
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
    move v5, v2
    move-object v6, v4
  :L5
    if-nez v5, :L13
  :L6
  .line 132
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v7
    invoke-virtual { v7, p1 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v7
  :L7
  .line 134
    invoke-static { v7, v4, v1 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object v6
  :L8
  .line 136
    invoke-static { v7 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  .line 138
    invoke-static { v6, v1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->checkSize(Landroid/graphics/Bitmap;Landroid/graphics/BitmapFactory$Options;)Z
    move-result v7
    if-eqz v7, :L9
    goto :L5
  :L9
    move v5, v3
    goto :L5
  :L10
    move-exception v8
  .line 136
    invoke-static { v7 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  .line 137
    throw v8
  :L11
    move-exception v7
  .line 144
    const-string v8, "doInBackground: ImageDecoder.createSource: "
    invoke-static { v0, v8, v7 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    goto :L5
  :L12
    move-exception v7
  .line 141
    const-string v8, "doInBackground: BitmapFactory.decodeFileDescriptor: "
    invoke-static { v0, v8, v7 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  .line 142
    iget v7, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    mul-int/lit8 v7, v7, 2
    iput v7, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    goto :L5
  :L13
    if-nez v6, :L14
  .line 148
    filled-new-array { v2, v2 }, [I
    move-result-object p0
    return-object p0
  :L14
  .line 150
    invoke-virtual { v6 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result p0
    invoke-virtual { v6 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result p1
    filled-new-array { p0, p1 }, [I
    move-result-object p0
    return-object p0
.end method

.method public static getTotalMemory()J
  .registers 5
  .line 168
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Runtime;->totalMemory()J
    move-result-wide v0
    const-wide/32 v2, 104857600
    cmp-long v4, v0, v2
    if-lez v4, :L0
    move-wide v0, v2
  :L0
    return-wide v0
.end method

.method public static hasContentScheme(Landroid/net/Uri;)Z
  .registers 2
    if-eqz p0, :L0
  .line 277
    const-string v0, "content"
    invoke-virtual { p0 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method public static transformBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;)Landroid/graphics/Bitmap;
  .catch Ljava/lang/OutOfMemoryError; { :L0 .. :L1 } :L2
  .registers 9
  :L0
  .line 46
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    const/4 v6, 1
    const/4 v1, 0
    const/4 v2, 0
    move-object v0, p0
    move-object v5, p1
    invoke-static/range { v0 .. v6 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;
    move-result-object p1
  .line 47
    invoke-virtual { p0, p1 }, Landroid/graphics/Bitmap;->sameAs(Landroid/graphics/Bitmap;)Z
    move-result v0
  :L1
    if-nez v0, :L3
    move-object p0, p1
    goto :L3
  :L2
    move-exception p1
  .line 51
    const-string v0, "BitmapLoadUtils"
    const-string v1, "transformBitmap: "
    invoke-static { v0, v1, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L3
    return-object p0
.end method
