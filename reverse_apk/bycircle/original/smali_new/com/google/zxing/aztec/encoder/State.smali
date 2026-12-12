.class final Lcom/google/zxing/aztec/encoder/State;
.super Ljava/lang/Object;
.source "State.java"

.field final static INITIAL_STATE:Lcom/google/zxing/aztec/encoder/State;

.field private final binaryShiftByteCount:I

.field private final binaryShiftCost:I

.field private final bitCount:I

.field private final mode:I

.field private final token:Lcom/google/zxing/aztec/encoder/Token;

.method static constructor <clinit>()V
  .registers 3
  .line 32
    new-instance v0, Lcom/google/zxing/aztec/encoder/State;
    sget-object v1, Lcom/google/zxing/aztec/encoder/Token;->EMPTY:Lcom/google/zxing/aztec/encoder/Token;
    const/4 v2, 0
    invoke-direct { v0, v1, v2, v2, v2 }, Lcom/google/zxing/aztec/encoder/State;-><init>(Lcom/google/zxing/aztec/encoder/Token;III)V
    sput-object v0, Lcom/google/zxing/aztec/encoder/State;->INITIAL_STATE:Lcom/google/zxing/aztec/encoder/State;
    return-void
.end method

.method private constructor <init>(Lcom/google/zxing/aztec/encoder/Token;III)V
  .registers 5
  .line 47
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 48
    iput-object p1, p0, Lcom/google/zxing/aztec/encoder/State;->token:Lcom/google/zxing/aztec/encoder/Token;
  .line 49
    iput p2, p0, Lcom/google/zxing/aztec/encoder/State;->mode:I
  .line 50
    iput p3, p0, Lcom/google/zxing/aztec/encoder/State;->binaryShiftByteCount:I
  .line 51
    iput p4, p0, Lcom/google/zxing/aztec/encoder/State;->bitCount:I
  .line 52
    invoke-static { p3 }, Lcom/google/zxing/aztec/encoder/State;->calculateBinaryShiftCost(I)I
    move-result p1
    iput p1, p0, Lcom/google/zxing/aztec/encoder/State;->binaryShiftCost:I
    return-void
.end method

.method private static calculateBinaryShiftCost(I)I
  .registers 2
    const/16 v0, 62
    if-le p0, v0, :L0
    const/16 p0, 21
    return p0
  :L0
    const/16 v0, 31
    if-le p0, v0, :L1
    const/16 p0, 20
    return p0
  :L1
    if-lez p0, :L2
    const/16 p0, 10
    return p0
  :L2
    const/4 p0, 0
    return p0
.end method

.method addBinaryShiftChar(I)Lcom/google/zxing/aztec/encoder/State;
  .registers 8
  .line 119
    iget-object v0, p0, Lcom/google/zxing/aztec/encoder/State;->token:Lcom/google/zxing/aztec/encoder/Token;
  .line 120
    iget v1, p0, Lcom/google/zxing/aztec/encoder/State;->mode:I
  .line 121
    iget v2, p0, Lcom/google/zxing/aztec/encoder/State;->bitCount:I
    const/4 v3, 4
    if-eq v1, v3, :L0
    const/4 v3, 2
    if-ne v1, v3, :L1
  :L0
  .line 123
    sget-object v3, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->LATCH_TABLE:[[I
    aget-object v1, v3, v1
    const/4 v3, 0
    aget v1, v1, v3
    const v4, 65535
    and-int/2addr v4, v1
    shr-int/lit8 v1, v1, 16
  .line 124
    invoke-virtual { v0, v4, v1 }, Lcom/google/zxing/aztec/encoder/Token;->add(II)Lcom/google/zxing/aztec/encoder/Token;
    move-result-object v0
    add-int/2addr v2, v1
    move v1, v3
  :L1
  .line 128
    iget v3, p0, Lcom/google/zxing/aztec/encoder/State;->binaryShiftByteCount:I
    if-eqz v3, :L4
    const/16 v4, 31
    if-ne v3, v4, :L2
    goto :L4
  :L2
    const/16 v4, 62
    if-ne v3, v4, :L3
    const/16 v4, 9
    goto :L5
  :L3
    const/16 v4, 8
    goto :L5
  :L4
    const/16 v4, 18
  :L5
  .line 131
    new-instance v5, Lcom/google/zxing/aztec/encoder/State;
    add-int/lit8 v3, v3, 1
    add-int/2addr v2, v4
    invoke-direct { v5, v0, v1, v3, v2 }, Lcom/google/zxing/aztec/encoder/State;-><init>(Lcom/google/zxing/aztec/encoder/Token;III)V
  .line 132
    iget v0, v5, Lcom/google/zxing/aztec/encoder/State;->binaryShiftByteCount:I
    const/16 v1, 2078
    if-ne v0, v1, :L6
    add-int/lit8 p1, p1, 1
  .line 134
    invoke-virtual { v5, p1 }, Lcom/google/zxing/aztec/encoder/State;->endBinaryShift(I)Lcom/google/zxing/aztec/encoder/State;
    move-result-object p1
    return-object p1
  :L6
    return-object v5
.end method

.method appendFLGn(I)Lcom/google/zxing/aztec/encoder/State;
  .registers 9
    const/4 v0, 4
    const/4 v1, 0
  .line 72
    invoke-virtual { p0, v0, v1 }, Lcom/google/zxing/aztec/encoder/State;->shiftAndAppend(II)Lcom/google/zxing/aztec/encoder/State;
    move-result-object v2
  .line 73
    iget-object v2, v2, Lcom/google/zxing/aztec/encoder/State;->token:Lcom/google/zxing/aztec/encoder/Token;
    const/4 v3, 3
    if-gez p1, :L0
  .line 76
    invoke-virtual { v2, v1, v3 }, Lcom/google/zxing/aztec/encoder/Token;->add(II)Lcom/google/zxing/aztec/encoder/Token;
    move-result-object p1
    goto :L3
  :L0
    const v4, 999999
    if-gt p1, v4, :L4
  .line 80
    invoke-static { p1 }, Ljava/lang/Integer;->toString(I)Ljava/lang/String;
    move-result-object p1
    sget-object v4, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;
    invoke-virtual { p1, v4 }, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B
    move-result-object p1
  .line 81
    array-length v4, p1
    invoke-virtual { v2, v4, v3 }, Lcom/google/zxing/aztec/encoder/Token;->add(II)Lcom/google/zxing/aztec/encoder/Token;
    move-result-object v2
  .line 82
    array-length v4, p1
    move v5, v1
  :L1
    if-ge v5, v4, :L2
    aget-byte v6, p1, v5
    add-int/lit8 v6, v6, -46
  .line 83
    invoke-virtual { v2, v6, v0 }, Lcom/google/zxing/aztec/encoder/Token;->add(II)Lcom/google/zxing/aztec/encoder/Token;
    move-result-object v2
    add-int/lit8 v5, v5, 1
    goto :L1
  :L2
  .line 85
    array-length p1, p1
    mul-int/2addr p1, v0
    add-int/2addr v3, p1
    move-object p1, v2
  :L3
  .line 87
    new-instance v0, Lcom/google/zxing/aztec/encoder/State;
    iget v2, p0, Lcom/google/zxing/aztec/encoder/State;->mode:I
    iget v4, p0, Lcom/google/zxing/aztec/encoder/State;->bitCount:I
    add-int/2addr v4, v3
    invoke-direct { v0, p1, v2, v1, v4 }, Lcom/google/zxing/aztec/encoder/State;-><init>(Lcom/google/zxing/aztec/encoder/Token;III)V
    return-object v0
  :L4
  .line 78
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "ECI code must be between 0 and 999999"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method endBinaryShift(I)Lcom/google/zxing/aztec/encoder/State;
  .registers 6
  .line 142
    iget v0, p0, Lcom/google/zxing/aztec/encoder/State;->binaryShiftByteCount:I
    if-nez v0, :L0
    return-object p0
  :L0
  .line 145
    iget-object v1, p0, Lcom/google/zxing/aztec/encoder/State;->token:Lcom/google/zxing/aztec/encoder/Token;
    sub-int/2addr p1, v0
  .line 146
    invoke-virtual { v1, p1, v0 }, Lcom/google/zxing/aztec/encoder/Token;->addBinaryShift(II)Lcom/google/zxing/aztec/encoder/Token;
    move-result-object p1
  .line 147
    new-instance v0, Lcom/google/zxing/aztec/encoder/State;
    iget v1, p0, Lcom/google/zxing/aztec/encoder/State;->mode:I
    const/4 v2, 0
    iget v3, p0, Lcom/google/zxing/aztec/encoder/State;->bitCount:I
    invoke-direct { v0, p1, v1, v2, v3 }, Lcom/google/zxing/aztec/encoder/State;-><init>(Lcom/google/zxing/aztec/encoder/Token;III)V
    return-object v0
.end method

.method getBinaryShiftByteCount()I
  .registers 2
  .line 64
    iget v0, p0, Lcom/google/zxing/aztec/encoder/State;->binaryShiftByteCount:I
    return v0
.end method

.method getBitCount()I
  .registers 2
  .line 68
    iget v0, p0, Lcom/google/zxing/aztec/encoder/State;->bitCount:I
    return v0
.end method

.method getMode()I
  .registers 2
  .line 56
    iget v0, p0, Lcom/google/zxing/aztec/encoder/State;->mode:I
    return v0
.end method

.method getToken()Lcom/google/zxing/aztec/encoder/Token;
  .registers 2
  .line 60
    iget-object v0, p0, Lcom/google/zxing/aztec/encoder/State;->token:Lcom/google/zxing/aztec/encoder/Token;
    return-object v0
.end method

.method isBetterThanOrEqualTo(Lcom/google/zxing/aztec/encoder/State;)Z
  .registers 5
  .line 153
    iget v0, p0, Lcom/google/zxing/aztec/encoder/State;->bitCount:I
    sget-object v1, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->LATCH_TABLE:[[I
    iget v2, p0, Lcom/google/zxing/aztec/encoder/State;->mode:I
    aget-object v1, v1, v2
    iget v2, p1, Lcom/google/zxing/aztec/encoder/State;->mode:I
    aget v1, v1, v2
    shr-int/lit8 v1, v1, 16
    add-int/2addr v0, v1
  .line 154
    iget v1, p0, Lcom/google/zxing/aztec/encoder/State;->binaryShiftByteCount:I
    iget v2, p1, Lcom/google/zxing/aztec/encoder/State;->binaryShiftByteCount:I
    if-ge v1, v2, :L0
  .line 156
    iget v1, p1, Lcom/google/zxing/aztec/encoder/State;->binaryShiftCost:I
    iget v2, p0, Lcom/google/zxing/aztec/encoder/State;->binaryShiftCost:I
    sub-int/2addr v1, v2
    add-int/2addr v0, v1
    goto :L1
  :L0
    if-le v1, v2, :L1
    if-lez v2, :L1
    add-int/lit8 v0, v0, 10
  :L1
  .line 161
    iget p1, p1, Lcom/google/zxing/aztec/encoder/State;->bitCount:I
    if-gt v0, p1, :L2
    const/4 p1, 1
    return p1
  :L2
    const/4 p1, 0
    return p1
.end method

.method latchAndAppend(II)Lcom/google/zxing/aztec/encoder/State;
  .registers 7
  .line 93
    iget v0, p0, Lcom/google/zxing/aztec/encoder/State;->bitCount:I
  .line 94
    iget-object v1, p0, Lcom/google/zxing/aztec/encoder/State;->token:Lcom/google/zxing/aztec/encoder/Token;
  .line 95
    iget v2, p0, Lcom/google/zxing/aztec/encoder/State;->mode:I
    if-eq p1, v2, :L0
  .line 96
    sget-object v2, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->LATCH_TABLE:[[I
    iget v3, p0, Lcom/google/zxing/aztec/encoder/State;->mode:I
    aget-object v2, v2, v3
    aget v2, v2, p1
    const v3, 65535
    and-int/2addr v3, v2
    shr-int/lit8 v2, v2, 16
  .line 97
    invoke-virtual { v1, v3, v2 }, Lcom/google/zxing/aztec/encoder/Token;->add(II)Lcom/google/zxing/aztec/encoder/Token;
    move-result-object v1
    add-int/2addr v0, v2
  :L0
    const/4 v2, 2
    if-ne p1, v2, :L1
    const/4 v2, 4
    goto :L2
  :L1
    const/4 v2, 5
  :L2
  .line 101
    invoke-virtual { v1, p2, v2 }, Lcom/google/zxing/aztec/encoder/Token;->add(II)Lcom/google/zxing/aztec/encoder/Token;
    move-result-object p2
  .line 102
    new-instance v1, Lcom/google/zxing/aztec/encoder/State;
    const/4 v3, 0
    add-int/2addr v0, v2
    invoke-direct { v1, p2, p1, v3, v0 }, Lcom/google/zxing/aztec/encoder/State;-><init>(Lcom/google/zxing/aztec/encoder/Token;III)V
    return-object v1
.end method

.method shiftAndAppend(II)Lcom/google/zxing/aztec/encoder/State;
  .registers 8
  .line 108
    iget-object v0, p0, Lcom/google/zxing/aztec/encoder/State;->token:Lcom/google/zxing/aztec/encoder/Token;
  .line 109
    iget v1, p0, Lcom/google/zxing/aztec/encoder/State;->mode:I
    const/4 v2, 2
    const/4 v3, 5
    if-ne v1, v2, :L0
    const/4 v1, 4
    goto :L1
  :L0
    move v1, v3
  :L1
  .line 111
    sget-object v2, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->SHIFT_TABLE:[[I
    iget v4, p0, Lcom/google/zxing/aztec/encoder/State;->mode:I
    aget-object v2, v2, v4
    aget p1, v2, p1
    invoke-virtual { v0, p1, v1 }, Lcom/google/zxing/aztec/encoder/Token;->add(II)Lcom/google/zxing/aztec/encoder/Token;
    move-result-object p1
  .line 112
    invoke-virtual { p1, p2, v3 }, Lcom/google/zxing/aztec/encoder/Token;->add(II)Lcom/google/zxing/aztec/encoder/Token;
    move-result-object p1
  .line 113
    new-instance p2, Lcom/google/zxing/aztec/encoder/State;
    iget v0, p0, Lcom/google/zxing/aztec/encoder/State;->mode:I
    iget v2, p0, Lcom/google/zxing/aztec/encoder/State;->bitCount:I
    add-int/2addr v2, v1
    add-int/2addr v2, v3
    const/4 v1, 0
    invoke-direct { p2, p1, v0, v1, v2 }, Lcom/google/zxing/aztec/encoder/State;-><init>(Lcom/google/zxing/aztec/encoder/Token;III)V
    return-object p2
.end method

.method toBitArray([B)Lcom/google/zxing/common/BitArray;
  .registers 6
  .line 165
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 166
    array-length v1, p1
    invoke-virtual { p0, v1 }, Lcom/google/zxing/aztec/encoder/State;->endBinaryShift(I)Lcom/google/zxing/aztec/encoder/State;
    move-result-object v1
    iget-object v1, v1, Lcom/google/zxing/aztec/encoder/State;->token:Lcom/google/zxing/aztec/encoder/Token;
  :L0
    if-eqz v1, :L1
  .line 167
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 166
    invoke-virtual { v1 }, Lcom/google/zxing/aztec/encoder/Token;->getPrevious()Lcom/google/zxing/aztec/encoder/Token;
    move-result-object v1
    goto :L0
  :L1
  .line 169
    new-instance v1, Lcom/google/zxing/common/BitArray;
    invoke-direct { v1 }, Lcom/google/zxing/common/BitArray;-><init>()V
  .line 171
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v2
    add-int/lit8 v2, v2, -1
  :L2
    if-ltz v2, :L3
  .line 172
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/zxing/aztec/encoder/Token;
    invoke-virtual { v3, v1, p1 }, Lcom/google/zxing/aztec/encoder/Token;->appendTo(Lcom/google/zxing/common/BitArray;[B)V
    add-int/lit8 v2, v2, -1
    goto :L2
  :L3
    return-object v1
.end method

.method public toString()Ljava/lang/String;
  .registers 4
  .line 179
    sget-object v0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->MODE_NAMES:[Ljava/lang/String;
    iget v1, p0, Lcom/google/zxing/aztec/encoder/State;->mode:I
    aget-object v0, v0, v1
    iget v1, p0, Lcom/google/zxing/aztec/encoder/State;->bitCount:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    iget v2, p0, Lcom/google/zxing/aztec/encoder/State;->binaryShiftByteCount:I
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    filled-new-array { v0, v1, v2 }, [Ljava/lang/Object;
    move-result-object v0
    const-string v1, "%s bits=%d bytes=%d"
    invoke-static { v1, v0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
