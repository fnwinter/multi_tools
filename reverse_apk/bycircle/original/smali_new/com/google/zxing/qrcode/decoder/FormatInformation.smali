.class final Lcom/google/zxing/qrcode/decoder/FormatInformation;
.super Ljava/lang/Object;
.source "FormatInformation.java"

.field private final static FORMAT_INFO_DECODE_LOOKUP:[[I

.field private final static FORMAT_INFO_MASK_QR:I = 21522

.field private final dataMask:B

.field private final errorCorrectionLevel:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;

.method static constructor <clinit>()V
  .registers 34
    const/16 v0, 21522
    const/4 v1, 0
  .line 34
    filled-new-array { v0, v1 }, [I
    move-result-object v2
    const/16 v0, 20773
    const/4 v1, 1
    filled-new-array { v0, v1 }, [I
    move-result-object v3
    const/16 v0, 24188
    const/4 v1, 2
    filled-new-array { v0, v1 }, [I
    move-result-object v4
    const/16 v0, 23371
    const/4 v1, 3
    filled-new-array { v0, v1 }, [I
    move-result-object v5
    const/16 v0, 17913
    const/4 v1, 4
    filled-new-array { v0, v1 }, [I
    move-result-object v6
    const/16 v0, 16590
    const/4 v1, 5
    filled-new-array { v0, v1 }, [I
    move-result-object v7
    const/16 v0, 20375
    const/4 v1, 6
    filled-new-array { v0, v1 }, [I
    move-result-object v8
    const/16 v0, 19104
    const/4 v1, 7
    filled-new-array { v0, v1 }, [I
    move-result-object v9
    const/16 v0, 30660
    const/16 v1, 8
    filled-new-array { v0, v1 }, [I
    move-result-object v10
    const/16 v0, 29427
    const/16 v1, 9
    filled-new-array { v0, v1 }, [I
    move-result-object v11
    const/16 v0, 32170
    const/16 v1, 10
    filled-new-array { v0, v1 }, [I
    move-result-object v12
    const/16 v0, 30877
    const/16 v1, 11
    filled-new-array { v0, v1 }, [I
    move-result-object v13
    const/16 v0, 26159
    const/16 v1, 12
    filled-new-array { v0, v1 }, [I
    move-result-object v14
    const/16 v0, 25368
    const/16 v1, 13
    filled-new-array { v0, v1 }, [I
    move-result-object v15
    const/16 v0, 27713
    const/16 v1, 14
    filled-new-array { v0, v1 }, [I
    move-result-object v16
    const/16 v0, 26998
    const/16 v1, 15
    filled-new-array { v0, v1 }, [I
    move-result-object v17
    const/16 v0, 5769
    const/16 v1, 16
    filled-new-array { v0, v1 }, [I
    move-result-object v18
    const/16 v0, 5054
    const/16 v1, 17
    filled-new-array { v0, v1 }, [I
    move-result-object v19
    const/16 v0, 7399
    const/16 v1, 18
    filled-new-array { v0, v1 }, [I
    move-result-object v20
    const/16 v0, 6608
    const/16 v1, 19
    filled-new-array { v0, v1 }, [I
    move-result-object v21
    const/16 v0, 1890
    const/16 v1, 20
    filled-new-array { v0, v1 }, [I
    move-result-object v22
    const/16 v0, 597
    const/16 v1, 21
    filled-new-array { v0, v1 }, [I
    move-result-object v23
    const/16 v0, 3340
    const/16 v1, 22
    filled-new-array { v0, v1 }, [I
    move-result-object v24
    const/16 v0, 2107
    const/16 v1, 23
    filled-new-array { v0, v1 }, [I
    move-result-object v25
    const/16 v0, 13663
    const/16 v1, 24
    filled-new-array { v0, v1 }, [I
    move-result-object v26
    const/16 v0, 12392
    const/16 v1, 25
    filled-new-array { v0, v1 }, [I
    move-result-object v27
    const/16 v0, 16177
    const/16 v1, 26
    filled-new-array { v0, v1 }, [I
    move-result-object v28
    const/16 v0, 14854
    const/16 v1, 27
    filled-new-array { v0, v1 }, [I
    move-result-object v29
    const/16 v0, 9396
    const/16 v1, 28
    filled-new-array { v0, v1 }, [I
    move-result-object v30
    const/16 v0, 8579
    const/16 v1, 29
    filled-new-array { v0, v1 }, [I
    move-result-object v31
    const/16 v0, 11994
    const/16 v1, 30
    filled-new-array { v0, v1 }, [I
    move-result-object v32
    const/16 v0, 11245
    const/16 v1, 31
    filled-new-array { v0, v1 }, [I
    move-result-object v33
    filled-new-array/range { v2 .. v33 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/qrcode/decoder/FormatInformation;->FORMAT_INFO_DECODE_LOOKUP:[[I
    return-void
.end method

.method private constructor <init>(I)V
  .registers 3
  .line 72
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    shr-int/lit8 v0, p1, 3
    and-int/lit8 v0, v0, 3
  .line 74
    invoke-static { v0 }, Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;->forBits(I)Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    move-result-object v0
    iput-object v0, p0, Lcom/google/zxing/qrcode/decoder/FormatInformation;->errorCorrectionLevel:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    and-int/lit8 p1, p1, 7
    int-to-byte p1, p1
  .line 76
    iput-byte p1, p0, Lcom/google/zxing/qrcode/decoder/FormatInformation;->dataMask:B
    return-void
.end method

.method static decodeFormatInformation(II)Lcom/google/zxing/qrcode/decoder/FormatInformation;
  .registers 3
  .line 91
    invoke-static { p0, p1 }, Lcom/google/zxing/qrcode/decoder/FormatInformation;->doDecodeFormatInformation(II)Lcom/google/zxing/qrcode/decoder/FormatInformation;
    move-result-object v0
    if-eqz v0, :L0
    return-object v0
  :L0
    xor-int/lit16 p0, p0, 21522
    xor-int/lit16 p1, p1, 21522
  .line 98
    invoke-static { p0, p1 }, Lcom/google/zxing/qrcode/decoder/FormatInformation;->doDecodeFormatInformation(II)Lcom/google/zxing/qrcode/decoder/FormatInformation;
    move-result-object p0
    return-object p0
.end method

.method private static doDecodeFormatInformation(II)Lcom/google/zxing/qrcode/decoder/FormatInformation;
  .registers 12
  .line 106
    sget-object v0, Lcom/google/zxing/qrcode/decoder/FormatInformation;->FORMAT_INFO_DECODE_LOOKUP:[[I
    array-length v1, v0
    const v2, 2147483647
    const/4 v3, 0
    move v4, v3
    move v5, v4
  :L0
    if-ge v4, v1, :L5
    aget-object v6, v0, v4
  .line 107
    aget v7, v6, v3
    const/4 v8, 1
    if-eq v7, p0, :L4
    if-ne v7, p1, :L1
    goto :L4
  :L1
  .line 112
    invoke-static { p0, v7 }, Lcom/google/zxing/qrcode/decoder/FormatInformation;->numBitsDiffering(II)I
    move-result v9
    if-ge v9, v2, :L2
  .line 114
    aget v5, v6, v8
    move v2, v9
  :L2
    if-eq p0, p1, :L3
  .line 119
    invoke-static { p1, v7 }, Lcom/google/zxing/qrcode/decoder/FormatInformation;->numBitsDiffering(II)I
    move-result v7
    if-ge v7, v2, :L3
  .line 121
    aget v2, v6, v8
    move v5, v2
    move v2, v7
  :L3
    add-int/lit8 v4, v4, 1
    goto :L0
  :L4
  .line 110
    new-instance p0, Lcom/google/zxing/qrcode/decoder/FormatInformation;
    aget p1, v6, v8
    invoke-direct { p0, p1 }, Lcom/google/zxing/qrcode/decoder/FormatInformation;-><init>(I)V
    return-object p0
  :L5
    const/4 p0, 3
    if-gt v2, p0, :L6
  .line 129
    new-instance p0, Lcom/google/zxing/qrcode/decoder/FormatInformation;
    invoke-direct { p0, v5 }, Lcom/google/zxing/qrcode/decoder/FormatInformation;-><init>(I)V
    return-object p0
  :L6
    const/4 p0, 0
    return-object p0
.end method

.method static numBitsDiffering(II)I
  .registers 2
    xor-int/2addr p0, p1
  .line 80
    invoke-static { p0 }, Ljava/lang/Integer;->bitCount(I)I
    move-result p0
    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 5
  .line 149
    instance-of v0, p1, Lcom/google/zxing/qrcode/decoder/FormatInformation;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 152
    check-cast p1, Lcom/google/zxing/qrcode/decoder/FormatInformation;
  .line 153
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/FormatInformation;->errorCorrectionLevel:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    iget-object v2, p1, Lcom/google/zxing/qrcode/decoder/FormatInformation;->errorCorrectionLevel:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    if-ne v0, v2, :L1
    iget-byte v0, p0, Lcom/google/zxing/qrcode/decoder/FormatInformation;->dataMask:B
    iget-byte p1, p1, Lcom/google/zxing/qrcode/decoder/FormatInformation;->dataMask:B
    if-ne v0, p1, :L1
    const/4 p1, 1
    return p1
  :L1
    return v1
.end method

.method getDataMask()B
  .registers 2
  .line 139
    iget-byte v0, p0, Lcom/google/zxing/qrcode/decoder/FormatInformation;->dataMask:B
    return v0
.end method

.method getErrorCorrectionLevel()Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
  .registers 2
  .line 135
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/FormatInformation;->errorCorrectionLevel:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    return-object v0
.end method

.method public hashCode()I
  .registers 3
  .line 144
    iget-object v0, p0, Lcom/google/zxing/qrcode/decoder/FormatInformation;->errorCorrectionLevel:Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;
    invoke-virtual { v0 }, Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;->ordinal()I
    move-result v0
    shl-int/lit8 v0, v0, 3
    iget-byte v1, p0, Lcom/google/zxing/qrcode/decoder/FormatInformation;->dataMask:B
    or-int/2addr v0, v1
    return v0
.end method
