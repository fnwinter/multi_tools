.class public Lcom/baidubce/util/ConvertUtils;
.super Ljava/lang/Object;
.source "ConvertUtils.java"

.field final static CHUNK_SEPARATOR:[B

.field private final static DIGITS_LOWER:[C

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 16
  .line 9
    new-array v0, v0, [C
    fill-array-data v0, :L0
    sput-object v0, Lcom/baidubce/util/ConvertUtils;->DIGITS_LOWER:[C
    const/4 v0, 2
  .line 11
    new-array v0, v0, [B
    fill-array-data v0, :L1
    sput-object v0, Lcom/baidubce/util/ConvertUtils;->CHUNK_SEPARATOR:[B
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
    97t 0t
    98t 0t
    99t 0t
    100t 0t
    101t 0t
    102t 0t
  .end array-data
  :L1
  .array-data 1
    13t
    10t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 1
  .line 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static decodeHex([C)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 8
  .line 27
    array-length v0, p0
    and-int/lit8 v1, v0, 1
    if-nez v1, :L2
    shr-int/lit8 v1, v0, 1
  .line 31
    new-array v1, v1, [B
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v2, v0, :L1
  .line 35
    aget-char v4, p0, v2
    invoke-static { v4, v2 }, Lcom/baidubce/util/ConvertUtils;->toDigit(CI)I
    move-result v4
    shl-int/lit8 v4, v4, 4
    add-int/lit8 v5, v2, 1
  .line 37
    aget-char v6, p0, v5
    invoke-static { v6, v5 }, Lcom/baidubce/util/ConvertUtils;->toDigit(CI)I
    move-result v5
    or-int/2addr v4, v5
    add-int/lit8 v2, v2, 2
    and-int/lit16 v4, v4, 255
    int-to-byte v4, v4
  .line 39
    aput-byte v4, v1, v3
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
    return-object v1
  :L2
  .line 29
    new-instance p0, Ljava/io/IOException;
    const-string v0, "Odd number of characters."
    invoke-direct { p0, v0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static encodeHex([B)[C
  .registers 9
  .line 45
    sget-object v0, Lcom/baidubce/util/ConvertUtils;->DIGITS_LOWER:[C
  .line 47
    array-length v1, p0
    shl-int/lit8 v2, v1, 1
  .line 48
    new-array v2, v2, [C
    const/4 v3, 0
    move v4, v3
  :L0
    if-ge v3, v1, :L1
    add-int/lit8 v5, v4, 1
  .line 52
    aget-byte v6, p0, v3
    and-int/lit16 v7, v6, 240
    ushr-int/lit8 v7, v7, 4
    aget-char v7, v0, v7
    aput-char v7, v2, v4
    add-int/lit8 v4, v4, 2
    and-int/lit8 v6, v6, 15
  .line 53
    aget-char v6, v0, v6
    aput-char v6, v2, v5
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
    return-object v2
.end method

.method public static inputStreamToByte(Ljava/io/InputStream;)[B
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 15
    new-instance v0, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v0 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  :L0
  .line 17
    invoke-virtual { p0 }, Ljava/io/InputStream;->read()I
    move-result v1
    const/4 v2, -1
    if-eq v1, v2, :L1
  .line 18
    invoke-virtual { v0, v1 }, Ljava/io/ByteArrayOutputStream;->write(I)V
    goto :L0
  :L1
  .line 20
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object p0
  .line 21
    invoke-virtual { v0 }, Ljava/io/ByteArrayOutputStream;->close()V
    return-object p0
.end method

.method protected static toDigit(CI)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
    const/16 v0, 16
  .line 59
    invoke-static { p0, v0 }, Ljava/lang/Character;->digit(CI)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L0
    return v0
  :L0
  .line 61
    new-instance v0, Ljava/io/IOException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Illegal hexadecimal character "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v1, " at index "
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
