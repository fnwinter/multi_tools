.class public final Lcom/google/zxing/oned/UPCEReader;
.super Lcom/google/zxing/oned/UPCEANReader;
.source "UPCEReader.java"

.field private final static MIDDLE_END_PATTERN:[I

.field final static NUMSYS_AND_CHECK_DIGIT_PATTERNS:[[I

.field private final decodeMiddleCounters:[I

.method static constructor <clinit>()V
  .registers 2
    const/4 v0, 6
  .line 37
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/google/zxing/oned/UPCEReader;->MIDDLE_END_PATTERN:[I
    const/16 v0, 10
  .line 68
    new-array v1, v0, [I
    fill-array-data v1, :L1
    new-array v0, v0, [I
    fill-array-data v0, :L2
    filled-new-array { v1, v0 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/UPCEReader;->NUMSYS_AND_CHECK_DIGIT_PATTERNS:[[I
    return-void
  :L0
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L1
  .array-data 4
    56t 0t 0t 0t
    52t 0t 0t 0t
    50t 0t 0t 0t
    49t 0t 0t 0t
    44t 0t 0t 0t
    38t 0t 0t 0t
    35t 0t 0t 0t
    42t 0t 0t 0t
    41t 0t 0t 0t
    37t 0t 0t 0t
  .end array-data
  :L2
  .array-data 4
    7t 0t 0t 0t
    11t 0t 0t 0t
    13t 0t 0t 0t
    14t 0t 0t 0t
    19t 0t 0t 0t
    25t 0t 0t 0t
    28t 0t 0t 0t
    21t 0t 0t 0t
    22t 0t 0t 0t
    26t 0t 0t 0t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 2
  .line 75
    invoke-direct { p0 }, Lcom/google/zxing/oned/UPCEANReader;-><init>()V
    const/4 v0, 4
  .line 76
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/google/zxing/oned/UPCEReader;->decodeMiddleCounters:[I
    return-void
.end method

.method public static convertUPCEtoUPCA(Ljava/lang/String;)Ljava/lang/String;
  .registers 11
    const/4 v0, 6
  .line 145
    new-array v0, v0, [C
    const/4 v1, 1
    const/4 v2, 7
    const/4 v3, 0
  .line 146
    invoke-virtual { p0, v1, v2, v0, v3 }, Ljava/lang/String;->getChars(II[CI)V
  .line 147
    new-instance v1, Ljava/lang/StringBuilder;
    const/16 v4, 12
    invoke-direct { v1, v4 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 148
    invoke-virtual { p0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v4
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    const/4 v4, 5
  .line 149
    aget-char v5, v0, v4
  .line 150
    const-string v6, "00000"
    const-string v7, "0000"
    const/4 v8, 3
    const/4 v9, 2
    packed-switch v5, :L5
  .line 170
    invoke-virtual { v1, v0, v3, v4 }, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
  .line 171
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 172
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L3
  :L0
    const/4 v4, 4
  .line 165
    invoke-virtual { v1, v0, v3, v4 }, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
  .line 166
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 167
    aget-char v0, v0, v4
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L3
  :L1
  .line 160
    invoke-virtual { v1, v0, v3, v8 }, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
  .line 161
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 162
    invoke-virtual { v1, v0, v8, v9 }, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
    goto :L3
  :L2
  .line 154
    invoke-virtual { v1, v0, v3, v9 }, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
  .line 155
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 156
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 157
    invoke-virtual { v1, v0, v9, v8 }, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
  :L3
  .line 176
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v3, 8
    if-lt v0, v3, :L4
  .line 177
    invoke-virtual { p0, v2 }, Ljava/lang/String;->charAt(I)C
    move-result p0
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L4
  .line 179
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L5
  .packed-switch 48
    :L2
    :L2
    :L2
    :L1
    :L0
  .end packed-switch
.end method

.method private static determineNumSysAndCheckDigit(Ljava/lang/StringBuilder;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 6
    const/4 v0, 0
    move v1, v0
  :L0
    const/4 v2, 1
    if-gt v1, v2, :L4
    move v2, v0
  :L1
    const/16 v3, 10
    if-ge v2, v3, :L3
  .line 123
    sget-object v3, Lcom/google/zxing/oned/UPCEReader;->NUMSYS_AND_CHECK_DIGIT_PATTERNS:[[I
    aget-object v3, v3, v1
    aget v3, v3, v2
    if-ne p1, v3, :L2
    add-int/lit8 v1, v1, 48
    int-to-char p1, v1
  .line 124
    invoke-virtual { p0, v0, p1 }, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, 48
    int-to-char p1, v2
  .line 125
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    return-void
  :L2
    add-int/lit8 v2, v2, 1
    goto :L1
  :L3
    add-int/lit8 v1, v1, 1
    goto :L0
  :L4
  .line 130
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method protected checkChecksum(Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 2
  .line 115
    invoke-static { p1 }, Lcom/google/zxing/oned/UPCEReader;->convertUPCEtoUPCA(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-super { p0, p1 }, Lcom/google/zxing/oned/UPCEANReader;->checkChecksum(Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method protected decodeEnd(Lcom/google/zxing/common/BitArray;I)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 5
    const/4 v0, 1
  .line 110
    sget-object v1, Lcom/google/zxing/oned/UPCEReader;->MIDDLE_END_PATTERN:[I
    invoke-static { p1, p2, v0, v1 }, Lcom/google/zxing/oned/UPCEReader;->findGuardPattern(Lcom/google/zxing/common/BitArray;IZ[I)[I
    move-result-object p1
    return-object p1
.end method

.method protected decodeMiddle(Lcom/google/zxing/common/BitArray;[ILjava/lang/StringBuilder;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 14
  .line 82
    iget-object v0, p0, Lcom/google/zxing/oned/UPCEReader;->decodeMiddleCounters:[I
    const/4 v1, 0
  .line 83
    aput v1, v0, v1
    const/4 v2, 1
  .line 84
    aput v1, v0, v2
    const/4 v3, 2
  .line 85
    aput v1, v0, v3
    const/4 v3, 3
  .line 86
    aput v1, v0, v3
  .line 87
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v3
  .line 88
    aget p2, p2, v2
    move v4, v1
    move v5, v4
  :L0
    const/4 v6, 6
    if-ge v4, v6, :L4
    if-ge p2, v3, :L4
  .line 93
    sget-object v6, Lcom/google/zxing/oned/UPCEReader;->L_AND_G_PATTERNS:[[I
    invoke-static { p1, v0, p2, v6 }, Lcom/google/zxing/oned/UPCEReader;->decodeDigit(Lcom/google/zxing/common/BitArray;[II[[I)I
    move-result v6
  .line 94
    rem-int/lit8 v7, v6, 10
    add-int/lit8 v7, v7, 48
    int-to-char v7, v7
    invoke-virtual { p3, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 95
    array-length v7, v0
    move v8, v1
  :L1
    if-ge v8, v7, :L2
    aget v9, v0, v8
    add-int/2addr p2, v9
    add-int/lit8 v8, v8, 1
    goto :L1
  :L2
    const/16 v7, 10
    if-lt v6, v7, :L3
    rsub-int/lit8 v6, v4, 5
    shl-int v6, v2, v6
    or-int/2addr v5, v6
  :L3
    add-int/lit8 v4, v4, 1
    goto :L0
  :L4
  .line 103
    invoke-static { p3, v5 }, Lcom/google/zxing/oned/UPCEReader;->determineNumSysAndCheckDigit(Ljava/lang/StringBuilder;I)V
    return p2
.end method

.method getBarcodeFormat()Lcom/google/zxing/BarcodeFormat;
  .registers 2
  .line 135
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->UPC_E:Lcom/google/zxing/BarcodeFormat;
    return-object v0
.end method
