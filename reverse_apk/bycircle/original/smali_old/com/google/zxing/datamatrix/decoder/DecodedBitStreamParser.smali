.class final Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;
.super Ljava/lang/Object;
.source "DecodedBitStreamParser.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
  }
.end annotation

.field private final static C40_BASIC_SET_CHARS:[C

.field private final static C40_SHIFT2_SET_CHARS:[C

.field private final static TEXT_BASIC_SET_CHARS:[C

.field private final static TEXT_SHIFT2_SET_CHARS:[C

.field private final static TEXT_SHIFT3_SET_CHARS:[C

.method static constructor <clinit>()V
  .registers 2
    const/16 v0, 40
  .line 57
    new-array v1, v0, [C
    fill-array-data v1, :L0
    sput-object v1, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->C40_BASIC_SET_CHARS:[C
    const/16 v1, 27
  .line 63
    new-array v1, v1, [C
    fill-array-data v1, :L1
    sput-object v1, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->C40_SHIFT2_SET_CHARS:[C
  .line 72
    new-array v0, v0, [C
    fill-array-data v0, :L2
    sput-object v0, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->TEXT_BASIC_SET_CHARS:[C
  .line 79
    sput-object v1, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->TEXT_SHIFT2_SET_CHARS:[C
    const/16 v0, 32
  .line 81
    new-array v0, v0, [C
    fill-array-data v0, :L3
    sput-object v0, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->TEXT_SHIFT3_SET_CHARS:[C
    return-void
  :L0
  .array-data 2
    42t 0t
    42t 0t
    42t 0t
    32t 0t
    48t 0t
    49t 0t
    50t 0t
    51t 0t
    52t 0t
    53t 0t
    54t 0t
    55t 0t
    56t 0t
    57t 0t
    65t 0t
    66t 0t
    67t 0t
    68t 0t
    69t 0t
    70t 0t
    71t 0t
    72t 0t
    73t 0t
    74t 0t
    75t 0t
    76t 0t
    77t 0t
    78t 0t
    79t 0t
    80t 0t
    81t 0t
    82t 0t
    83t 0t
    84t 0t
    85t 0t
    86t 0t
    87t 0t
    88t 0t
    89t 0t
    90t 0t
  .end array-data
  :L1
  .array-data 2
    33t 0t
    34t 0t
    35t 0t
    36t 0t
    37t 0t
    38t 0t
    39t 0t
    40t 0t
    41t 0t
    42t 0t
    43t 0t
    44t 0t
    45t 0t
    46t 0t
    47t 0t
    58t 0t
    59t 0t
    60t 0t
    61t 0t
    62t 0t
    63t 0t
    64t 0t
    91t 0t
    92t 0t
    93t 0t
    94t 0t
    95t 0t
  .end array-data
  :L2
  .array-data 2
    42t 0t
    42t 0t
    42t 0t
    32t 0t
    48t 0t
    49t 0t
    50t 0t
    51t 0t
    52t 0t
    53t 0t
    54t 0t
    55t 0t
    56t 0t
    57t 0t
    97t 0t
    98t 0t
    99t 0t
    100t 0t
    101t 0t
    102t 0t
    103t 0t
    104t 0t
    105t 0t
    106t 0t
    107t 0t
    108t 0t
    109t 0t
    110t 0t
    111t 0t
    112t 0t
    113t 0t
    114t 0t
    115t 0t
    116t 0t
    117t 0t
    118t 0t
    119t 0t
    120t 0t
    121t 0t
    122t 0t
  .end array-data
  :L3
  .array-data 2
    96t 0t
    65t 0t
    66t 0t
    67t 0t
    68t 0t
    69t 0t
    70t 0t
    71t 0t
    72t 0t
    73t 0t
    74t 0t
    75t 0t
    76t 0t
    77t 0t
    78t 0t
    79t 0t
    80t 0t
    81t 0t
    82t 0t
    83t 0t
    84t 0t
    85t 0t
    86t 0t
    87t 0t
    88t 0t
    89t 0t
    90t 0t
    123t 0t
    124t 0t
    125t 0t
    126t 0t
    127t 0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .line 86
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static decode([B)Lcom/google/zxing/common/DecoderResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 14
  .line 90
    new-instance v0, Lcom/google/zxing/common/BitSource;
    invoke-direct { v0, p0 }, Lcom/google/zxing/common/BitSource;-><init>([B)V
  .line 91
    new-instance v1, Lcom/google/zxing/common/ECIStringBuilder;
    const/16 v2, 100
    invoke-direct { v1, v2 }, Lcom/google/zxing/common/ECIStringBuilder;-><init>(I)V
  .line 92
    new-instance v2, Ljava/lang/StringBuilder;
    const/4 v3, 0
  .line 143
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
  .line 92
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 93
    new-instance v5, Ljava/util/ArrayList;
    const/4 v6, 1
  .line 145
    invoke-static { v6 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v7
  .line 93
    invoke-direct { v5, v6 }, Ljava/util/ArrayList;-><init>(I)V
  .line 94
    sget-object v8, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->ASCII_ENCODE:Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
  .line 96
    new-instance v9, Ljava/util/HashSet;
    invoke-direct { v9 }, Ljava/util/HashSet;-><init>()V
  :L0
  .line 100
    sget-object v10, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->ASCII_ENCODE:Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    if-ne v8, v10, :L1
  .line 101
    invoke-static { v0, v1, v2, v9 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->decodeAsciiSegment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;Ljava/lang/StringBuilder;Ljava/util/Set;)Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    move-result-object v8
    goto :L9
  :L1
  .line 103
    sget-object v10, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$1;->$SwitchMap$com$google$zxing$datamatrix$decoder$DecodedBitStreamParser$Mode:[I
    invoke-virtual { v8 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->ordinal()I
    move-result v8
    aget v8, v10, v8
    packed-switch v8, :L23
  .line 124
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L2
  .line 120
    invoke-static { v0, v1 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->decodeECISegment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;)V
    move v3, v6
    goto :L8
  :L3
  .line 117
    invoke-static { v0, v1, v5 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->decodeBase256Segment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;Ljava/util/Collection;)V
    goto :L8
  :L4
  .line 114
    invoke-static { v0, v1 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->decodeEdifactSegment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;)V
    goto :L8
  :L5
  .line 111
    invoke-static { v0, v1 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->decodeAnsiX12Segment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;)V
    goto :L8
  :L6
  .line 108
    invoke-static { v0, v1, v9 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->decodeTextSegment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;Ljava/util/Set;)V
    goto :L8
  :L7
  .line 105
    invoke-static { v0, v1, v9 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->decodeC40Segment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;Ljava/util/Set;)V
  :L8
  .line 126
    sget-object v8, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->ASCII_ENCODE:Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
  :L9
  .line 128
    sget-object v10, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->PAD_ENCODE:Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    if-eq v8, v10, :L10
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v10
    if-gtz v10, :L0
  :L10
  .line 129
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-lez v0, :L11
  .line 130
    invoke-virtual { v1, v2 }, Lcom/google/zxing/common/ECIStringBuilder;->appendCharacters(Ljava/lang/StringBuilder;)V
  :L11
    const/4 v0, 5
    const/4 v2, 4
    if-eqz v3, :L16
  .line 135
    invoke-interface { v9, v4 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L15
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { v9, v3 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L12
    goto :L15
  :L12
  .line 137
    invoke-interface { v9, v7 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L14
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-interface { v9, v0 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L13
    goto :L14
  :L13
    move v12, v2
    goto :L21
  :L14
    const/4 v6, 6
    goto :L20
  :L15
    move v12, v0
    goto :L21
  :L16
  .line 143
    invoke-interface { v9, v4 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L19
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { v9, v2 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L17
    goto :L19
  :L17
  .line 145
    invoke-interface { v9, v7 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L18
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    invoke-interface { v9, v0 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L20
  :L18
    const/4 v6, 3
    goto :L20
  :L19
    const/4 v6, 2
  :L20
    move v12, v6
  :L21
  .line 152
    new-instance v0, Lcom/google/zxing/common/DecoderResult;
  .line 153
    invoke-virtual { v1 }, Lcom/google/zxing/common/ECIStringBuilder;->toString()Ljava/lang/String;
    move-result-object v9
  .line 154
    invoke-interface { v5 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-eqz v1, :L22
    const/4 v5, 0
  :L22
    move-object v10, v5
    const/4 v11, 0
    move-object v7, v0
    move-object v8, p0
    invoke-direct/range { v7 .. v12 }, Lcom/google/zxing/common/DecoderResult;-><init>([BLjava/lang/String;Ljava/util/List;Ljava/lang/String;I)V
    return-object v0
  :L23
  .packed-switch 1
    :L7
    :L6
    :L5
    :L4
    :L3
    :L2
  .end packed-switch
.end method

.method private static decodeAnsiX12Segment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 7
    const/4 v0, 3
  .line 430
    new-array v1, v0, [I
  :L0
  .line 433
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v2
    const/16 v3, 8
    if-ne v2, v3, :L1
    return-void
  :L1
  .line 436
    invoke-virtual { p0, v3 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v2
    const/16 v4, 254
    if-ne v2, v4, :L2
    return-void
  :L2
  .line 441
    invoke-virtual { p0, v3 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v3
    invoke-static { v2, v3, v1 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->parseTwoBytes(II[I)V
    const/4 v2, 0
  :L3
    if-ge v2, v0, :L11
  .line 444
    aget v3, v1, v2
    if-eqz v3, :L9
    const/4 v4, 1
    if-eq v3, v4, :L8
    const/4 v4, 2
    if-eq v3, v4, :L7
    if-eq v3, v0, :L6
    const/16 v4, 14
    if-ge v3, v4, :L4
    add-int/lit8 v3, v3, 44
    int-to-char v3, v3
  .line 460
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L10
  :L4
    const/16 v4, 40
    if-ge v3, v4, :L5
    add-int/lit8 v3, v3, 51
    int-to-char v3, v3
  .line 462
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L10
  :L5
  .line 464
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L6
    const/16 v3, 32
  .line 456
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L10
  :L7
    const/16 v3, 62
  .line 453
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L10
  :L8
    const/16 v3, 42
  .line 450
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L10
  :L9
    const/16 v3, 13
  .line 447
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
  :L10
    add-int/lit8 v2, v2, 1
    goto :L3
  :L11
  .line 469
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v2
    if-gtz v2, :L0
    return-void
.end method

.method private static decodeAsciiSegment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;Ljava/lang/StringBuilder;Ljava/util/Set;)Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/common/BitSource;",
      "Lcom/google/zxing/common/ECIStringBuilder;",
      "Ljava/lang/StringBuilder;",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;)",
      "Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 9
    const/4 v0, 0
    move v1, v0
  :L0
    const/16 v2, 8
  .line 168
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v2
    if-eqz v2, :L18
    const/4 v3, 1
    const/16 v4, 128
    if-gt v2, v4, :L2
    if-eqz v1, :L1
    add-int/lit16 v2, v2, 128
  :L1
    sub-int/2addr v2, v3
    int-to-char p0, v2
  .line 176
    invoke-virtual { p1, p0 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
  .line 177
    sget-object p0, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->ASCII_ENCODE:Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    return-object p0
  :L2
    const/16 v4, 129
    if-ne v2, v4, :L3
  .line 179
    sget-object p0, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->PAD_ENCODE:Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    return-object p0
  :L3
    const/16 v4, 229
    if-gt v2, v4, :L5
    add-int/lit16 v2, v2, -130
    const/16 v3, 10
    if-ge v2, v3, :L4
    const/16 v3, 48
  .line 183
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
  :L4
  .line 185
    invoke-virtual { p1, v2 }, Lcom/google/zxing/common/ECIStringBuilder;->append(I)V
    goto :L16
  :L5
  .line 187
    const-string v4, "\u001e\u0004"
    packed-switch v2, :L19
    const/16 v3, 254
    if-ne v2, v3, :L17
  .line 223
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v2
    if-nez v2, :L17
    goto :L16
  :L6
  .line 219
    sget-object p0, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->ECI_ENCODE:Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    return-object p0
  :L7
  .line 217
    sget-object p0, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->EDIFACT_ENCODE:Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    return-object p0
  :L8
  .line 215
    sget-object p0, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->TEXT_ENCODE:Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    return-object p0
  :L9
  .line 213
    sget-object p0, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->ANSIX12_ENCODE:Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    return-object p0
  :L10
  .line 209
    const-string v2, "[)>\u001e06\u001d"
    invoke-virtual { p1, v2 }, Lcom/google/zxing/common/ECIStringBuilder;->append(Ljava/lang/String;)V
  .line 210
    invoke-virtual { p2, v0, v4 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
    goto :L16
  :L11
  .line 205
    const-string v2, "[)>\u001e05\u001d"
    invoke-virtual { p1, v2 }, Lcom/google/zxing/common/ECIStringBuilder;->append(Ljava/lang/String;)V
  .line 206
    invoke-virtual { p2, v0, v4 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
    goto :L16
  :L12
    move v1, v3
    goto :L16
  :L13
  .line 193
    invoke-virtual { p1 }, Lcom/google/zxing/common/ECIStringBuilder;->length()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { p3, v2 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    const/16 v2, 29
  .line 194
    invoke-virtual { p1, v2 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L16
  :L14
  .line 191
    sget-object p0, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->BASE256_ENCODE:Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    return-object p0
  :L15
  .line 189
    sget-object p0, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->C40_ENCODE:Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    return-object p0
  :L16
  .line 229
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v2
    if-gtz v2, :L0
  .line 230
    sget-object p0, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;->ASCII_ENCODE:Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser$Mode;
    return-object p0
  :L17
  .line 224
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L18
  .line 170
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L19
  .packed-switch 230
    :L15
    :L14
    :L13
    :L16
    :L16
    :L12
    :L11
    :L10
    :L9
    :L8
    :L7
    :L6
  .end packed-switch
.end method

.method private static decodeBase256Segment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;Ljava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/common/BitSource;",
      "Lcom/google/zxing/common/ECIStringBuilder;",
      "Ljava/util/Collection<",
      "[B>;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 10
  .line 521
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->getByteOffset()I
    move-result v0
    add-int/lit8 v1, v0, 1
    const/16 v2, 8
  .line 522
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v3
    add-int/lit8 v4, v0, 2
    invoke-static { v3, v1 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->unrandomize255State(II)I
    move-result v1
    if-nez v1, :L0
  .line 525
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v0
    div-int/lit8 v1, v0, 8
    goto :L2
  :L0
    const/16 v3, 250
    if-ge v1, v3, :L1
    goto :L2
  :L1
    add-int/lit16 v1, v1, -249
    mul-int/2addr v1, v3
  .line 529
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v3
    add-int/lit8 v0, v0, 3
    invoke-static { v3, v4 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->unrandomize255State(II)I
    move-result v3
    add-int/2addr v1, v3
    move v4, v0
  :L2
    if-ltz v1, :L6
  .line 537
    new-array v0, v1, [B
    const/4 v3, 0
  :L3
    if-ge v3, v1, :L5
  .line 541
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v5
    if-lt v5, v2, :L4
  .line 544
    invoke-virtual { p0, v2 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v5
    add-int/lit8 v6, v4, 1
    invoke-static { v5, v4 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->unrandomize255State(II)I
    move-result v4
    int-to-byte v4, v4
    aput-byte v4, v0, v3
    add-int/lit8 v3, v3, 1
    move v4, v6
    goto :L3
  :L4
  .line 542
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L5
  .line 546
    invoke-interface { p2, v0 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 547
    new-instance p0, Ljava/lang/String;
    sget-object p2, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;
    invoke-direct { p0, v0, p2 }, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    invoke-virtual { p1, p0 }, Lcom/google/zxing/common/ECIStringBuilder;->append(Ljava/lang/String;)V
    return-void
  :L6
  .line 534
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
.end method

.method private static decodeC40Segment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;Ljava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/common/BitSource;",
      "Lcom/google/zxing/common/ECIStringBuilder;",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 12
    const/4 v0, 3
  .line 243
    new-array v1, v0, [I
    const/4 v2, 0
    move v3, v2
    move v4, v3
  :L0
  .line 248
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v5
    const/16 v6, 8
    if-ne v5, v6, :L1
    return-void
  :L1
  .line 251
    invoke-virtual { p0, v6 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v5
    const/16 v7, 254
    if-ne v5, v7, :L2
    return-void
  :L2
  .line 256
    invoke-virtual { p0, v6 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v6
    invoke-static { v5, v6, v1 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->parseTwoBytes(II[I)V
    move v5, v2
  :L3
    if-ge v5, v0, :L20
  .line 259
    aget v6, v1, v5
    if-eqz v4, :L15
    const/4 v7, 1
    if-eq v4, v7, :L11
    const/4 v8, 2
    if-eq v4, v8, :L6
    if-ne v4, v0, :L5
    if-eqz v3, :L4
    add-int/lit16 v6, v6, 224
    int-to-char v3, v6
  .line 311
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L12
  :L4
    add-int/lit8 v6, v6, 96
    int-to-char v4, v6
  .line 314
    invoke-virtual { p1, v4 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L14
  :L5
  .line 319
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L6
  .line 286
    sget-object v4, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->C40_SHIFT2_SET_CHARS:[C
    array-length v8, v4
    if-ge v6, v8, :L8
  .line 287
    aget-char v4, v4, v6
    if-eqz v3, :L7
    add-int/lit16 v4, v4, 128
    int-to-char v3, v4
  .line 289
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L12
  :L7
  .line 292
    invoke-virtual { p1, v4 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L14
  :L8
    const/16 v4, 27
    if-eq v6, v4, :L10
    const/16 v3, 30
    if-ne v6, v3, :L9
    move v3, v7
    goto :L14
  :L9
  .line 304
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L10
  .line 297
    invoke-virtual { p1 }, Lcom/google/zxing/common/ECIStringBuilder;->length()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-interface { p2, v4 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    const/16 v4, 29
  .line 298
    invoke-virtual { p1, v4 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L14
  :L11
    if-eqz v3, :L13
    add-int/lit16 v6, v6, 128
    int-to-char v3, v6
  .line 278
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
  :L12
    move v3, v2
    goto :L14
  :L13
    int-to-char v4, v6
  .line 281
    invoke-virtual { p1, v4 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
  :L14
    move v4, v2
    goto :L18
  :L15
    if-ge v6, v0, :L16
    add-int/lit8 v6, v6, 1
    move v4, v6
    goto :L18
  :L16
  .line 264
    sget-object v7, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->C40_BASIC_SET_CHARS:[C
    array-length v8, v7
    if-ge v6, v8, :L19
  .line 265
    aget-char v6, v7, v6
    if-eqz v3, :L17
    add-int/lit16 v6, v6, 128
    int-to-char v3, v6
  .line 267
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    move v3, v2
    goto :L18
  :L17
  .line 270
    invoke-virtual { p1, v6 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
  :L18
    add-int/lit8 v5, v5, 1
    goto/16 :L3
  :L19
  .line 273
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L20
  .line 322
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v5
    if-gtz v5, :L0
    return-void
.end method

.method private static decodeECISegment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 4
  .line 556
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v0
    const/16 v1, 8
    if-lt v0, v1, :L1
  .line 559
    invoke-virtual { p0, v1 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result p0
    const/16 v0, 127
    if-gt p0, v0, :L0
    add-int/lit8 p0, p0, -1
  .line 561
    invoke-virtual { p1, p0 }, Lcom/google/zxing/common/ECIStringBuilder;->appendECI(I)V
  :L0
    return-void
  :L1
  .line 557
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
.end method

.method private static decodeEdifactSegment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;)V
  .registers 5
  :L0
  .line 488
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v0
    const/16 v1, 16
    if-gt v0, v1, :L1
    return-void
  :L1
    const/4 v0, 0
  :L2
    const/4 v1, 4
    if-ge v0, v1, :L6
    const/4 v1, 6
  .line 493
    invoke-virtual { p0, v1 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v1
    const/16 v2, 31
    if-ne v1, v2, :L4
  .line 498
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->getBitOffset()I
    move-result p1
    const/16 v0, 8
    rsub-int/lit8 p1, p1, 8
    if-eq p1, v0, :L3
  .line 500
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
  :L3
    return-void
  :L4
    and-int/lit8 v2, v1, 32
    if-nez v2, :L5
    or-int/lit8 v1, v1, 64
  :L5
    int-to-char v1, v1
  .line 508
    invoke-virtual { p1, v1 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    add-int/lit8 v0, v0, 1
    goto :L2
  :L6
  .line 510
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v0
    if-gtz v0, :L0
    return-void
.end method

.method private static decodeTextSegment(Lcom/google/zxing/common/BitSource;Lcom/google/zxing/common/ECIStringBuilder;Ljava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/common/BitSource;",
      "Lcom/google/zxing/common/ECIStringBuilder;",
      "Ljava/util/Set<",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 12
    const/4 v0, 3
  .line 335
    new-array v1, v0, [I
    const/4 v2, 0
    move v3, v2
    move v4, v3
  :L0
  .line 339
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v5
    const/16 v6, 8
    if-ne v5, v6, :L1
    return-void
  :L1
  .line 342
    invoke-virtual { p0, v6 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v5
    const/16 v7, 254
    if-ne v5, v7, :L2
    return-void
  :L2
  .line 347
    invoke-virtual { p0, v6 }, Lcom/google/zxing/common/BitSource;->readBits(I)I
    move-result v6
    invoke-static { v5, v6, v1 }, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->parseTwoBytes(II[I)V
    move v5, v2
  :L3
    if-ge v5, v0, :L21
  .line 350
    aget v6, v1, v5
    if-eqz v4, :L16
    const/4 v7, 1
    if-eq v4, v7, :L12
    const/4 v8, 2
    if-eq v4, v8, :L7
    if-ne v4, v0, :L6
  .line 402
    sget-object v4, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->TEXT_SHIFT3_SET_CHARS:[C
    array-length v7, v4
    if-ge v6, v7, :L5
  .line 403
    aget-char v4, v4, v6
    if-eqz v3, :L4
    add-int/lit16 v4, v4, 128
    int-to-char v3, v4
  .line 405
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L13
  :L4
  .line 408
    invoke-virtual { p1, v4 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L15
  :L5
  .line 412
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L6
  .line 416
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L7
  .line 378
    sget-object v4, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->TEXT_SHIFT2_SET_CHARS:[C
    array-length v8, v4
    if-ge v6, v8, :L9
  .line 379
    aget-char v4, v4, v6
    if-eqz v3, :L8
    add-int/lit16 v4, v4, 128
    int-to-char v3, v4
  .line 381
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L13
  :L8
  .line 384
    invoke-virtual { p1, v4 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L15
  :L9
    const/16 v4, 27
    if-eq v6, v4, :L11
    const/16 v3, 30
    if-ne v6, v3, :L10
    move v3, v7
    goto :L15
  :L10
  .line 396
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L11
  .line 389
    invoke-virtual { p1 }, Lcom/google/zxing/common/ECIStringBuilder;->length()I
    move-result v4
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-interface { p2, v4 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    const/16 v4, 29
  .line 390
    invoke-virtual { p1, v4 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    goto :L15
  :L12
    if-eqz v3, :L14
    add-int/lit16 v6, v6, 128
    int-to-char v3, v6
  .line 369
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
  :L13
    move v3, v2
    goto :L15
  :L14
    int-to-char v4, v6
  .line 372
    invoke-virtual { p1, v4 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
  :L15
    move v4, v2
    goto :L19
  :L16
    if-ge v6, v0, :L17
    add-int/lit8 v6, v6, 1
    move v4, v6
    goto :L19
  :L17
  .line 355
    sget-object v7, Lcom/google/zxing/datamatrix/decoder/DecodedBitStreamParser;->TEXT_BASIC_SET_CHARS:[C
    array-length v8, v7
    if-ge v6, v8, :L20
  .line 356
    aget-char v6, v7, v6
    if-eqz v3, :L18
    add-int/lit16 v6, v6, 128
    int-to-char v3, v6
  .line 358
    invoke-virtual { p1, v3 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
    move v3, v2
    goto :L19
  :L18
  .line 361
    invoke-virtual { p1, v6 }, Lcom/google/zxing/common/ECIStringBuilder;->append(C)V
  :L19
    add-int/lit8 v5, v5, 1
    goto/16 :L3
  :L20
  .line 364
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L21
  .line 419
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitSource;->available()I
    move-result v5
    if-gtz v5, :L0
    return-void
.end method

.method private static parseTwoBytes(II[I)V
  .registers 5
    shl-int/lit8 p0, p0, 8
    add-int/2addr p0, p1
    const/4 p1, 1
    sub-int/2addr p0, p1
  .line 474
    div-int/lit16 v0, p0, 1600
    const/4 v1, 0
  .line 475
    aput v0, p2, v1
    mul-int/lit16 v0, v0, 1600
    sub-int/2addr p0, v0
  .line 477
    div-int/lit8 v0, p0, 40
  .line 478
    aput v0, p2, p1
    mul-int/lit8 v0, v0, 40
    sub-int/2addr p0, v0
    const/4 p1, 2
  .line 479
    aput p0, p2, p1
    return-void
.end method

.method private static unrandomize255State(II)I
  .registers 2
    mul-int/lit16 p1, p1, 149
  .line 585
    rem-int/lit16 p1, p1, 255
    add-int/lit8 p1, p1, 1
    sub-int/2addr p0, p1
    if-ltz p0, :L0
    goto :L1
  :L0
    add-int/lit16 p0, p0, 256
  :L1
    return p0
.end method
