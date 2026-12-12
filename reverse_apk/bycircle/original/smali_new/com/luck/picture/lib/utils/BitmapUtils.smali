.class public Lcom/luck/picture/lib/utils/BitmapUtils;
.super Ljava/lang/Object;
.source "BitmapUtils.java"

.field private final static ARGB_8888_MEMORY_BYTE:I = 4

.field private final static MAX_BITMAP_SIZE:I = 104857600

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static computeSize(II)I
  .registers 8
  .line 196
    rem-int/lit8 v0, p0, 2
    const/4 v1, 1
    if-ne v0, v1, :L0
    add-int/lit8 p0, p0, 1
  :L0
  .line 197
    rem-int/lit8 v0, p1, 2
    if-ne v0, v1, :L1
    add-int/lit8 p1, p1, 1
  :L1
  .line 199
    invoke-static { p0, p1 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 200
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
  .line 211
    div-int/lit16 v0, v0, 1280
    return v0
  :L5
    float-to-double p0, p0
    cmpg-double v2, p0, v2
    if-gtz v2, :L7
    const-wide/high16 v2, 16352
    cmpl-double v2, p0, v2
    if-lez v2, :L7
  .line 214
    div-int/lit16 v0, v0, 1280
    if-nez v0, :L6
    return v1
  :L6
    return v0
  :L7
    int-to-double v0, v0
    const-wide/high16 v2, 16532
    div-double/2addr v2, p0
    div-double/2addr v0, v2
  .line 216
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide p0
    double-to-int p0, p0
    return p0
.end method

.method public static getMaxImageSize(II)[I
  .registers 10
    const/4 v0, -1
    if-nez p0, :L0
    if-nez p1, :L0
  .line 160
    filled-new-array { v0, v0 }, [I
    move-result-object p0
    return-object p0
  :L0
  .line 162
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/utils/BitmapUtils;->computeSize(II)I
    move-result v1
  .line 163
    invoke-static { }, Lcom/luck/picture/lib/utils/BitmapUtils;->getTotalMemory()J
    move-result-wide v2
    const/4 v4, 0
    move v5, v4
    move v4, v1
    move v1, v0
  :L1
    if-nez v5, :L3
  .line 166
    div-int v0, p0, v4
  .line 167
    div-int v1, p1, v4
    mul-int v6, v0, v1
    mul-int/lit8 v6, v6, 4
    int-to-long v6, v6
    cmp-long v6, v6, v2
    if-lez v6, :L2
    mul-int/lit8 v4, v4, 2
    goto :L1
  :L2
    const/4 v5, 1
    goto :L1
  :L3
  .line 175
    filled-new-array { v0, v1 }, [I
    move-result-object p0
    return-object p0
.end method

.method public static getTotalMemory()J
  .registers 5
  .line 184
    invoke-static { }, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Runtime;->totalMemory()J
    move-result-wide v0
    const-wide/32 v2, 104857600
    cmp-long v4, v0, v2
    if-lez v4, :L0
    return-wide v2
  :L0
    return-wide v0
.end method

.method public static readPictureDegree(Landroid/content/Context;Ljava/lang/String;)I
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L8
  .catchall { :L0 .. :L3 } :L7
  .catchall { :L9 .. :L10 } :L7
  .registers 5
    const/4 v0, 0
    const/4 v1, 0
  :L0
  .line 125
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isContent(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L1
  .line 126
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/basic/PictureContentResolver;->openInputStream(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v1
  .line 127
    new-instance p0, Landroidx/exifinterface/media/ExifInterface;
    invoke-direct { p0, v1 }, Landroidx/exifinterface/media/ExifInterface;-><init>(Ljava/io/InputStream;)V
    goto :L2
  :L1
  .line 129
    new-instance p0, Landroidx/exifinterface/media/ExifInterface;
    invoke-direct { p0, p1 }, Landroidx/exifinterface/media/ExifInterface;-><init>(Ljava/lang/String;)V
  :L2
  .line 131
    const-string p1, "Orientation"
    const/4 v2, 1
    invoke-virtual { p0, p1, v2 }, Landroidx/exifinterface/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I
    move-result p0
  :L3
    const/4 p1, 3
    if-eq p0, p1, :L6
    const/4 p1, 6
    if-eq p0, p1, :L5
    const/16 p1, 8
    if-eq p0, p1, :L4
  .line 146
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
    return v0
  :L4
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
    const/16 p0, 270
    return p0
  :L5
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
    const/16 p0, 90
    return p0
  :L6
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
    const/16 p0, 180
    return p0
  :L7
    move-exception p0
    goto :L11
  :L8
    move-exception p0
  :L9
  .line 143
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L10
  .line 146
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
    return v0
  :L11
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 147
    throw p0
.end method

.method public static rotateImage(Landroid/content/Context;Ljava/lang/String;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L26
  .catchall { :L0 .. :L1 } :L25
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L21
  .catchall { :L1 .. :L2 } :L19
  .catch Ljava/lang/Exception; { :L3 .. :L4 } :L26
  .catchall { :L3 .. :L4 } :L25
  .catch Ljava/lang/Exception; { :L5 .. :L7 } :L21
  .catchall { :L5 .. :L7 } :L19
  .catch Ljava/lang/Exception; { :L8 .. :L9 } :L16
  .catchall { :L8 .. :L9 } :L15
  .catch Ljava/lang/Exception; { :L9 .. :L12 } :L14
  .catchall { :L9 .. :L12 } :L13
  .catchall { :L27 .. :L28 } :L30
  .registers 8
    const/4 v0, 0
  :L0
  .line 39
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/utils/BitmapUtils;->readPictureDegree(Landroid/content/Context;Ljava/lang/String;)I
    move-result v1
    if-lez v1, :L23
  .line 41
    new-instance v2, Landroid/graphics/BitmapFactory$Options;
    invoke-direct { v2 }, Landroid/graphics/BitmapFactory$Options;-><init>()V
    const/4 v3, 1
  .line 42
    iput-boolean v3, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 43
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isContent(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L3
  .line 44
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v3
    invoke-static { p0, v3 }, Lcom/luck/picture/lib/basic/PictureContentResolver;->openInputStream(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v3
  :L1
  .line 45
    invoke-static { v3, v0, v2 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  :L2
    goto :L5
  :L3
  .line 47
    invoke-static { p1, v2 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
  :L4
    move-object v3, v0
  :L5
  .line 49
    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    iget v5, v2, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    invoke-static { v4, v5 }, Lcom/luck/picture/lib/utils/BitmapUtils;->computeSize(II)I
    move-result v4
    iput v4, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I
    const/4 v4, 0
  .line 50
    iput-boolean v4, v2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z
  .line 51
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isContent(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L6
  .line 52
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v4
    invoke-static { p0, v4 }, Lcom/luck/picture/lib/basic/PictureContentResolver;->openInputStream(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v3
  .line 53
    invoke-static { v3, v0, v2 }, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object v2
    goto :L7
  :L6
  .line 55
    invoke-static { p1, v2 }, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object v2
  :L7
    if-eqz v2, :L17
  :L8
  .line 58
    invoke-static { v2, v1 }, Lcom/luck/picture/lib/utils/BitmapUtils;->rotatingImage(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    move-result-object v1
  :L9
  .line 59
    invoke-static { p1 }, Lcom/luck/picture/lib/config/PictureMimeType;->isContent(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L10
  .line 60
    invoke-static { p1 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object p1
    invoke-static { p0, p1 }, Lcom/luck/picture/lib/basic/PictureContentResolver;->openOutputStream(Landroid/content/Context;Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object p0
    check-cast p0, Ljava/io/FileOutputStream;
    goto :L11
  :L10
  .line 62
    new-instance p0, Ljava/io/FileOutputStream;
    invoke-direct { p0, p1 }, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
  :L11
    move-object v0, p0
  .line 64
    invoke-static { v1, v0 }, Lcom/luck/picture/lib/utils/BitmapUtils;->saveBitmapFile(Landroid/graphics/Bitmap;Ljava/io/FileOutputStream;)V
  :L12
    move-object p0, v0
    goto :L18
  :L13
    move-exception p0
    move-object p1, v0
    goto :L20
  :L14
    move-exception p0
    move-object p1, v0
    goto :L22
  :L15
    move-exception p0
    move-object p1, v0
    move-object v1, v2
    goto :L20
  :L16
    move-exception p0
    move-object p1, v0
    move-object v1, v2
    goto :L22
  :L17
    move-object p0, v0
    move-object v1, v2
  :L18
    move-object v0, v3
    goto :L24
  :L19
    move-exception p0
    move-object p1, v0
    move-object v1, p1
  :L20
    move-object v0, v3
    goto :L31
  :L21
    move-exception p0
    move-object p1, v0
    move-object v1, p1
  :L22
    move-object v0, v3
    goto :L27
  :L23
    move-object p0, v0
    move-object v1, p0
  :L24
  .line 70
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 71
    invoke-static { p0 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
    if-eqz v1, :L29
  .line 72
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p0
    if-nez p0, :L29
  .line 73
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->recycle()V
    return-void
  :L25
    move-exception p0
    move-object p1, v0
    move-object v1, p1
    goto :L31
  :L26
    move-exception p0
    move-object p1, v0
    move-object v1, p1
  :L27
  .line 68
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L28
  .line 70
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 71
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
    if-eqz v1, :L29
  .line 72
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p0
    if-nez p0, :L29
  .line 73
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->recycle()V
  :L29
    return-void
  :L30
    move-exception p0
  :L31
  .line 70
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 71
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
    if-eqz v1, :L32
  .line 72
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p1
    if-nez p1, :L32
  .line 73
    invoke-virtual { v1 }, Landroid/graphics/Bitmap;->recycle()V
  :L32
  .line 75
    throw p0
.end method

.method public static rotatingImage(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
  .registers 9
  .line 86
    new-instance v5, Landroid/graphics/Matrix;
    invoke-direct { v5 }, Landroid/graphics/Matrix;-><init>()V
    int-to-float p1, p1
  .line 87
    invoke-virtual { v5, p1 }, Landroid/graphics/Matrix;->postRotate(F)Z
  .line 88
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    invoke-virtual { p0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    const/4 v6, 1
    const/4 v1, 0
    const/4 v2, 0
    move-object v0, p0
    invoke-static/range { v0 .. v6 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method private static saveBitmapFile(Landroid/graphics/Bitmap;Ljava/io/FileOutputStream;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L6
  .catchall { :L0 .. :L1 } :L5
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L4
  .catchall { :L1 .. :L2 } :L3
  .catchall { :L7 .. :L8 } :L5
  .registers 5
    const/4 v0, 0
  :L0
  .line 100
    new-instance v1, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v1 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  :L1
  .line 101
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;
    const/16 v2, 60
    invoke-virtual { p0, v0, v2, p1 }, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
  .line 102
    invoke-virtual { v1 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p0
    invoke-virtual { p1, p0 }, Ljava/io/FileOutputStream;->write([B)V
  .line 103
    invoke-virtual { p1 }, Ljava/io/FileOutputStream;->flush()V
  .line 104
    invoke-virtual { p1 }, Ljava/io/FileOutputStream;->close()V
  :L2
  .line 108
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 109
    invoke-static { v1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
    return-void
  :L3
    move-exception p0
    move-object v0, v1
    goto :L9
  :L4
    move-exception p0
    move-object v0, v1
    goto :L7
  :L5
    move-exception p0
    goto :L9
  :L6
    move-exception p0
  :L7
  .line 106
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L8
  .line 108
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 109
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
    return-void
  :L9
  .line 108
    invoke-static { p1 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 109
    invoke-static { v0 }, Lcom/luck/picture/lib/utils/PictureFileUtils;->close(Ljava/io/Closeable;)V
  .line 110
    throw p0
.end method
