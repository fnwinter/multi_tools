.class public abstract Lcom/google/zxing/oned/rss/AbstractRSSReader;
.super Lcom/google/zxing/oned/OneDReader;
.source "AbstractRSSReader.java"

.field private final static MAX_AVG_VARIANCE:F = 0.2F

.field private final static MAX_FINDER_PATTERN_RATIO:F = 0.89285713F

.field private final static MAX_INDIVIDUAL_VARIANCE:F = 0.45F

.field private final static MIN_FINDER_PATTERN_RATIO:F = 0.7916667F

.field private final dataCharacterCounters:[I

.field private final decodeFinderCounters:[I

.field private final evenCounts:[I

.field private final evenRoundingErrors:[F

.field private final oddCounts:[I

.field private final oddRoundingErrors:[F

.method protected constructor <init>()V
  .registers 4
  .line 44
    invoke-direct { p0 }, Lcom/google/zxing/oned/OneDReader;-><init>()V
    const/4 v0, 4
  .line 45
    new-array v1, v0, [I
    iput-object v1, p0, Lcom/google/zxing/oned/rss/AbstractRSSReader;->decodeFinderCounters:[I
    const/16 v1, 8
  .line 46
    new-array v1, v1, [I
    iput-object v1, p0, Lcom/google/zxing/oned/rss/AbstractRSSReader;->dataCharacterCounters:[I
  .line 47
    new-array v2, v0, [F
    iput-object v2, p0, Lcom/google/zxing/oned/rss/AbstractRSSReader;->oddRoundingErrors:[F
  .line 48
    new-array v0, v0, [F
    iput-object v0, p0, Lcom/google/zxing/oned/rss/AbstractRSSReader;->evenRoundingErrors:[F
  .line 49
    array-length v0, v1
    div-int/lit8 v0, v0, 2
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/google/zxing/oned/rss/AbstractRSSReader;->oddCounts:[I
  .line 50
    array-length v0, v1
    div-int/lit8 v0, v0, 2
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/google/zxing/oned/rss/AbstractRSSReader;->evenCounts:[I
    return-void
.end method

.method protected static count([I)I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 1
  .line 95
    invoke-static { p0 }, Lcom/google/zxing/common/detector/MathUtils;->sum([I)I
    move-result p0
    return p0
.end method

.method protected static decrement([I[F)V
  .registers 8
    const/4 v0, 0
  .line 112
    aget v1, p1, v0
    const/4 v2, 1
    move v3, v2
  :L0
  .line 113
    array-length v4, p0
    if-ge v3, v4, :L2
  .line 114
    aget v4, p1, v3
    cmpg-float v5, v4, v1
    if-gez v5, :L1
    move v0, v3
    move v1, v4
  :L1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
  .line 119
    aget p1, p0, v0
    sub-int/2addr p1, v2
    aput p1, p0, v0
    return-void
.end method

.method protected static increment([I[F)V
  .registers 8
    const/4 v0, 0
  .line 100
    aget v1, p1, v0
    const/4 v2, 1
    move v3, v2
  :L0
  .line 101
    array-length v4, p0
    if-ge v3, v4, :L2
  .line 102
    aget v4, p1, v3
    cmpl-float v5, v4, v1
    if-lez v5, :L1
    move v0, v3
    move v1, v4
  :L1
    add-int/lit8 v3, v3, 1
    goto :L0
  :L2
  .line 107
    aget p1, p0, v0
    add-int/2addr p1, v2
    aput p1, p0, v0
    return-void
.end method

.method protected static isFinderPattern([I)Z
  .registers 8
    const/4 v0, 0
  .line 123
    aget v1, p0, v0
    const/4 v2, 1
    aget v3, p0, v2
    add-int/2addr v1, v3
    const/4 v3, 2
  .line 124
    aget v3, p0, v3
    add-int/2addr v3, v1
    const/4 v4, 3
    aget v4, p0, v4
    add-int/2addr v3, v4
    int-to-float v1, v1
    int-to-float v3, v3
    div-float/2addr v1, v3
    const v3, 1061857963
    cmpl-float v3, v1, v3
    if-ltz v3, :L4
    const v3, 1063555657
    cmpg-float v1, v1, v3
    if-gtz v1, :L4
  .line 130
    array-length v1, p0
    const v3, 2147483647
    const/high16 v4, -32768
    move v5, v0
  :L0
    if-ge v5, v1, :L3
    aget v6, p0, v5
    if-le v6, v4, :L1
    move v4, v6
  :L1
    if-ge v6, v3, :L2
    move v3, v6
  :L2
    add-int/lit8 v5, v5, 1
    goto :L0
  :L3
    mul-int/lit8 v3, v3, 10
    if-ge v4, v3, :L4
    move v0, v2
  :L4
    return v0
.end method

.method protected static parseFinderValue([I[[I)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 5
    const/4 v0, 0
  :L0
  .line 79
    array-length v1, p1
    if-ge v0, v1, :L2
  .line 80
    aget-object v1, p1, v0
    const v2, 1055286886
    invoke-static { p0, v1, v2 }, Lcom/google/zxing/oned/rss/AbstractRSSReader;->patternMatchVariance([I[IF)F
    move-result v1
    const v2, 1045220557
    cmpg-float v1, v1, v2
    if-gez v1, :L1
    return v0
  :L1
    add-int/lit8 v0, v0, 1
    goto :L0
  :L2
  .line 85
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p0
    throw p0
.end method

.method protected final getDataCharacterCounters()[I
  .registers 2
  .line 58
    iget-object v0, p0, Lcom/google/zxing/oned/rss/AbstractRSSReader;->dataCharacterCounters:[I
    return-object v0
.end method

.method protected final getDecodeFinderCounters()[I
  .registers 2
  .line 54
    iget-object v0, p0, Lcom/google/zxing/oned/rss/AbstractRSSReader;->decodeFinderCounters:[I
    return-object v0
.end method

.method protected final getEvenCounts()[I
  .registers 2
  .line 74
    iget-object v0, p0, Lcom/google/zxing/oned/rss/AbstractRSSReader;->evenCounts:[I
    return-object v0
.end method

.method protected final getEvenRoundingErrors()[F
  .registers 2
  .line 66
    iget-object v0, p0, Lcom/google/zxing/oned/rss/AbstractRSSReader;->evenRoundingErrors:[F
    return-object v0
.end method

.method protected final getOddCounts()[I
  .registers 2
  .line 70
    iget-object v0, p0, Lcom/google/zxing/oned/rss/AbstractRSSReader;->oddCounts:[I
    return-object v0
.end method

.method protected final getOddRoundingErrors()[F
  .registers 2
  .line 62
    iget-object v0, p0, Lcom/google/zxing/oned/rss/AbstractRSSReader;->oddRoundingErrors:[F
    return-object v0
.end method
