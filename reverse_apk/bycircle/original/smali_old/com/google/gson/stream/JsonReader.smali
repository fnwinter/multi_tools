.class public Lcom/google/gson/stream/JsonReader;
.super Ljava/lang/Object;
.implements Ljava/io/Closeable;
.source "JsonReader.java"

.field final static BUFFER_SIZE:I = 1024

.field private final static MIN_INCOMPLETE_INTEGER:J = -922337203685477580L

.field private final static NUMBER_CHAR_DECIMAL:I = 3

.field private final static NUMBER_CHAR_DIGIT:I = 2

.field private final static NUMBER_CHAR_EXP_DIGIT:I = 7

.field private final static NUMBER_CHAR_EXP_E:I = 5

.field private final static NUMBER_CHAR_EXP_SIGN:I = 6

.field private final static NUMBER_CHAR_FRACTION_DIGIT:I = 4

.field private final static NUMBER_CHAR_NONE:I = 0

.field private final static NUMBER_CHAR_SIGN:I = 1

.field private final static PEEKED_BEGIN_ARRAY:I = 3

.field private final static PEEKED_BEGIN_OBJECT:I = 1

.field private final static PEEKED_BUFFERED:I = 11

.field private final static PEEKED_DOUBLE_QUOTED:I = 9

.field private final static PEEKED_DOUBLE_QUOTED_NAME:I = 13

.field private final static PEEKED_END_ARRAY:I = 4

.field private final static PEEKED_END_OBJECT:I = 2

.field private final static PEEKED_EOF:I = 17

.field private final static PEEKED_FALSE:I = 6

.field private final static PEEKED_LONG:I = 15

.field private final static PEEKED_NONE:I = 0

.field private final static PEEKED_NULL:I = 7

.field private final static PEEKED_NUMBER:I = 16

.field private final static PEEKED_SINGLE_QUOTED:I = 8

.field private final static PEEKED_SINGLE_QUOTED_NAME:I = 12

.field private final static PEEKED_TRUE:I = 5

.field private final static PEEKED_UNQUOTED:I = 10

.field private final static PEEKED_UNQUOTED_NAME:I = 14

.field private final buffer:[C

.field private final in:Ljava/io/Reader;

.field private limit:I

.field private lineNumber:I

.field private lineStart:I

.field private pathIndices:[I

.field private pathNames:[Ljava/lang/String;

.field peeked:I

.field private peekedLong:J

.field private peekedNumberLength:I

.field private peekedString:Ljava/lang/String;

.field private pos:I

.field private stack:[I

.field private stackSize:I

.field private strictness:Lcom/google/gson/Strictness;

.method static constructor <clinit>()V
  .registers 1
  .line 1796
    new-instance v0, Lcom/google/gson/stream/JsonReader$1;
    invoke-direct { v0 }, Lcom/google/gson/stream/JsonReader$1;-><init>()V
    sput-object v0, Lcom/google/gson/internal/JsonReaderInternalAccess;->INSTANCE:Lcom/google/gson/internal/JsonReaderInternalAccess;
    return-void
.end method

.method public constructor <init>(Ljava/io/Reader;)V
  .registers 6
  .line 311
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 252
    sget-object v0, Lcom/google/gson/Strictness;->LEGACY_STRICT:Lcom/google/gson/Strictness;
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->strictness:Lcom/google/gson/Strictness;
    const/16 v0, 1024
  .line 261
    new-array v0, v0, [C
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    const/4 v0, 0
  .line 263
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 264
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->limit:I
  .line 266
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
  .line 267
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->lineStart:I
  .line 269
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    const/16 v1, 32
  .line 292
    new-array v2, v1, [I
    iput-object v2, p0, Lcom/google/gson/stream/JsonReader;->stack:[I
    const/4 v3, 1
  .line 296
    iput v3, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    const/4 v3, 6
    aput v3, v2, v0
  .line 307
    new-array v0, v1, [Ljava/lang/String;
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->pathNames:[Ljava/lang/String;
  .line 308
    new-array v0, v1, [I
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
  .line 312
    const-string v0, "in == null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/io/Reader;
    iput-object p1, p0, Lcom/google/gson/stream/JsonReader;->in:Ljava/io/Reader;
    return-void
.end method

.method static synthetic access$000(Lcom/google/gson/stream/JsonReader;Ljava/lang/String;)Ljava/lang/IllegalStateException;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 211
    invoke-direct { p0, p1 }, Lcom/google/gson/stream/JsonReader;->unexpectedTokenError(Ljava/lang/String;)Ljava/lang/IllegalStateException;
    move-result-object p0
    return-object p0
.end method

.method private checkLenient()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/gson/stream/MalformedJsonException;
    }
  .end annotation
  .registers 3
  .line 1549
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->strictness:Lcom/google/gson/Strictness;
    sget-object v1, Lcom/google/gson/Strictness;->LENIENT:Lcom/google/gson/Strictness;
    if-ne v0, v1, :L0
    return-void
  :L0
  .line 1550
    const-string v0, "Use JsonReader.setStrictness(Strictness.LENIENT) to accept malformed JSON"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
.end method

.method private consumeNonExecutePrefix()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
    const/4 v0, 1
  .line 1774
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->nextNonWhitespace(Z)I
  .line 1775
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/lit8 v1, v0, -1
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/lit8 v0, v0, 4
  .line 1777
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    const/4 v2, 5
    if-le v0, v1, :L0
    invoke-direct { p0, v2 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L0
  .line 1781
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1782
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
  .line 1783
    aget-char v3, v1, v0
    const/16 v4, 41
    if-ne v3, v4, :L2
    add-int/lit8 v3, v0, 1
    aget-char v3, v1, v3
    const/16 v4, 93
    if-ne v3, v4, :L2
    add-int/lit8 v3, v0, 2
    aget-char v3, v1, v3
    const/16 v4, 125
    if-ne v3, v4, :L2
    add-int/lit8 v3, v0, 3
    aget-char v3, v1, v3
    const/16 v4, 39
    if-ne v3, v4, :L2
    add-int/lit8 v3, v0, 4
    aget-char v1, v1, v3
    const/16 v3, 10
    if-eq v1, v3, :L1
    goto :L2
  :L1
    add-int/2addr v0, v2
  .line 1792
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  :L2
    return-void
.end method

.method private fillBuffer(I)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 9
  .line 1426
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
  .line 1427
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->lineStart:I
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    sub-int/2addr v1, v2
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->lineStart:I
  .line 1428
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    const/4 v3, 0
    if-eq v1, v2, :L0
    sub-int/2addr v1, v2
  .line 1429
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->limit:I
  .line 1430
    invoke-static { v0, v2, v0, v3, v1 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    goto :L1
  :L0
  .line 1432
    iput v3, p0, Lcom/google/gson/stream/JsonReader;->limit:I
  :L1
  .line 1435
    iput v3, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  :L2
  .line 1437
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->in:Ljava/io/Reader;
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    array-length v4, v0
    sub-int/2addr v4, v2
    invoke-virtual { v1, v0, v2, v4 }, Ljava/io/Reader;->read([CII)I
    move-result v1
    const/4 v2, -1
    if-eq v1, v2, :L4
  .line 1438
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    add-int/2addr v2, v1
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->limit:I
  .line 1441
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
    const/4 v4, 1
    if-nez v1, :L3
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->lineStart:I
    if-nez v1, :L3
    if-lez v2, :L3
    aget-char v5, v0, v3
    const v6, 65279
    if-ne v5, v6, :L3
  .line 1442
    iget v5, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v5, v4
    iput v5, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/lit8 v1, v1, 1
  .line 1443
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->lineStart:I
    add-int/lit8 p1, p1, 1
  :L3
    if-lt v2, p1, :L2
    return v4
  :L4
    return v3
.end method

.method private getPath(Z)Ljava/lang/String;
  .registers 6
  .line 1606
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "$"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const/4 v1, 0
  :L0
  .line 1607
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    if-ge v1, v2, :L5
  .line 1608
    iget-object v3, p0, Lcom/google/gson/stream/JsonReader;->stack:[I
    aget v3, v3, v1
    packed-switch v3, :L6
  .line 1632
    new-instance p1, Ljava/lang/AssertionError;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Unknown scope value: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw p1
  :L1
    const/16 v2, 46
  .line 1622
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 1623
    iget-object v2, p0, Lcom/google/gson/stream/JsonReader;->pathNames:[Ljava/lang/String;
    aget-object v2, v2, v1
    if-eqz v2, :L4
  .line 1624
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L4
  :L2
  .line 1612
    iget-object v3, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    aget v3, v3, v1
    if-eqz p1, :L3
    if-lez v3, :L3
    add-int/lit8 v2, v2, -1
    if-ne v1, v2, :L3
    add-int/lit8 v3, v3, -1
  :L3
    const/16 v2, 91
  .line 1617
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const/16 v3, 93
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L4
    add-int/lit8 v1, v1, 1
    goto :L0
  :L5
  .line 1635
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L6
  .packed-switch 1
    :L2
    :L2
    :L1
    :L1
    :L1
    :L4
    :L4
    :L4
  .end packed-switch
.end method

.method private isLiteral(C)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
    const/16 v0, 9
    if-eq p1, v0, :L1
    const/16 v0, 10
    if-eq p1, v0, :L1
    const/16 v0, 12
    if-eq p1, v0, :L1
    const/16 v0, 13
    if-eq p1, v0, :L1
    const/16 v0, 32
    if-eq p1, v0, :L1
    const/16 v0, 35
    if-eq p1, v0, :L0
    const/16 v0, 44
    if-eq p1, v0, :L1
    const/16 v0, 47
    if-eq p1, v0, :L0
    const/16 v0, 61
    if-eq p1, v0, :L0
    const/16 v0, 123
    if-eq p1, v0, :L1
    const/16 v0, 125
    if-eq p1, v0, :L1
    const/16 v0, 58
    if-eq p1, v0, :L1
    const/16 v0, 59
    if-eq p1, v0, :L0
    packed-switch p1, :L2
    const/4 p1, 1
    return p1
  :L0
  .line 847
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
  :L1
    const/4 p1, 0
    return p1
  :L2
  .packed-switch 91
    :L1
    :L0
    :L1
  .end packed-switch
.end method

.method private nextNonWhitespace(Z)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 10
  .line 1468
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
  .line 1469
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1470
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->limit:I
  :L0
    const/4 v3, 1
    if-ne v1, v2, :L3
  .line 1473
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1474
    invoke-direct { p0, v3 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v1
    if-nez v1, :L2
    if-nez p1, :L1
    const/4 p1, -1
    return p1
  :L1
  .line 1542
    new-instance p1, Ljava/io/EOFException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "End of input"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->locationString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V
    throw p1
  :L2
  .line 1477
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1478
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->limit:I
  :L3
    add-int/lit8 v4, v1, 1
  .line 1481
    aget-char v5, v0, v1
    const/16 v6, 10
    if-ne v5, v6, :L4
  .line 1483
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
    add-int/2addr v1, v3
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
  .line 1484
    iput v4, p0, Lcom/google/gson/stream/JsonReader;->lineStart:I
    goto/16 :L12
  :L4
    const/16 v6, 32
    if-eq v5, v6, :L12
    const/16 v6, 13
    if-eq v5, v6, :L12
    const/16 v6, 9
    if-ne v5, v6, :L5
    goto :L12
  :L5
    const/16 v6, 47
    if-ne v5, v6, :L10
  .line 1491
    iput v4, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    const/4 v7, 2
    if-ne v4, v2, :L6
  .line 1493
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1494
    invoke-direct { p0, v7 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v1
  .line 1495
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v2, v3
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    if-nez v1, :L6
    return v5
  :L6
  .line 1501
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
  .line 1502
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    aget-char v2, v0, v1
    const/16 v3, 42
    if-eq v2, v3, :L8
    if-eq v2, v6, :L7
    return v5
  :L7
    add-int/lit8 v1, v1, 1
  .line 1516
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1517
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->skipToEndOfLine()V
  .line 1518
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1519
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    goto :L0
  :L8
    add-int/lit8 v1, v1, 1
  .line 1506
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1507
    const-string v1, "*/"
    invoke-direct { p0, v1 }, Lcom/google/gson/stream/JsonReader;->skipTo(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L9
  .line 1510
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v1, v7
  .line 1511
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    goto/16 :L0
  :L9
  .line 1508
    const-string p1, "Unterminated comment"
    invoke-direct { p0, p1 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object p1
    throw p1
  :L10
    const/16 v1, 35
    if-ne v5, v1, :L11
  .line 1526
    iput v4, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1532
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
  .line 1533
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->skipToEndOfLine()V
  .line 1534
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1535
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    goto/16 :L0
  :L11
  .line 1537
    iput v4, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    return v5
  :L12
    move v1, v4
    goto/16 :L0
.end method

.method private nextQuotedValue(C)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 12
  .line 1071
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    const/4 v1, 0
  :L0
  .line 1074
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1075
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->limit:I
  :L1
    move v4, v3
    move v3, v2
  :L2
    const/16 v5, 16
    const/4 v6, 1
    if-ge v2, v4, :L10
    add-int/lit8 v7, v2, 1
  .line 1079
    aget-char v2, v0, v2
  .line 1083
    iget-object v8, p0, Lcom/google/gson/stream/JsonReader;->strictness:Lcom/google/gson/Strictness;
    sget-object v9, Lcom/google/gson/Strictness;->STRICT:Lcom/google/gson/Strictness;
    if-ne v8, v9, :L4
    const/16 v8, 32
    if-lt v2, v8, :L3
    goto :L4
  :L3
  .line 1084
    const-string p1, "Unescaped control characters (\\u0000-\\u001F) are not allowed in strict mode"
    invoke-direct { p0, p1 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object p1
    throw p1
  :L4
    if-ne v2, p1, :L6
  .line 1087
    iput v7, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    sub-int/2addr v7, v3
    sub-int/2addr v7, v6
    if-nez v1, :L5
  .line 1090
    new-instance p1, Ljava/lang/String;
    invoke-direct { p1, v0, v3, v7 }, Ljava/lang/String;-><init>([CII)V
    return-object p1
  :L5
  .line 1092
    invoke-virtual { v1, v0, v3, v7 }, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
  .line 1093
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L6
    const/16 v8, 92
    if-ne v2, v8, :L8
  .line 1096
    iput v7, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    sub-int/2addr v7, v3
    add-int/lit8 v2, v7, -1
    if-nez v1, :L7
    mul-int/lit8 v7, v7, 2
  .line 1100
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-static { v7, v5 }, Ljava/lang/Math;->max(II)I
    move-result v4
    invoke-direct { v1, v4 }, Ljava/lang/StringBuilder;-><init>(I)V
  :L7
  .line 1102
    invoke-virtual { v1, v0, v3, v2 }, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
  .line 1103
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->readEscapeCharacter()C
    move-result v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 1104
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1105
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    goto :L1
  :L8
    const/16 v5, 10
    if-ne v2, v5, :L9
  .line 1108
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
    add-int/2addr v2, v6
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
  .line 1109
    iput v7, p0, Lcom/google/gson/stream/JsonReader;->lineStart:I
  :L9
    move v2, v7
    goto :L2
  :L10
    if-nez v1, :L11
    sub-int v1, v2, v3
    mul-int/lit8 v1, v1, 2
  .line 1115
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-static { v1, v5 }, Ljava/lang/Math;->max(II)I
    move-result v1
    invoke-direct { v4, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    move-object v1, v4
  :L11
    sub-int v4, v2, v3
  .line 1117
    invoke-virtual { v1, v0, v3, v4 }, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
  .line 1118
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1119
    invoke-direct { p0, v6 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v2
    if-eqz v2, :L12
    goto/16 :L0
  :L12
  .line 1120
    const-string p1, "Unterminated string"
    invoke-direct { p0, p1 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object p1
    throw p1
.end method

.method private nextUnquotedValue()Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
    const/4 v0, 0
    const/4 v1, 0
  :L0
    move v2, v1
  :L1
  .line 1133
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int v4, v3, v2
    iget v5, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    if-ge v4, v5, :L3
  .line 1134
    iget-object v4, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    add-int/2addr v3, v2
    aget-char v3, v4, v3
    const/16 v4, 9
    if-eq v3, v4, :L4
    const/16 v4, 10
    if-eq v3, v4, :L4
    const/16 v4, 12
    if-eq v3, v4, :L4
    const/16 v4, 13
    if-eq v3, v4, :L4
    const/16 v4, 32
    if-eq v3, v4, :L4
    const/16 v4, 35
    if-eq v3, v4, :L2
    const/16 v4, 44
    if-eq v3, v4, :L4
    const/16 v4, 47
    if-eq v3, v4, :L2
    const/16 v4, 61
    if-eq v3, v4, :L2
    const/16 v4, 123
    if-eq v3, v4, :L4
    const/16 v4, 125
    if-eq v3, v4, :L4
    const/16 v4, 58
    if-eq v3, v4, :L4
    const/16 v4, 59
    if-eq v3, v4, :L2
    packed-switch v3, :L10
    add-int/lit8 v2, v2, 1
    goto :L1
  :L2
  .line 1140
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
    goto :L4
  :L3
  .line 1159
    iget-object v3, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    array-length v3, v3
    if-ge v2, v3, :L5
    add-int/lit8 v3, v2, 1
  .line 1160
    invoke-direct { p0, v3 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v3
    if-eqz v3, :L4
    goto :L1
  :L4
    move v1, v2
    goto :L7
  :L5
    if-nez v0, :L6
  .line 1169
    new-instance v0, Ljava/lang/StringBuilder;
    const/16 v3, 16
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(II)I
    move-result v3
    invoke-direct { v0, v3 }, Ljava/lang/StringBuilder;-><init>(I)V
  :L6
  .line 1171
    iget-object v3, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v4, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    invoke-virtual { v0, v3, v4, v2 }, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
  .line 1172
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v3, v2
    iput v3, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    const/4 v2, 1
  .line 1174
    invoke-direct { p0, v2 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v2
    if-nez v2, :L0
  :L7
    if-nez v0, :L8
  .line 1180
    new-instance v0, Ljava/lang/String;
    iget-object v2, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    invoke-direct { v0, v2, v3, v1 }, Ljava/lang/String;-><init>([CII)V
    goto :L9
  :L8
    iget-object v2, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    invoke-virtual { v0, v2, v3, v1 }, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L9
  .line 1181
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v2, v1
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    return-object v0
  :L10
  .packed-switch 91
    :L4
    :L2
    :L4
  .end packed-switch
.end method

.method private peekKeyword()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 10
  .line 682
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    aget-char v0, v0, v1
    const/16 v1, 116
    const/4 v2, 0
    if-eq v0, v1, :L5
    const/16 v1, 84
    if-ne v0, v1, :L0
    goto :L5
  :L0
    const/16 v1, 102
    if-eq v0, v1, :L4
    const/16 v1, 70
    if-ne v0, v1, :L1
    goto :L4
  :L1
    const/16 v1, 110
    if-eq v0, v1, :L3
    const/16 v1, 78
    if-ne v0, v1, :L2
    goto :L3
  :L2
    return v2
  :L3
  .line 699
    const-string v0, "null"
    const-string v1, "NULL"
    const/4 v3, 7
    goto :L6
  :L4
  .line 695
    const-string v0, "false"
    const-string v1, "FALSE"
    const/4 v3, 6
    goto :L6
  :L5
  .line 691
    const-string v0, "true"
    const-string v1, "TRUE"
    const/4 v3, 5
  :L6
  .line 705
    iget-object v4, p0, Lcom/google/gson/stream/JsonReader;->strictness:Lcom/google/gson/Strictness;
    sget-object v5, Lcom/google/gson/Strictness;->STRICT:Lcom/google/gson/Strictness;
    if-eq v4, v5, :L7
    const/4 v4, 1
    goto :L8
  :L7
    move v4, v2
  :L8
  .line 708
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v5
    move v6, v2
  :L9
    if-ge v6, v5, :L13
  .line 710
    iget v7, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v7, v6
    iget v8, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    if-lt v7, v8, :L10
    add-int/lit8 v7, v6, 1
    invoke-direct { p0, v7 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v7
    if-nez v7, :L10
    return v2
  :L10
  .line 713
    iget-object v7, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v8, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v8, v6
    aget-char v7, v7, v8
  .line 714
    invoke-virtual { v0, v6 }, Ljava/lang/String;->charAt(I)C
    move-result v8
    if-eq v7, v8, :L12
    if-eqz v4, :L11
    invoke-virtual { v1, v6 }, Ljava/lang/String;->charAt(I)C
    move-result v8
    if-ne v7, v8, :L11
    goto :L12
  :L11
    return v2
  :L12
    add-int/lit8 v6, v6, 1
    goto :L9
  :L13
  .line 720
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v0, v5
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    if-lt v0, v1, :L14
    add-int/lit8 v0, v5, 1
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v0
    if-eqz v0, :L15
  :L14
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v1, v5
    aget-char v0, v0, v1
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->isLiteral(C)Z
    move-result v0
    if-eqz v0, :L15
    return v2
  :L15
  .line 725
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v0, v5
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 726
    iput v3, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v3
.end method

.method private peekNumber()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 19
    move-object/from16 v0, p0
  .line 731
    iget-object v1, v0, Lcom/google/gson/stream/JsonReader;->buffer:[C
  .line 732
    iget v2, v0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 733
    iget v3, v0, Lcom/google/gson/stream/JsonReader;->limit:I
    const/4 v6, 0
    const/4 v7, 1
    move v8, v6
    move v9, v8
    move v13, v9
    move v10, v7
    const-wide/16 v11, 0
  :L0
    add-int v14, v2, v8
    const/4 v15, 2
    if-ne v14, v3, :L3
  .line 745
    array-length v2, v1
    if-ne v8, v2, :L1
    return v6
  :L1
    add-int/lit8 v2, v8, 1
  .line 750
    invoke-direct { v0, v2 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v2
    if-nez v2, :L2
    goto/16 :L17
  :L2
  .line 753
    iget v2, v0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 754
    iget v3, v0, Lcom/google/gson/stream/JsonReader;->limit:I
  :L3
    add-int v14, v2, v8
  .line 757
    aget-char v14, v1, v14
    const/16 v6, 43
    const/4 v5, 5
    if-eq v14, v6, :L34
    const/16 v6, 69
    if-eq v14, v6, :L31
    const/16 v6, 101
    if-eq v14, v6, :L31
    const/16 v6, 45
    if-eq v14, v6, :L28
    const/16 v6, 46
    const/4 v4, 3
    if-eq v14, v6, :L26
    const/16 v6, 48
    if-lt v14, v6, :L16
    const/16 v6, 57
    if-le v14, v6, :L4
    goto :L16
  :L4
    if-eq v9, v7, :L13
    if-nez v9, :L5
    goto :L13
  :L5
    if-ne v9, v15, :L10
    const-wide/16 v16, 0
    cmp-long v4, v11, v16
    if-nez v4, :L6
    const/4 v4, 0
    return v4
  :L6
    const-wide/16 v4, 10
    mul-long/2addr v4, v11
    add-int/lit8 v14, v14, -48
    int-to-long v14, v14
    sub-long/2addr v4, v14
    const-wide v14, -922337203685477580L
    cmp-long v6, v11, v14
    if-gtz v6, :L8
    if-nez v6, :L7
    cmp-long v6, v4, v11
    if-gez v6, :L7
    goto :L8
  :L7
    const/4 v6, 0
    goto :L9
  :L8
    move v6, v7
  :L9
    and-int/2addr v10, v6
    move-wide v11, v4
    goto :L14
  :L10
    if-ne v9, v4, :L11
    const/4 v6, 0
    const/4 v9, 4
    goto :L15
  :L11
    if-eq v9, v5, :L12
    const/4 v4, 6
    if-ne v9, v4, :L14
  :L12
    const/4 v6, 0
    const/4 v9, 7
    goto :L15
  :L13
    add-int/lit8 v14, v14, -48
    neg-int v4, v14
    int-to-long v11, v4
    move v9, v15
  :L14
    const/4 v6, 0
  :L15
    const-wide/16 v16, 0
    goto/16 :L36
  :L16
  .line 794
    invoke-direct { v0, v14 }, Lcom/google/gson/stream/JsonReader;->isLiteral(C)Z
    move-result v1
    if-nez v1, :L25
  :L17
    if-ne v9, v15, :L22
    if-eqz v10, :L22
    const-wide/high16 v1, -32768
    cmp-long v1, v11, v1
    if-nez v1, :L18
    if-eqz v13, :L22
  :L18
    const-wide/16 v16, 0
    cmp-long v1, v11, v16
    if-nez v1, :L19
    if-nez v13, :L22
  :L19
    if-eqz v13, :L20
    goto :L21
  :L20
    neg-long v11, v11
  :L21
  .line 826
    iput-wide v11, v0, Lcom/google/gson/stream/JsonReader;->peekedLong:J
  .line 827
    iget v1, v0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v1, v8
    iput v1, v0, Lcom/google/gson/stream/JsonReader;->pos:I
    const/16 v1, 15
  .line 828
    iput v1, v0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v1
  :L22
    if-eq v9, v15, :L24
    const/4 v1, 4
    if-eq v9, v1, :L24
    const/4 v1, 7
    if-ne v9, v1, :L23
    goto :L24
  :L23
    const/4 v6, 0
    return v6
  :L24
  .line 832
    iput v8, v0, Lcom/google/gson/stream/JsonReader;->peekedNumberLength:I
    const/16 v1, 16
  .line 833
    iput v1, v0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v1
  :L25
    const/4 v6, 0
    return v6
  :L26
    const/4 v6, 0
    const-wide/16 v16, 0
    if-ne v9, v15, :L27
    goto :L35
  :L27
    return v6
  :L28
    const/4 v4, 6
    const/4 v6, 0
    const-wide/16 v16, 0
    if-nez v9, :L29
    move v9, v7
    move v13, v9
    goto :L36
  :L29
    if-ne v9, v5, :L30
    goto :L35
  :L30
    return v6
  :L31
    const/4 v6, 0
    const-wide/16 v16, 0
    if-eq v9, v15, :L33
    const/4 v4, 4
    if-ne v9, v4, :L32
    goto :L33
  :L32
    return v6
  :L33
    move v9, v5
    goto :L36
  :L34
    const/4 v4, 6
    const/4 v6, 0
    const-wide/16 v16, 0
    if-ne v9, v5, :L37
  :L35
    move v9, v4
  :L36
    add-int/lit8 v8, v8, 1
    goto/16 :L0
  :L37
    return v6
.end method

.method private push(I)V
  .registers 5
  .line 1412
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->stack:[I
    array-length v2, v1
    if-ne v0, v2, :L0
    mul-int/lit8 v0, v0, 2
  .line 1414
    invoke-static { v1, v0 }, Ljava/util/Arrays;->copyOf([II)[I
    move-result-object v1
    iput-object v1, p0, Lcom/google/gson/stream/JsonReader;->stack:[I
  .line 1415
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    invoke-static { v1, v0 }, Ljava/util/Arrays;->copyOf([II)[I
    move-result-object v1
    iput-object v1, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
  .line 1416
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->pathNames:[Ljava/lang/String;
    invoke-static { v1, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/String;
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->pathNames:[Ljava/lang/String;
  :L0
  .line 1418
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->stack:[I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v2, v1, 1
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    aput p1, v0, v1
    return-void
.end method

.method private readEscapeCharacter()C
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 8
  .line 1683
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    const-string v2, "Unterminated escape sequence"
    const/4 v3, 1
    if-ne v0, v1, :L1
    invoke-direct { p0, v3 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 1684
    invoke-direct { p0, v2 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
  :L1
  .line 1687
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/lit8 v4, v1, 1
    iput v4, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    aget-char v0, v0, v1
    const/16 v4, 10
    if-eq v0, v4, :L17
    const/16 v3, 34
    if-eq v0, v3, :L19
    const/16 v3, 39
    if-eq v0, v3, :L18
    const/16 v3, 47
    if-eq v0, v3, :L19
    const/16 v3, 92
    if-eq v0, v3, :L19
    const/16 v3, 98
    if-eq v0, v3, :L16
    const/16 v3, 102
    if-eq v0, v3, :L15
    const/16 v5, 110
    if-eq v0, v5, :L14
    const/16 v4, 114
    if-eq v0, v4, :L13
    const/16 v4, 116
    if-eq v0, v4, :L12
    const/16 v4, 117
    if-ne v0, v4, :L11
    add-int/lit8 v1, v1, 5
  .line 1690
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    const/4 v4, 4
    if-le v1, v0, :L3
    invoke-direct { p0, v4 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v0
    if-eqz v0, :L2
    goto :L3
  :L2
  .line 1691
    invoke-direct { p0, v2 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
  :L3
  .line 1695
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/lit8 v1, v0, 4
    const/4 v2, 0
  :L4
    if-ge v0, v1, :L10
  .line 1696
    iget-object v5, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    aget-char v5, v5, v0
    shl-int/lit8 v2, v2, 4
    const/16 v6, 48
    if-lt v5, v6, :L6
    const/16 v6, 57
    if-gt v5, v6, :L6
    add-int/lit8 v5, v5, -48
  :L5
    add-int/2addr v2, v5
    goto :L8
  :L6
    const/16 v6, 97
    if-lt v5, v6, :L7
    if-gt v5, v3, :L7
    add-int/lit8 v5, v5, -87
    goto :L5
  :L7
    const/16 v6, 65
    if-lt v5, v6, :L9
    const/16 v6, 70
    if-gt v5, v6, :L9
    add-int/lit8 v5, v5, -55
    goto :L5
  :L8
    add-int/lit8 v0, v0, 1
    goto :L4
  :L9
  .line 1705
    new-instance v0, Ljava/lang/String;
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    invoke-direct { v0, v1, v2, v4 }, Ljava/lang/String;-><init>([CII)V
    const-string v1, "Malformed Unicode escape \\u"
    invoke-virtual { v1, v0 }, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
  :L10
  .line 1708
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v0, v4
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    int-to-char v0, v2
    return v0
  :L11
  .line 1744
    const-string v0, "Invalid escape sequence"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
  :L12
    const/16 v0, 9
    return v0
  :L13
    const/16 v0, 13
    return v0
  :L14
    return v4
  :L15
    const/16 v0, 12
    return v0
  :L16
    const/16 v0, 8
    return v0
  :L17
  .line 1727
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->strictness:Lcom/google/gson/Strictness;
    sget-object v2, Lcom/google/gson/Strictness;->STRICT:Lcom/google/gson/Strictness;
    if-eq v1, v2, :L21
  .line 1730
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
    add-int/2addr v1, v3
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
  .line 1731
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->lineStart:I
  :L18
  .line 1735
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->strictness:Lcom/google/gson/Strictness;
    sget-object v2, Lcom/google/gson/Strictness;->STRICT:Lcom/google/gson/Strictness;
    if-eq v1, v2, :L20
  :L19
    return v0
  :L20
  .line 1736
    const-string v0, "Invalid escaped character \"'\" in strict mode"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
  :L21
  .line 1728
    const-string v0, "Cannot escape a newline character in strict mode"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
.end method

.method private skipQuotedValue(C)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 8
  .line 1187
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
  :L0
  .line 1189
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1190
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->limit:I
  :L1
    const/4 v3, 1
    if-ge v1, v2, :L5
    add-int/lit8 v4, v1, 1
  .line 1193
    aget-char v1, v0, v1
    if-ne v1, p1, :L2
  .line 1195
    iput v4, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    return-void
  :L2
    const/16 v5, 92
    if-ne v1, v5, :L3
  .line 1198
    iput v4, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1199
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->readEscapeCharacter()C
  .line 1200
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1201
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    goto :L1
  :L3
    const/16 v5, 10
    if-ne v1, v5, :L4
  .line 1203
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
    add-int/2addr v1, v3
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
  .line 1204
    iput v4, p0, Lcom/google/gson/stream/JsonReader;->lineStart:I
  :L4
    move v1, v4
    goto :L1
  :L5
  .line 1207
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 1208
    invoke-direct { p0, v3 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v1
    if-eqz v1, :L6
    goto :L0
  :L6
  .line 1209
    const-string p1, "Unterminated string"
    invoke-direct { p0, p1 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object p1
    throw p1
.end method

.method private skipTo(Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 8
  .line 1576
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
  :L0
  .line 1578
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v1, v0
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    const/4 v3, 0
    if-le v1, v2, :L2
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v1
    if-eqz v1, :L1
    goto :L2
  :L1
    return v3
  :L2
  .line 1579
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    aget-char v1, v1, v2
    const/16 v4, 10
    const/4 v5, 1
    if-ne v1, v4, :L3
  .line 1580
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
    add-int/2addr v1, v5
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
    add-int/lit8 v2, v2, 1
  .line 1581
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->lineStart:I
    goto :L4
  :L3
    if-ge v3, v0, :L6
  .line 1585
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v2, v3
    aget-char v1, v1, v2
    invoke-virtual { p1, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v2
    if-eq v1, v2, :L5
  :L4
  .line 1578
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v1, v5
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    goto :L0
  :L5
    add-int/lit8 v3, v3, 1
    goto :L3
  :L6
    return v5
.end method

.method private skipToEndOfLine()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  :L0
  .line 1560
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    const/4 v2, 1
    if-lt v0, v1, :L1
    invoke-direct { p0, v2 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v0
    if-eqz v0, :L3
  :L1
  .line 1561
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/lit8 v3, v1, 1
    iput v3, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    aget-char v0, v0, v1
    const/16 v1, 10
    if-ne v0, v1, :L2
  .line 1563
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
    add-int/2addr v0, v2
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
  .line 1564
    iput v3, p0, Lcom/google/gson/stream/JsonReader;->lineStart:I
    goto :L3
  :L2
    const/16 v1, 13
    if-ne v0, v1, :L0
  :L3
    return-void
.end method

.method private skipUnquotedValue()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  :L0
    const/4 v0, 0
  :L1
  .line 1216
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int v2, v1, v0
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    if-ge v2, v3, :L4
  .line 1217
    iget-object v2, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    add-int/2addr v1, v0
    aget-char v1, v2, v1
    const/16 v2, 9
    if-eq v1, v2, :L3
    const/16 v2, 10
    if-eq v1, v2, :L3
    const/16 v2, 12
    if-eq v1, v2, :L3
    const/16 v2, 13
    if-eq v1, v2, :L3
    const/16 v2, 32
    if-eq v1, v2, :L3
    const/16 v2, 35
    if-eq v1, v2, :L2
    const/16 v2, 44
    if-eq v1, v2, :L3
    const/16 v2, 47
    if-eq v1, v2, :L2
    const/16 v2, 61
    if-eq v1, v2, :L2
    const/16 v2, 123
    if-eq v1, v2, :L3
    const/16 v2, 125
    if-eq v1, v2, :L3
    const/16 v2, 58
    if-eq v1, v2, :L3
    const/16 v2, 59
    if-eq v1, v2, :L2
    packed-switch v1, :L5
    add-int/lit8 v0, v0, 1
    goto :L1
  :L2
  .line 1223
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
  :L3
  .line 1235
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    add-int/2addr v1, v0
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    return-void
  :L4
    add-int/2addr v1, v0
  .line 1241
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    const/4 v0, 1
  .line 1242
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v0
    if-nez v0, :L0
    return-void
  :L5
  .packed-switch 91
    :L3
    :L2
    :L3
  .end packed-switch
.end method

.method private syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/gson/stream/MalformedJsonException;
    }
  .end annotation
  .registers 4
  .line 1753
    new-instance v0, Lcom/google/gson/stream/MalformedJsonException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 1754
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->locationString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "\nSee "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "malformed-json"
    invoke-static { v1 }, Lcom/google/gson/internal/TroubleshootingGuide;->createUrl(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Lcom/google/gson/stream/MalformedJsonException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private unexpectedTokenError(Ljava/lang/String;)Ljava/lang/IllegalStateException;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 1758
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
  .line 1760
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L0
    const-string v0, "adapter-not-null-safe"
    goto :L1
  :L0
    const-string v0, "unexpected-json-structure"
  :L1
  .line 1761
    new-instance v1, Ljava/lang/IllegalStateException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Expected "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v2, " but was "
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 1765
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 1766
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->locationString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v2, "\nSee "
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 1768
    invoke-static { v0 }, Lcom/google/gson/internal/TroubleshootingGuide;->createUrl(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v1, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    return-object v1
.end method

.method public beginArray()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 421
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L0
  .line 423
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L0
    const/4 v1, 3
    if-ne v0, v1, :L1
    const/4 v0, 1
  .line 426
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->push(I)V
  .line 427
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    sub-int/2addr v2, v0
    const/4 v0, 0
    aput v0, v1, v2
  .line 428
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return-void
  :L1
  .line 430
    const-string v0, "BEGIN_ARRAY"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->unexpectedTokenError(Ljava/lang/String;)Ljava/lang/IllegalStateException;
    move-result-object v0
    throw v0
.end method

.method public beginObject()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 461
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L0
  .line 463
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L0
    const/4 v1, 1
    if-ne v0, v1, :L1
    const/4 v0, 3
  .line 466
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->push(I)V
    const/4 v0, 0
  .line 467
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return-void
  :L1
  .line 469
    const-string v0, "BEGIN_OBJECT"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->unexpectedTokenError(Ljava/lang/String;)Ljava/lang/IllegalStateException;
    move-result-object v0
    throw v0
.end method

.method public close()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 1312
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 1313
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->stack:[I
    const/16 v2, 8
    aput v2, v1, v0
    const/4 v0, 1
  .line 1314
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
  .line 1315
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->in:Ljava/io/Reader;
    invoke-virtual { v0 }, Ljava/io/Reader;->close()V
    return-void
.end method

.method doPeek()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 16
  .line 545
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->stack:[I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v2, v1, -1
    aget v2, v0, v2
    const/16 v3, 8
    const/16 v4, 39
    const/16 v5, 34
    const/16 v6, 93
    const/4 v7, 3
    const/4 v8, 7
    const/16 v9, 59
    const/16 v10, 44
    const/4 v11, 4
    const/4 v12, 2
    const/4 v13, 1
    if-ne v2, v13, :L0
    sub-int/2addr v1, v13
  .line 547
    aput v12, v0, v1
    goto/16 :L12
  :L0
    if-ne v2, v12, :L3
  .line 550
    invoke-direct { p0, v13 }, Lcom/google/gson/stream/JsonReader;->nextNonWhitespace(Z)I
    move-result v0
    if-eq v0, v10, :L12
    if-eq v0, v9, :L2
    if-ne v0, v6, :L1
  .line 553
    iput v11, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v11
  :L1
  .line 559
    const-string v0, "Unterminated array"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
  :L2
  .line 555
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
    goto/16 :L12
  :L3
    const/4 v14, 5
    if-eq v2, v7, :L25
    if-ne v2, v14, :L4
    goto/16 :L25
  :L4
    if-ne v2, v11, :L7
    sub-int/2addr v1, v13
  .line 600
    aput v14, v0, v1
  .line 602
    invoke-direct { p0, v13 }, Lcom/google/gson/stream/JsonReader;->nextNonWhitespace(Z)I
    move-result v0
    const/16 v1, 58
    if-eq v0, v1, :L12
    const/16 v1, 61
    if-ne v0, v1, :L6
  .line 607
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
  .line 608
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->limit:I
    if-lt v0, v1, :L5
    invoke-direct { p0, v13 }, Lcom/google/gson/stream/JsonReader;->fillBuffer(I)Z
    move-result v0
    if-eqz v0, :L12
  :L5
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    aget-char v0, v0, v1
    const/16 v14, 62
    if-ne v0, v14, :L12
    add-int/2addr v1, v13
  .line 609
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    goto :L12
  :L6
  .line 613
    const-string v0, "Expected ':'"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
  :L7
    const/4 v0, 6
    if-ne v2, v0, :L9
  .line 616
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->strictness:Lcom/google/gson/Strictness;
    sget-object v1, Lcom/google/gson/Strictness;->LENIENT:Lcom/google/gson/Strictness;
    if-ne v0, v1, :L8
  .line 617
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->consumeNonExecutePrefix()V
  :L8
  .line 619
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->stack:[I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    sub-int/2addr v1, v13
    aput v8, v0, v1
    goto :L12
  :L9
    if-ne v2, v8, :L11
    const/4 v0, 0
  .line 621
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->nextNonWhitespace(Z)I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L10
    const/16 v0, 17
  .line 623
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v0
  :L10
  .line 625
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
  .line 626
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    sub-int/2addr v0, v13
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    goto :L12
  :L11
    if-eq v2, v3, :L24
  :L12
  .line 632
    invoke-direct { p0, v13 }, Lcom/google/gson/stream/JsonReader;->nextNonWhitespace(Z)I
    move-result v0
    if-eq v0, v5, :L23
    if-eq v0, v4, :L22
    if-eq v0, v10, :L19
    if-eq v0, v9, :L19
    const/16 v1, 91
    if-eq v0, v1, :L18
    if-eq v0, v6, :L17
    const/16 v1, 123
    if-eq v0, v1, :L16
  .line 659
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    sub-int/2addr v0, v13
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 662
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->peekKeyword()I
    move-result v0
    if-eqz v0, :L13
    return v0
  :L13
  .line 667
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->peekNumber()I
    move-result v0
    if-eqz v0, :L14
    return v0
  :L14
  .line 672
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    aget-char v0, v0, v1
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->isLiteral(C)Z
    move-result v0
    if-eqz v0, :L15
  .line 676
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
    const/16 v0, 10
  .line 677
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v0
  :L15
  .line 673
    const-string v0, "Expected value"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
  :L16
  .line 657
    iput v13, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v13
  :L17
    if-ne v2, v13, :L19
  .line 636
    iput v11, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v11
  :L18
  .line 655
    iput v7, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v7
  :L19
    if-eq v2, v13, :L21
    if-ne v2, v12, :L20
    goto :L21
  :L20
  .line 647
    const-string v0, "Unexpected value"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
  :L21
  .line 643
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
  .line 644
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    sub-int/2addr v0, v13
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  .line 645
    iput v8, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v8
  :L22
  .line 650
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
  .line 651
    iput v3, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v3
  :L23
    const/16 v0, 9
  .line 653
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v0
  :L24
  .line 629
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "JsonReader is closed"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L25
    sub-int/2addr v1, v13
  .line 562
    aput v11, v0, v1
    const/16 v0, 125
    if-ne v2, v14, :L28
  .line 565
    invoke-direct { p0, v13 }, Lcom/google/gson/stream/JsonReader;->nextNonWhitespace(Z)I
    move-result v1
    if-eq v1, v10, :L28
    if-eq v1, v9, :L27
    if-ne v1, v0, :L26
  .line 568
    iput v12, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v12
  :L26
  .line 574
    const-string v0, "Unterminated object"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
  :L27
  .line 570
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
  :L28
  .line 577
    invoke-direct { p0, v13 }, Lcom/google/gson/stream/JsonReader;->nextNonWhitespace(Z)I
    move-result v1
    if-eq v1, v5, :L33
    if-eq v1, v4, :L32
  .line 578
    const-string v3, "Expected name"
    if-eq v1, v0, :L30
  .line 591
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
  .line 592
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    sub-int/2addr v0, v13
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    int-to-char v0, v1
  .line 593
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->isLiteral(C)Z
    move-result v0
    if-eqz v0, :L29
    const/16 v0, 14
  .line 594
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v0
  :L29
  .line 596
    invoke-direct { p0, v3 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
  :L30
    if-eq v2, v14, :L31
  .line 586
    iput v12, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v12
  :L31
  .line 588
    invoke-direct { p0, v3 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
  :L32
  .line 582
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->checkLenient()V
    const/16 v0, 12
  .line 583
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v0
  :L33
    const/16 v0, 13
  .line 580
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return v0
.end method

.method public endArray()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 441
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L0
  .line 443
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L0
    const/4 v1, 4
    if-ne v0, v1, :L1
  .line 446
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v1, v0, -1
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
  .line 447
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    add-int/lit8 v0, v0, -2
    aget v2, v1, v0
    add-int/lit8 v2, v2, 1
    aput v2, v1, v0
    const/4 v0, 0
  .line 448
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return-void
  :L1
  .line 450
    const-string v0, "END_ARRAY"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->unexpectedTokenError(Ljava/lang/String;)Ljava/lang/IllegalStateException;
    move-result-object v0
    throw v0
.end method

.method public endObject()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 480
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L0
  .line 482
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L0
    const/4 v1, 2
    if-ne v0, v1, :L1
  .line 485
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v2, v0, -1
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
  .line 486
    iget-object v3, p0, Lcom/google/gson/stream/JsonReader;->pathNames:[Ljava/lang/String;
    const/4 v4, 0
    aput-object v4, v3, v2
  .line 487
    iget-object v2, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    sub-int/2addr v0, v1
    aget v1, v2, v0
    add-int/lit8 v1, v1, 1
    aput v1, v2, v0
    const/4 v0, 0
  .line 488
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    return-void
  :L1
  .line 490
    const-string v0, "END_OBJECT"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->unexpectedTokenError(Ljava/lang/String;)Ljava/lang/IllegalStateException;
    move-result-object v0
    throw v0
.end method

.method public getPath()Ljava/lang/String;
  .registers 2
    const/4 v0, 0
  .line 1653
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->getPath(Z)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getPreviousPath()Ljava/lang/String;
  .registers 2
    const/4 v0, 1
  .line 1671
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->getPath(Z)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public final getStrictness()Lcom/google/gson/Strictness;
  .registers 2
  .line 411
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->strictness:Lcom/google/gson/Strictness;
    return-object v0
.end method

.method public hasNext()Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 496
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L0
  .line 498
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L0
    const/4 v1, 2
    if-eq v0, v1, :L1
    const/4 v1, 4
    if-eq v0, v1, :L1
    const/16 v1, 17
    if-eq v0, v1, :L1
    const/4 v0, 1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    return v0
.end method

.method public final isLenient()Z
  .registers 3
  .line 342
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->strictness:Lcom/google/gson/Strictness;
    sget-object v1, Lcom/google/gson/Strictness;->LENIENT:Lcom/google/gson/Strictness;
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method locationString()Ljava/lang/String;
  .registers 5
  .line 1600
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->lineNumber:I
    add-int/lit8 v0, v0, 1
  .line 1601
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->lineStart:I
    sub-int/2addr v1, v2
    add-int/lit8 v1, v1, 1
  .line 1602
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, " at line "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " column "
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " path "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->getPath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public nextBoolean()Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 930
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L0
  .line 932
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L0
    const/4 v1, 5
    const/4 v2, 0
    const/4 v3, 1
    if-ne v0, v1, :L1
  .line 935
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 936
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    sub-int/2addr v1, v3
    aget v2, v0, v1
    add-int/2addr v2, v3
    aput v2, v0, v1
    return v3
  :L1
    const/4 v1, 6
    if-ne v0, v1, :L2
  .line 939
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 940
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    sub-int/2addr v1, v3
    aget v4, v0, v1
    add-int/2addr v4, v3
    aput v4, v0, v1
    return v2
  :L2
  .line 943
    const-string v0, "a boolean"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->unexpectedTokenError(Ljava/lang/String;)Ljava/lang/IllegalStateException;
    move-result-object v0
    throw v0
.end method

.method public nextDouble()D
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
  .line 975
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L0
  .line 977
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L0
    const/16 v1, 15
    const/4 v2, 0
    if-ne v0, v1, :L1
  .line 981
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 982
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v1, v1, -1
    aget v2, v0, v1
    add-int/lit8 v2, v2, 1
    aput v2, v0, v1
  .line 983
    iget-wide v0, p0, Lcom/google/gson/stream/JsonReader;->peekedLong:J
    long-to-double v0, v0
    return-wide v0
  :L1
    const/16 v1, 16
    const/16 v3, 11
    if-ne v0, v1, :L2
  .line 987
    new-instance v0, Ljava/lang/String;
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v4, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iget v5, p0, Lcom/google/gson/stream/JsonReader;->peekedNumberLength:I
    invoke-direct { v0, v1, v4, v5 }, Ljava/lang/String;-><init>([CII)V
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
  .line 988
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->peekedNumberLength:I
    add-int/2addr v0, v1
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    goto :L9
  :L2
    const/16 v1, 8
    if-eq v0, v1, :L6
    const/16 v4, 9
    if-ne v0, v4, :L3
    goto :L6
  :L3
    const/16 v1, 10
    if-ne v0, v1, :L4
  .line 992
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->nextUnquotedValue()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
    goto :L9
  :L4
    if-ne v0, v3, :L5
    goto :L9
  :L5
  .line 994
    const-string v0, "a double"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->unexpectedTokenError(Ljava/lang/String;)Ljava/lang/IllegalStateException;
    move-result-object v0
    throw v0
  :L6
    if-ne v0, v1, :L7
    const/16 v0, 39
    goto :L8
  :L7
    const/16 v0, 34
  :L8
  .line 990
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->nextQuotedValue(C)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
  :L9
  .line 997
    iput v3, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 998
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v0
  .line 999
    iget-object v3, p0, Lcom/google/gson/stream/JsonReader;->strictness:Lcom/google/gson/Strictness;
    sget-object v4, Lcom/google/gson/Strictness;->LENIENT:Lcom/google/gson/Strictness;
    if-eq v3, v4, :L11
    invoke-static { v0, v1 }, Ljava/lang/Double;->isNaN(D)Z
    move-result v3
    if-nez v3, :L10
    invoke-static { v0, v1 }, Ljava/lang/Double;->isInfinite(D)Z
    move-result v3
    if-nez v3, :L10
    goto :L11
  :L10
  .line 1000
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "JSON forbids NaN and infinities: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0, v1 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->syntaxError(Ljava/lang/String;)Lcom/google/gson/stream/MalformedJsonException;
    move-result-object v0
    throw v0
  :L11
    const/4 v3, 0
  .line 1002
    iput-object v3, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
  .line 1003
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 1004
    iget-object v2, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v3, v3, -1
    aget v4, v2, v3
    add-int/lit8 v4, v4, 1
    aput v4, v2, v3
    return-wide v0
.end method

.method public nextInt()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/lang/NumberFormatException; { :L9 .. :L10 } :L11
  .registers 8
  .line 1255
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L0
  .line 1257
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L0
    const/16 v1, 15
  .line 1261
    const-string v2, "Expected an int but was "
    const/4 v3, 0
    if-ne v0, v1, :L2
  .line 1262
    iget-wide v0, p0, Lcom/google/gson/stream/JsonReader;->peekedLong:J
    long-to-int v4, v0
    int-to-long v5, v4
    cmp-long v0, v0, v5
    if-nez v0, :L1
  .line 1266
    iput v3, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 1267
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v1, v1, -1
    aget v2, v0, v1
    add-int/lit8 v2, v2, 1
    aput v2, v0, v1
    return v4
  :L1
  .line 1264
    new-instance v0, Ljava/lang/NumberFormatException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-wide v2, p0, Lcom/google/gson/stream/JsonReader;->peekedLong:J
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->locationString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
    const/16 v1, 16
    if-ne v0, v1, :L3
  .line 1272
    new-instance v0, Ljava/lang/String;
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v4, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iget v5, p0, Lcom/google/gson/stream/JsonReader;->peekedNumberLength:I
    invoke-direct { v0, v1, v4, v5 }, Ljava/lang/String;-><init>([CII)V
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
  .line 1273
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->peekedNumberLength:I
    add-int/2addr v0, v1
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    goto :L11
  :L3
    const/16 v1, 10
    const/16 v4, 8
    if-eq v0, v4, :L5
    const/16 v5, 9
    if-eq v0, v5, :L5
    if-ne v0, v1, :L4
    goto :L5
  :L4
  .line 1289
    const-string v0, "an int"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->unexpectedTokenError(Ljava/lang/String;)Ljava/lang/IllegalStateException;
    move-result-object v0
    throw v0
  :L5
    if-ne v0, v1, :L6
  .line 1276
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->nextUnquotedValue()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
    goto :L9
  :L6
    if-ne v0, v4, :L7
    const/16 v0, 39
    goto :L8
  :L7
    const/16 v0, 34
  :L8
  .line 1278
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->nextQuotedValue(C)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
  :L9
  .line 1281
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  .line 1282
    iput v3, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 1283
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v4, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v4, v4, -1
    aget v5, v1, v4
    add-int/lit8 v5, v5, 1
    aput v5, v1, v4
  :L10
    return v0
  :L11
    const/16 v0, 11
  .line 1292
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 1293
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v0
    double-to-int v4, v0
    int-to-double v5, v4
    cmpl-double v0, v5, v0
    if-nez v0, :L12
    const/4 v0, 0
  .line 1298
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
  .line 1299
    iput v3, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 1300
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v1, v1, -1
    aget v2, v0, v1
    add-int/lit8 v2, v2, 1
    aput v2, v0, v1
    return v4
  :L12
  .line 1296
    new-instance v0, Ljava/lang/NumberFormatException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->locationString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public nextLong()J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/lang/NumberFormatException; { :L8 .. :L9 } :L10
  .registers 8
  .line 1018
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L0
  .line 1020
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L0
    const/16 v1, 15
    const/4 v2, 0
    if-ne v0, v1, :L1
  .line 1024
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 1025
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v1, v1, -1
    aget v2, v0, v1
    add-int/lit8 v2, v2, 1
    aput v2, v0, v1
  .line 1026
    iget-wide v0, p0, Lcom/google/gson/stream/JsonReader;->peekedLong:J
    return-wide v0
  :L1
    const/16 v1, 16
    if-ne v0, v1, :L2
  .line 1030
    new-instance v0, Ljava/lang/String;
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iget v4, p0, Lcom/google/gson/stream/JsonReader;->peekedNumberLength:I
    invoke-direct { v0, v1, v3, v4 }, Ljava/lang/String;-><init>([CII)V
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
  .line 1031
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->peekedNumberLength:I
    add-int/2addr v0, v1
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    goto :L10
  :L2
    const/16 v1, 10
    const/16 v3, 8
    if-eq v0, v3, :L4
    const/16 v4, 9
    if-eq v0, v4, :L4
    if-ne v0, v1, :L3
    goto :L4
  :L3
  .line 1047
    const-string v0, "a long"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->unexpectedTokenError(Ljava/lang/String;)Ljava/lang/IllegalStateException;
    move-result-object v0
    throw v0
  :L4
    if-ne v0, v1, :L5
  .line 1034
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->nextUnquotedValue()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
    goto :L8
  :L5
    if-ne v0, v3, :L6
    const/16 v0, 39
    goto :L7
  :L6
    const/16 v0, 34
  :L7
  .line 1036
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->nextQuotedValue(C)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
  :L8
  .line 1039
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v0
  .line 1040
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 1041
    iget-object v3, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v4, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v4, v4, -1
    aget v5, v3, v4
    add-int/lit8 v5, v5, 1
    aput v5, v3, v4
  :L9
    return-wide v0
  :L10
    const/16 v0, 11
  .line 1050
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 1051
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v0
    double-to-long v3, v0
    long-to-double v5, v3
    cmpl-double v0, v5, v0
    if-nez v0, :L11
    const/4 v0, 0
  .line 1056
    iput-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
  .line 1057
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 1058
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v1, v1, -1
    aget v2, v0, v1
    add-int/lit8 v2, v2, 1
    aput v2, v0, v1
    return-wide v3
  :L11
  .line 1054
    new-instance v0, Ljava/lang/NumberFormatException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Expected a long but was "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->locationString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/NumberFormatException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public nextName()Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 871
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L0
  .line 873
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L0
    const/16 v1, 14
    if-ne v0, v1, :L1
  .line 877
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->nextUnquotedValue()Ljava/lang/String;
    move-result-object v0
    goto :L3
  :L1
    const/16 v1, 12
    if-ne v0, v1, :L2
    const/16 v0, 39
  .line 879
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->nextQuotedValue(C)Ljava/lang/String;
    move-result-object v0
    goto :L3
  :L2
    const/16 v1, 13
    if-ne v0, v1, :L4
    const/16 v0, 34
  .line 881
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->nextQuotedValue(C)Ljava/lang/String;
    move-result-object v0
  :L3
    const/4 v1, 0
  .line 885
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 886
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->pathNames:[Ljava/lang/String;
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v2, v2, -1
    aput-object v0, v1, v2
    return-object v0
  :L4
  .line 883
    const-string v0, "a name"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->unexpectedTokenError(Ljava/lang/String;)Ljava/lang/IllegalStateException;
    move-result-object v0
    throw v0
.end method

.method public nextNull()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 952
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L0
  .line 954
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L0
    const/4 v1, 7
    if-ne v0, v1, :L1
    const/4 v0, 0
  .line 957
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 958
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v1, v1, -1
    aget v2, v0, v1
    add-int/lit8 v2, v2, 1
    aput v2, v0, v1
    return-void
  :L1
  .line 960
    const-string v0, "null"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->unexpectedTokenError(Ljava/lang/String;)Ljava/lang/IllegalStateException;
    move-result-object v0
    throw v0
.end method

.method public nextString()Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 897
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L0
  .line 899
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L0
    const/16 v1, 10
    if-ne v0, v1, :L1
  .line 903
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->nextUnquotedValue()Ljava/lang/String;
    move-result-object v0
    goto :L6
  :L1
    const/16 v1, 8
    if-ne v0, v1, :L2
    const/16 v0, 39
  .line 905
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->nextQuotedValue(C)Ljava/lang/String;
    move-result-object v0
    goto :L6
  :L2
    const/16 v1, 9
    if-ne v0, v1, :L3
    const/16 v0, 34
  .line 907
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->nextQuotedValue(C)Ljava/lang/String;
    move-result-object v0
    goto :L6
  :L3
    const/16 v1, 11
    if-ne v0, v1, :L4
  .line 909
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
    const/4 v1, 0
  .line 910
    iput-object v1, p0, Lcom/google/gson/stream/JsonReader;->peekedString:Ljava/lang/String;
    goto :L6
  :L4
    const/16 v1, 15
    if-ne v0, v1, :L5
  .line 912
    iget-wide v0, p0, Lcom/google/gson/stream/JsonReader;->peekedLong:J
    invoke-static { v0, v1 }, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v0
    goto :L6
  :L5
    const/16 v1, 16
    if-ne v0, v1, :L7
  .line 914
    new-instance v0, Ljava/lang/String;
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->buffer:[C
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->peekedNumberLength:I
    invoke-direct { v0, v1, v2, v3 }, Ljava/lang/String;-><init>([CII)V
  .line 915
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->peekedNumberLength:I
    add-int/2addr v1, v2
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->pos:I
  :L6
    const/4 v1, 0
  .line 919
    iput v1, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
  .line 920
    iget-object v1, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    add-int/lit8 v2, v2, -1
    aget v3, v1, v2
    add-int/lit8 v3, v3, 1
    aput v3, v1, v2
    return-object v0
  :L7
  .line 917
    const-string v0, "a string"
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;->unexpectedTokenError(Ljava/lang/String;)Ljava/lang/IllegalStateException;
    move-result-object v0
    throw v0
.end method

.method public peek()Lcom/google/gson/stream/JsonToken;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 505
    iget v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L0
  .line 507
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L0
    packed-switch v0, :L11
  .line 539
    new-instance v0, Ljava/lang/AssertionError;
    invoke-direct { v0 }, Ljava/lang/AssertionError;-><init>()V
    throw v0
  :L1
  .line 537
    sget-object v0, Lcom/google/gson/stream/JsonToken;->END_DOCUMENT:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L2
  .line 535
    sget-object v0, Lcom/google/gson/stream/JsonToken;->NUMBER:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L3
  .line 522
    sget-object v0, Lcom/google/gson/stream/JsonToken;->NAME:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L4
  .line 532
    sget-object v0, Lcom/google/gson/stream/JsonToken;->STRING:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L5
  .line 527
    sget-object v0, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L6
  .line 525
    sget-object v0, Lcom/google/gson/stream/JsonToken;->BOOLEAN:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L7
  .line 518
    sget-object v0, Lcom/google/gson/stream/JsonToken;->END_ARRAY:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L8
  .line 516
    sget-object v0, Lcom/google/gson/stream/JsonToken;->BEGIN_ARRAY:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L9
  .line 514
    sget-object v0, Lcom/google/gson/stream/JsonToken;->END_OBJECT:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L10
  .line 512
    sget-object v0, Lcom/google/gson/stream/JsonToken;->BEGIN_OBJECT:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L11
  .packed-switch 1
    :L10
    :L9
    :L8
    :L7
    :L6
    :L6
    :L5
    :L4
    :L4
    :L4
    :L4
    :L3
    :L3
    :L3
    :L2
    :L2
    :L1
  .end packed-switch
.end method

.method public final setLenient(Z)V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
    if-eqz p1, :L0
  .line 333
    sget-object p1, Lcom/google/gson/Strictness;->LENIENT:Lcom/google/gson/Strictness;
    goto :L1
  :L0
    sget-object p1, Lcom/google/gson/Strictness;->LEGACY_STRICT:Lcom/google/gson/Strictness;
  :L1
    invoke-virtual { p0, p1 }, Lcom/google/gson/stream/JsonReader;->setStrictness(Lcom/google/gson/Strictness;)V
    return-void
.end method

.method public final setStrictness(Lcom/google/gson/Strictness;)V
  .registers 2
  .line 400
    invoke-static { p1 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
  .line 401
    iput-object p1, p0, Lcom/google/gson/stream/JsonReader;->strictness:Lcom/google/gson/Strictness;
    return-void
.end method

.method public skipValue()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 8
    const/4 v0, 0
    move v1, v0
  :L0
  .line 1337
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v2, :L1
  .line 1339
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v2
  :L1
    const/16 v3, 34
    const/16 v4, 39
  .line 1342
    const-string v5, "<skipped>"
    const/4 v6, 1
    packed-switch v2, :L19
  :L2
    goto :L18
  :L3
    return-void
  :L4
  .line 1396
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->peekedNumberLength:I
    add-int/2addr v2, v3
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->pos:I
    goto :L18
  :L5
  .line 1375
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->skipUnquotedValue()V
    if-nez v1, :L18
  .line 1378
    iget-object v2, p0, Lcom/google/gson/stream/JsonReader;->pathNames:[Ljava/lang/String;
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    sub-int/2addr v3, v6
    aput-object v5, v2, v3
    goto :L18
  :L6
  .line 1389
    invoke-direct { p0, v3 }, Lcom/google/gson/stream/JsonReader;->skipQuotedValue(C)V
    if-nez v1, :L18
  .line 1392
    iget-object v2, p0, Lcom/google/gson/stream/JsonReader;->pathNames:[Ljava/lang/String;
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    sub-int/2addr v3, v6
    aput-object v5, v2, v3
    goto :L18
  :L7
  .line 1382
    invoke-direct { p0, v4 }, Lcom/google/gson/stream/JsonReader;->skipQuotedValue(C)V
    if-nez v1, :L18
  .line 1385
    iget-object v2, p0, Lcom/google/gson/stream/JsonReader;->pathNames:[Ljava/lang/String;
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    sub-int/2addr v3, v6
    aput-object v5, v2, v3
    goto :L18
  :L8
  .line 1366
    invoke-direct { p0 }, Lcom/google/gson/stream/JsonReader;->skipUnquotedValue()V
    goto :L18
  :L9
  .line 1372
    invoke-direct { p0, v3 }, Lcom/google/gson/stream/JsonReader;->skipQuotedValue(C)V
    goto :L18
  :L10
  .line 1369
    invoke-direct { p0, v4 }, Lcom/google/gson/stream/JsonReader;->skipQuotedValue(C)V
    goto :L18
  :L11
  .line 1352
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    sub-int/2addr v2, v6
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
  :L12
    add-int/lit8 v1, v1, -1
    goto :L18
  :L13
  .line 1344
    invoke-direct { p0, v6 }, Lcom/google/gson/stream/JsonReader;->push(I)V
    goto :L17
  :L14
    if-nez v1, :L15
  .line 1360
    iget-object v2, p0, Lcom/google/gson/stream/JsonReader;->pathNames:[Ljava/lang/String;
    iget v3, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    sub-int/2addr v3, v6
    const/4 v4, 0
    aput-object v4, v2, v3
  :L15
  .line 1362
    iget v2, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    sub-int/2addr v2, v6
    iput v2, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    goto :L12
  :L16
    const/4 v2, 3
  .line 1348
    invoke-direct { p0, v2 }, Lcom/google/gson/stream/JsonReader;->push(I)V
  :L17
    add-int/lit8 v1, v1, 1
  :L18
  .line 1405
    iput v0, p0, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-gtz v1, :L0
  .line 1408
    iget-object v0, p0, Lcom/google/gson/stream/JsonReader;->pathIndices:[I
    iget v1, p0, Lcom/google/gson/stream/JsonReader;->stackSize:I
    sub-int/2addr v1, v6
    aget v2, v0, v1
    add-int/2addr v2, v6
    aput v2, v0, v1
    return-void
  :L19
  .packed-switch 1
    :L16
    :L14
    :L13
    :L11
    :L2
    :L2
    :L2
    :L10
    :L9
    :L8
    :L2
    :L7
    :L6
    :L5
    :L2
    :L4
    :L3
  .end packed-switch
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 1596
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->locationString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
