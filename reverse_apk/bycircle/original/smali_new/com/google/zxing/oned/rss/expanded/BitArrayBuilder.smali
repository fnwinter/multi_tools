.class final Lcom/google/zxing/oned/rss/expanded/BitArrayBuilder;
.super Ljava/lang/Object;
.source "BitArrayBuilder.java"

.method private constructor <init>()V
  .registers 1
  .line 39
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static buildBitArray(Ljava/util/List;)Lcom/google/zxing/common/BitArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;",
      ">;)",
      "Lcom/google/zxing/common/BitArray;"
    }
  .end annotation
  .registers 10
  .line 43
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v0
    mul-int/lit8 v0, v0, 2
    add-int/lit8 v1, v0, -1
  .line 44
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v2
    const/4 v3, 1
    sub-int/2addr v2, v3
    invoke-interface { p0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
    invoke-virtual { v2 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getRightChar()Lcom/google/zxing/oned/rss/DataCharacter;
    move-result-object v2
    if-nez v2, :L0
    add-int/lit8 v1, v0, -2
  :L0
    mul-int/lit8 v1, v1, 12
  .line 50
    new-instance v0, Lcom/google/zxing/common/BitArray;
    invoke-direct { v0, v1 }, Lcom/google/zxing/common/BitArray;-><init>(I)V
    const/4 v1, 0
  .line 53
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
  .line 54
    invoke-virtual { v2 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getRightChar()Lcom/google/zxing/oned/rss/DataCharacter;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/google/zxing/oned/rss/DataCharacter;->getValue()I
    move-result v2
    const/16 v4, 11
    move v5, v4
  :L1
    if-ltz v5, :L3
    shl-int v6, v3, v5
    and-int/2addr v6, v2
    if-eqz v6, :L2
  .line 57
    invoke-virtual { v0, v1 }, Lcom/google/zxing/common/BitArray;->set(I)V
  :L2
    add-int/lit8 v1, v1, 1
    add-int/lit8 v5, v5, -1
    goto :L1
  :L3
    move v2, v3
  :L4
  .line 62
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v5
    if-ge v2, v5, :L11
  .line 63
    invoke-interface { p0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
  .line 65
    invoke-virtual { v5 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getLeftChar()Lcom/google/zxing/oned/rss/DataCharacter;
    move-result-object v6
    invoke-virtual { v6 }, Lcom/google/zxing/oned/rss/DataCharacter;->getValue()I
    move-result v6
    move v7, v4
  :L5
    if-ltz v7, :L7
    shl-int v8, v3, v7
    and-int/2addr v8, v6
    if-eqz v8, :L6
  .line 68
    invoke-virtual { v0, v1 }, Lcom/google/zxing/common/BitArray;->set(I)V
  :L6
    add-int/lit8 v1, v1, 1
    add-int/lit8 v7, v7, -1
    goto :L5
  :L7
  .line 73
    invoke-virtual { v5 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getRightChar()Lcom/google/zxing/oned/rss/DataCharacter;
    move-result-object v6
    if-eqz v6, :L10
  .line 74
    invoke-virtual { v5 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getRightChar()Lcom/google/zxing/oned/rss/DataCharacter;
    move-result-object v5
    invoke-virtual { v5 }, Lcom/google/zxing/oned/rss/DataCharacter;->getValue()I
    move-result v5
    move v6, v4
  :L8
    if-ltz v6, :L10
    shl-int v7, v3, v6
    and-int/2addr v7, v5
    if-eqz v7, :L9
  .line 77
    invoke-virtual { v0, v1 }, Lcom/google/zxing/common/BitArray;->set(I)V
  :L9
    add-int/lit8 v1, v1, 1
    add-int/lit8 v6, v6, -1
    goto :L8
  :L10
    add-int/lit8 v2, v2, 1
    goto :L4
  :L11
    return-object v0
.end method
