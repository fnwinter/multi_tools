.class final Lcom/google/zxing/pdf417/decoder/PDF417CodewordDecoder;
.super Ljava/lang/Object;
.source "PDF417CodewordDecoder.java"

.field private final static RATIOS_TABLE:[[F

.method static constructor <clinit>()V
  .registers 10
  .line 28
    sget-object v0, Lcom/google/zxing/pdf417/PDF417Common;->SYMBOL_TABLE:[I
    array-length v0, v0
    const/4 v1, 2
    new-array v1, v1, [I
    const/4 v2, 1
    const/16 v3, 8
    aput v3, v1, v2
    const/4 v2, 0
    aput v0, v1, v2
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;
    invoke-static { v0, v1 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [[F
    sput-object v0, Lcom/google/zxing/pdf417/decoder/PDF417CodewordDecoder;->RATIOS_TABLE:[[F
    move v0, v2
  :L0
  .line 33
    sget-object v1, Lcom/google/zxing/pdf417/PDF417Common;->SYMBOL_TABLE:[I
    array-length v1, v1
    if-ge v0, v1, :L5
  .line 34
    sget-object v1, Lcom/google/zxing/pdf417/PDF417Common;->SYMBOL_TABLE:[I
    aget v1, v1, v0
    and-int/lit8 v4, v1, 1
    move v5, v2
  :L1
    if-ge v5, v3, :L4
    const/4 v6, 0
  :L2
    and-int/lit8 v7, v1, 1
    if-ne v7, v4, :L3
    const/high16 v7, 16256
    add-float/2addr v6, v7
    shr-int/lit8 v1, v1, 1
    goto :L2
  :L3
  .line 43
    sget-object v4, Lcom/google/zxing/pdf417/decoder/PDF417CodewordDecoder;->RATIOS_TABLE:[[F
    aget-object v4, v4, v0
    rsub-int/lit8 v8, v5, 7
    const/high16 v9, 16776
    div-float/2addr v6, v9
    aput v6, v4, v8
    add-int/lit8 v5, v5, 1
    move v4, v7
    goto :L1
  :L4
    add-int/lit8 v0, v0, 1
    goto :L0
  :L5
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 48
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static getBitValue([I)I
  .registers 8
    const-wide/16 v0, 0
    const/4 v2, 0
    move v3, v2
  :L0
  .line 84
    array-length v4, p0
    if-ge v3, v4, :L5
    move v4, v2
  :L1
  .line 85
    aget v5, p0, v3
    if-ge v4, v5, :L4
    const/4 v5, 1
    shl-long/2addr v0, v5
  .line 86
    rem-int/lit8 v6, v3, 2
    if-nez v6, :L2
    goto :L3
  :L2
    move v5, v2
  :L3
    int-to-long v5, v5
    or-long/2addr v0, v5
    add-int/lit8 v4, v4, 1
    goto :L1
  :L4
    add-int/lit8 v3, v3, 1
    goto :L0
  :L5
    long-to-int p0, v0
    return p0
.end method

.method private static getClosestDecodedValue([I)I
  .registers 11
  .line 93
    invoke-static { p0 }, Lcom/google/zxing/common/detector/MathUtils;->sum([I)I
    move-result v0
    const/16 v1, 8
  .line 94
    new-array v2, v1, [F
    const/4 v3, 1
    const/4 v4, 0
    if-le v0, v3, :L1
    move v3, v4
  :L0
    if-ge v3, v1, :L1
  .line 97
    aget v5, p0, v3
    int-to-float v5, v5
    int-to-float v6, v0
    div-float/2addr v5, v6
    aput v5, v2, v3
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
    const p0, 2139095039
    const/4 v0, -1
    move v3, v4
  :L2
  .line 102
    sget-object v5, Lcom/google/zxing/pdf417/decoder/PDF417CodewordDecoder;->RATIOS_TABLE:[[F
    array-length v6, v5
    if-ge v3, v6, :L7
  .line 104
    aget-object v5, v5, v3
    const/4 v6, 0
    move v7, v4
  :L3
    if-ge v7, v1, :L5
  .line 106
    aget v8, v5, v7
    aget v9, v2, v7
    sub-float/2addr v8, v9
    mul-float/2addr v8, v8
    add-float/2addr v6, v8
    cmpl-float v8, v6, p0
    if-ltz v8, :L4
    goto :L5
  :L4
    add-int/lit8 v7, v7, 1
    goto :L3
  :L5
    cmpg-float v5, v6, p0
    if-gez v5, :L6
  .line 114
    sget-object p0, Lcom/google/zxing/pdf417/PDF417Common;->SYMBOL_TABLE:[I
    aget p0, p0, v3
    move v0, p0
    move p0, v6
  :L6
    add-int/lit8 v3, v3, 1
    goto :L2
  :L7
    return v0
.end method

.method private static getDecodedCodewordValue([I)I
  .registers 3
  .line 78
    invoke-static { p0 }, Lcom/google/zxing/pdf417/decoder/PDF417CodewordDecoder;->getBitValue([I)I
    move-result p0
  .line 79
    invoke-static { p0 }, Lcom/google/zxing/pdf417/PDF417Common;->getCodeword(I)I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L0
    move p0, v1
  :L0
    return p0
.end method

.method static getDecodedValue([I)I
  .registers 3
  .line 52
    invoke-static { p0 }, Lcom/google/zxing/pdf417/decoder/PDF417CodewordDecoder;->sampleBitCounts([I)[I
    move-result-object v0
    invoke-static { v0 }, Lcom/google/zxing/pdf417/decoder/PDF417CodewordDecoder;->getDecodedCodewordValue([I)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L0
    return v0
  :L0
  .line 56
    invoke-static { p0 }, Lcom/google/zxing/pdf417/decoder/PDF417CodewordDecoder;->getClosestDecodedValue([I)I
    move-result p0
    return p0
.end method

.method private static sampleBitCounts([I)[I
  .registers 9
  .line 60
    invoke-static { p0 }, Lcom/google/zxing/common/detector/MathUtils;->sum([I)I
    move-result v0
    int-to-float v0, v0
    const/16 v1, 8
  .line 61
    new-array v1, v1, [I
    const/4 v2, 0
    move v3, v2
    move v4, v3
  :L0
    const/16 v5, 17
    if-ge v2, v5, :L2
    const/high16 v5, 16904
    div-float v5, v0, v5
    int-to-float v6, v2
    mul-float/2addr v6, v0
    const/high16 v7, 16776
    div-float/2addr v6, v7
    add-float/2addr v5, v6
  .line 68
    aget v6, p0, v4
    add-int v7, v3, v6
    int-to-float v7, v7
    cmpg-float v5, v7, v5
    if-gtz v5, :L1
    add-int/2addr v3, v6
    add-int/lit8 v4, v4, 1
  :L1
  .line 72
    aget v5, v1, v4
    add-int/lit8 v5, v5, 1
    aput v5, v1, v4
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return-object v1
.end method
