.class public final Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;
.super Ljava/lang/Object;
.implements Lcom/bumptech/glide/load/ImageHeaderParser;
.source "DefaultImageHeaderParser.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$StreamReader;,
    Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;,
    Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;,
    Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;
  }
.end annotation

.field private final static BYTES_PER_FORMAT:[I

.field final static EXIF_MAGIC_NUMBER:I = 65496

.field final static EXIF_SEGMENT_TYPE:I = 225

.field private final static GIF_HEADER:I = 4671814

.field private final static INTEL_TIFF_MAGIC_NUMBER:I = 18761

.field private final static JPEG_EXIF_SEGMENT_PREAMBLE:Ljava/lang/String; = "Exif\u0000\u0000"

.field final static JPEG_EXIF_SEGMENT_PREAMBLE_BYTES:[B

.field private final static MARKER_EOI:I = 217

.field private final static MOTOROLA_TIFF_MAGIC_NUMBER:I = 19789

.field private final static ORIENTATION_TAG_TYPE:I = 274

.field private final static PNG_HEADER:I = -1991225785

.field private final static RIFF_HEADER:I = 1380533830

.field private final static SEGMENT_SOS:I = 218

.field final static SEGMENT_START_ID:I = 255

.field private final static TAG:Ljava/lang/String; = "DfltImageHeaderParser"

.field private final static VP8_HEADER:I = 1448097792

.field private final static VP8_HEADER_MASK:I = -256

.field private final static VP8_HEADER_TYPE_EXTENDED:I = 88

.field private final static VP8_HEADER_TYPE_LOSSLESS:I = 76

.field private final static VP8_HEADER_TYPE_MASK:I = 255

.field private final static WEBP_EXTENDED_ALPHA_FLAG:I = 16

.field private final static WEBP_HEADER:I = 1464156752

.field private final static WEBP_LOSSLESS_ALPHA_FLAG:I = 8

.method static constructor <clinit>()V
  .registers 2
  .line 34
    const-string v0, "UTF-8"
  .line 35
    invoke-static { v0 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
    const-string v1, "Exif\u0000\u0000"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->JPEG_EXIF_SEGMENT_PREAMBLE_BYTES:[B
    const/16 v0, 13
  .line 41
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->BYTES_PER_FORMAT:[I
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

.method public constructor <init>()V
  .registers 1
  .line 21
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static calcTagOffset(II)I
  .registers 2
    add-int/lit8 p0, p0, 2
    mul-int/lit8 p1, p1, 12
    add-int/2addr p0, p1
    return p0
.end method

.method private getOrientation(Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException; { :L0 .. :L1 } :L10
  .catch Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException; { :L2 .. :L7 } :L10
  .catchall { :L7 .. :L8 } :L9
  .catch Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException; { :L8 .. :L10 } :L10
  .registers 9
    const-string v0, "Parser doesn't handle magic number: "
    const/4 v1, -1
  :L0
  .line 167
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt16()I
    move-result v2
  .line 169
    invoke-static { v2 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->handles(I)Z
    move-result v3
  :L1
    const/4 v4, 3
    const-string v5, "DfltImageHeaderParser"
    if-nez v3, :L4
  :L2
  .line 170
    invoke-static { v5, v4 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L3
  .line 171
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v5, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L3
    return v1
  :L4
  .line 175
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->moveToExifSegmentAndGetLength(Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;)I
    move-result v0
    if-ne v0, v1, :L6
  .line 177
    invoke-static { v5, v4 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L5
  .line 178
    const-string p1, "Failed to parse exif segment length, or exif segment not found"
    invoke-static { v5, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L5
    return v1
  :L6
  .line 183
    const-class v2, [B
    invoke-interface { p2, v0, v2 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;->get(ILjava/lang/Class;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [B
  :L7
  .line 185
    invoke-direct { p0, p1, v2, v0 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->parseExifSegment(Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;[BI)I
    move-result p1
  :L8
  .line 187
    invoke-interface { p2, v2 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;->put(Ljava/lang/Object;)V
    return p1
  :L9
    move-exception p1
    invoke-interface { p2, v2 }, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;->put(Ljava/lang/Object;)V
    throw p1
  :L10
    return v1
.end method

.method private getType(Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;)Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException; { :L0 .. :L3 } :L18
  .catch Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException; { :L3 .. :L5 } :L6
  .catch Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader$EndOfFileException; { :L6 .. :L17 } :L18
  .registers 7
  :L0
  .line 89
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt16()I
    move-result v0
    const v1, 65496
    if-ne v0, v1, :L1
  .line 92
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->JPEG:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    return-object p1
  :L1
    shl-int/lit8 v0, v0, 8
  .line 95
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt8()S
    move-result v1
    or-int/2addr v0, v1
    const v1, 4671814
    if-ne v0, v1, :L2
  .line 97
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->GIF:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    return-object p1
  :L2
    shl-int/lit8 v0, v0, 8
  .line 100
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt8()S
    move-result v1
    or-int/2addr v0, v1
    const v1, -1991225785
    if-ne v0, v1, :L7
    const-wide/16 v0, 21
  .line 105
    invoke-interface { p1, v0, v1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->skip(J)J
  :L3
  .line 107
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt8()S
    move-result p1
    const/4 v0, 3
    if-lt p1, v0, :L4
  .line 109
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->PNG_A:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    goto :L5
  :L4
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->PNG:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
  :L5
    return-object p1
  :L6
  .line 115
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->PNG:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    return-object p1
  :L7
    const v1, 1380533830
    if-eq v0, v1, :L8
  .line 122
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->UNKNOWN:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    return-object p1
  :L8
    const-wide/16 v0, 4
  .line 126
    invoke-interface { p1, v0, v1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->skip(J)J
  .line 127
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt16()I
    move-result v2
    shl-int/lit8 v2, v2, 16
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt16()I
    move-result v3
    or-int/2addr v2, v3
    const v3, 1464156752
    if-eq v2, v3, :L9
  .line 129
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->UNKNOWN:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    return-object p1
  :L9
  .line 131
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt16()I
    move-result v2
    shl-int/lit8 v2, v2, 16
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt16()I
    move-result v3
    or-int/2addr v2, v3
    and-int/lit16 v3, v2, -256
    const v4, 1448097792
    if-eq v3, v4, :L10
  .line 133
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->UNKNOWN:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    return-object p1
  :L10
    and-int/lit16 v2, v2, 255
    const/16 v3, 88
    if-ne v2, v3, :L13
  .line 137
    invoke-interface { p1, v0, v1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->skip(J)J
  .line 138
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt8()S
    move-result p1
    and-int/lit8 p1, p1, 16
    if-eqz p1, :L11
  .line 139
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->WEBP_A:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    goto :L12
  :L11
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->WEBP:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
  :L12
    return-object p1
  :L13
    const/16 v3, 76
    if-ne v2, v3, :L16
  .line 144
    invoke-interface { p1, v0, v1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->skip(J)J
  .line 145
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt8()S
    move-result p1
    and-int/lit8 p1, p1, 8
    if-eqz p1, :L14
  .line 146
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->WEBP_A:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    goto :L15
  :L14
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->WEBP:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
  :L15
    return-object p1
  :L16
  .line 148
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->WEBP:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
  :L17
    return-object p1
  :L18
  .line 154
    sget-object p1, Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;->UNKNOWN:Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    return-object p1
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
  .line 227
    sget-object v1, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->JPEG_EXIF_SEGMENT_PREAMBLE_BYTES:[B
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
  .line 230
    sget-object v2, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->JPEG_EXIF_SEGMENT_PREAMBLE_BYTES:[B
    array-length v3, v2
    if-ge v1, v3, :L4
  .line 231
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

.method private moveToExifSegmentAndGetLength(Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 11
  :L0
  .line 246
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt8()S
    move-result v0
    const/16 v1, 255
    const/4 v2, 3
    const/4 v3, -1
  .line 247
    const-string v4, "DfltImageHeaderParser"
    if-eq v0, v1, :L2
  .line 248
    invoke-static { v4, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L1
  .line 249
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v1, "Unknown segmentId="
    invoke-direct { p1, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v4, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L1
    return v3
  :L2
  .line 254
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt8()S
    move-result v0
    const/16 v1, 218
    if-ne v0, v1, :L3
    return v3
  :L3
    const/16 v1, 217
    if-ne v0, v1, :L5
  .line 258
    invoke-static { v4, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L4
  .line 259
    const-string p1, "Found MARKER_EOI in exif segment"
    invoke-static { v4, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L4
    return v3
  :L5
  .line 264
    invoke-interface { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->getUInt16()I
    move-result v1
    add-int/lit8 v1, v1, -2
    const/16 v5, 225
    if-eq v0, v5, :L7
    int-to-long v5, v1
  .line 268
    invoke-interface { p1, v5, v6 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->skip(J)J
    move-result-wide v7
    cmp-long v5, v7, v5
    if-eqz v5, :L0
  .line 270
    invoke-static { v4, v2 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L6
  .line 271
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v2, "Unable to skip enough data, type: "
    invoke-direct { p1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ", wanted to skip: "
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ", but actually skipped: "
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v7, v8 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v4, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L6
    return v3
  :L7
    return v1
.end method

.method private static parseExifSegment(Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;)I
  .registers 13
  .line 290
    const-string v0, "Exif\u0000\u0000"
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
  .line 292
    invoke-virtual { p0, v0 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;->getInt16(I)S
    move-result v1
    const/16 v2, 18761
    const/4 v3, 3
  .line 294
    const-string v4, "DfltImageHeaderParser"
    if-eq v1, v2, :L2
    const/16 v2, 19789
    if-eq v1, v2, :L1
  .line 302
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v2
    if-eqz v2, :L0
  .line 303
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v5, "Unknown endianness = "
    invoke-direct { v2, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v4, v1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
  .line 305
    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;
    goto :L3
  :L1
  .line 296
    sget-object v1, Ljava/nio/ByteOrder;->BIG_ENDIAN:Ljava/nio/ByteOrder;
    goto :L3
  :L2
  .line 299
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;
  :L3
  .line 309
    invoke-virtual { p0, v1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;->order(Ljava/nio/ByteOrder;)V
    add-int/lit8 v1, v0, 4
  .line 311
    invoke-virtual { p0, v1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;->getInt32(I)I
    move-result v1
    add-int/2addr v1, v0
  .line 312
    invoke-virtual { p0, v1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;->getInt16(I)S
    move-result v0
    const/4 v2, 0
  :L4
    if-ge v2, v0, :L16
  .line 314
    invoke-static { v1, v2 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->calcTagOffset(II)I
    move-result v5
  .line 316
    invoke-virtual { p0, v5 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;->getInt16(I)S
    move-result v6
    const/16 v7, 274
    if-eq v6, v7, :L5
    goto/16 :L15
  :L5
    add-int/lit8 v7, v5, 2
  .line 322
    invoke-virtual { p0, v7 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;->getInt16(I)S
    move-result v7
    const/4 v8, 1
    if-lt v7, v8, :L14
    const/16 v8, 12
    if-le v7, v8, :L6
    goto/16 :L14
  :L6
    add-int/lit8 v8, v5, 4
  .line 331
    invoke-virtual { p0, v8 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;->getInt32(I)I
    move-result v8
    if-gez v8, :L7
  .line 333
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v5
    if-eqz v5, :L15
  .line 334
    const-string v5, "Negative tiff component count"
    invoke-static { v4, v5 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    goto/16 :L15
  :L7
  .line 339
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v9
    const-string v10, " tagType="
    if-eqz v9, :L8
  .line 340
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
  .line 352
    sget-object v9, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->BYTES_PER_FORMAT:[I
    aget v9, v9, v7
    add-int/2addr v8, v9
    const/4 v9, 4
    if-le v8, v9, :L9
  .line 354
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v5
    if-eqz v5, :L15
  .line 355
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
  .line 361
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;->length()I
    move-result v7
    if-le v5, v7, :L10
    goto :L13
  :L10
    if-ltz v8, :L12
    add-int/2addr v8, v5
  .line 368
    invoke-virtual { p0 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;->length()I
    move-result v7
    if-le v8, v7, :L11
    goto :L12
  :L11
  .line 376
    invoke-virtual { p0, v5 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;->getInt16(I)S
    move-result p0
    return p0
  :L12
  .line 369
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v5
    if-eqz v5, :L15
  .line 370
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
  .line 362
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v7
    if-eqz v7, :L15
  .line 363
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
  .line 325
    invoke-static { v4, v3 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result v5
    if-eqz v5, :L15
  .line 326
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

.method private parseExifSegment(Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;[BI)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
  .line 201
    invoke-interface { p1, p2, p3 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;->read([BI)I
    move-result p1
    const/4 v0, -1
    const/4 v1, 3
  .line 202
    const-string v2, "DfltImageHeaderParser"
    if-eq p1, p3, :L1
  .line 203
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p2
    if-eqz p2, :L0
  .line 204
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v1, "Unable to read exif segment data, length: "
    invoke-direct { p2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, ", actually read: "
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v2, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return v0
  :L1
  .line 215
    invoke-direct { p0, p2, p3 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->hasJpegExifPreamble([BI)Z
    move-result p1
    if-eqz p1, :L2
  .line 217
    new-instance p1, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;
    invoke-direct { p1, p2, p3 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;-><init>([BI)V
    invoke-static { p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->parseExifSegment(Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$RandomAccessReader;)I
    move-result p1
    return p1
  :L2
  .line 219
    invoke-static { v2, v1 }, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z
    move-result p1
    if-eqz p1, :L3
  .line 220
    const-string p1, "Missing jpeg exif preamble"
    invoke-static { v2, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  :L3
    return v0
.end method

.method public getOrientation(Ljava/io/InputStream;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 73
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$StreamReader;
  .line 74
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/io/InputStream;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$StreamReader;-><init>(Ljava/io/InputStream;)V
  .line 75
    invoke-static { p2 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
  .line 73
    invoke-direct { p0, v0, p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->getOrientation(Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;)I
    move-result p1
    return p1
.end method

.method public getOrientation(Ljava/nio/ByteBuffer;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 81
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;
  .line 82
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/nio/ByteBuffer;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;-><init>(Ljava/nio/ByteBuffer;)V
  .line 83
    invoke-static { p2 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
  .line 81
    invoke-direct { p0, v0, p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->getOrientation(Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;)I
    move-result p1
    return p1
.end method

.method public getType(Ljava/io/InputStream;)Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 61
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$StreamReader;
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/io/InputStream;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$StreamReader;-><init>(Ljava/io/InputStream;)V
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->getType(Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;)Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    move-result-object p1
    return-object p1
.end method

.method public getType(Ljava/nio/ByteBuffer;)Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 67
    new-instance v0, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/nio/ByteBuffer;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$ByteBufferReader;-><init>(Ljava/nio/ByteBuffer;)V
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser;->getType(Lcom/bumptech/glide/load/resource/bitmap/DefaultImageHeaderParser$Reader;)Lcom/bumptech/glide/load/ImageHeaderParser$ImageType;
    move-result-object p1
    return-object p1
.end method
