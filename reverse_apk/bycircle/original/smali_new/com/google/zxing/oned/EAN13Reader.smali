.class public final Lcom/google/zxing/oned/EAN13Reader;
.super Lcom/google/zxing/oned/UPCEANReader;
.source "EAN13Reader.java"

.field final static FIRST_DIGIT_ENCODINGS:[I

.field private final decodeMiddleCounters:[I

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 10
  .line 61
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/google/zxing/oned/EAN13Reader;->FIRST_DIGIT_ENCODINGS:[I
    return-void
  :L0
  .array-data 4
    0t 0t 0t 0t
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
  .line 67
    invoke-direct { p0 }, Lcom/google/zxing/oned/UPCEANReader;-><init>()V
    const/4 v0, 4
  .line 68
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/google/zxing/oned/EAN13Reader;->decodeMiddleCounters:[I
    return-void
.end method

.method private static determineFirstDigit(Ljava/lang/StringBuilder;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 5
    const/4 v0, 0
    move v1, v0
  :L0
    const/16 v2, 10
    if-ge v1, v2, :L2
  .line 130
    sget-object v2, Lcom/google/zxing/oned/EAN13Reader;->FIRST_DIGIT_ENCODINGS:[I
    aget v2, v2, v1
    if-ne p1, v2, :L1
    add-int/lit8 v1, v1, 48
    int-to-char p1, v1
  .line 131
    invoke-virtual { p0, v0, p1 }, Ljava/lang/StringBuilder;->insert(IC)Ljava/lang/StringBuilder;
    return-void
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 135
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method protected decodeMiddle(Lcom/google/zxing/common/BitArray;[ILjava/lang/StringBuilder;)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 14
  .line 75
    iget-object v0, p0, Lcom/google/zxing/oned/EAN13Reader;->decodeMiddleCounters:[I
    const/4 v1, 0
  .line 76
    aput v1, v0, v1
    const/4 v2, 1
  .line 77
    aput v1, v0, v2
    const/4 v3, 2
  .line 78
    aput v1, v0, v3
    const/4 v3, 3
  .line 79
    aput v1, v0, v3
  .line 80
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v3
  .line 81
    aget p2, p2, v2
    move v4, v1
    move v5, v4
  :L0
    const/4 v6, 6
    if-ge v4, v6, :L4
    if-ge p2, v3, :L4
  .line 86
    sget-object v6, Lcom/google/zxing/oned/EAN13Reader;->L_AND_G_PATTERNS:[[I
    invoke-static { p1, v0, p2, v6 }, Lcom/google/zxing/oned/EAN13Reader;->decodeDigit(Lcom/google/zxing/common/BitArray;[II[[I)I
    move-result v6
  .line 87
    rem-int/lit8 v7, v6, 10
    add-int/lit8 v7, v7, 48
    int-to-char v7, v7
    invoke-virtual { p3, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 88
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
  .line 96
    invoke-static { p3, v5 }, Lcom/google/zxing/oned/EAN13Reader;->determineFirstDigit(Ljava/lang/StringBuilder;I)V
  .line 98
    sget-object v4, Lcom/google/zxing/oned/EAN13Reader;->MIDDLE_PATTERN:[I
    invoke-static { p1, p2, v2, v4 }, Lcom/google/zxing/oned/EAN13Reader;->findGuardPattern(Lcom/google/zxing/common/BitArray;IZ[I)[I
    move-result-object p2
  .line 99
    aget p2, p2, v2
    move v2, v1
  :L5
    if-ge v2, v6, :L8
    if-ge p2, v3, :L8
  .line 102
    sget-object v4, Lcom/google/zxing/oned/EAN13Reader;->L_PATTERNS:[[I
    invoke-static { p1, v0, p2, v4 }, Lcom/google/zxing/oned/EAN13Reader;->decodeDigit(Lcom/google/zxing/common/BitArray;[II[[I)I
    move-result v4
    add-int/lit8 v4, v4, 48
    int-to-char v4, v4
  .line 103
    invoke-virtual { p3, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 104
    array-length v4, v0
    move v5, v1
  :L6
    if-ge v5, v4, :L7
    aget v7, v0, v5
    add-int/2addr p2, v7
    add-int/lit8 v5, v5, 1
    goto :L6
  :L7
    add-int/lit8 v2, v2, 1
    goto :L5
  :L8
    return p2
.end method

.method getBarcodeFormat()Lcom/google/zxing/BarcodeFormat;
  .registers 2
  .line 114
    sget-object v0, Lcom/google/zxing/BarcodeFormat;->EAN_13:Lcom/google/zxing/BarcodeFormat;
    return-object v0
.end method
