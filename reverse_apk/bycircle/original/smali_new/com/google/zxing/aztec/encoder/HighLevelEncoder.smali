.class public final Lcom/google/zxing/aztec/encoder/HighLevelEncoder;
.super Ljava/lang/Object;
.source "HighLevelEncoder.java"

.field private final static CHAR_MAP:[[I

.field final static LATCH_TABLE:[[I

.field final static MODE_DIGIT:I = 2

.field final static MODE_LOWER:I = 1

.field final static MODE_MIXED:I = 3

.field final static MODE_NAMES:[Ljava/lang/String;

.field final static MODE_PUNCT:I = 4

.field final static MODE_UPPER:I

.field final static SHIFT_TABLE:[[I

.field private final charset:Ljava/nio/charset/Charset;

.field private final text:[B

.method static constructor <clinit>()V
  .registers 16
    const/4 v0, 5
  .line 46
    new-array v1, v0, [Ljava/lang/String;
    const-string v2, "UPPER"
    const/4 v3, 0
    aput-object v2, v1, v3
    const-string v2, "LOWER"
    const/4 v4, 1
    aput-object v2, v1, v4
    const-string v2, "DIGIT"
    const/4 v5, 2
    aput-object v2, v1, v5
    const-string v2, "MIXED"
    const/4 v6, 3
    aput-object v2, v1, v6
    const-string v2, "PUNCT"
    const/4 v7, 4
    aput-object v2, v1, v7
    sput-object v1, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->MODE_NAMES:[Ljava/lang/String;
    const v1, 327708
    const v2, 327710
    const v8, 327709
    const v9, 656318
  .line 59
    filled-new-array { v3, v1, v2, v8, v9 }, [I
    move-result-object v10
    const v11, 590318
    filled-new-array { v11, v3, v2, v8, v9 }, [I
    move-result-object v11
    const v12, 590301
    const v13, 932798
    const v14, 262158
    const v15, 590300
    filled-new-array { v14, v15, v3, v12, v13 }, [I
    move-result-object v12
    filled-new-array { v8, v1, v9, v3, v2 }, [I
    move-result-object v1
    const v2, 656382
    const v8, 656381
    const v9, 327711
    const v13, 656380
    filled-new-array { v9, v13, v2, v8, v3 }, [I
    move-result-object v2
    filled-new-array { v10, v11, v12, v1, v2 }, [[I
    move-result-object v1
    sput-object v1, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->LATCH_TABLE:[[I
  .line 100
    new-array v1, v5, [I
    const/16 v2, 256
    aput v2, v1, v4
    aput v0, v1, v3
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    invoke-static { v0, v1 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [[I
    sput-object v0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->CHAR_MAP:[[I
  .line 102
    aget-object v0, v0, v3
    const/16 v1, 32
    aput v4, v0, v1
    const/16 v0, 65
  :L0
    const/16 v2, 90
    if-gt v0, v2, :L1
  .line 104
    sget-object v2, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->CHAR_MAP:[[I
    aget-object v2, v2, v3
    add-int/lit8 v8, v0, -63
    aput v8, v2, v0
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 106
    sget-object v0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->CHAR_MAP:[[I
    aget-object v0, v0, v4
    aput v4, v0, v1
    const/16 v0, 97
  :L2
    const/16 v2, 122
    if-gt v0, v2, :L3
  .line 108
    sget-object v2, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->CHAR_MAP:[[I
    aget-object v2, v2, v4
    add-int/lit8 v8, v0, -95
    aput v8, v2, v0
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 110
    sget-object v0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->CHAR_MAP:[[I
    aget-object v0, v0, v5
    aput v4, v0, v1
    const/16 v0, 48
  :L4
    const/16 v1, 57
    if-gt v0, v1, :L5
  .line 112
    sget-object v1, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->CHAR_MAP:[[I
    aget-object v1, v1, v5
    add-int/lit8 v2, v0, -46
    aput v2, v1, v0
    add-int/lit8 v0, v0, 1
    goto :L4
  :L5
  .line 114
    sget-object v0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->CHAR_MAP:[[I
    aget-object v0, v0, v5
    const/16 v1, 44
    const/16 v2, 12
    aput v2, v0, v1
    const/16 v1, 46
    const/16 v2, 13
  .line 115
    aput v2, v0, v1
    const/16 v0, 28
  .line 116
    new-array v1, v0, [I
    fill-array-data v1, :L13
    move v2, v3
  :L6
    if-ge v2, v0, :L7
  .line 122
    sget-object v8, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->CHAR_MAP:[[I
    aget-object v8, v8, v6
    aget v9, v1, v2
    aput v2, v8, v9
    add-int/lit8 v2, v2, 1
    goto :L6
  :L7
    const/16 v1, 31
  .line 124
    new-array v2, v1, [I
    fill-array-data v2, :L14
    move v8, v3
  :L8
    if-ge v8, v1, :L10
  .line 130
    aget v9, v2, v8
    if-lez v9, :L9
  .line 131
    sget-object v10, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->CHAR_MAP:[[I
    aget-object v10, v10, v7
    aput v8, v10, v9
  :L9
    add-int/lit8 v8, v8, 1
    goto :L8
  :L10
  .line 138
    new-array v1, v5, [I
    const/4 v2, 6
    aput v2, v1, v4
    aput v2, v1, v3
    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    invoke-static { v2, v1 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [[I
    sput-object v1, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->SHIFT_TABLE:[[I
  .line 140
    array-length v2, v1
    move v8, v3
  :L11
    if-ge v8, v2, :L12
    aget-object v9, v1, v8
    const/4 v10, -1
  .line 141
    invoke-static { v9, v10 }, Ljava/util/Arrays;->fill([II)V
    add-int/lit8 v8, v8, 1
    goto :L11
  :L12
  .line 143
    sget-object v1, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->SHIFT_TABLE:[[I
    aget-object v2, v1, v3
    aput v3, v2, v7
  .line 145
    aget-object v2, v1, v4
    aput v3, v2, v7
  .line 146
    aput v0, v2, v3
  .line 148
    aget-object v0, v1, v6
    aput v3, v0, v7
  .line 150
    aget-object v0, v1, v5
    aput v3, v0, v7
    const/16 v1, 15
  .line 151
    aput v1, v0, v3
    return-void
  :L13
  .array-data 4
    0t 0t 0t 0t
    32t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    4t 0t 0t 0t
    5t 0t 0t 0t
    6t 0t 0t 0t
    7t 0t 0t 0t
    8t 0t 0t 0t
    9t 0t 0t 0t
    10t 0t 0t 0t
    11t 0t 0t 0t
    12t 0t 0t 0t
    13t 0t 0t 0t
    27t 0t 0t 0t
    28t 0t 0t 0t
    29t 0t 0t 0t
    30t 0t 0t 0t
    31t 0t 0t 0t
    64t 0t 0t 0t
    92t 0t 0t 0t
    94t 0t 0t 0t
    95t 0t 0t 0t
    96t 0t 0t 0t
    124t 0t 0t 0t
    126t 0t 0t 0t
    127t 0t 0t 0t
  .end array-data
  :L14
  .array-data 4
    0t 0t 0t 0t
    13t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    33t 0t 0t 0t
    39t 0t 0t 0t
    35t 0t 0t 0t
    36t 0t 0t 0t
    37t 0t 0t 0t
    38t 0t 0t 0t
    39t 0t 0t 0t
    40t 0t 0t 0t
    41t 0t 0t 0t
    42t 0t 0t 0t
    43t 0t 0t 0t
    44t 0t 0t 0t
    45t 0t 0t 0t
    46t 0t 0t 0t
    47t 0t 0t 0t
    58t 0t 0t 0t
    59t 0t 0t 0t
    60t 0t 0t 0t
    61t 0t 0t 0t
    62t 0t 0t 0t
    63t 0t 0t 0t
    91t 0t 0t 0t
    93t 0t 0t 0t
    123t 0t 0t 0t
    125t 0t 0t 0t
  .end array-data
.end method

.method public constructor <init>([B)V
  .registers 2
  .line 157
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 158
    iput-object p1, p0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->text:[B
    const/4 p1, 0
  .line 159
    iput-object p1, p0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->charset:Ljava/nio/charset/Charset;
    return-void
.end method

.method public constructor <init>([BLjava/nio/charset/Charset;)V
  .registers 3
  .line 162
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 163
    iput-object p1, p0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->text:[B
  .line 164
    iput-object p2, p0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->charset:Ljava/nio/charset/Charset;
    return-void
.end method

.method private static simplifyStates(Ljava/lang/Iterable;)Ljava/util/Collection;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Iterable<",
      "Lcom/google/zxing/aztec/encoder/State;",
      ">;)",
      "Ljava/util/Collection<",
      "Lcom/google/zxing/aztec/encoder/State;",
      ">;"
    }
  .end annotation
  .registers 6
  .line 305
    new-instance v0, Ljava/util/LinkedList;
    invoke-direct { v0 }, Ljava/util/LinkedList;-><init>()V
  .line 306
    invoke-interface { p0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/zxing/aztec/encoder/State;
  .line 308
    invoke-interface { v0 }, Ljava/util/Deque;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L3
  .line 309
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/zxing/aztec/encoder/State;
  .line 310
    invoke-virtual { v3, v1 }, Lcom/google/zxing/aztec/encoder/State;->isBetterThanOrEqualTo(Lcom/google/zxing/aztec/encoder/State;)Z
    move-result v4
    if-eqz v4, :L2
    goto :L0
  :L2
  .line 314
    invoke-virtual { v1, v3 }, Lcom/google/zxing/aztec/encoder/State;->isBetterThanOrEqualTo(Lcom/google/zxing/aztec/encoder/State;)Z
    move-result v3
    if-eqz v3, :L1
  .line 315
    invoke-interface { v2 }, Ljava/util/Iterator;->remove()V
    goto :L1
  :L3
  .line 319
    invoke-interface { v0, v1 }, Ljava/util/Deque;->addFirst(Ljava/lang/Object;)V
    goto :L0
  :L4
    return-object v0
.end method

.method private updateStateForChar(Lcom/google/zxing/aztec/encoder/State;ILjava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/aztec/encoder/State;",
      "I",
      "Ljava/util/Collection<",
      "Lcom/google/zxing/aztec/encoder/State;",
      ">;)V"
    }
  .end annotation
  .registers 11
  .line 235
    iget-object v0, p0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->text:[B
    aget-byte v0, v0, p2
    and-int/lit16 v0, v0, 255
    int-to-char v0, v0
  .line 236
    sget-object v1, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->CHAR_MAP:[[I
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/encoder/State;->getMode()I
    move-result v2
    aget-object v1, v1, v2
    aget v1, v1, v0
    const/4 v2, 0
    if-lez v1, :L0
    const/4 v1, 1
    goto :L1
  :L0
    move v1, v2
  :L1
    const/4 v3, 0
  :L2
    const/4 v4, 4
    if-gt v2, v4, :L7
  .line 239
    sget-object v4, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->CHAR_MAP:[[I
    aget-object v4, v4, v2
    aget v4, v4, v0
    if-lez v4, :L6
    if-nez v3, :L3
  .line 243
    invoke-virtual { p1, p2 }, Lcom/google/zxing/aztec/encoder/State;->endBinaryShift(I)Lcom/google/zxing/aztec/encoder/State;
    move-result-object v3
  :L3
    if-eqz v1, :L4
  .line 246
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/encoder/State;->getMode()I
    move-result v5
    if-eq v2, v5, :L4
    const/4 v5, 2
    if-ne v2, v5, :L5
  :L4
  .line 251
    invoke-virtual { v3, v2, v4 }, Lcom/google/zxing/aztec/encoder/State;->latchAndAppend(II)Lcom/google/zxing/aztec/encoder/State;
    move-result-object v5
  .line 252
    invoke-interface { p3, v5 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L5
    if-nez v1, :L6
  .line 255
    sget-object v5, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->SHIFT_TABLE:[[I
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/encoder/State;->getMode()I
    move-result v6
    aget-object v5, v5, v6
    aget v5, v5, v2
    if-ltz v5, :L6
  .line 258
    invoke-virtual { v3, v2, v4 }, Lcom/google/zxing/aztec/encoder/State;->shiftAndAppend(II)Lcom/google/zxing/aztec/encoder/State;
    move-result-object v4
  .line 259
    invoke-interface { p3, v4 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L6
    add-int/lit8 v2, v2, 1
    goto :L2
  :L7
  .line 263
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/encoder/State;->getBinaryShiftByteCount()I
    move-result v1
    if-gtz v1, :L9
    sget-object v1, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->CHAR_MAP:[[I
    invoke-virtual { p1 }, Lcom/google/zxing/aztec/encoder/State;->getMode()I
    move-result v2
    aget-object v1, v1, v2
    aget v0, v1, v0
    if-nez v0, :L8
    goto :L9
  :L8
    return-void
  :L9
  .line 267
    invoke-virtual { p1, p2 }, Lcom/google/zxing/aztec/encoder/State;->addBinaryShiftChar(I)Lcom/google/zxing/aztec/encoder/State;
    move-result-object p1
  .line 268
    invoke-interface { p3, p1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method private static updateStateForPair(Lcom/google/zxing/aztec/encoder/State;IILjava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/aztec/encoder/State;",
      "II",
      "Ljava/util/Collection<",
      "Lcom/google/zxing/aztec/encoder/State;",
      ">;)V"
    }
  .end annotation
  .registers 8
  .line 281
    invoke-virtual { p0, p1 }, Lcom/google/zxing/aztec/encoder/State;->endBinaryShift(I)Lcom/google/zxing/aztec/encoder/State;
    move-result-object v0
    const/4 v1, 4
  .line 283
    invoke-virtual { v0, v1, p2 }, Lcom/google/zxing/aztec/encoder/State;->latchAndAppend(II)Lcom/google/zxing/aztec/encoder/State;
    move-result-object v2
    invoke-interface { p3, v2 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 284
    invoke-virtual { p0 }, Lcom/google/zxing/aztec/encoder/State;->getMode()I
    move-result v2
    if-eq v2, v1, :L0
  .line 287
    invoke-virtual { v0, v1, p2 }, Lcom/google/zxing/aztec/encoder/State;->shiftAndAppend(II)Lcom/google/zxing/aztec/encoder/State;
    move-result-object v2
    invoke-interface { p3, v2 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L0
    const/4 v2, 3
    const/4 v3, 1
    if-eq p2, v2, :L1
    if-ne p2, v1, :L2
  :L1
    rsub-int/lit8 p2, p2, 16
    const/4 v1, 2
  .line 292
    invoke-virtual { v0, v1, p2 }, Lcom/google/zxing/aztec/encoder/State;->latchAndAppend(II)Lcom/google/zxing/aztec/encoder/State;
    move-result-object p2
  .line 293
    invoke-virtual { p2, v1, v3 }, Lcom/google/zxing/aztec/encoder/State;->latchAndAppend(II)Lcom/google/zxing/aztec/encoder/State;
    move-result-object p2
  .line 294
    invoke-interface { p3, p2 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L2
  .line 296
    invoke-virtual { p0 }, Lcom/google/zxing/aztec/encoder/State;->getBinaryShiftByteCount()I
    move-result p2
    if-lez p2, :L3
  .line 299
    invoke-virtual { p0, p1 }, Lcom/google/zxing/aztec/encoder/State;->addBinaryShiftChar(I)Lcom/google/zxing/aztec/encoder/State;
    move-result-object p0
    add-int/2addr p1, v3
    invoke-virtual { p0, p1 }, Lcom/google/zxing/aztec/encoder/State;->addBinaryShiftChar(I)Lcom/google/zxing/aztec/encoder/State;
    move-result-object p0
  .line 300
    invoke-interface { p3, p0 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  :L3
    return-void
.end method

.method private updateStateListForChar(Ljava/lang/Iterable;I)Ljava/util/Collection;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Iterable<",
      "Lcom/google/zxing/aztec/encoder/State;",
      ">;I)",
      "Ljava/util/Collection<",
      "Lcom/google/zxing/aztec/encoder/State;",
      ">;"
    }
  .end annotation
  .registers 5
  .line 224
    new-instance v0, Ljava/util/LinkedList;
    invoke-direct { v0 }, Ljava/util/LinkedList;-><init>()V
  .line 225
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/zxing/aztec/encoder/State;
  .line 226
    invoke-direct { p0, v1, p2, v0 }, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->updateStateForChar(Lcom/google/zxing/aztec/encoder/State;ILjava/util/Collection;)V
    goto :L0
  :L1
  .line 228
    invoke-static { v0 }, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->simplifyStates(Ljava/lang/Iterable;)Ljava/util/Collection;
    move-result-object p1
    return-object p1
.end method

.method private static updateStateListForPair(Ljava/lang/Iterable;II)Ljava/util/Collection;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Iterable<",
      "Lcom/google/zxing/aztec/encoder/State;",
      ">;II)",
      "Ljava/util/Collection<",
      "Lcom/google/zxing/aztec/encoder/State;",
      ">;"
    }
  .end annotation
  .registers 5
  .line 273
    new-instance v0, Ljava/util/LinkedList;
    invoke-direct { v0 }, Ljava/util/LinkedList;-><init>()V
  .line 274
    invoke-interface { p0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/zxing/aztec/encoder/State;
  .line 275
    invoke-static { v1, p1, p2, v0 }, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->updateStateForPair(Lcom/google/zxing/aztec/encoder/State;IILjava/util/Collection;)V
    goto :L0
  :L1
  .line 277
    invoke-static { v0 }, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->simplifyStates(Ljava/lang/Iterable;)Ljava/util/Collection;
    move-result-object p0
    return-object p0
.end method

.method public encode()Lcom/google/zxing/common/BitArray;
  .registers 9
  .line 171
    sget-object v0, Lcom/google/zxing/aztec/encoder/State;->INITIAL_STATE:Lcom/google/zxing/aztec/encoder/State;
  .line 172
    iget-object v1, p0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->charset:Ljava/nio/charset/Charset;
    if-eqz v1, :L1
  .line 173
    invoke-static { v1 }, Lcom/google/zxing/common/CharacterSetECI;->getCharacterSetECI(Ljava/nio/charset/Charset;)Lcom/google/zxing/common/CharacterSetECI;
    move-result-object v1
    if-eqz v1, :L0
  .line 177
    invoke-virtual { v1 }, Lcom/google/zxing/common/CharacterSetECI;->getValue()I
    move-result v1
    invoke-virtual { v0, v1 }, Lcom/google/zxing/aztec/encoder/State;->appendFLGn(I)Lcom/google/zxing/aztec/encoder/State;
    move-result-object v0
    goto :L1
  :L0
  .line 175
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "No ECI code for character set "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->charset:Ljava/nio/charset/Charset;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 179
    invoke-static { v0 }, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;
    move-result-object v0
    const/4 v1, 0
    move v2, v1
  :L2
  .line 180
    iget-object v3, p0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->text:[B
    array-length v4, v3
    if-ge v2, v4, :L13
    add-int/lit8 v4, v2, 1
  .line 182
    array-length v5, v3
    if-ge v4, v5, :L3
    aget-byte v5, v3, v4
    goto :L4
  :L3
    move v5, v1
  :L4
  .line 183
    aget-byte v3, v3, v2
    const/16 v6, 13
    if-eq v3, v6, :L9
    const/16 v6, 44
    const/16 v7, 32
    if-eq v3, v6, :L8
    const/16 v6, 46
    if-eq v3, v6, :L7
    const/16 v6, 58
    if-eq v3, v6, :L6
  :L5
    move v3, v1
    goto :L10
  :L6
    if-ne v5, v7, :L5
    const/4 v3, 5
    goto :L10
  :L7
    if-ne v5, v7, :L5
    const/4 v3, 3
    goto :L10
  :L8
    if-ne v5, v7, :L5
    const/4 v3, 4
    goto :L10
  :L9
    const/16 v3, 10
    if-ne v5, v3, :L5
    const/4 v3, 2
  :L10
    if-lez v3, :L11
  .line 202
    invoke-static { v0, v2, v3 }, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->updateStateListForPair(Ljava/lang/Iterable;II)Ljava/util/Collection;
    move-result-object v0
    move v2, v4
    goto :L12
  :L11
  .line 206
    invoke-direct { p0, v0, v2 }, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->updateStateListForChar(Ljava/lang/Iterable;I)Ljava/util/Collection;
    move-result-object v0
  :L12
    add-int/lit8 v2, v2, 1
    goto :L2
  :L13
  .line 210
    new-instance v1, Lcom/google/zxing/aztec/encoder/HighLevelEncoder$1;
    invoke-direct { v1, p0 }, Lcom/google/zxing/aztec/encoder/HighLevelEncoder$1;-><init>(Lcom/google/zxing/aztec/encoder/HighLevelEncoder;)V
    invoke-static { v0, v1 }, Ljava/util/Collections;->min(Ljava/util/Collection;Ljava/util/Comparator;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/zxing/aztec/encoder/State;
  .line 217
    iget-object v1, p0, Lcom/google/zxing/aztec/encoder/HighLevelEncoder;->text:[B
    invoke-virtual { v0, v1 }, Lcom/google/zxing/aztec/encoder/State;->toBitArray([B)Lcom/google/zxing/common/BitArray;
    move-result-object v0
    return-object v0
.end method
