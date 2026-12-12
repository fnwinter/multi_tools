.class public Lcom/king/camera/scan/util/BitmapUtils;
.super Ljava/lang/Object;
.source "BitmapUtils.java"

.method private constructor <init>()V
  .registers 2
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 37
    new-instance v0, Ljava/lang/AssertionError;
    invoke-direct { v0 }, Ljava/lang/AssertionError;-><init>()V
    throw v0
.end method

.method private static areUVPlanesNV21([Landroid/media/Image$Plane;II)Z
  .registers 8
    mul-int/2addr p1, p2
    const/4 p2, 1
  .line 228
    aget-object v0, p0, p2
    invoke-virtual { v0 }, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;
    move-result-object v0
    const/4 v1, 2
  .line 229
    aget-object p0, p0, v1
    invoke-virtual { p0 }, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;
    move-result-object p0
  .line 232
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->position()I
    move-result v2
  .line 233
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->limit()I
    move-result v3
    add-int/lit8 v4, v2, 1
  .line 236
    invoke-virtual { p0, v4 }, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
    add-int/lit8 v4, v3, -1
  .line 238
    invoke-virtual { v0, v4 }, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;
  .line 242
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->remaining()I
    move-result v4
    mul-int/2addr p1, v1
    div-int/lit8 p1, p1, 4
    sub-int/2addr p1, v1
    if-ne v4, p1, :L0
    invoke-virtual { p0, v0 }, Ljava/nio/ByteBuffer;->compareTo(Ljava/nio/ByteBuffer;)I
    move-result p1
    if-nez p1, :L0
    goto :L1
  :L0
    const/4 p2, 0
  :L1
  .line 245
    invoke-virtual { p0, v2 }, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;
  .line 246
    invoke-virtual { v0, v3 }, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;
    return p2
.end method

.method public static getBitmap(Landroidx/camera/core/ImageProxy;)Landroid/graphics/Bitmap;
  .registers 4
  .line 78
    invoke-interface { p0 }, Landroidx/camera/core/ImageProxy;->getImage()Landroid/media/Image;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/media/Image;->getPlanes()[Landroid/media/Image$Plane;
    move-result-object v0
    invoke-interface { p0 }, Landroidx/camera/core/ImageProxy;->getWidth()I
    move-result v1
    invoke-interface { p0 }, Landroidx/camera/core/ImageProxy;->getHeight()I
    move-result v2
    invoke-static { v0, v1, v2 }, Lcom/king/camera/scan/util/BitmapUtils;->yuv420ThreePlanesToNV21([Landroid/media/Image$Plane;II)[B
    move-result-object v0
  .line 79
    invoke-static { v0 }, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;
    move-result-object v0
    invoke-interface { p0 }, Landroidx/camera/core/ImageProxy;->getWidth()I
    move-result v1
    invoke-interface { p0 }, Landroidx/camera/core/ImageProxy;->getHeight()I
    move-result v2
    invoke-interface { p0 }, Landroidx/camera/core/ImageProxy;->getImageInfo()Landroidx/camera/core/ImageInfo;
    move-result-object p0
    invoke-interface { p0 }, Landroidx/camera/core/ImageInfo;->getRotationDegrees()I
    move-result p0
    invoke-static { v0, v1, v2, p0 }, Lcom/king/camera/scan/util/BitmapUtils;->getBitmap(Ljava/nio/ByteBuffer;III)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getBitmap(Ljava/nio/ByteBuffer;III)Landroid/graphics/Bitmap;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 12
  .line 53
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;
  .line 54
    invoke-virtual { p0 }, Ljava/nio/ByteBuffer;->limit()I
    move-result v0
    new-array v2, v0, [B
    const/4 v7, 0
  .line 55
    invoke-virtual { p0, v2, v7, v0 }, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
  :L0
  .line 57
    new-instance v1, Landroid/graphics/YuvImage;
    const/16 v3, 17
    const/4 v6, 0
    move v4, p1
    move v5, p2
    invoke-direct/range { v1 .. v6 }, Landroid/graphics/YuvImage;-><init>([BIII[I)V
  .line 59
    new-instance p0, Ljava/io/ByteArrayOutputStream;
    invoke-direct { p0 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  .line 60
    new-instance p1, Landroid/graphics/Rect;
    invoke-direct { p1, v7, v7, v4, v5 }, Landroid/graphics/Rect;-><init>(IIII)V
    const/16 p2, 80
    invoke-virtual { v1, p1, p2, p0 }, Landroid/graphics/YuvImage;->compressToJpeg(Landroid/graphics/Rect;ILjava/io/OutputStream;)Z
  .line 62
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p1
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->size()I
    move-result p2
    invoke-static { p1, v7, p2 }, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;
    move-result-object p1
  .line 64
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->close()V
  .line 65
    invoke-static { p1, p3, v7, v7 }, Lcom/king/camera/scan/util/BitmapUtils;->rotateBitmap(Landroid/graphics/Bitmap;IZZ)Landroid/graphics/Bitmap;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception v0
    move-object p0, v0
  .line 67
    invoke-static { p0 }, Lcom/king/logx/LogX;->e(Ljava/lang/Throwable;)V
    const/4 p0, 0
    return-object p0
.end method

.method public static getBitmap([BLcom/king/camera/scan/FrameMetadata;)Landroid/graphics/Bitmap;
  .registers 4
  .line 45
    invoke-static { p0 }, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;
    move-result-object p0
    invoke-virtual { p1 }, Lcom/king/camera/scan/FrameMetadata;->getWidth()I
    move-result v0
    invoke-virtual { p1 }, Lcom/king/camera/scan/FrameMetadata;->getHeight()I
    move-result v1
    invoke-virtual { p1 }, Lcom/king/camera/scan/FrameMetadata;->getRotation()I
    move-result p1
    invoke-static { p0, v0, v1, p1 }, Lcom/king/camera/scan/util/BitmapUtils;->getBitmap(Ljava/nio/ByteBuffer;III)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static getBitmapFromContentUri(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
  .line 108
    invoke-static { p0, p1 }, Landroid/provider/MediaStore$Images$Media;->getBitmap(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/Bitmap;
    move-result-object v0
    if-nez v0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 112
    invoke-static { p0, p1 }, Lcom/king/camera/scan/util/BitmapUtils;->getExifOrientationTag(Landroid/content/ContentResolver;Landroid/net/Uri;)I
    move-result p0
    const/16 p1, -90
    const/16 v1, 90
    const/4 v2, 0
    const/4 v3, 1
    packed-switch p0, :L10
    move p1, v2
  :L1
    move v3, p1
    goto :L9
  :L2
    move v4, v3
    move v3, v2
    move v2, v4
    goto :L9
  :L3
    move p1, v1
    goto :L7
  :L4
    move p1, v3
    move v3, v2
    move v2, p1
    move p1, v1
    goto :L9
  :L5
    move p1, v2
    goto :L9
  :L6
    const/16 p1, 180
  :L7
    move v3, v2
    goto :L9
  :L8
    move p1, v2
    move v2, v3
    goto :L1
  :L9
  .line 149
    invoke-static { v0, p1, v2, v3 }, Lcom/king/camera/scan/util/BitmapUtils;->rotateBitmap(Landroid/graphics/Bitmap;IZZ)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
  :L10
  .packed-switch 2
    :L8
    :L6
    :L5
    :L4
    :L3
    :L2
    :L7
  .end packed-switch
.end method

.method private static getExifOrientationTag(Landroid/content/ContentResolver;Landroid/net/Uri;)I
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L12
  .catchall { :L2 .. :L3 } :L6
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L12
  .catchall { :L7 .. :L8 } :L9
  .catch Ljava/io/IOException; { :L10 .. :L12 } :L12
  .registers 5
  .line 157
    const-string v0, "content"
    invoke-virtual { p1 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    const-string v0, "file"
  .line 158
    invoke-virtual { p1 }, Landroid/net/Uri;->getScheme()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    return v1
  :L0
  .line 163
    invoke-virtual { p0, p1 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p0
    if-nez p0, :L2
    if-eqz p0, :L1
  .line 169
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L1
    return v1
  :L2
  .line 168
    new-instance v0, Landroid/media/ExifInterface;
    invoke-direct { v0, p0 }, Landroid/media/ExifInterface;-><init>(Ljava/io/InputStream;)V
  :L3
    if-eqz p0, :L5
  :L4
  .line 169
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L5
  .line 174
    const-string p0, "Orientation"
    const/4 p1, 1
    invoke-virtual { v0, p0, p1 }, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I
    move-result p0
    return p0
  :L6
    move-exception v0
    if-eqz p0, :L11
  :L7
  .line 163
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L8
    goto :L11
  :L9
    move-exception p0
  :L10
    invoke-virtual { v0, p0 }, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V
  :L11
    throw v0
  :L12
    move-exception p0
  .line 170
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v2, "failed to open file to read rotation meta data: "
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    new-array v0, v1, [Ljava/lang/Object;
    invoke-static { p0, p1, v0 }, Lcom/king/logx/LogX;->e(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    return v1
.end method

.method private static rotateBitmap(Landroid/graphics/Bitmap;IZZ)Landroid/graphics/Bitmap;
  .registers 11
  .line 87
    new-instance v5, Landroid/graphics/Matrix;
    invoke-direct { v5 }, Landroid/graphics/Matrix;-><init>()V
    int-to-float p1, p1
  .line 90
    invoke-virtual { v5, p1 }, Landroid/graphics/Matrix;->postRotate(F)Z
    const/high16 p1, -16512
    const/high16 v0, 16256
    if-eqz p2, :L0
    move p2, p1
    goto :L1
  :L0
    move p2, v0
  :L1
    if-eqz p3, :L2
    goto :L3
  :L2
    move p1, v0
  :L3
  .line 93
    invoke-virtual { v5, p2, p1 }, Landroid/graphics/Matrix;->postScale(FF)Z
  .line 95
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
    if-eq p0, v0, :L4
  .line 99
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->recycle()V
  :L4
    return-object p0
.end method

.method private static unpackPlane(Landroid/media/Image$Plane;II[BII)V
  .registers 13
  .line 259
    invoke-virtual { p0 }, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;
    move-result-object v0
  .line 260
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;
  .line 264
    invoke-virtual { v0 }, Ljava/nio/ByteBuffer;->limit()I
    move-result v1
    invoke-virtual { p0 }, Landroid/media/Image$Plane;->getRowStride()I
    move-result v2
    add-int/2addr v1, v2
    add-int/lit8 v1, v1, -1
    invoke-virtual { p0 }, Landroid/media/Image$Plane;->getRowStride()I
    move-result v2
    div-int/2addr v1, v2
    if-nez v1, :L0
    goto :L4
  :L0
  .line 268
    div-int/2addr p2, v1
  .line 269
    div-int/2addr p1, p2
    const/4 p2, 0
    move v2, p2
    move v3, v2
  :L1
    if-ge v2, v1, :L4
    move v4, p2
    move v5, v3
  :L2
    if-ge v4, p1, :L3
  .line 277
    invoke-virtual { v0, v5 }, Ljava/nio/ByteBuffer;->get(I)B
    move-result v6
    aput-byte v6, p3, p4
    add-int/2addr p4, p5
  .line 279
    invoke-virtual { p0 }, Landroid/media/Image$Plane;->getPixelStride()I
    move-result v6
    add-int/2addr v5, v6
    add-int/lit8 v4, v4, 1
    goto :L2
  :L3
  .line 281
    invoke-virtual { p0 }, Landroid/media/Image$Plane;->getRowStride()I
    move-result v4
    add-int/2addr v3, v4
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-void
.end method

.method public static yuv420ThreePlanesToNV21([Landroid/media/Image$Plane;II)[B
  .registers 14
    mul-int v4, p1, p2
  .line 197
    div-int/lit8 v0, v4, 4
    const/4 v1, 2
    mul-int/2addr v0, v1
    add-int/2addr v0, v4
    new-array v8, v0, [B
  .line 199
    invoke-static { p0, p1, p2 }, Lcom/king/camera/scan/util/BitmapUtils;->areUVPlanesNV21([Landroid/media/Image$Plane;II)Z
    move-result v0
    const/4 v2, 0
    const/4 v3, 1
    if-eqz v0, :L0
  .line 201
    aget-object p1, p0, v2
    invoke-virtual { p1 }, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;
    move-result-object p1
    invoke-virtual { p1, v8, v2, v4 }, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
  .line 203
    aget-object p1, p0, v3
    invoke-virtual { p1 }, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;
    move-result-object p1
  .line 204
    aget-object p0, p0, v1
    invoke-virtual { p0 }, Landroid/media/Image$Plane;->getBuffer()Ljava/nio/ByteBuffer;
    move-result-object p0
  .line 206
    invoke-virtual { p0, v8, v4, v3 }, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
    add-int/lit8 p0, v4, 1
    mul-int/2addr v4, v1
  .line 208
    div-int/lit8 v4, v4, 4
    sub-int/2addr v4, v3
    invoke-virtual { p1, v8, p0, v4 }, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;
    return-object v8
  :L0
  .line 212
    aget-object v5, p0, v2
    const/4 v9, 0
    const/4 v10, 1
    move v6, p1
    move v7, p2
    invoke-static/range { v5 .. v10 }, Lcom/king/camera/scan/util/BitmapUtils;->unpackPlane(Landroid/media/Image$Plane;II[BII)V
  .line 214
    aget-object v5, p0, v3
    add-int/lit8 v9, v4, 1
    const/4 v10, 2
    invoke-static/range { v5 .. v10 }, Lcom/king/camera/scan/util/BitmapUtils;->unpackPlane(Landroid/media/Image$Plane;II[BII)V
  .line 216
    aget-object v0, p0, v1
    const/4 v5, 2
    move v1, v6
    move v2, v7
    move-object v3, v8
    invoke-static/range { v0 .. v5 }, Lcom/king/camera/scan/util/BitmapUtils;->unpackPlane(Landroid/media/Image$Plane;II[BII)V
    return-object v8
.end method
