.class public final Lcom/google/zxing/oned/rss/RSS14Reader;
.super Lcom/google/zxing/oned/rss/AbstractRSSReader;
.source "RSS14Reader.java"

.field private final static FINDER_PATTERNS:[[I

.field private final static INSIDE_GSUM:[I

.field private final static INSIDE_ODD_TOTAL_SUBSET:[I

.field private final static INSIDE_ODD_WIDEST:[I

.field private final static OUTSIDE_EVEN_TOTAL_SUBSET:[I

.field private final static OUTSIDE_GSUM:[I

.field private final static OUTSIDE_ODD_WIDEST:[I

.field private final possibleLeftPairs:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/Pair;",
      ">;"
    }
  .end annotation
.end field

.field private final possibleRightPairs:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/Pair;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 16
    const/16 v0, 70
    const/16 v1, 126
    const/4 v2, 1
    const/16 v3, 10
    const/16 v4, 34
  .line 40
    filled-new-array { v2, v3, v4, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/rss/RSS14Reader;->OUTSIDE_EVEN_TOTAL_SUBSET:[I
    const/16 v0, 48
    const/16 v1, 81
    const/4 v3, 4
    const/16 v4, 20
  .line 41
    filled-new-array { v3, v4, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/rss/RSS14Reader;->INSIDE_ODD_TOTAL_SUBSET:[I
    const/16 v0, 2015
    const/16 v1, 2715
    const/4 v4, 0
    const/16 v5, 161
    const/16 v6, 961
  .line 42
    filled-new-array { v4, v5, v6, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/rss/RSS14Reader;->OUTSIDE_GSUM:[I
    const/16 v0, 1036
    const/16 v1, 1516
    const/16 v5, 336
  .line 43
    filled-new-array { v4, v5, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/rss/RSS14Reader;->INSIDE_GSUM:[I
    const/16 v0, 8
    const/4 v1, 6
    const/4 v4, 3
  .line 44
    filled-new-array { v0, v1, v3, v4, v2 }, [I
    move-result-object v5
    sput-object v5, Lcom/google/zxing/oned/rss/RSS14Reader;->OUTSIDE_ODD_WIDEST:[I
    const/4 v5, 2
  .line 45
    filled-new-array { v5, v3, v1, v0 }, [I
    move-result-object v6
    sput-object v6, Lcom/google/zxing/oned/rss/RSS14Reader;->INSIDE_ODD_WIDEST:[I
  .line 47
    filled-new-array { v4, v0, v5, v2 }, [I
    move-result-object v7
    const/4 v6, 5
    filled-new-array { v4, v6, v6, v2 }, [I
    move-result-object v8
    const/4 v9, 7
    filled-new-array { v4, v4, v9, v2 }, [I
    move-result-object v10
    const/16 v11, 9
    filled-new-array { v4, v2, v11, v2 }, [I
    move-result-object v12
    filled-new-array { v5, v9, v3, v2 }, [I
    move-result-object v3
    filled-new-array { v5, v6, v1, v2 }, [I
    move-result-object v1
    filled-new-array { v5, v4, v0, v2 }, [I
    move-result-object v13
    filled-new-array { v2, v6, v9, v2 }, [I
    move-result-object v14
    filled-new-array { v2, v4, v11, v2 }, [I
    move-result-object v15
    move-object v9, v10
    move-object v10, v12
    move-object v11, v3
    move-object v12, v1
    filled-new-array/range { v7 .. v15 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/rss/RSS14Reader;->FINDER_PATTERNS:[[I
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 62
    invoke-direct { p0 }, Lcom/google/zxing/oned/rss/AbstractRSSReader;-><init>()V
  .line 63
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/rss/RSS14Reader;->possibleLeftPairs:Ljava/util/List;
  .line 64
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/rss/RSS14Reader;->possibleRightPairs:Ljava/util/List;
    return-void
.end method

.method private static addOrTally(Ljava/util/Collection;Lcom/google/zxing/oned/rss/Pair;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "Lcom/google/zxing/oned/rss/Pair;",
      ">;",
      "Lcom/google/zxing/oned/rss/Pair;",
      ")V"
    }
  .end annotation
  .registers 6
    if-nez p1, :L0
    return-void
  :L0
  .line 94
    invoke-interface { p0 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/zxing/oned/rss/Pair;
  .line 95
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/Pair;->getValue()I
    move-result v2
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/Pair;->getValue()I
    move-result v3
    if-ne v2, v3, :L1
  .line 96
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/Pair;->incrementCount()V
    goto :L3
  :L2
  .line 102
    invoke-interface { p0, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L3
    return-void
.end method

.method private adjustOddEvenCounts(ZI)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 12
  .line 351
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getOddCounts()[I
    move-result-object v0
    invoke-static { v0 }, Lcom/google/zxing/common/detector/MathUtils;->sum([I)I
    move-result v0
  .line 352
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getEvenCounts()[I
    move-result-object v1
    invoke-static { v1 }, Lcom/google/zxing/common/detector/MathUtils;->sum([I)I
    move-result v1
    const/4 v2, 4
    const/4 v3, 1
    const/4 v4, 0
    if-eqz p1, :L4
    const/16 v5, 12
    if-le v0, v5, :L0
    move v7, v3
    move v6, v4
    goto :L2
  :L0
    if-ge v0, v2, :L1
    move v6, v3
    move v7, v4
    goto :L2
  :L1
    move v6, v4
    move v7, v6
  :L2
    if-le v1, v5, :L3
    goto :L8
  :L3
    if-ge v1, v2, :L11
    goto :L10
  :L4
    const/16 v5, 11
    if-le v0, v5, :L5
    move v7, v3
    move v6, v4
    goto :L7
  :L5
    const/4 v5, 5
    if-ge v0, v5, :L6
    move v6, v3
    move v7, v4
    goto :L7
  :L6
    move v6, v4
    move v7, v6
  :L7
    const/16 v5, 10
    if-le v1, v5, :L9
  :L8
    move v5, v3
    move v2, v4
    goto :L12
  :L9
    if-ge v1, v2, :L11
  :L10
    move v2, v3
    move v5, v4
    goto :L12
  :L11
    move v2, v4
    move v5, v2
  :L12
    add-int v8, v0, v1
    sub-int/2addr v8, p2
    and-int/lit8 p2, v0, 1
    if-ne p2, p1, :L13
    move p1, v3
    goto :L14
  :L13
    move p1, v4
  :L14
    and-int/lit8 p2, v1, 1
    if-ne p2, v3, :L15
    move v4, v3
  :L15
    const/4 p2, -1
    if-eq v8, p2, :L26
    if-eqz v8, :L20
    if-ne v8, v3, :L19
    if-eqz p1, :L17
    if-nez v4, :L16
    move v7, v3
    goto :L24
  :L16
  .line 403
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L17
    if-eqz v4, :L18
    move v5, v3
    goto :L24
  :L18
  .line 408
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L19
  .line 447
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L20
    if-eqz p1, :L23
    if-eqz v4, :L22
    if-ge v0, v1, :L21
    move v5, v3
    goto :L29
  :L21
    move v2, v3
    move v7, v2
    goto :L24
  :L22
  .line 429
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L23
    if-nez v4, :L25
  :L24
    move v3, v6
    goto :L29
  :L25
  .line 441
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L26
    if-eqz p1, :L28
    if-nez v4, :L27
    goto :L29
  :L27
  .line 416
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L28
    if-eqz v4, :L36
    move v2, v3
    goto :L24
  :L29
    if-eqz v3, :L31
    if-nez v7, :L30
  .line 454
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getOddCounts()[I
    move-result-object p1
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getOddRoundingErrors()[F
    move-result-object p2
    invoke-static { p1, p2 }, Lcom/google/zxing/oned/rss/RSS14Reader;->increment([I[F)V
    goto :L31
  :L30
  .line 452
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L31
    if-eqz v7, :L32
  .line 457
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getOddCounts()[I
    move-result-object p1
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getOddRoundingErrors()[F
    move-result-object p2
    invoke-static { p1, p2 }, Lcom/google/zxing/oned/rss/RSS14Reader;->decrement([I[F)V
  :L32
    if-eqz v2, :L34
    if-nez v5, :L33
  .line 463
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getEvenCounts()[I
    move-result-object p1
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getOddRoundingErrors()[F
    move-result-object p2
    invoke-static { p1, p2 }, Lcom/google/zxing/oned/rss/RSS14Reader;->increment([I[F)V
    goto :L34
  :L33
  .line 461
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L34
    if-eqz v5, :L35
  .line 466
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getEvenCounts()[I
    move-result-object p1
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getEvenRoundingErrors()[F
    move-result-object p2
    invoke-static { p1, p2 }, Lcom/google/zxing/oned/rss/RSS14Reader;->decrement([I[F)V
  :L35
    return-void
  :L36
  .line 421
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method private static checkChecksum(Lcom/google/zxing/oned/rss/Pair;Lcom/google/zxing/oned/rss/Pair;)Z
  .registers 4
  .line 145
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/Pair;->getChecksumPortion()I
    move-result v0
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/Pair;->getChecksumPortion()I
    move-result v1
    mul-int/lit8 v1, v1, 16
    add-int/2addr v0, v1
    rem-int/lit8 v0, v0, 79
  .line 147
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/Pair;->getFinderPattern()Lcom/google/zxing/oned/rss/FinderPattern;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/FinderPattern;->getValue()I
    move-result p0
    mul-int/lit8 p0, p0, 9
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/Pair;->getFinderPattern()Lcom/google/zxing/oned/rss/FinderPattern;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/FinderPattern;->getValue()I
    move-result p1
    add-int/2addr p0, p1
    const/16 p1, 72
    if-le p0, p1, :L0
    add-int/lit8 p0, p0, -1
  :L0
    const/16 p1, 8
    if-le p0, p1, :L1
    add-int/lit8 p0, p0, -1
  :L1
    if-ne v0, p0, :L2
    const/4 p0, 1
    goto :L3
  :L2
    const/4 p0, 0
  :L3
    return p0
.end method

.method private static constructResult(Lcom/google/zxing/oned/rss/Pair;Lcom/google/zxing/oned/rss/Pair;)Lcom/google/zxing/Result;
  .registers 10
  .line 113
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/Pair;->getValue()I
    move-result v0
    int-to-long v0, v0
    const-wide/32 v2, 4537077
    mul-long/2addr v0, v2
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/Pair;->getValue()I
    move-result v2
    int-to-long v2, v2
    add-long/2addr v0, v2
  .line 114
    invoke-static { v0, v1 }, Ljava/lang/String;->valueOf(J)Ljava/lang/String;
    move-result-object v0
  .line 116
    new-instance v1, Ljava/lang/StringBuilder;
    const/16 v2, 14
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 117
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v2
    const/16 v3, 13
    rsub-int/lit8 v2, v2, 13
  :L0
    const/16 v4, 48
    if-lez v2, :L1
  .line 118
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v2, v2, -1
    goto :L0
  :L1
  .line 120
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const/4 v0, 0
    move v2, v0
    move v5, v2
  :L2
    if-ge v2, v3, :L4
  .line 124
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result v6
    sub-int/2addr v6, v4
    and-int/lit8 v7, v2, 1
    if-nez v7, :L3
    mul-int/lit8 v6, v6, 3
  :L3
    add-int/2addr v5, v6
    add-int/lit8 v2, v2, 1
    goto :L2
  :L4
    const/16 v2, 10
  .line 127
    rem-int/2addr v5, v2
    rsub-int/lit8 v3, v5, 10
    if-ne v3, v2, :L5
    move v3, v0
  :L5
  .line 131
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
  .line 133
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/Pair;->getFinderPattern()Lcom/google/zxing/oned/rss/FinderPattern;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/FinderPattern;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object p0
  .line 134
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/Pair;->getFinderPattern()Lcom/google/zxing/oned/rss/FinderPattern;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/FinderPattern;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object p1
  .line 135
    new-instance v2, Lcom/google/zxing/Result;
  .line 136
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/4 v3, 4
    new-array v3, v3, [Lcom/google/zxing/ResultPoint;
    aget-object v4, p0, v0
    aput-object v4, v3, v0
    const/4 v4, 1
    aget-object p0, p0, v4
    aput-object p0, v3, v4
    const/4 p0, 2
    aget-object v0, p1, v0
    aput-object v0, v3, p0
    aget-object p0, p1, v4
    const/4 p1, 3
    aput-object p0, v3, p1
    sget-object p0, Lcom/google/zxing/BarcodeFormat;->RSS_14:Lcom/google/zxing/BarcodeFormat;
    const/4 p1, 0
    invoke-direct { v2, v1, p1, v3, p0 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 140
    sget-object p0, Lcom/google/zxing/ResultMetadataType;->SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;
    const-string p1, "]e0"
    invoke-virtual { v2, p0, p1 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
    return-object v2
.end method

.method private decodeDataCharacter(Lcom/google/zxing/common/BitArray;Lcom/google/zxing/oned/rss/FinderPattern;Z)Lcom/google/zxing/oned/rss/DataCharacter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 16
  .line 188
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getDataCharacterCounters()[I
    move-result-object v0
    const/4 v1, 0
  .line 189
    invoke-static { v0, v1 }, Ljava/util/Arrays;->fill([II)V
    const/4 v2, 1
    if-eqz p3, :L0
  .line 192
    invoke-virtual { p2 }, Lcom/google/zxing/oned/rss/FinderPattern;->getStartEnd()[I
    move-result-object p2
    aget p2, p2, v1
    invoke-static { p1, p2, v0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->recordPatternInReverse(Lcom/google/zxing/common/BitArray;I[I)V
    goto :L2
  :L0
  .line 194
    invoke-virtual { p2 }, Lcom/google/zxing/oned/rss/FinderPattern;->getStartEnd()[I
    move-result-object p2
    aget p2, p2, v2
    invoke-static { p1, p2, v0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->recordPattern(Lcom/google/zxing/common/BitArray;I[I)V
  .line 196
    array-length p1, v0
    sub-int/2addr p1, v2
    move p2, v1
  :L1
    if-ge p2, p1, :L2
  .line 197
    aget v3, v0, p2
  .line 198
    aget v4, v0, p1
    aput v4, v0, p2
  .line 199
    aput v3, v0, p1
    add-int/lit8 p2, p2, 1
    add-int/lit8 p1, p1, -1
    goto :L1
  :L2
    if-eqz p3, :L3
    const/16 p1, 16
    goto :L4
  :L3
    const/16 p1, 15
  :L4
  .line 204
    invoke-static { v0 }, Lcom/google/zxing/common/detector/MathUtils;->sum([I)I
    move-result p2
    int-to-float p2, p2
    int-to-float v3, p1
    div-float/2addr p2, v3
  .line 206
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getOddCounts()[I
    move-result-object v3
  .line 207
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getEvenCounts()[I
    move-result-object v4
  .line 208
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getOddRoundingErrors()[F
    move-result-object v5
  .line 209
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getEvenRoundingErrors()[F
    move-result-object v6
    move v7, v1
  :L5
  .line 211
    array-length v8, v0
    if-ge v7, v8, :L10
  .line 212
    aget v8, v0, v7
    int-to-float v8, v8
    div-float/2addr v8, p2
    const/high16 v9, 16128
    add-float/2addr v9, v8
    float-to-int v9, v9
    if-ge v9, v2, :L6
    move v9, v2
    goto :L7
  :L6
    const/16 v10, 8
    if-le v9, v10, :L7
    move v9, v10
  :L7
  .line 219
    div-int/lit8 v10, v7, 2
    and-int/lit8 v11, v7, 1
    if-nez v11, :L8
  .line 221
    aput v9, v3, v10
    int-to-float v9, v9
    sub-float/2addr v8, v9
  .line 222
    aput v8, v5, v10
    goto :L9
  :L8
  .line 224
    aput v9, v4, v10
    int-to-float v9, v9
    sub-float/2addr v8, v9
  .line 225
    aput v8, v6, v10
  :L9
    add-int/lit8 v7, v7, 1
    goto :L5
  :L10
  .line 229
    invoke-direct { p0, p3, p1 }, Lcom/google/zxing/oned/rss/RSS14Reader;->adjustOddEvenCounts(ZI)V
  .line 233
    array-length p1, v3
    sub-int/2addr p1, v2
    move p2, v1
    move v0, p2
  :L11
    if-ltz p1, :L12
    mul-int/lit8 p2, p2, 9
  .line 235
    aget v5, v3, p1
    add-int/2addr p2, v5
    add-int/2addr v0, v5
    add-int/lit8 p1, p1, -1
    goto :L11
  :L12
  .line 240
    array-length p1, v4
    sub-int/2addr p1, v2
    move v5, v1
    move v6, v5
  :L13
    if-ltz p1, :L14
    mul-int/lit8 v5, v5, 9
  .line 242
    aget v7, v4, p1
    add-int/2addr v5, v7
    add-int/2addr v6, v7
    add-int/lit8 p1, p1, -1
    goto :L13
  :L14
    mul-int/lit8 v5, v5, 3
    add-int/2addr p2, v5
    const/4 p1, 4
    if-eqz p3, :L16
    and-int/lit8 p3, v0, 1
    if-nez p3, :L15
    const/16 p3, 12
    if-gt v0, p3, :L15
    if-lt v0, p1, :L15
    sub-int/2addr p3, v0
  .line 251
    div-int/lit8 p3, p3, 2
  .line 252
    sget-object p1, Lcom/google/zxing/oned/rss/RSS14Reader;->OUTSIDE_ODD_WIDEST:[I
    aget p1, p1, p3
    rsub-int/lit8 v0, p1, 9
  .line 254
    invoke-static { v3, p1, v1 }, Lcom/google/zxing/oned/rss/RSSUtils;->getRSSvalue([IIZ)I
    move-result p1
  .line 255
    invoke-static { v4, v0, v2 }, Lcom/google/zxing/oned/rss/RSSUtils;->getRSSvalue([IIZ)I
    move-result v0
  .line 256
    sget-object v1, Lcom/google/zxing/oned/rss/RSS14Reader;->OUTSIDE_EVEN_TOTAL_SUBSET:[I
    aget v1, v1, p3
  .line 257
    sget-object v2, Lcom/google/zxing/oned/rss/RSS14Reader;->OUTSIDE_GSUM:[I
    aget p3, v2, p3
  .line 258
    new-instance v2, Lcom/google/zxing/oned/rss/DataCharacter;
    mul-int/2addr p1, v1
    add-int/2addr p1, v0
    add-int/2addr p1, p3
    invoke-direct { v2, p1, p2 }, Lcom/google/zxing/oned/rss/DataCharacter;-><init>(II)V
    return-object v2
  :L15
  .line 249
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L16
    and-int/lit8 p3, v6, 1
    if-nez p3, :L17
    const/16 p3, 10
    if-gt v6, p3, :L17
    if-lt v6, p1, :L17
    sub-int/2addr p3, v6
  .line 263
    div-int/lit8 p3, p3, 2
  .line 264
    sget-object p1, Lcom/google/zxing/oned/rss/RSS14Reader;->INSIDE_ODD_WIDEST:[I
    aget p1, p1, p3
    rsub-int/lit8 v0, p1, 9
  .line 266
    invoke-static { v3, p1, v2 }, Lcom/google/zxing/oned/rss/RSSUtils;->getRSSvalue([IIZ)I
    move-result p1
  .line 267
    invoke-static { v4, v0, v1 }, Lcom/google/zxing/oned/rss/RSSUtils;->getRSSvalue([IIZ)I
    move-result v0
  .line 268
    sget-object v1, Lcom/google/zxing/oned/rss/RSS14Reader;->INSIDE_ODD_TOTAL_SUBSET:[I
    aget v1, v1, p3
  .line 269
    sget-object v2, Lcom/google/zxing/oned/rss/RSS14Reader;->INSIDE_GSUM:[I
    aget p3, v2, p3
  .line 270
    new-instance v2, Lcom/google/zxing/oned/rss/DataCharacter;
    mul-int/2addr v0, v1
    add-int/2addr v0, p1
    add-int/2addr v0, p3
    invoke-direct { v2, v0, p2 }, Lcom/google/zxing/oned/rss/DataCharacter;-><init>(II)V
    return-object v2
  :L17
  .line 261
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method private decodePair(Lcom/google/zxing/common/BitArray;ZILjava/util/Map;)Lcom/google/zxing/oned/rss/Pair;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/common/BitArray;",
      "ZI",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/oned/rss/Pair;"
    }
  .end annotation
  .catch Lcom/google/zxing/NotFoundException; { :L0 .. :L5 } :L6
  .registers 11
    const/4 v0, 0
  :L0
  .line 159
    invoke-direct { p0, p1, p2 }, Lcom/google/zxing/oned/rss/RSS14Reader;->findFinderPattern(Lcom/google/zxing/common/BitArray;Z)[I
    move-result-object v1
  .line 160
    invoke-direct { p0, p1, p3, p2, v1 }, Lcom/google/zxing/oned/rss/RSS14Reader;->parseFoundFinderPattern(Lcom/google/zxing/common/BitArray;IZ[I)Lcom/google/zxing/oned/rss/FinderPattern;
    move-result-object v1
    if-nez p4, :L1
    move-object p4, v0
    goto :L2
  :L1
  .line 162
    sget-object v2, Lcom/google/zxing/DecodeHintType;->NEED_RESULT_POINT_CALLBACK:Lcom/google/zxing/DecodeHintType;
  .line 163
    invoke-interface { p4, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p4
    check-cast p4, Lcom/google/zxing/ResultPointCallback;
  :L2
    const/4 v2, 0
    const/4 v3, 1
    if-eqz p4, :L4
  .line 166
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/FinderPattern;->getStartEnd()[I
    move-result-object v4
  .line 167
    aget v5, v4, v2
    aget v4, v4, v3
    add-int/2addr v5, v4
    sub-int/2addr v5, v3
    int-to-float v4, v5
    const/high16 v5, 16384
    div-float/2addr v4, v5
    if-eqz p2, :L3
  .line 170
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result p2
    sub-int/2addr p2, v3
    int-to-float p2, p2
    sub-float v4, p2, v4
  :L3
  .line 172
    new-instance p2, Lcom/google/zxing/ResultPoint;
    int-to-float p3, p3
    invoke-direct { p2, v4, p3 }, Lcom/google/zxing/ResultPoint;-><init>(FF)V
    invoke-interface { p4, p2 }, Lcom/google/zxing/ResultPointCallback;->foundPossibleResultPoint(Lcom/google/zxing/ResultPoint;)V
  :L4
  .line 175
    invoke-direct { p0, p1, v1, v3 }, Lcom/google/zxing/oned/rss/RSS14Reader;->decodeDataCharacter(Lcom/google/zxing/common/BitArray;Lcom/google/zxing/oned/rss/FinderPattern;Z)Lcom/google/zxing/oned/rss/DataCharacter;
    move-result-object p2
  .line 176
    invoke-direct { p0, p1, v1, v2 }, Lcom/google/zxing/oned/rss/RSS14Reader;->decodeDataCharacter(Lcom/google/zxing/common/BitArray;Lcom/google/zxing/oned/rss/FinderPattern;Z)Lcom/google/zxing/oned/rss/DataCharacter;
    move-result-object p1
  .line 177
    new-instance p3, Lcom/google/zxing/oned/rss/Pair;
    invoke-virtual { p2 }, Lcom/google/zxing/oned/rss/DataCharacter;->getValue()I
    move-result p4
    mul-int/lit16 p4, p4, 1597
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/DataCharacter;->getValue()I
    move-result v2
    add-int/2addr p4, v2
  .line 178
    invoke-virtual { p2 }, Lcom/google/zxing/oned/rss/DataCharacter;->getChecksumPortion()I
    move-result p2
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/DataCharacter;->getChecksumPortion()I
    move-result p1
    mul-int/lit8 p1, p1, 4
    add-int/2addr p2, p1
    invoke-direct { p3, p4, p2, v1 }, Lcom/google/zxing/oned/rss/Pair;-><init>(IILcom/google/zxing/oned/rss/FinderPattern;)V
  :L5
    return-object p3
  :L6
    return-object v0
.end method

.method private findFinderPattern(Lcom/google/zxing/common/BitArray;Z)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 14
  .line 278
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getDecodeFinderCounters()[I
    move-result-object v0
    const/4 v1, 0
  .line 279
    aput v1, v0, v1
    const/4 v2, 1
  .line 280
    aput v1, v0, v2
    const/4 v3, 2
  .line 281
    aput v1, v0, v3
    const/4 v4, 3
  .line 282
    aput v1, v0, v4
  .line 284
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v5
    move v6, v1
    move v7, v6
  :L0
    if-ge v6, v5, :L2
  .line 288
    invoke-virtual { p1, v6 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v7
    xor-int/2addr v7, v2
    if-ne p2, v7, :L1
    goto :L2
  :L1
    add-int/lit8 v6, v6, 1
    goto :L0
  :L2
    move v8, v1
    move p2, v6
  :L3
    if-ge v6, v5, :L9
  .line 299
    invoke-virtual { p1, v6 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v9
    if-eq v9, v7, :L4
  .line 300
    aget v9, v0, v8
    add-int/2addr v9, v2
    aput v9, v0, v8
    goto :L8
  :L4
    if-ne v8, v4, :L6
  .line 303
    invoke-static { v0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->isFinderPattern([I)Z
    move-result v9
    if-eqz v9, :L5
  .line 304
    filled-new-array { p2, v6 }, [I
    move-result-object p1
    return-object p1
  :L5
  .line 306
    aget v9, v0, v1
    aget v10, v0, v2
    add-int/2addr v9, v10
    add-int/2addr p2, v9
  .line 307
    aget v9, v0, v3
    aput v9, v0, v1
  .line 308
    aget v9, v0, v4
    aput v9, v0, v2
  .line 309
    aput v1, v0, v3
  .line 310
    aput v1, v0, v4
    add-int/lit8 v8, v8, -1
    goto :L7
  :L6
    add-int/lit8 v8, v8, 1
  :L7
  .line 315
    aput v2, v0, v8
    xor-int/lit8 v7, v7, 1
  :L8
    add-int/lit8 v6, v6, 1
    goto :L3
  :L9
  .line 319
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method private parseFoundFinderPattern(Lcom/google/zxing/common/BitArray;IZ[I)Lcom/google/zxing/oned/rss/FinderPattern;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 16
    const/4 v0, 0
  .line 326
    aget v1, p4, v0
    invoke-virtual { p1, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
  .line 327
    aget v2, p4, v0
    const/4 v3, 1
    sub-int/2addr v2, v3
  :L0
    if-ltz v2, :L1
  .line 329
    invoke-virtual { p1, v2 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v4
    if-eq v1, v4, :L1
    add-int/lit8 v2, v2, -1
    goto :L0
  :L1
    add-int/2addr v2, v3
  .line 333
    aget v1, p4, v0
    sub-int/2addr v1, v2
  .line 335
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->getDecodeFinderCounters()[I
    move-result-object v4
  .line 336
    array-length v5, v4
    sub-int/2addr v5, v3
    invoke-static { v4, v0, v4, v3, v5 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 337
    aput v1, v4, v0
  .line 338
    sget-object v0, Lcom/google/zxing/oned/rss/RSS14Reader;->FINDER_PATTERNS:[[I
    invoke-static { v4, v0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->parseFinderValue([I[[I)I
    move-result v6
  .line 340
    aget v0, p4, v3
    if-eqz p3, :L2
  .line 343
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result p3
    sub-int/2addr p3, v3
    sub-int/2addr p3, v2
  .line 344
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result p1
    sub-int/2addr p1, v3
    sub-int/2addr p1, v0
    move v9, p1
    move v8, p3
    goto :L3
  :L2
    move v9, v0
    move v8, v2
  :L3
  .line 346
    new-instance p1, Lcom/google/zxing/oned/rss/FinderPattern;
    aget p3, p4, v3
    filled-new-array { v2, p3 }, [I
    move-result-object v7
    move-object v5, p1
    move v10, p2
    invoke-direct/range { v5 .. v10 }, Lcom/google/zxing/oned/rss/FinderPattern;-><init>(I[IIII)V
    return-object p1
.end method

.method public decodeRow(ILcom/google/zxing/common/BitArray;Ljava/util/Map;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/google/zxing/common/BitArray;",
      "Ljava/util/Map<",
      "Lcom/google/zxing/DecodeHintType;",
      "*>;)",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 7
    const/4 v0, 0
  .line 71
    invoke-direct { p0, p2, v0, p1, p3 }, Lcom/google/zxing/oned/rss/RSS14Reader;->decodePair(Lcom/google/zxing/common/BitArray;ZILjava/util/Map;)Lcom/google/zxing/oned/rss/Pair;
    move-result-object v0
  .line 72
    iget-object v1, p0, Lcom/google/zxing/oned/rss/RSS14Reader;->possibleLeftPairs:Ljava/util/List;
    invoke-static { v1, v0 }, Lcom/google/zxing/oned/rss/RSS14Reader;->addOrTally(Ljava/util/Collection;Lcom/google/zxing/oned/rss/Pair;)V
  .line 73
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitArray;->reverse()V
    const/4 v0, 1
  .line 74
    invoke-direct { p0, p2, v0, p1, p3 }, Lcom/google/zxing/oned/rss/RSS14Reader;->decodePair(Lcom/google/zxing/common/BitArray;ZILjava/util/Map;)Lcom/google/zxing/oned/rss/Pair;
    move-result-object p1
  .line 75
    iget-object p3, p0, Lcom/google/zxing/oned/rss/RSS14Reader;->possibleRightPairs:Ljava/util/List;
    invoke-static { p3, p1 }, Lcom/google/zxing/oned/rss/RSS14Reader;->addOrTally(Ljava/util/Collection;Lcom/google/zxing/oned/rss/Pair;)V
  .line 76
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitArray;->reverse()V
  .line 77
    iget-object p1, p0, Lcom/google/zxing/oned/rss/RSS14Reader;->possibleLeftPairs:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result p2
    if-eqz p2, :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/google/zxing/oned/rss/Pair;
  .line 78
    invoke-virtual { p2 }, Lcom/google/zxing/oned/rss/Pair;->getCount()I
    move-result p3
    if-le p3, v0, :L0
  .line 79
    iget-object p3, p0, Lcom/google/zxing/oned/rss/RSS14Reader;->possibleRightPairs:Ljava/util/List;
    invoke-interface { p3 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p3
  :L1
    invoke-interface { p3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L0
    invoke-interface { p3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/zxing/oned/rss/Pair;
  .line 80
    invoke-virtual { v1 }, Lcom/google/zxing/oned/rss/Pair;->getCount()I
    move-result v2
    if-le v2, v0, :L1
    invoke-static { p2, v1 }, Lcom/google/zxing/oned/rss/RSS14Reader;->checkChecksum(Lcom/google/zxing/oned/rss/Pair;Lcom/google/zxing/oned/rss/Pair;)Z
    move-result v2
    if-eqz v2, :L1
  .line 81
    invoke-static { p2, v1 }, Lcom/google/zxing/oned/rss/RSS14Reader;->constructResult(Lcom/google/zxing/oned/rss/Pair;Lcom/google/zxing/oned/rss/Pair;)Lcom/google/zxing/Result;
    move-result-object p1
    return-object p1
  :L2
  .line 86
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method public reset()V
  .registers 2
  .line 108
    iget-object v0, p0, Lcom/google/zxing/oned/rss/RSS14Reader;->possibleLeftPairs:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  .line 109
    iget-object v0, p0, Lcom/google/zxing/oned/rss/RSS14Reader;->possibleRightPairs:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    return-void
.end method
