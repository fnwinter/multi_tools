.class final Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;
.super Ljava/lang/Object;
.source "DecodedBitStreamParser.java"

.field private final static COUNTRY_BYTES:[B

.field private final static ECI:C = '\ufffa'

.field private final static FS:C = '\u001c'

.field private final static GS:C = '\u001d'

.field private final static LATCHA:C = '\ufff7'

.field private final static LATCHB:C = '\ufff8'

.field private final static LOCK:C = '\ufff9'

.field private final static NS:C = '\ufffb'

.field private final static PAD:C = '\ufffc'

.field private final static POSTCODE_2_BYTES:[B

.field private final static POSTCODE_2_LENGTH_BYTES:[B

.field private final static POSTCODE_3_BYTES:[[B

.field private final static RS:C = '\u001e'

.field private final static SERVICE_CLASS_BYTES:[B

.field private final static SETS:[Ljava/lang/String;

.field private final static SHIFTA:C = '\ufff0'

.field private final static SHIFTB:C = '\ufff1'

.field private final static SHIFTC:C = '\ufff2'

.field private final static SHIFTD:C = '\ufff3'

.field private final static SHIFTE:C = '\ufff4'

.field private final static THREESHIFTA:C = '\ufff6'

.field private final static TWOSHIFTA:C = '\ufff5'

.method static constructor <clinit>()V
  .registers 8
    const/16 v0, 10
  .line 49
    new-array v1, v0, [B
    fill-array-data v1, :L0
    sput-object v1, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->COUNTRY_BYTES:[B
  .line 50
    new-array v0, v0, [B
    fill-array-data v0, :L1
    sput-object v0, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->SERVICE_CLASS_BYTES:[B
    const/4 v0, 6
  .line 51
    new-array v1, v0, [B
    fill-array-data v1, :L2
    sput-object v1, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->POSTCODE_2_LENGTH_BYTES:[B
    const/16 v1, 30
  .line 52
    new-array v1, v1, [B
    fill-array-data v1, :L3
    sput-object v1, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->POSTCODE_2_BYTES:[B
  .line 54
    new-array v2, v0, [B
    fill-array-data v2, :L4
    new-array v3, v0, [B
    fill-array-data v3, :L5
    new-array v4, v0, [B
    fill-array-data v4, :L6
    new-array v5, v0, [B
    fill-array-data v5, :L7
    new-array v6, v0, [B
    fill-array-data v6, :L8
    new-array v7, v0, [B
    fill-array-data v7, :L9
    filled-new-array/range { v2 .. v7 }, [[B
    move-result-object v0
    sput-object v0, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->POSTCODE_3_BYTES:[[B
    const/4 v0, 5
  .line 64
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "\rABCDEFGHIJKLMNOPQRSTUVWXYZ\ufffa\u001c\u001d\u001e\ufffb \ufffc\"#$%&'()*+,-./0123456789:\ufff1\ufff2\ufff3\ufff4\ufff8"
    aput-object v2, v0, v1
    const-string v1, "`abcdefghijklmnopqrstuvwxyz\ufffa\u001c\u001d\u001e\ufffb{\ufffc}~;<=>?[\\]^_ ,./:@!|\ufffc\ufff5\ufff6\ufffc\ufff0\ufff2\ufff3\ufff4\ufff7"
    const/4 v2, 1
    aput-object v1, v0, v2
    const-string/jumbo v1, "\u00c0\u00c1\u00c2\u00c3\u00c4\u00c5\u00c6\u00c7\u00c8\u00c9\u00ca\u00cb\u00cc\u00cd\u00ce\u00cf\u00d0\u00d1\u00d2\u00d3\u00d4\u00d5\u00d6\u00d7\u00d8\u00d9\u00da\ufffa\u001c\u001d\u001e\ufffb\u00db\u00dc\u00dd\u00de\u00df\u00aa\u00ac\u00b1\u00b2\u00b3\u00b5\u00b9\u00ba\u00bc\u00bd\u00be\u0080\u0081\u0082\u0083\u0084\u0085\u0086\u0087\u0088\u0089\ufff7 \ufff9\ufff3\ufff4\ufff8"
    const/4 v2, 2
    aput-object v1, v0, v2
    const/4 v1, 3
    const-string/jumbo v2, "\u00e0\u00e1\u00e2\u00e3\u00e4\u00e5\u00e6\u00e7\u00e8\u00e9\u00ea\u00eb\u00ec\u00ed\u00ee\u00ef\u00f0\u00f1\u00f2\u00f3\u00f4\u00f5\u00f6\u00f7\u00f8\u00f9\u00fa\ufffa\u001c\u001d\u001e\ufffb\u00fb\u00fc\u00fd\u00fe\u00ff\u00a1\u00a8\u00ab\u00af\u00b0\u00b4\u00b7\u00b8\u00bb\u00bf\u008a\u008b\u008c\u008d\u008e\u008f\u0090\u0091\u0092\u0093\u0094\ufff7 \ufff2\ufff9\ufff4\ufff8"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "\u0000\u0001\u0002\u0003\u0004\u0005\u0006\u0007\u0008\t\n\u000b\u000c\r\u000e\u000f\u0010\u0011\u0012\u0013\u0014\u0015\u0016\u0017\u0018\u0019\u001a\ufffa\ufffc\ufffc\u001b\ufffb\u001c\u001d\u001e\u001f\u009f\u00a0\u00a2\u00a3\u00a4\u00a5\u00a6\u00a7\u00a9\u00ad\u00ae\u00b6\u0095\u0096\u0097\u0098\u0099\u009a\u009b\u009c\u009d\u009e\ufff7 \ufff2\ufff3\ufff9\ufff8"
    aput-object v2, v0, v1
    sput-object v0, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->SETS:[Ljava/lang/String;
    return-void
  :L0
  .array-data 1
    53t
    54t
    43t
    44t
    45t
    46t
    47t
    48t
    37t
    38t
  .end array-data
  :L1
  .array-data 1
    55t
    56t
    57t
    58t
    59t
    60t
    49t
    50t
    51t
    52t
  .end array-data
  :L2
  .array-data 1
    39t
    40t
    41t
    42t
    31t
    32t
  .end array-data
  :L3
  .array-data 1
    33t
    34t
    35t
    36t
    25t
    26t
    27t
    28t
    29t
    30t
    19t
    20t
    21t
    22t
    23t
    24t
    13t
    14t
    15t
    16t
    17t
    18t
    7t
    8t
    9t
    10t
    11t
    12t
    1t
    2t
  .end array-data
  :L4
  .array-data 1
    39t
    40t
    41t
    42t
    31t
    32t
  .end array-data
  :L5
  .array-data 1
    33t
    34t
    35t
    36t
    25t
    26t
  .end array-data
  :L6
  .array-data 1
    27t
    28t
    29t
    30t
    19t
    20t
  .end array-data
  :L7
  .array-data 1
    21t
    22t
    23t
    24t
    13t
    14t
  .end array-data
  :L8
  .array-data 1
    15t
    16t
    17t
    18t
    7t
    8t
  .end array-data
  :L9
  .array-data 1
    9t
    10t
    11t
    12t
    1t
    2t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .line 84
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static decode([BI)Lcom/google/zxing/common/DecoderResult;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 10
  .line 88
    new-instance v0, Ljava/lang/StringBuilder;
    const/16 v1, 144
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    const/4 v1, 2
    if-eq p1, v1, :L2
    const/4 v2, 3
    if-eq p1, v2, :L2
    const/4 v1, 4
    const/4 v2, 1
    if-eq p1, v1, :L1
    const/4 v1, 5
    if-eq p1, v1, :L0
    goto/16 :L7
  :L0
    const/16 v1, 77
  .line 118
    invoke-static { p0, v2, v1 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getMessage([BII)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto/16 :L7
  :L1
    const/16 v1, 93
  .line 115
    invoke-static { p0, v2, v1 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getMessage([BII)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto/16 :L7
  :L2
    const/4 v2, 0
    const/16 v3, 10
    if-ne p1, v1, :L4
  .line 94
    invoke-static { p0 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getPostCode2([B)I
    move-result v1
  .line 95
    invoke-static { p0 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getPostCode2Length([B)I
    move-result v4
    if-gt v4, v3, :L3
  .line 99
    new-instance v5, Ljava/text/DecimalFormat;
    const-string v6, "0000000000"
    invoke-virtual { v6, v2, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v4
    invoke-direct { v5, v4 }, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V
    int-to-long v6, v1
  .line 100
    invoke-virtual { v5, v6, v7 }, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;
    move-result-object v1
    goto :L5
  :L3
  .line 97
    invoke-static { }, Lcom/google/zxing/FormatException;->getFormatInstance()Lcom/google/zxing/FormatException;
    move-result-object p0
    throw p0
  :L4
  .line 102
    invoke-static { p0 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getPostCode3([B)Ljava/lang/String;
    move-result-object v1
  :L5
  .line 104
    new-instance v4, Ljava/text/DecimalFormat;
    const-string v5, "000"
    invoke-direct { v4, v5 }, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V
  .line 105
    invoke-static { p0 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getCountry([B)I
    move-result v5
    int-to-long v5, v5
    invoke-virtual { v4, v5, v6 }, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;
    move-result-object v5
  .line 106
    invoke-static { p0 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getServiceClass([B)I
    move-result v6
    int-to-long v6, v6
    invoke-virtual { v4, v6, v7 }, Ljava/text/NumberFormat;->format(J)Ljava/lang/String;
    move-result-object v4
    const/16 v6, 84
  .line 107
    invoke-static { p0, v3, v6 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getMessage([BII)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 108
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const-string v6, "[)>\u001e01\u001d"
    invoke-virtual { v3, v6 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v3
    const/16 v6, 29
    if-eqz v3, :L6
  .line 109
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    const/16 v2, 9
    invoke-virtual { v0, v2, v1 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
    goto :L7
  :L6
  .line 111
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v2, v1 }, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;
  :L7
  .line 121
    new-instance v1, Lcom/google/zxing/common/DecoderResult;
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const/4 v2, 0
    invoke-static { p1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object p1
    invoke-direct { v1, p0, v0, v2, p1 }, Lcom/google/zxing/common/DecoderResult;-><init>([BLjava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    return-object v1
.end method

.method private static getBit(I[B)I
  .registers 3
    add-int/lit8 p0, p0, -1
  .line 126
    div-int/lit8 v0, p0, 6
    aget-byte p1, p1, v0
    rem-int/lit8 p0, p0, 6
    rsub-int/lit8 p0, p0, 5
    const/4 v0, 1
    shl-int p0, v0, p0
    and-int/2addr p0, p1
    if-nez p0, :L0
    const/4 p0, 0
    return p0
  :L0
    return v0
.end method

.method private static getCountry([B)I
  .registers 2
  .line 138
    sget-object v0, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->COUNTRY_BYTES:[B
    invoke-static { p0, v0 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getInt([B[B)I
    move-result p0
    return p0
.end method

.method private static getInt([B[B)I
  .registers 6
    const/4 v0, 0
    move v1, v0
  :L0
  .line 131
    array-length v2, p1
    if-ge v0, v2, :L1
  .line 132
    aget-byte v2, p1, v0
    invoke-static { v2, p0 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getBit(I[B)I
    move-result v2
    array-length v3, p1
    sub-int/2addr v3, v0
    add-int/lit8 v3, v3, -1
    shl-int/2addr v2, v3
    add-int/2addr v1, v2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
    return v1
.end method

.method private static getMessage([BII)Ljava/lang/String;
  .registers 15
  .line 162
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v1, -1
    const/4 v2, 0
    move v3, p1
    move v5, v1
    move v4, v2
    move v6, v4
  :L0
    add-int v7, p1, p2
    const/4 v8, 1
    if-ge v3, v7, :L13
  .line 167
    sget-object v7, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->SETS:[Ljava/lang/String;
    aget-object v7, v7, v4
    aget-byte v9, p0, v3
    invoke-virtual { v7, v9 }, Ljava/lang/String;->charAt(I)C
    move-result v7
    packed-switch v7, :L15
  :L1
  .line 204
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L11
  :L2
    add-int/lit8 v7, v3, 1
  .line 197
    aget-byte v7, p0, v7
    shl-int/lit8 v7, v7, 24
    add-int/lit8 v9, v3, 2
    aget-byte v9, p0, v9
    shl-int/lit8 v9, v9, 18
    add-int/2addr v7, v9
    add-int/lit8 v9, v3, 3
    aget-byte v9, p0, v9
    shl-int/lit8 v9, v9, 12
    add-int/2addr v7, v9
    add-int/lit8 v9, v3, 4
    aget-byte v9, p0, v9
    shl-int/lit8 v9, v9, 6
    add-int/2addr v7, v9
    add-int/lit8 v3, v3, 5
    aget-byte v9, p0, v3
    add-int/2addr v7, v9
  .line 198
    new-instance v9, Ljava/text/DecimalFormat;
    const-string v10, "000000000"
    invoke-direct { v9, v10 }, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V
    int-to-long v10, v7
    invoke-virtual { v9, v10, v11 }, Ljava/text/DecimalFormat;->format(J)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L11
  :L3
    move v5, v1
    goto :L11
  :L4
    move v5, v1
    move v4, v8
    goto :L11
  :L5
    move v5, v1
    goto :L9
  :L6
    const/4 v5, 3
    goto :L8
  :L7
    const/4 v5, 2
  :L8
    move v6, v4
  :L9
    move v4, v2
    goto :L11
  :L10
    const v5, 65520
    sub-int/2addr v7, v5
    move v6, v4
    move v4, v7
    move v5, v8
  :L11
    add-int/lit8 v7, v5, -1
    if-nez v5, :L12
    move v4, v6
  :L12
    add-int/2addr v3, v8
    move v5, v7
    goto :L0
  :L13
  .line 210
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result p0
    if-lez p0, :L14
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result p0
    sub-int/2addr p0, v8
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->charAt(I)C
    move-result p0
    const p1, 65532
    if-ne p0, p1, :L14
  .line 211
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->length()I
    move-result p0
    sub-int/2addr p0, v8
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->setLength(I)V
    goto :L13
  :L14
  .line 213
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L15
  .packed-switch 65520
    :L10
    :L10
    :L10
    :L10
    :L10
    :L7
    :L6
    :L5
    :L4
    :L3
    :L1
    :L2
  .end packed-switch
.end method

.method private static getPostCode2([B)I
  .registers 2
  .line 150
    sget-object v0, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->POSTCODE_2_BYTES:[B
    invoke-static { p0, v0 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getInt([B[B)I
    move-result p0
    return p0
.end method

.method private static getPostCode2Length([B)I
  .registers 2
  .line 146
    sget-object v0, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->POSTCODE_2_LENGTH_BYTES:[B
    invoke-static { p0, v0 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getInt([B[B)I
    move-result p0
    return p0
.end method

.method private static getPostCode3([B)Ljava/lang/String;
  .registers 8
  .line 154
    new-instance v0, Ljava/lang/StringBuilder;
    sget-object v1, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->POSTCODE_3_BYTES:[[B
    array-length v2, v1
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 155
    array-length v2, v1
    const/4 v3, 0
    move v4, v3
  :L0
    if-ge v4, v2, :L1
    aget-object v5, v1, v4
  .line 156
    sget-object v6, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->SETS:[Ljava/lang/String;
    aget-object v6, v6, v3
    invoke-static { p0, v5 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getInt([B[B)I
    move-result v5
    invoke-virtual { v6, v5 }, Ljava/lang/String;->charAt(I)C
    move-result v5
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v4, v4, 1
    goto :L0
  :L1
  .line 158
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private static getServiceClass([B)I
  .registers 2
  .line 142
    sget-object v0, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->SERVICE_CLASS_BYTES:[B
    invoke-static { p0, v0 }, Lcom/google/zxing/maxicode/decoder/DecodedBitStreamParser;->getInt([B[B)I
    move-result p0
    return p0
.end method
