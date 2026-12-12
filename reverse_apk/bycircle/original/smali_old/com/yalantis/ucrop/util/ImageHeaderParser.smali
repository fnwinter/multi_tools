.class public Lcom/yalantis/ucrop/util/ImageHeaderParser;
.super Ljava/lang/Object;
.source "ImageHeaderParser.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/yalantis/ucrop/util/ImageHeaderParser$StreamReader;,
    Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;,
    Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;
  }
.end annotation

.field private final static BYTES_PER_FORMAT:[I

.field private final static EXIF_MAGIC_NUMBER:I = 65496

.field private final static EXIF_SEGMENT_TYPE:I = 225

.field private final static INTEL_TIFF_MAGIC_NUMBER:I = 18761

.field private final static JPEG_EXIF_SEGMENT_PREAMBLE:Ljava/lang/String; = "Exif\u0000\u0000"

.field private final static JPEG_EXIF_SEGMENT_PREAMBLE_BYTES:[B

.field private final static MARKER_EOI:I = 217

.field private final static MOTOROLA_TIFF_MAGIC_NUMBER:I = 19789

.field private final static ORIENTATION_TAG_TYPE:I = 274

.field private final static SEGMENT_SOS:I = 218

.field private final static SEGMENT_START_ID:I = 255

.field private final static TAG:Ljava/lang/String; = "ImageHeaderParser"

.field public final static UNKNOWN_ORIENTATION:I = -1

.field private final reader:Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;

.method static constructor <clinit>()V
  .registers 2
  .line 68
    const-string v0, "UTF-8"
  .line 69
    invoke-static { v0 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
    const-string v1, "Exif\u0000\u0000"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object v0
    sput-object v0, Lcom/yalantis/ucrop/util/ImageHeaderParser;->JPEG_EXIF_SEGMENT_PREAMBLE_BYTES:[B
    const/16 v0, 13
  .line 75
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/yalantis/ucrop/util/ImageHeaderParser;->BYTES_PER_FORMAT:[I
    return-void
  :L0
  .array-data 4
    0t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    4t 0t 0t 0t
    8t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    4t 0t 0t 0t
    8t 0t 0t 0t
    4t 0t 0t 0t
    8t 0t 0t 0t
  .end array-data
.end method

.method public constructor <init>(Ljava/io/InputStream;)V
  .registers 3
  .line 79
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 80
    new-instance v0, Lcom/yalantis/ucrop/util/ImageHeaderParser$StreamReader;
    invoke-direct { v0, p1 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$StreamReader;-><init>(Ljava/io/InputStream;)V
    iput-object v0, p0, Lcom/yalantis/ucrop/util/ImageHeaderParser;->reader:Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;
    return-void
.end method

.method private static calcTagOffset(II)I
  .registers 2
    add-int/lit8 p0, p0, 2
    mul-int/lit8 p1, p1, 12
    add-int/2addr p0, p1
    return p0
.end method

.method public static copyExif(Landroid/content/Context;IILandroid/net/Uri;Landroid/net/Uri;)V
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L13
  .catchall { :L1 .. :L2 } :L12
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L11
  .catchall { :L2 .. :L3 } :L10
  .catch Ljava/io/IOException; { :L4 .. :L5 } :L6
  .catch Ljava/io/IOException; { :L8 .. :L9 } :L22
  .catchall { :L14 .. :L15 } :L24
  .catch Ljava/io/IOException; { :L16 .. :L17 } :L18
  .catch Ljava/io/IOException; { :L20 .. :L21 } :L22
  .catch Ljava/io/IOException; { :L26 .. :L27 } :L28
  .catch Ljava/io/IOException; { :L30 .. :L31 } :L32
  .registers 9
  .line 458
    const-string v0, "ImageHeaderParser"
    if-nez p0, :L0
  .line 459
    const-string p0, "context is null"
    invoke-static { v0, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
    const/4 v1, 0
  :L1
  .line 466
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v2
    invoke-virtual { v2, p3 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object p3
  :L2
  .line 467
    new-instance v2, Landroidx/exifinterface/media/ExifInterface;
    invoke-direct { v2, p3 }, Landroidx/exifinterface/media/ExifInterface;-><init>(Ljava/io/InputStream;)V
  .line 469
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    const-string v3, "rw"
    invoke-virtual { p0, p4, v3 }, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    move-result-object v1
  .line 470
    new-instance p0, Landroidx/exifinterface/media/ExifInterface;
    invoke-virtual { v1 }, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;
    move-result-object p4
    invoke-direct { p0, p4 }, Landroidx/exifinterface/media/ExifInterface;-><init>(Ljava/io/FileDescriptor;)V
  .line 471
    invoke-static { v2, p0, p1, p2 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->copyExifAttributes(Landroidx/exifinterface/media/ExifInterface;Landroidx/exifinterface/media/ExifInterface;II)V
  :L3
    if-eqz p3, :L7
  :L4
  .line 478
    invoke-virtual { p3 }, Ljava/io/InputStream;->close()V
  :L5
    goto :L7
  :L6
    move-exception p0
  .line 480
    invoke-virtual { p0 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L7
    if-eqz v1, :L23
  :L8
  .line 485
    invoke-virtual { v1 }, Landroid/os/ParcelFileDescriptor;->close()V
  :L9
    goto :L23
  :L10
    move-exception p0
    move-object p1, v1
    move-object v1, p3
    goto :L25
  :L11
    move-exception p0
    move-object p1, v1
    move-object v1, p3
    goto :L14
  :L12
    move-exception p0
    move-object p1, v1
    goto :L25
  :L13
    move-exception p0
    move-object p1, v1
  :L14
  .line 474
    invoke-virtual { p0 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p2
    invoke-static { v0, p2, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L15
    if-eqz v1, :L19
  :L16
  .line 478
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L17
    goto :L19
  :L18
    move-exception p0
  .line 480
    invoke-virtual { p0 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p2
    invoke-static { v0, p2, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L19
    if-eqz p1, :L23
  :L20
  .line 485
    invoke-virtual { p1 }, Landroid/os/ParcelFileDescriptor;->close()V
  :L21
    goto :L23
  :L22
    move-exception p0
  .line 487
    invoke-virtual { p0 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L23
    return-void
  :L24
    move-exception p0
  :L25
    if-eqz v1, :L29
  :L26
  .line 478
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L27
    goto :L29
  :L28
    move-exception p2
  .line 480
    invoke-virtual { p2 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p3
    invoke-static { v0, p3, p2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L29
    if-eqz p1, :L33
  :L30
  .line 485
    invoke-virtual { p1 }, Landroid/os/ParcelFileDescriptor;->close()V
  :L31
    goto :L33
  :L32
    move-exception p1
  .line 487
    invoke-virtual { p1 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p2
    invoke-static { v0, p2, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L33
  .line 490
    throw p0
.end method

.method public static copyExif(Landroid/content/Context;IILandroid/net/Uri;Ljava/lang/String;)V
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L6
  .catchall { :L1 .. :L2 } :L5
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L11
  .catchall { :L7 .. :L8 } :L5
  .catch Ljava/io/IOException; { :L9 .. :L10 } :L11
  .catch Ljava/io/IOException; { :L14 .. :L15 } :L16
  .registers 7
  .line 416
    const-string v0, "ImageHeaderParser"
    if-nez p0, :L0
  .line 417
    const-string p0, "context is null"
    invoke-static { v0, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
    const/4 v1, 0
  :L1
  .line 423
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    invoke-virtual { p0, p3 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v1
  .line 424
    new-instance p0, Landroidx/exifinterface/media/ExifInterface;
    invoke-direct { p0, v1 }, Landroidx/exifinterface/media/ExifInterface;-><init>(Ljava/io/InputStream;)V
  .line 426
    new-instance p3, Landroidx/exifinterface/media/ExifInterface;
    invoke-direct { p3, p4 }, Landroidx/exifinterface/media/ExifInterface;-><init>(Ljava/lang/String;)V
  .line 428
    invoke-static { p0, p3, p1, p2 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->copyExifAttributes(Landroidx/exifinterface/media/ExifInterface;Landroidx/exifinterface/media/ExifInterface;II)V
  :L2
    if-eqz v1, :L12
  :L3
  .line 435
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L4
    goto :L12
  :L5
    move-exception p0
    goto :L13
  :L6
    move-exception p0
  :L7
  .line 431
    invoke-virtual { p0 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L8
    if-eqz v1, :L12
  :L9
  .line 435
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L10
    goto :L12
  :L11
    move-exception p0
  .line 437
    invoke-virtual { p0 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L12
    return-void
  :L13
    if-eqz v1, :L17
  :L14
  .line 435
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L15
    goto :L17
  :L16
    move-exception p1
  .line 437
    invoke-virtual { p1 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p2
    invoke-static { v0, p2, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L17
  .line 440
    throw p0
.end method

.method public static copyExif(Landroid/content/Context;Landroidx/exifinterface/media/ExifInterface;IILandroid/net/Uri;)V
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L6
  .catchall { :L1 .. :L2 } :L5
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L11
  .catchall { :L7 .. :L8 } :L5
  .catch Ljava/io/IOException; { :L9 .. :L10 } :L11
  .catch Ljava/io/IOException; { :L14 .. :L15 } :L16
  .registers 8
  .line 509
    const-string v0, "ImageHeaderParser"
    if-nez p0, :L0
  .line 510
    const-string p0, "context is null"
    invoke-static { v0, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
    const/4 v1, 0
  :L1
  .line 519
    invoke-virtual { p0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object p0
    const-string v2, "rw"
    invoke-virtual { p0, p4, v2 }, Landroid/content/ContentResolver;->openFileDescriptor(Landroid/net/Uri;Ljava/lang/String;)Landroid/os/ParcelFileDescriptor;
    move-result-object v1
  .line 520
    new-instance p0, Landroidx/exifinterface/media/ExifInterface;
    invoke-virtual { v1 }, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;
    move-result-object p4
    invoke-direct { p0, p4 }, Landroidx/exifinterface/media/ExifInterface;-><init>(Ljava/io/FileDescriptor;)V
  .line 522
    invoke-static { p1, p0, p2, p3 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->copyExifAttributes(Landroidx/exifinterface/media/ExifInterface;Landroidx/exifinterface/media/ExifInterface;II)V
  :L2
    if-eqz v1, :L12
  :L3
  .line 529
    invoke-virtual { v1 }, Landroid/os/ParcelFileDescriptor;->close()V
  :L4
    goto :L12
  :L5
    move-exception p0
    goto :L13
  :L6
    move-exception p0
  :L7
  .line 525
    invoke-virtual { p0 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L8
    if-eqz v1, :L12
  :L9
  .line 529
    invoke-virtual { v1 }, Landroid/os/ParcelFileDescriptor;->close()V
  :L10
    goto :L12
  :L11
    move-exception p0
  .line 531
    invoke-virtual { p0 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L12
    return-void
  :L13
    if-eqz v1, :L17
  :L14
  .line 529
    invoke-virtual { v1 }, Landroid/os/ParcelFileDescriptor;->close()V
  :L15
    goto :L17
  :L16
    move-exception p1
  .line 531
    invoke-virtual { p1 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p2
    invoke-static { v0, p2, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
  :L17
  .line 534
    throw p0
.end method

.method public static copyExif(Landroidx/exifinterface/media/ExifInterface;IILjava/lang/String;)V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 396
    new-instance v0, Landroidx/exifinterface/media/ExifInterface;
    invoke-direct { v0, p3 }, Landroidx/exifinterface/media/ExifInterface;-><init>(Ljava/lang/String;)V
  .line 398
    invoke-static { p0, v0, p1, p2 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->copyExifAttributes(Landroidx/exifinterface/media/ExifInterface;Landroidx/exifinterface/media/ExifInterface;II)V
  :L1
    goto :L3
  :L2
    move-exception p0
  .line 401
    const-string p1, "ImageHeaderParser"
    invoke-virtual { p0 }, Ljava/io/IOException;->getMessage()Ljava/lang/String;
    move-result-object p0
    invoke-static { p1, p0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L3
    return-void
.end method

.method private static copyExifAttributes(Landroidx/exifinterface/media/ExifInterface;Landroidx/exifinterface/media/ExifInterface;II)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 10
    const/16 v0, 22
  .line 548
    new-array v1, v0, [Ljava/lang/String;
    const-string v2, "FNumber"
    const/4 v3, 0
    aput-object v2, v1, v3
    const/4 v2, 1
    const-string v4, "DateTime"
    aput-object v4, v1, v2
    const/4 v2, 2
    const-string v4, "DateTimeDigitized"
    aput-object v4, v1, v2
    const/4 v2, 3
    const-string v4, "ExposureTime"
    aput-object v4, v1, v2
    const/4 v2, 4
    const-string v4, "Flash"
    aput-object v4, v1, v2
    const/4 v2, 5
    const-string v4, "FocalLength"
    aput-object v4, v1, v2
    const/4 v2, 6
    const-string v4, "GPSAltitude"
    aput-object v4, v1, v2
    const/4 v2, 7
    const-string v4, "GPSAltitudeRef"
    aput-object v4, v1, v2
    const/16 v2, 8
    const-string v4, "GPSDateStamp"
    aput-object v4, v1, v2
    const/16 v2, 9
    const-string v4, "GPSLatitude"
    aput-object v4, v1, v2
    const/16 v2, 10
    const-string v4, "GPSLatitudeRef"
    aput-object v4, v1, v2
    const/16 v2, 11
    const-string v4, "GPSLongitude"
    aput-object v4, v1, v2
    const/16 v2, 12
    const-string v4, "GPSLongitudeRef"
    aput-object v4, v1, v2
    const/16 v2, 13
    const-string v4, "GPSProcessingMethod"
    aput-object v4, v1, v2
    const/16 v2, 14
    const-string v4, "GPSTimeStamp"
    aput-object v4, v1, v2
    const/16 v2, 15
    const-string v4, "PhotographicSensitivity"
    aput-object v4, v1, v2
    const/16 v2, 16
    const-string v4, "Make"
    aput-object v4, v1, v2
    const/16 v2, 17
    const-string v4, "Model"
    aput-object v4, v1, v2
    const/16 v2, 18
    const-string v4, "SubSecTime"
    aput-object v4, v1, v2
    const/16 v2, 19
    const-string v4, "SubSecTimeDigitized"
    aput-object v4, v1, v2
    const/16 v2, 20
    const-string v4, "SubSecTimeOriginal"
    aput-object v4, v1, v2
    const/16 v2, 21
    const-string v4, "WhiteBalance"
    aput-object v4, v1, v2
  :L0
    if-ge v3, v0, :L2
  .line 574
    aget-object v2, v1, v3
  .line 575
    invoke-virtual { p0, v2 }, Landroidx/exifinterface/media/ExifInterface;->getAttribute(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
  .line 576
    invoke-static { v4 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v5
    if-nez v5, :L1
  .line 577
    invoke-virtual { p1, v2, v4 }, Landroidx/exifinterface/media/ExifInterface;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V
  :L1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
  .line 580
    const-string p0, "ImageWidth"
    invoke-static { p2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p0, p2 }, Landroidx/exifinterface/media/ExifInterface;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V
  .line 581
    const-string p0, "ImageLength"
    invoke-static { p3 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p0, p2 }, Landroidx/exifinterface/media/ExifInterface;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V
  .line 582
    const-string p0, "Orientation"
    const-string p2, "0"
    invoke-virtual { p1, p0, p2 }, Landroidx/exifinterface/media/ExifInterface;->setAttribute(Ljava/lang/String;Ljava/lang/String;)V
  .line 584
    invoke-virtual { p1 }, Landroidx/exifinterface/media/ExifInterface;->saveAttributes()V
    return-void
.end method

.method private static handles(I)Z
  .registers 3
    const v0, 65496
    and-int v1, p0, v0
    if-eq v1, v0, :L1
    const/16 v0, 19789
    if-eq p0, v0, :L1
    const/16 v0, 18761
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

.method private hasJpegExifPreamble([BI)Z
  .registers 7
    const/4 v0, 0
    if-eqz p1, :L0
  .line 136
    sget-object v1, Lcom/yalantis/ucrop/util/ImageHeaderParser;->JPEG_EXIF_SEGMENT_PREAMBLE_BYTES:[B
    array-length v1, v1
    if-le p2, v1, :L0
    const/4 p2, 1
    goto :L1
  :L0
    move p2, v0
  :L1
    if-eqz p2, :L4
    move v1, v0
  :L2
  .line 139
    sget-object v2, Lcom/yalantis/ucrop/util/ImageHeaderParser;->JPEG_EXIF_SEGMENT_PREAMBLE_BYTES:[B
    array-length v3, v2
    if-ge v1, v3, :L4
  .line 140
    aget-byte v3, p1, v1
    aget-byte v2, v2, v1
    if-eq v3, v2, :L3
    goto :L5
  :L3
    add-int/lit8 v1, v1, 1
    goto :L2
  :L4
    move v0, p2
  :L5
    return v0
.end method

.method private moveToExifSegmentAndGetLength()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 11
  :L0
  .line 157
    iget-object v0, p0, Lcom/yalantis/ucrop/util/ImageHeaderParser;->reader:Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;
    invoke-interface { v0 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;->getUInt8()S
    move-result v0
    const/16 v1, 255
    const/4 v2, 3
    const/4 v3, -1
  .line 158
    const-string v4, "ImageHeaderParser"
    if-eq v0, v1, :L2
  .line 159
    invoke-static { v4, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v1
    if-eqz v1, :L1
  .line 160
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unknown segmentId="
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v4, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L1
    return v3
  :L2
  .line 165
    iget-object v0, p0, Lcom/yalantis/ucrop/util/ImageHeaderParser;->reader:Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;
    invoke-interface { v0 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;->getUInt8()S
    move-result v0
    const/16 v1, 218
    if-ne v0, v1, :L3
    return v3
  :L3
    const/16 v1, 217
    if-ne v0, v1, :L5
  .line 170
    invoke-static { v4, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :L4
  .line 171
    const-string v0, "Found MARKER_EOI in exif segment"
    invoke-static { v4, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L4
    return v3
  :L5
  .line 177
    iget-object v1, p0, Lcom/yalantis/ucrop/util/ImageHeaderParser;->reader:Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;
    invoke-interface { v1 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;->getUInt16()I
    move-result v1
    add-int/lit8 v1, v1, -2
    const/16 v5, 225
    if-eq v0, v5, :L7
  .line 180
    iget-object v5, p0, Lcom/yalantis/ucrop/util/ImageHeaderParser;->reader:Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;
    int-to-long v6, v1
    invoke-interface { v5, v6, v7 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;->skip(J)J
    move-result-wide v8
    cmp-long v5, v8, v6
    if-eqz v5, :L0
  .line 182
    invoke-static { v4, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v2
    if-eqz v2, :L6
  .line 183
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v5, "Unable to skip enough data, type: "
    invoke-direct { v2, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ", wanted to skip: "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", but actually skipped: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v8, v9 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v4, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L6
    return v3
  :L7
    return v1
.end method

.method private static parseExifSegment(Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;)I
  .registers 13
  .line 197
    const-string v0, "Exif\u0000\u0000"
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
  .line 199
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;->getInt16(I)S
    move-result v1
    const/16 v2, 19789
    const/4 v3, 3
  .line 201
    const-string v4, "ImageHeaderParser"
    if-ne v1, v2, :L0
  .line 202
    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;
    goto :L3
  :L0
    const/16 v2, 18761
    if-ne v1, v2, :L1
  .line 204
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;
    goto :L3
  :L1
  .line 206
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v2
    if-eqz v2, :L2
  .line 207
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v5, "Unknown endianness = "
    invoke-direct { v2, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v4, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L2
  .line 209
    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;
  :L3
  .line 212
    invoke-virtual { p0, v1 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;->order(Ljava/nio/ByteOrder;)V
    add-int/lit8 v1, v0, 4
  .line 214
    invoke-virtual { p0, v1 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;->getInt32(I)I
    move-result v1
    add-int/2addr v1, v0
  .line 215
    invoke-virtual { p0, v1 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;->getInt16(I)S
    move-result v0
    const/4 v2, 0
  :L4
    if-ge v2, v0, :L16
  .line 219
    invoke-static { v1, v2 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->calcTagOffset(II)I
    move-result v5
  .line 220
    invoke-virtual { p0, v5 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;->getInt16(I)S
    move-result v6
    const/16 v7, 274
    if-eq v6, v7, :L5
    goto/16 :L15
  :L5
    add-int/lit8 v7, v5, 2
  .line 227
    invoke-virtual { p0, v7 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;->getInt16(I)S
    move-result v7
    const/4 v8, 1
    if-lt v7, v8, :L14
    const/16 v8, 12
    if-le v7, v8, :L6
    goto/16 :L14
  :L6
    add-int/lit8 v8, v5, 4
  .line 237
    invoke-virtual { p0, v8 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;->getInt32(I)I
    move-result v8
    if-gez v8, :L7
  .line 240
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v5
    if-eqz v5, :L15
  .line 241
    const-string v5, "Negative tiff component count"
    invoke-static { v4, v5 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    goto/16 :L15
  :L7
  .line 246
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v9
    const-string v10, " tagType="
    if-eqz v9, :L8
  .line 247
    new-instance v9, Ljava/lang/StringBuilder;
    const-string v11, "Got tagIndex="
    invoke-direct { v9, v11 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v9, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual { v9, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual { v9, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v9
    const-string v11, " formatCode="
    invoke-virtual { v9, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual { v9, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v9
    const-string v11, " componentCount="
    invoke-virtual { v9, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual { v9, v8 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v9
    invoke-virtual { v9 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
    invoke-static { v4, v9 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L8
  .line 251
    sget-object v9, Lcom/yalantis/ucrop/util/ImageHeaderParser;->BYTES_PER_FORMAT:[I
    aget v9, v9, v7
    add-int/2addr v8, v9
    const/4 v9, 4
    if-le v8, v9, :L9
  .line 254
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v5
    if-eqz v5, :L15
  .line 255
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v6, "Got byte count > 4, not orientation, continuing, formatCode="
    invoke-direct { v5, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v4, v5 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    goto :L15
  :L9
    add-int/lit8 v5, v5, 8
    if-ltz v5, :L13
  .line 262
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;->length()I
    move-result v7
    if-le v5, v7, :L10
    goto :L13
  :L10
    if-ltz v8, :L12
    add-int/2addr v8, v5
  .line 269
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;->length()I
    move-result v7
    if-le v8, v7, :L11
    goto :L12
  :L11
  .line 277
    invoke-virtual { p0, v5 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;->getInt16(I)S
    move-result p0
    return p0
  :L12
  .line 270
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v5
    if-eqz v5, :L15
  .line 271
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v7, "Illegal number of bytes for TI tag data tagType="
    invoke-direct { v5, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v4, v5 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    goto :L15
  :L13
  .line 263
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v7
    if-eqz v7, :L15
  .line 264
    new-instance v7, Ljava/lang/StringBuilder;
    const-string v8, "Illegal tagValueOffset="
    invoke-direct { v7, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v4, v5 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    goto :L15
  :L14
  .line 231
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v5
    if-eqz v5, :L15
  .line 232
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v6, "Got invalid format code = "
    invoke-direct { v5, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static { v4, v5 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L15
    add-int/lit8 v2, v2, 1
    goto/16 :L4
  :L16
    const/4 p0, -1
    return p0
.end method

.method private parseExifSegment([BI)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
  .line 114
    iget-object v0, p0, Lcom/yalantis/ucrop/util/ImageHeaderParser;->reader:Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;
    invoke-interface { v0, p1, p2 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;->read([BI)I
    move-result v0
    const/4 v1, -1
    const/4 v2, 3
  .line 115
    const-string v3, "ImageHeaderParser"
    if-eq v0, p2, :L1
  .line 116
    invoke-static { v3, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L0
  .line 117
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v2, "Unable to read exif segment data, length: "
    invoke-direct { p1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, ", actually read: "
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v3, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return v1
  :L1
  .line 124
    invoke-direct { p0, p1, p2 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->hasJpegExifPreamble([BI)Z
    move-result v0
    if-eqz v0, :L2
  .line 126
    new-instance v0, Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;
    invoke-direct { v0, p1, p2 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;-><init>([BI)V
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->parseExifSegment(Lcom/yalantis/ucrop/util/ImageHeaderParser$RandomAccessReader;)I
    move-result p1
    return p1
  :L2
  .line 128
    invoke-static { v3, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L3
  .line 129
    const-string p1, "Missing jpeg exif preamble"
    invoke-static { v3, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L3
    return v1
.end method

.method public getOrientation()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 92
    iget-object v0, p0, Lcom/yalantis/ucrop/util/ImageHeaderParser;->reader:Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;
    invoke-interface { v0 }, Lcom/yalantis/ucrop/util/ImageHeaderParser$Reader;->getUInt16()I
    move-result v0
  .line 94
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->handles(I)Z
    move-result v1
    const/4 v2, 3
    const/4 v3, -1
    const-string v4, "ImageHeaderParser"
    if-nez v1, :L1
  .line 95
    invoke-static { v4, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v1
    if-eqz v1, :L0
  .line 96
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Parser doesn't handle magic number: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v4, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return v3
  :L1
  .line 100
    invoke-direct { p0 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->moveToExifSegmentAndGetLength()I
    move-result v0
    if-ne v0, v3, :L3
  .line 102
    invoke-static { v4, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :L2
  .line 103
    const-string v0, "Failed to parse exif segment length, or exif segment not found"
    invoke-static { v4, v0 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L2
    return v3
  :L3
  .line 108
    new-array v1, v0, [B
  .line 109
    invoke-direct { p0, v1, v0 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->parseExifSegment([BI)I
    move-result v0
    return v0
.end method
