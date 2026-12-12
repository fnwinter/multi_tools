.class public final Lcom/blankj/utilcode/util/ConvertUtils;
.super Ljava/lang/Object;
.source "ConvertUtils.java"

.field private final static BUFFER_SIZE:I = 8192

.field private final static HEX_DIGITS_LOWER:[C

.field private final static HEX_DIGITS_UPPER:[C

.method static constructor <clinit>()V
  .registers 2
    const/16 v0, 16
  .line 42
    new-array v1, v0, [C
    fill-array-data v1, :L0
    sput-object v1, Lcom/blankj/utilcode/util/ConvertUtils;->HEX_DIGITS_UPPER:[C
  .line 44
    new-array v0, v0, [C
    fill-array-data v0, :L1
    sput-object v0, Lcom/blankj/utilcode/util/ConvertUtils;->HEX_DIGITS_LOWER:[C
    return-void
  :L0
  .array-data 2
    48t 0t
    49t 0t
    50t 0t
    51t 0t
    52t 0t
    53t 0t
    54t 0t
    55t 0t
    56t 0t
    57t 0t
    65t 0t
    66t 0t
    67t 0t
    68t 0t
    69t 0t
    70t 0t
  .end array-data
  :L1
  .array-data 2
    48t 0t
    49t 0t
    50t 0t
    51t 0t
    52t 0t
    53t 0t
    54t 0t
    55t 0t
    56t 0t
    57t 0t
    97t 0t
    98t 0t
    99t 0t
    100t 0t
    101t 0t
    102t 0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 3
  .line 47
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 48
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string/jumbo v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static bitmap2Bytes(Landroid/graphics/Bitmap;)[B
  .registers 1
  .line 378
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->bitmap2Bytes(Landroid/graphics/Bitmap;)[B
    move-result-object p0
    return-object p0
.end method

.method public static bitmap2Bytes(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;I)[B
  .registers 3
  .line 385
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/UtilsBridge;->bitmap2Bytes(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$CompressFormat;I)[B
    move-result-object p0
    return-object p0
.end method

.method public static bitmap2Drawable(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Drawable;
  .registers 1
  .line 716
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->bitmap2Drawable(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Drawable;
    move-result-object p0
    return-object p0
.end method

.method public static bits2Bytes(Ljava/lang/String;)[B
  .registers 9
  .line 95
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 8
    rem-int/2addr v0, v1
  .line 96
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v2
    div-int/2addr v2, v1
    if-eqz v0, :L2
  :L0
    if-ge v0, v1, :L1
  .line 100
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "0"
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    add-int/lit8 v2, v2, 1
  :L2
  .line 104
    new-array v0, v2, [B
    const/4 v3, 0
    move v4, v3
  :L3
    if-ge v4, v2, :L6
    move v5, v3
  :L4
    if-ge v5, v1, :L5
  .line 107
    aget-byte v6, v0, v4
    shl-int/lit8 v6, v6, 1
    int-to-byte v6, v6
    aput-byte v6, v0, v4
    mul-int/lit8 v7, v4, 8
    add-int/2addr v7, v5
  .line 108
    invoke-virtual { p0, v7 }, Ljava/lang/String;->charAt(I)C
    move-result v7
    add-int/lit8 v7, v7, -48
    or-int/2addr v6, v7
    int-to-byte v6, v6
    aput-byte v6, v0, v4
    add-int/lit8 v5, v5, 1
    goto :L4
  :L5
    add-int/lit8 v4, v4, 1
    goto :L3
  :L6
    return-object v0
.end method

.method public static byte2FitMemorySize(J)Ljava/lang/String;
  .registers 3
    const/4 v0, 3
  .line 456
    invoke-static { p0, p1, v0 }, Lcom/blankj/utilcode/util/ConvertUtils;->byte2FitMemorySize(JI)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static byte2FitMemorySize(JI)Ljava/lang/String;
  .registers 7
    if-ltz p2, :L4
    const-wide/16 v0, 0
    cmp-long v0, p0, v0
    if-ltz v0, :L3
    const-wide/16 v0, 1024
    cmp-long v0, p0, v0
  .line 474
    const-string v1, "%."
    if-gez v0, :L0
  .line 475
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, "fB"
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    long-to-double p0, p0
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p0
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p2, p0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
    const-wide/32 v2, 1048576
    cmp-long v0, p0, v2
    if-gez v0, :L1
  .line 477
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, "fKB"
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    long-to-double p0, p0
    const-wide/high16 v0, 16528
    div-double/2addr p0, v0
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p0
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p2, p0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
    const-wide/32 v2, 1073741824
    cmp-long v0, p0, v2
    if-gez v0, :L2
  .line 479
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, "fMB"
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    long-to-double p0, p0
    const-wide/high16 v0, 16688
    div-double/2addr p0, v0
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p0
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p2, p0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L2
  .line 481
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string v0, "fGB"
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    long-to-double p0, p0
    const-wide/high16 v0, 16848
    div-double/2addr p0, v0
    invoke-static { p0, p1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p0
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p2, p0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L3
  .line 473
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "byteSize shouldn't be less than zero!"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L4
  .line 470
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "precision shouldn't be less than zero!"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static byte2MemorySize(JI)D
  .registers 5
    const-wide/16 v0, 0
    cmp-long v0, p0, v0
    if-gez v0, :L0
    const-wide/high16 p0, -16400
    return-wide p0
  :L0
    long-to-double p0, p0
    int-to-double v0, p2
    div-double/2addr p0, v0
    return-wide p0
.end method

.method public static bytes2Bitmap([B)Landroid/graphics/Bitmap;
  .registers 1
  .line 371
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->bytes2Bitmap([B)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static bytes2Bits([B)Ljava/lang/String;
  .registers 7
    if-eqz p0, :L7
  .line 78
    array-length v0, p0
    if-nez v0, :L0
    goto :L7
  :L0
  .line 79
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
  .line 80
    array-length v1, p0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L6
    aget-byte v3, p0, v2
    const/4 v4, 7
  :L2
    if-ltz v4, :L5
    shr-int v5, v3, v4
    and-int/lit8 v5, v5, 1
    if-nez v5, :L3
    const/16 v5, 48
    goto :L4
  :L3
    const/16 v5, 49
  :L4
  .line 82
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v4, v4, -1
    goto :L2
  :L5
    add-int/lit8 v2, v2, 1
    goto :L1
  :L6
  .line 85
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L7
  .line 78
    const-string p0, ""
    return-object p0
.end method

.method public static bytes2Chars([B)[C
  .registers 5
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 122
    array-length v1, p0
    if-gtz v1, :L1
    return-object v0
  :L1
  .line 124
    new-array v0, v1, [C
    const/4 v2, 0
  :L2
    if-ge v2, v1, :L3
  .line 126
    aget-byte v3, p0, v2
    and-int/lit16 v3, v3, 255
    int-to-char v3, v3
    aput-char v3, v0, v2
    add-int/lit8 v2, v2, 1
    goto :L2
  :L3
    return-object v0
.end method

.method public static bytes2Drawable([B)Landroid/graphics/drawable/Drawable;
  .registers 1
  .line 392
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->bytes2Drawable([B)Landroid/graphics/drawable/Drawable;
    move-result-object p0
    return-object p0
.end method

.method public static bytes2HexString([B)Ljava/lang/String;
  .registers 2
    const/4 v0, 1
  .line 155
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ConvertUtils;->bytes2HexString([BZ)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static bytes2HexString([BZ)Ljava/lang/String;
  .registers 9
  .line 167
    const-string v0, ""
    if-nez p0, :L0
    return-object v0
  :L0
    if-eqz p1, :L1
  .line 168
    sget-object p1, Lcom/blankj/utilcode/util/ConvertUtils;->HEX_DIGITS_UPPER:[C
    goto :L2
  :L1
    sget-object p1, Lcom/blankj/utilcode/util/ConvertUtils;->HEX_DIGITS_LOWER:[C
  :L2
  .line 169
    array-length v1, p0
    if-gtz v1, :L3
    return-object v0
  :L3
    shl-int/lit8 v0, v1, 1
  .line 171
    new-array v0, v0, [C
    const/4 v2, 0
    move v3, v2
  :L4
    if-ge v2, v1, :L5
    add-int/lit8 v4, v3, 1
  .line 173
    aget-byte v5, p0, v2
    shr-int/lit8 v6, v5, 4
    and-int/lit8 v6, v6, 15
    aget-char v6, p1, v6
    aput-char v6, v0, v3
    add-int/lit8 v3, v3, 2
    and-int/lit8 v5, v5, 15
  .line 174
    aget-char v5, p1, v5
    aput-char v5, v0, v4
    add-int/lit8 v2, v2, 1
    goto :L4
  :L5
  .line 176
    new-instance p0, Ljava/lang/String;
    invoke-direct { p0, v0 }, Ljava/lang/String;-><init>([C)V
    return-object p0
.end method

.method public static bytes2InputStream([B)Ljava/io/InputStream;
  .registers 2
    if-eqz p0, :L1
  .line 586
    array-length v0, p0
    if-gtz v0, :L0
    goto :L1
  :L0
  .line 587
    new-instance v0, Ljava/io/ByteArrayInputStream;
    invoke-direct { v0, p0 }, Ljava/io/ByteArrayInputStream;-><init>([B)V
    return-object v0
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method public static bytes2JSONArray([B)Lorg/json/JSONArray;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 278
    new-instance v1, Lorg/json/JSONArray;
    new-instance v2, Ljava/lang/String;
    invoke-direct { v2, p0 }, Ljava/lang/String;-><init>([B)V
    invoke-direct { v1, v2 }, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
  :L1
    return-object v1
  :L2
    move-exception p0
  .line 280
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
    return-object v0
.end method

.method public static bytes2JSONObject([B)Lorg/json/JSONObject;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 257
    new-instance v1, Lorg/json/JSONObject;
    new-instance v2, Ljava/lang/String;
    invoke-direct { v2, p0 }, Ljava/lang/String;-><init>([B)V
    invoke-direct { v1, v2 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  :L1
    return-object v1
  :L2
    move-exception p0
  .line 259
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
    return-object v0
.end method

.method public static bytes2Object([B)Ljava/lang/Object;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L7
  .catchall { :L0 .. :L1 } :L6
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L5
  .catchall { :L1 .. :L2 } :L14
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L4
  .catchall { :L8 .. :L9 } :L14
  .catch Ljava/io/IOException; { :L10 .. :L11 } :L12
  .catch Ljava/io/IOException; { :L16 .. :L17 } :L18
  .registers 4
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 326
    new-instance v1, Ljava/io/ObjectInputStream;
    new-instance v2, Ljava/io/ByteArrayInputStream;
    invoke-direct { v2, p0 }, Ljava/io/ByteArrayInputStream;-><init>([B)V
    invoke-direct { v1, v2 }, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V
  :L1
  .line 327
    invoke-virtual { v1 }, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;
    move-result-object p0
  :L2
  .line 334
    invoke-virtual { v1 }, Ljava/io/ObjectInputStream;->close()V
  :L3
    return-object p0
  :L4
    move-exception v0
  .line 337
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
    return-object p0
  :L5
    move-exception p0
    goto :L8
  :L6
    move-exception p0
    goto :L15
  :L7
    move-exception p0
    move-object v1, v0
  :L8
  .line 329
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L9
    if-eqz v1, :L13
  :L10
  .line 334
    invoke-virtual { v1 }, Ljava/io/ObjectInputStream;->close()V
  :L11
    goto :L13
  :L12
    move-exception p0
  .line 337
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L13
    return-object v0
  :L14
    move-exception p0
    move-object v0, v1
  :L15
    if-eqz v0, :L19
  :L16
  .line 334
    invoke-virtual { v0 }, Ljava/io/ObjectInputStream;->close()V
  :L17
    goto :L19
  :L18
    move-exception v0
  .line 337
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L19
  .line 339
    throw p0
.end method

.method public static bytes2OutputStream([B)Ljava/io/OutputStream;
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L7
  .catchall { :L0 .. :L1 } :L6
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L5
  .catchall { :L1 .. :L2 } :L14
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L4
  .catchall { :L8 .. :L9 } :L14
  .catch Ljava/io/IOException; { :L10 .. :L11 } :L12
  .catch Ljava/io/IOException; { :L16 .. :L17 } :L18
  .registers 3
    const/4 v0, 0
    if-eqz p0, :L20
  .line 602
    array-length v1, p0
    if-gtz v1, :L0
    goto :L20
  :L0
  .line 605
    new-instance v1, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v1 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  :L1
  .line 606
    invoke-virtual { v1, p0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  :L2
  .line 614
    invoke-virtual { v1 }, Ljava/io/ByteArrayOutputStream;->close()V
  :L3
    return-object v1
  :L4
    move-exception p0
  .line 617
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    return-object v1
  :L5
    move-exception p0
    goto :L8
  :L6
    move-exception p0
    goto :L15
  :L7
    move-exception p0
    move-object v1, v0
  :L8
  .line 609
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L9
    if-eqz v1, :L13
  :L10
  .line 614
    invoke-virtual { v1 }, Ljava/io/ByteArrayOutputStream;->close()V
  :L11
    goto :L13
  :L12
    move-exception p0
  .line 617
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L13
    return-object v0
  :L14
    move-exception p0
    move-object v0, v1
  :L15
    if-eqz v0, :L19
  :L16
  .line 614
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->close()V
  :L17
    goto :L19
  :L18
    move-exception v0
  .line 617
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L19
  .line 619
    throw p0
  :L20
    return-object v0
.end method

.method public static bytes2Parcelable([BLandroid/os/Parcelable$Creator;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">([B",
      "Landroid/os/Parcelable$Creator<",
      "TT;>;)TT;"
    }
  .end annotation
  .registers 5
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 299
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
  .line 300
    array-length v1, p0
    const/4 v2, 0
    invoke-virtual { v0, p0, v2, v1 }, Landroid/os/Parcel;->unmarshall([BII)V
  .line 301
    invoke-virtual { v0, v2 }, Landroid/os/Parcel;->setDataPosition(I)V
  .line 302
    invoke-interface { p1, v0 }, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    move-result-object p0
  .line 303
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-object p0
.end method

.method public static bytes2String([B)Ljava/lang/String;
  .registers 2
  .line 215
    const-string v0, ""
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ConvertUtils;->bytes2String([BLjava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static bytes2String([BLjava/lang/String;)Ljava/lang/String;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 224
    new-instance v0, Ljava/lang/String;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ConvertUtils;->getSafeCharset(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p0, p1 }, Ljava/lang/String;-><init>([BLjava/lang/String;)V
  :L1
    return-object v0
  :L2
    move-exception p1
  .line 226
    invoke-virtual { p1 }, Ljava/io/UnsupportedEncodingException;->printStackTrace()V
  .line 227
    new-instance p1, Ljava/lang/String;
    invoke-direct { p1, p0 }, Ljava/lang/String;-><init>([B)V
    return-object p1
.end method

.method public static chars2Bytes([C)[B
  .registers 5
    if-eqz p0, :L3
  .line 138
    array-length v0, p0
    if-gtz v0, :L0
    goto :L3
  :L0
  .line 139
    array-length v0, p0
  .line 140
    new-array v1, v0, [B
    const/4 v2, 0
  :L1
    if-ge v2, v0, :L2
  .line 142
    aget-char v3, p0, v2
    int-to-byte v3, v3
    aput-byte v3, v1, v2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
    return-object v1
  :L3
    const/4 p0, 0
    return-object p0
.end method

.method public static dp2px(F)I
  .registers 1
  .line 730
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->dp2px(F)I
    move-result p0
    return p0
.end method

.method public static drawable2Bitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
  .registers 1
  .line 709
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->drawable2Bitmap(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method

.method public static drawable2Bytes(Landroid/graphics/drawable/Drawable;)[B
  .registers 1
  .line 399
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->drawable2Bytes(Landroid/graphics/drawable/Drawable;)[B
    move-result-object p0
    return-object p0
.end method

.method public static drawable2Bytes(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap$CompressFormat;I)[B
  .registers 3
  .line 406
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/UtilsBridge;->drawable2Bytes(Landroid/graphics/drawable/Drawable;Landroid/graphics/Bitmap$CompressFormat;I)[B
    move-result-object p0
    return-object p0
.end method

.method private static getSafeCharset(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
  .line 756
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    invoke-static { p0 }, Ljava/nio/charset/Charset;->isSupported(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
    return-object p0
  :L1
  .line 757
    const-string p0, "UTF-8"
    return-object p0
.end method

.method private static hex2Dec(C)I
  .registers 3
    const/16 v0, 48
    if-lt p0, v0, :L0
    const/16 v1, 57
    if-gt p0, v1, :L0
    sub-int/2addr p0, v0
    return p0
  :L0
    const/16 v0, 65
    if-lt p0, v0, :L1
    const/16 v0, 70
    if-gt p0, v0, :L1
    add-int/lit8 p0, p0, -55
    return p0
  :L1
  .line 207
    new-instance p0, Ljava/lang/IllegalArgumentException;
    invoke-direct { p0 }, Ljava/lang/IllegalArgumentException;-><init>()V
    throw p0
.end method

.method public static hexString2Bytes(Ljava/lang/String;)[B
  .registers 7
  .line 187
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    new-array p0, v1, [B
    return-object p0
  :L0
  .line 188
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
  .line 189
    rem-int/lit8 v2, v0, 2
    if-eqz v2, :L1
  .line 190
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "0"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    add-int/lit8 v0, v0, 1
  :L1
  .line 193
    invoke-virtual { p0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->toCharArray()[C
    move-result-object p0
    shr-int/lit8 v2, v0, 1
  .line 194
    new-array v2, v2, [B
  :L2
    if-ge v1, v0, :L3
    shr-int/lit8 v3, v1, 1
  .line 196
    aget-char v4, p0, v1
    invoke-static { v4 }, Lcom/blankj/utilcode/util/ConvertUtils;->hex2Dec(C)I
    move-result v4
    shl-int/lit8 v4, v4, 4
    add-int/lit8 v5, v1, 1
    aget-char v5, p0, v5
    invoke-static { v5 }, Lcom/blankj/utilcode/util/ConvertUtils;->hex2Dec(C)I
    move-result v5
    or-int/2addr v4, v5
    int-to-byte v4, v4
    aput-byte v4, v2, v3
    add-int/lit8 v1, v1, 2
    goto :L2
  :L3
    return-object v2
.end method

.method public static hexString2Int(Ljava/lang/String;)I
  .registers 2
    const/16 v0, 16
  .line 68
    invoke-static { p0, v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method public static input2OutputStream(Ljava/io/InputStream;)Ljava/io/ByteArrayOutputStream;
  .catch Ljava/io/IOException; { :L0 .. :L2 } :L7
  .catchall { :L0 .. :L2 } :L6
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L5
  .catchall { :L8 .. :L9 } :L6
  .catch Ljava/io/IOException; { :L9 .. :L10 } :L11
  .catch Ljava/io/IOException; { :L13 .. :L14 } :L15
  .registers 8
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 547
    new-instance v1, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v1 }, Ljava/io/ByteArrayOutputStream;-><init>()V
    const/16 v2, 8192
  .line 548
    new-array v3, v2, [B
  :L1
    const/4 v4, 0
  .line 550
    invoke-virtual { p0, v3, v4, v2 }, Ljava/io/InputStream;->read([BII)I
    move-result v5
    const/4 v6, -1
    if-eq v5, v6, :L3
  .line 551
    invoke-virtual { v1, v3, v4, v5 }, Ljava/io/ByteArrayOutputStream;->write([BII)V
  :L2
    goto :L1
  :L3
  .line 559
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L4
    return-object v1
  :L5
    move-exception p0
  .line 561
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    return-object v1
  :L6
    move-exception v0
    goto :L13
  :L7
    move-exception v1
  :L8
  .line 555
    invoke-virtual { v1 }, Ljava/io/IOException;->printStackTrace()V
  :L9
  .line 559
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L10
    goto :L12
  :L11
    move-exception p0
  .line 561
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L12
    return-object v0
  :L13
  .line 559
    invoke-virtual { p0 }, Ljava/io/InputStream;->close()V
  :L14
    goto :L16
  :L15
    move-exception p0
  .line 561
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L16
  .line 563
    throw v0
.end method

.method public static inputStream2Bytes(Ljava/io/InputStream;)[B
  .registers 1
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 579
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ConvertUtils;->input2OutputStream(Ljava/io/InputStream;)Ljava/io/ByteArrayOutputStream;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p0
    return-object p0
.end method

.method public static inputStream2Lines(Ljava/io/InputStream;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/InputStream;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 677
    const-string v0, ""
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ConvertUtils;->inputStream2Lines(Ljava/io/InputStream;Ljava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static inputStream2Lines(Ljava/io/InputStream;Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/InputStream;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L8
  .catchall { :L0 .. :L1 } :L7
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L6
  .catchall { :L1 .. :L2 } :L15
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L5
  .catchall { :L9 .. :L10 } :L15
  .catch Ljava/io/IOException; { :L11 .. :L12 } :L13
  .catch Ljava/io/IOException; { :L17 .. :L18 } :L19
  .registers 6
    const/4 v0, 0
  :L0
  .line 684
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 685
    new-instance v2, Ljava/io/BufferedReader;
    new-instance v3, Ljava/io/InputStreamReader;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ConvertUtils;->getSafeCharset(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { v3, p0, p1 }, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
    invoke-direct { v2, v3 }, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
  :L1
  .line 687
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
    move-result-object p0
    if-eqz p0, :L3
  .line 688
    invoke-interface { v1, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    goto :L1
  :L3
  .line 697
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->close()V
  :L4
    return-object v1
  :L5
    move-exception p0
  .line 700
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    return-object v1
  :L6
    move-exception p0
    goto :L9
  :L7
    move-exception p0
    goto :L16
  :L8
    move-exception p0
    move-object v2, v0
  :L9
  .line 692
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L10
    if-eqz v2, :L14
  :L11
  .line 697
    invoke-virtual { v2 }, Ljava/io/BufferedReader;->close()V
  :L12
    goto :L14
  :L13
    move-exception p0
  .line 700
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L14
    return-object v0
  :L15
    move-exception p0
    move-object v0, v2
  :L16
    if-eqz v0, :L20
  :L17
  .line 697
    invoke-virtual { v0 }, Ljava/io/BufferedReader;->close()V
  :L18
    goto :L20
  :L19
    move-exception p1
  .line 700
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L20
  .line 702
    throw p0
.end method

.method public static inputStream2String(Ljava/io/InputStream;Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L2 } :L3
  .registers 3
  .line 626
    const-string v0, ""
    if-nez p0, :L0
    return-object v0
  :L0
  .line 628
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ConvertUtils;->input2OutputStream(Ljava/io/InputStream;)Ljava/io/ByteArrayOutputStream;
    move-result-object p0
    if-nez p0, :L1
    return-object v0
  :L1
  .line 630
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ConvertUtils;->getSafeCharset(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  :L2
    return-object p0
  :L3
    move-exception p0
  .line 632
    invoke-virtual { p0 }, Ljava/io/UnsupportedEncodingException;->printStackTrace()V
    return-object v0
.end method

.method public static int2HexString(I)Ljava/lang/String;
  .registers 1
  .line 58
    invoke-static { p0 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static jsonArray2Bytes(Lorg/json/JSONArray;)[B
  .registers 1
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 290
    invoke-virtual { p0 }, Lorg/json/JSONArray;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->getBytes()[B
    move-result-object p0
    return-object p0
.end method

.method public static jsonObject2Bytes(Lorg/json/JSONObject;)[B
  .registers 1
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 269
    invoke-virtual { p0 }, Lorg/json/JSONObject;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/String;->getBytes()[B
    move-result-object p0
    return-object p0
.end method

.method public static memorySize2Byte(JI)J
  .registers 5
    const-wide/16 v0, 0
    cmp-long v0, p0, v0
    if-gez v0, :L0
    const-wide/16 p0, -1
    return-wide p0
  :L0
    int-to-long v0, p2
    mul-long/2addr p0, v0
    return-wide p0
.end method

.method public static millis2FitTimeSpan(JI)Ljava/lang/String;
  .registers 3
  .line 538
    invoke-static { p0, p1, p2 }, Lcom/blankj/utilcode/util/UtilsBridge;->millis2FitTimeSpan(JI)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static millis2TimeSpan(JI)J
  .registers 5
    int-to-long v0, p2
  .line 518
    div-long/2addr p0, v0
    return-wide p0
.end method

.method public static output2InputStream(Ljava/io/OutputStream;)Ljava/io/ByteArrayInputStream;
  .registers 2
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 571
    new-instance v0, Ljava/io/ByteArrayInputStream;
    check-cast p0, Ljava/io/ByteArrayOutputStream;
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/io/ByteArrayInputStream;-><init>([B)V
    return-object v0
.end method

.method public static outputStream2Bytes(Ljava/io/OutputStream;)[B
  .registers 1
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 595
    check-cast p0, Ljava/io/ByteArrayOutputStream;
    invoke-virtual { p0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p0
    return-object p0
.end method

.method public static outputStream2String(Ljava/io/OutputStream;Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 4
  .line 654
    const-string v0, ""
    if-nez p0, :L0
    return-object v0
  :L0
  .line 656
    new-instance v1, Ljava/lang/String;
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ConvertUtils;->outputStream2Bytes(Ljava/io/OutputStream;)[B
    move-result-object p0
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ConvertUtils;->getSafeCharset(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-direct { v1, p0, p1 }, Ljava/lang/String;-><init>([BLjava/lang/String;)V
  :L1
    return-object v1
  :L2
    move-exception p0
  .line 658
    invoke-virtual { p0 }, Ljava/io/UnsupportedEncodingException;->printStackTrace()V
    return-object v0
.end method

.method public static parcelable2Bytes(Landroid/os/Parcelable;)[B
  .registers 3
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 312
    invoke-static { }, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;
    move-result-object v0
    const/4 v1, 0
  .line 313
    invoke-interface { p0, v0, v1 }, Landroid/os/Parcelable;->writeToParcel(Landroid/os/Parcel;I)V
  .line 314
    invoke-virtual { v0 }, Landroid/os/Parcel;->marshall()[B
    move-result-object p0
  .line 315
    invoke-virtual { v0 }, Landroid/os/Parcel;->recycle()V
    return-object p0
.end method

.method public static px2dp(F)I
  .registers 1
  .line 737
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->px2dp(F)I
    move-result p0
    return p0
.end method

.method public static px2sp(F)I
  .registers 1
  .line 751
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->px2sp(F)I
    move-result p0
    return p0
.end method

.method public static serializable2Bytes(Ljava/io/Serializable;)[B
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L7
  .catchall { :L0 .. :L1 } :L6
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L5
  .catchall { :L1 .. :L2 } :L14
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L4
  .catchall { :L8 .. :L9 } :L14
  .catch Ljava/io/IOException; { :L10 .. :L11 } :L12
  .catch Ljava/io/IOException; { :L16 .. :L17 } :L18
  .registers 4
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 350
    new-instance v1, Ljava/io/ObjectOutputStream;
    new-instance v2, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v2 }, Ljava/io/ByteArrayOutputStream;-><init>()V
    invoke-direct { v1, v2 }, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V
  :L1
  .line 351
    invoke-virtual { v1, p0 }, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
  .line 352
    invoke-virtual { v2 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p0
  :L2
  .line 359
    invoke-virtual { v1 }, Ljava/io/ObjectOutputStream;->close()V
  :L3
    return-object p0
  :L4
    move-exception v0
  .line 362
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
    return-object p0
  :L5
    move-exception p0
    goto :L8
  :L6
    move-exception p0
    goto :L15
  :L7
    move-exception p0
    move-object v1, v0
  :L8
  .line 354
    invoke-virtual { p0 }, Ljava/lang/Exception;->printStackTrace()V
  :L9
    if-eqz v1, :L13
  :L10
  .line 359
    invoke-virtual { v1 }, Ljava/io/ObjectOutputStream;->close()V
  :L11
    goto :L13
  :L12
    move-exception p0
  .line 362
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L13
    return-object v0
  :L14
    move-exception p0
    move-object v0, v1
  :L15
    if-eqz v0, :L19
  :L16
  .line 359
    invoke-virtual { v0 }, Ljava/io/ObjectOutputStream;->close()V
  :L17
    goto :L19
  :L18
    move-exception v0
  .line 362
    invoke-virtual { v0 }, Ljava/io/IOException;->printStackTrace()V
  :L19
  .line 364
    throw p0
.end method

.method public static sp2px(F)I
  .registers 1
  .line 744
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->sp2px(F)I
    move-result p0
    return p0
.end method

.method public static string2Bytes(Ljava/lang/String;)[B
  .registers 2
  .line 235
    const-string v0, ""
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ConvertUtils;->string2Bytes(Ljava/lang/String;Ljava/lang/String;)[B
    move-result-object p0
    return-object p0
.end method

.method public static string2Bytes(Ljava/lang/String;Ljava/lang/String;)[B
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 2
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 244
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ConvertUtils;->getSafeCharset(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p1
  .line 246
    invoke-virtual { p1 }, Ljava/io/UnsupportedEncodingException;->printStackTrace()V
  .line 247
    invoke-virtual { p0 }, Ljava/lang/String;->getBytes()[B
    move-result-object p0
    return-object p0
.end method

.method public static string2InputStream(Ljava/lang/String;Ljava/lang/String;)Ljava/io/InputStream;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 4
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 643
    new-instance v1, Ljava/io/ByteArrayInputStream;
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ConvertUtils;->getSafeCharset(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p0
    invoke-direct { v1, p0 }, Ljava/io/ByteArrayInputStream;-><init>([B)V
  :L1
    return-object v1
  :L2
    move-exception p0
  .line 645
    invoke-virtual { p0 }, Ljava/io/UnsupportedEncodingException;->printStackTrace()V
    return-object v0
.end method

.method public static string2OutputStream(Ljava/lang/String;Ljava/lang/String;)Ljava/io/OutputStream;
  .catch Ljava/io/UnsupportedEncodingException; { :L0 .. :L1 } :L2
  .registers 3
    const/4 v0, 0
    if-nez p0, :L0
    return-object v0
  :L0
  .line 669
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ConvertUtils;->getSafeCharset(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ConvertUtils;->bytes2OutputStream([B)Ljava/io/OutputStream;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 671
    invoke-virtual { p0 }, Ljava/io/UnsupportedEncodingException;->printStackTrace()V
    return-object v0
.end method

.method public static timeSpan2Millis(JI)J
  .registers 5
    int-to-long v0, p2
    mul-long/2addr p0, v0
    return-wide p0
.end method

.method public static view2Bitmap(Landroid/view/View;)Landroid/graphics/Bitmap;
  .registers 1
  .line 723
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->view2Bitmap(Landroid/view/View;)Landroid/graphics/Bitmap;
    move-result-object p0
    return-object p0
.end method
