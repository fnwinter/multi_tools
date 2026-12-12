.class public final Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;
.super Lcom/google/zxing/oned/rss/AbstractRSSReader;
.source "RSSExpandedReader.java"

.field private final static DATA_CHARACTER_MODULES:F = 17.0F

.field private final static EVEN_TOTAL_SUBSET:[I

.field private final static FINDER_PATTERNS:[[I

.field private final static FINDER_PATTERN_MODULES:F = 15.0F

.field private final static FINDER_PATTERN_SEQUENCES:[[I

.field private final static FINDER_PAT_A:I = 0

.field private final static FINDER_PAT_B:I = 1

.field private final static FINDER_PAT_C:I = 2

.field private final static FINDER_PAT_D:I = 3

.field private final static FINDER_PAT_E:I = 4

.field private final static FINDER_PAT_F:I = 5

.field private final static GSUM:[I

.field private final static MAX_FINDER_PATTERN_DISTANCE_VARIANCE:F = 0.1F

.field private final static MAX_PAIRS:I = 11

.field private final static SYMBOL_WIDEST:[I

.field private final static WEIGHTS:[[I

.field private final pairs:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;",
      ">;"
    }
  .end annotation
.end field

.field private final rows:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedRow;",
      ">;"
    }
  .end annotation
.end field

.field private final startEnd:[I

.field private startFromEven:Z

.method static constructor <clinit>()V
  .registers 38
    const/4 v0, 7
    const/4 v1, 5
    const/4 v2, 4
    const/4 v3, 3
    const/4 v4, 1
  .line 58
    filled-new-array { v0, v1, v2, v3, v4 }, [I
    move-result-object v5
    sput-object v5, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->SYMBOL_WIDEST:[I
    const/16 v5, 104
    const/16 v6, 204
    const/16 v7, 20
    const/16 v8, 52
  .line 59
    filled-new-array { v2, v7, v8, v5, v6 }, [I
    move-result-object v5
    sput-object v5, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->EVEN_TOTAL_SUBSET:[I
    const/16 v5, 2948
    const/16 v6, 3988
    const/4 v7, 0
    const/16 v8, 348
    const/16 v9, 1388
  .line 60
    filled-new-array { v7, v8, v9, v5, v6 }, [I
    move-result-object v5
    sput-object v5, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->GSUM:[I
    const/16 v5, 8
  .line 63
    filled-new-array { v4, v5, v2, v4 }, [I
    move-result-object v8
    const/4 v6, 6
    filled-new-array { v3, v6, v2, v4 }, [I
    move-result-object v9
    filled-new-array { v3, v2, v6, v4 }, [I
    move-result-object v10
    const/4 v14, 2
    filled-new-array { v3, v14, v5, v4 }, [I
    move-result-object v11
    filled-new-array { v14, v6, v1, v4 }, [I
    move-result-object v12
    const/16 v1, 9
    filled-new-array { v14, v14, v1, v4 }, [I
    move-result-object v13
    filled-new-array/range { v8 .. v13 }, [[I
    move-result-object v8
    sput-object v8, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->FINDER_PATTERNS:[[I
  .line 73
    new-array v8, v5, [I
    move-object v15, v8
    fill-array-data v8, :L0
    new-array v8, v5, [I
    move-object/from16 v16, v8
    fill-array-data v8, :L1
    new-array v8, v5, [I
    move-object/from16 v17, v8
    fill-array-data v8, :L2
    new-array v8, v5, [I
    move-object/from16 v18, v8
    fill-array-data v8, :L3
    new-array v8, v5, [I
    move-object/from16 v19, v8
    fill-array-data v8, :L4
    new-array v8, v5, [I
    move-object/from16 v20, v8
    fill-array-data v8, :L5
    new-array v8, v5, [I
    move-object/from16 v21, v8
    fill-array-data v8, :L6
    new-array v8, v5, [I
    move-object/from16 v22, v8
    fill-array-data v8, :L7
    new-array v8, v5, [I
    move-object/from16 v23, v8
    fill-array-data v8, :L8
    new-array v8, v5, [I
    move-object/from16 v24, v8
    fill-array-data v8, :L9
    new-array v8, v5, [I
    move-object/from16 v25, v8
    fill-array-data v8, :L10
    new-array v8, v5, [I
    move-object/from16 v26, v8
    fill-array-data v8, :L11
    new-array v8, v5, [I
    move-object/from16 v27, v8
    fill-array-data v8, :L12
    new-array v8, v5, [I
    move-object/from16 v28, v8
    fill-array-data v8, :L13
    new-array v8, v5, [I
    move-object/from16 v29, v8
    fill-array-data v8, :L14
    new-array v8, v5, [I
    move-object/from16 v30, v8
    fill-array-data v8, :L15
    new-array v8, v5, [I
    move-object/from16 v31, v8
    fill-array-data v8, :L16
    new-array v8, v5, [I
    move-object/from16 v32, v8
    fill-array-data v8, :L17
    new-array v8, v5, [I
    move-object/from16 v33, v8
    fill-array-data v8, :L18
    new-array v8, v5, [I
    move-object/from16 v34, v8
    fill-array-data v8, :L19
    new-array v8, v5, [I
    move-object/from16 v35, v8
    fill-array-data v8, :L20
    new-array v8, v5, [I
    move-object/from16 v36, v8
    fill-array-data v8, :L21
    new-array v8, v5, [I
    move-object/from16 v37, v8
    fill-array-data v8, :L22
    filled-new-array/range { v15 .. v37 }, [[I
    move-result-object v8
    sput-object v8, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->WEIGHTS:[[I
  .line 108
    filled-new-array { v7, v7 }, [I
    move-result-object v15
    filled-new-array { v7, v4, v4 }, [I
    move-result-object v16
    filled-new-array { v7, v14, v4, v3 }, [I
    move-result-object v17
    filled-new-array { v7, v2, v4, v3, v14 }, [I
    move-result-object v18
    new-array v2, v6, [I
    fill-array-data v2, :L23
    new-array v0, v0, [I
    fill-array-data v0, :L24
    new-array v3, v5, [I
    fill-array-data v3, :L25
    new-array v1, v1, [I
    fill-array-data v1, :L26
    const/16 v4, 10
    new-array v4, v4, [I
    fill-array-data v4, :L27
    const/16 v5, 11
    new-array v5, v5, [I
    fill-array-data v5, :L28
    move-object/from16 v19, v2
    move-object/from16 v20, v0
    move-object/from16 v21, v3
    move-object/from16 v22, v1
    move-object/from16 v23, v4
    move-object/from16 v24, v5
    filled-new-array/range { v15 .. v24 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->FINDER_PATTERN_SEQUENCES:[[I
    return-void
  :L0
  .array-data 4
    1t 0t 0t 0t
    3t 0t 0t 0t
    9t 0t 0t 0t
    27t 0t 0t 0t
    81t 0t 0t 0t
    32t 0t 0t 0t
    96t 0t 0t 0t
    77t 0t 0t 0t
  .end array-data
  :L1
  .array-data 4
    20t 0t 0t 0t
    60t 0t 0t 0t
    -76t 0t 0t 0t
    118t 0t 0t 0t
    -113t 0t 0t 0t
    7t 0t 0t 0t
    21t 0t 0t 0t
    63t 0t 0t 0t
  .end array-data
  :L2
  .array-data 4
    -67t 0t 0t 0t
    -111t 0t 0t 0t
    13t 0t 0t 0t
    39t 0t 0t 0t
    117t 0t 0t 0t
    -116t 0t 0t 0t
    -47t 0t 0t 0t
    -51t 0t 0t 0t
  .end array-data
  :L3
  .array-data 4
    -63t 0t 0t 0t
    -99t 0t 0t 0t
    49t 0t 0t 0t
    -109t 0t 0t 0t
    19t 0t 0t 0t
    57t 0t 0t 0t
    -85t 0t 0t 0t
    91t 0t 0t 0t
  .end array-data
  :L4
  .array-data 4
    62t 0t 0t 0t
    -70t 0t 0t 0t
    -120t 0t 0t 0t
    -59t 0t 0t 0t
    -87t 0t 0t 0t
    85t 0t 0t 0t
    44t 0t 0t 0t
    -124t 0t 0t 0t
  .end array-data
  :L5
  .array-data 4
    -71t 0t 0t 0t
    -123t 0t 0t 0t
    -68t 0t 0t 0t
    -114t 0t 0t 0t
    4t 0t 0t 0t
    12t 0t 0t 0t
    36t 0t 0t 0t
    108t 0t 0t 0t
  .end array-data
  :L6
  .array-data 4
    113t 0t 0t 0t
    -128t 0t 0t 0t
    -83t 0t 0t 0t
    97t 0t 0t 0t
    80t 0t 0t 0t
    29t 0t 0t 0t
    87t 0t 0t 0t
    50t 0t 0t 0t
  .end array-data
  :L7
  .array-data 4
    -106t 0t 0t 0t
    28t 0t 0t 0t
    84t 0t 0t 0t
    41t 0t 0t 0t
    123t 0t 0t 0t
    -98t 0t 0t 0t
    52t 0t 0t 0t
    -100t 0t 0t 0t
  .end array-data
  :L8
  .array-data 4
    46t 0t 0t 0t
    -118t 0t 0t 0t
    -53t 0t 0t 0t
    -69t 0t 0t 0t
    -117t 0t 0t 0t
    -50t 0t 0t 0t
    -60t 0t 0t 0t
    -90t 0t 0t 0t
  .end array-data
  :L9
  .array-data 4
    76t 0t 0t 0t
    17t 0t 0t 0t
    51t 0t 0t 0t
    -103t 0t 0t 0t
    37t 0t 0t 0t
    111t 0t 0t 0t
    122t 0t 0t 0t
    -101t 0t 0t 0t
  .end array-data
  :L10
  .array-data 4
    43t 0t 0t 0t
    -127t 0t 0t 0t
    -80t 0t 0t 0t
    106t 0t 0t 0t
    107t 0t 0t 0t
    110t 0t 0t 0t
    119t 0t 0t 0t
    -110t 0t 0t 0t
  .end array-data
  :L11
  .array-data 4
    16t 0t 0t 0t
    48t 0t 0t 0t
    -112t 0t 0t 0t
    10t 0t 0t 0t
    30t 0t 0t 0t
    90t 0t 0t 0t
    59t 0t 0t 0t
    -79t 0t 0t 0t
  .end array-data
  :L12
  .array-data 4
    109t 0t 0t 0t
    116t 0t 0t 0t
    -119t 0t 0t 0t
    -56t 0t 0t 0t
    -78t 0t 0t 0t
    112t 0t 0t 0t
    125t 0t 0t 0t
    -92t 0t 0t 0t
  .end array-data
  :L13
  .array-data 4
    70t 0t 0t 0t
    -46t 0t 0t 0t
    -48t 0t 0t 0t
    -54t 0t 0t 0t
    -72t 0t 0t 0t
    -126t 0t 0t 0t
    -77t 0t 0t 0t
    115t 0t 0t 0t
  .end array-data
  :L14
  .array-data 4
    -122t 0t 0t 0t
    -65t 0t 0t 0t
    -105t 0t 0t 0t
    31t 0t 0t 0t
    93t 0t 0t 0t
    68t 0t 0t 0t
    -52t 0t 0t 0t
    -66t 0t 0t 0t
  .end array-data
  :L15
  .array-data 4
    -108t 0t 0t 0t
    22t 0t 0t 0t
    66t 0t 0t 0t
    -58t 0t 0t 0t
    -84t 0t 0t 0t
    94t 0t 0t 0t
    71t 0t 0t 0t
    2t 0t 0t 0t
  .end array-data
  :L16
  .array-data 4
    6t 0t 0t 0t
    18t 0t 0t 0t
    54t 0t 0t 0t
    -94t 0t 0t 0t
    64t 0t 0t 0t
    -64t 0t 0t 0t
    -102t 0t 0t 0t
    40t 0t 0t 0t
  .end array-data
  :L17
  .array-data 4
    120t 0t 0t 0t
    -107t 0t 0t 0t
    25t 0t 0t 0t
    75t 0t 0t 0t
    14t 0t 0t 0t
    42t 0t 0t 0t
    126t 0t 0t 0t
    -89t 0t 0t 0t
  .end array-data
  :L18
  .array-data 4
    79t 0t 0t 0t
    26t 0t 0t 0t
    78t 0t 0t 0t
    23t 0t 0t 0t
    69t 0t 0t 0t
    -49t 0t 0t 0t
    -57t 0t 0t 0t
    -81t 0t 0t 0t
  .end array-data
  :L19
  .array-data 4
    103t 0t 0t 0t
    98t 0t 0t 0t
    83t 0t 0t 0t
    38t 0t 0t 0t
    114t 0t 0t 0t
    -125t 0t 0t 0t
    -74t 0t 0t 0t
    124t 0t 0t 0t
  .end array-data
  :L20
  .array-data 4
    -95t 0t 0t 0t
    61t 0t 0t 0t
    -73t 0t 0t 0t
    127t 0t 0t 0t
    -86t 0t 0t 0t
    88t 0t 0t 0t
    53t 0t 0t 0t
    -97t 0t 0t 0t
  .end array-data
  :L21
  .array-data 4
    55t 0t 0t 0t
    -91t 0t 0t 0t
    73t 0t 0t 0t
    8t 0t 0t 0t
    24t 0t 0t 0t
    72t 0t 0t 0t
    5t 0t 0t 0t
    15t 0t 0t 0t
  .end array-data
  :L22
  .array-data 4
    45t 0t 0t 0t
    -121t 0t 0t 0t
    -62t 0t 0t 0t
    -96t 0t 0t 0t
    58t 0t 0t 0t
    -82t 0t 0t 0t
    100t 0t 0t 0t
    89t 0t 0t 0t
  .end array-data
  :L23
  .array-data 4
    0t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    3t 0t 0t 0t
    5t 0t 0t 0t
  .end array-data
  :L24
  .array-data 4
    0t 0t 0t 0t
    4t 0t 0t 0t
    1t 0t 0t 0t
    3t 0t 0t 0t
    4t 0t 0t 0t
    5t 0t 0t 0t
    5t 0t 0t 0t
  .end array-data
  :L25
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    3t 0t 0t 0t
  .end array-data
  :L26
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    4t 0t 0t 0t
    4t 0t 0t 0t
  .end array-data
  :L27
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    4t 0t 0t 0t
    5t 0t 0t 0t
    5t 0t 0t 0t
  .end array-data
  :L28
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    2t 0t 0t 0t
    3t 0t 0t 0t
    3t 0t 0t 0t
    4t 0t 0t 0t
    4t 0t 0t 0t
    5t 0t 0t 0t
    5t 0t 0t 0t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 3
  .line 56
    invoke-direct { p0 }, Lcom/google/zxing/oned/rss/AbstractRSSReader;-><init>()V
  .line 127
    new-instance v0, Ljava/util/ArrayList;
    const/16 v1, 11
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
  .line 128
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    const/4 v0, 2
  .line 129
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->startEnd:[I
    return-void
.end method

.method private adjustOddEvenCounts(I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 12
  .line 744
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getOddCounts()[I
    move-result-object v0
    invoke-static { v0 }, Lcom/google/zxing/common/detector/MathUtils;->sum([I)I
    move-result v0
  .line 745
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getEvenCounts()[I
    move-result-object v1
    invoke-static { v1 }, Lcom/google/zxing/common/detector/MathUtils;->sum([I)I
    move-result v1
    const/4 v2, 4
    const/4 v3, 1
    const/4 v4, 0
    const/16 v5, 13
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
    move v5, v3
    move v2, v4
    goto :L5
  :L3
    if-ge v1, v2, :L4
    move v2, v3
    move v5, v4
    goto :L5
  :L4
    move v2, v4
    move v5, v2
  :L5
    add-int v8, v0, v1
    sub-int/2addr v8, p1
    and-int/lit8 p1, v0, 1
    if-ne p1, v3, :L6
    move p1, v3
    goto :L7
  :L6
    move p1, v4
  :L7
    and-int/lit8 v9, v1, 1
    if-nez v9, :L8
    move v4, v3
  :L8
    const/4 v9, -1
    if-eq v8, v9, :L19
    if-eqz v8, :L13
    if-ne v8, v3, :L12
    if-eqz p1, :L10
    if-nez v4, :L9
    move v7, v3
    goto :L17
  :L9
  .line 770
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L10
    if-eqz v4, :L11
    move v5, v3
    goto :L17
  :L11
  .line 775
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L12
  .line 814
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L13
    if-eqz p1, :L16
    if-eqz v4, :L15
    if-ge v0, v1, :L14
    move v5, v3
    goto :L22
  :L14
    move v2, v3
    move v7, v2
    goto :L17
  :L15
  .line 796
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L16
    if-nez v4, :L18
  :L17
    move v3, v6
    goto :L22
  :L18
  .line 808
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L19
    if-eqz p1, :L21
    if-nez v4, :L20
    goto :L22
  :L20
  .line 783
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L21
    if-eqz v4, :L29
    move v2, v3
    goto :L17
  :L22
    if-eqz v3, :L24
    if-nez v7, :L23
  .line 821
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getOddCounts()[I
    move-result-object p1
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getOddRoundingErrors()[F
    move-result-object v0
    invoke-static { p1, v0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->increment([I[F)V
    goto :L24
  :L23
  .line 819
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L24
    if-eqz v7, :L25
  .line 824
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getOddCounts()[I
    move-result-object p1
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getOddRoundingErrors()[F
    move-result-object v0
    invoke-static { p1, v0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->decrement([I[F)V
  :L25
    if-eqz v2, :L27
    if-nez v5, :L26
  .line 830
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getEvenCounts()[I
    move-result-object p1
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getOddRoundingErrors()[F
    move-result-object v0
    invoke-static { p1, v0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->increment([I[F)V
    goto :L27
  :L26
  .line 828
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L27
    if-eqz v5, :L28
  .line 833
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getEvenCounts()[I
    move-result-object p1
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getEvenRoundingErrors()[F
    move-result-object v0
    invoke-static { p1, v0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->decrement([I[F)V
  :L28
    return-void
  :L29
  .line 788
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method private checkChecksum()Z
  .registers 9
  .line 411
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    const/4 v1, 0
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
  .line 412
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getLeftChar()Lcom/google/zxing/oned/rss/DataCharacter;
    move-result-object v2
  .line 413
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getRightChar()Lcom/google/zxing/oned/rss/DataCharacter;
    move-result-object v0
    if-nez v0, :L0
    return v1
  :L0
  .line 419
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/DataCharacter;->getChecksumPortion()I
    move-result v0
    const/4 v3, 2
    const/4 v4, 1
    move v5, v4
  :L1
  .line 422
    iget-object v6, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-interface { v6 }, Ljava/util/List;->size()I
    move-result v6
    if-ge v5, v6, :L4
  .line 423
    iget-object v6, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-interface { v6, v5 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
  .line 424
    invoke-virtual { v6 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getLeftChar()Lcom/google/zxing/oned/rss/DataCharacter;
    move-result-object v7
    invoke-virtual { v7 }, Lcom/google/zxing/oned/rss/DataCharacter;->getChecksumPortion()I
    move-result v7
    add-int/2addr v0, v7
    add-int/lit8 v7, v3, 1
  .line 426
    invoke-virtual { v6 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getRightChar()Lcom/google/zxing/oned/rss/DataCharacter;
    move-result-object v6
    if-eqz v6, :L2
  .line 428
    invoke-virtual { v6 }, Lcom/google/zxing/oned/rss/DataCharacter;->getChecksumPortion()I
    move-result v6
    add-int/2addr v0, v6
    add-int/lit8 v3, v3, 2
    goto :L3
  :L2
    move v3, v7
  :L3
    add-int/lit8 v5, v5, 1
    goto :L1
  :L4
  .line 433
    rem-int/lit16 v0, v0, 211
    add-int/lit8 v3, v3, -4
    mul-int/lit16 v3, v3, 211
    add-int/2addr v3, v0
  .line 437
    invoke-virtual { v2 }, Lcom/google/zxing/oned/rss/DataCharacter;->getValue()I
    move-result v0
    if-ne v3, v0, :L5
    move v1, v4
  :L5
    return v1
.end method

.method private checkRows(Ljava/util/List;I)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedRow;",
      ">;I)",
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;",
      ">;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .catch Lcom/google/zxing/NotFoundException; { :L4 .. :L5 } :L6
  .registers 7
  :L0
  .line 223
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-ge p2, v0, :L7
  .line 224
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    invoke-interface { v0, p2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;
  .line 225
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->clear()V
  .line 226
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;
  .line 227
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-virtual { v2 }, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;->getPairs()Ljava/util/List;
    move-result-object v2
    invoke-interface { v3, v2 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
    goto :L1
  :L2
  .line 229
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;->getPairs()Ljava/util/List;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/List;->addAll(Ljava/util/Collection;)Z
  .line 231
    iget-object v1, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    const/4 v2, 0
    invoke-static { v1, v2 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->isValidSequence(Ljava/util/List;Z)Z
    move-result v1
    if-eqz v1, :L6
  .line 232
    invoke-direct { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->checkChecksum()Z
    move-result v1
    if-eqz v1, :L3
  .line 233
    iget-object p1, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    return-object p1
  :L3
  .line 236
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1, p1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 237
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, p2, 1
  :L4
  .line 240
    invoke-direct { p0, v1, v0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->checkRows(Ljava/util/List;I)Ljava/util/List;
    move-result-object p1
  :L5
    return-object p1
  :L6
    add-int/lit8 p2, p2, 1
    goto :L0
  :L7
  .line 247
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method private checkRows(Z)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)",
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;",
      ">;"
    }
  .end annotation
  .catch Lcom/google/zxing/NotFoundException; { :L1 .. :L2 } :L2
  .registers 5
  .line 196
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    const/16 v1, 25
    const/4 v2, 0
    if-le v0, v1, :L0
  .line 197
    iget-object p1, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->clear()V
    return-object v2
  :L0
  .line 201
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    if-eqz p1, :L1
  .line 203
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    invoke-static { v0 }, Ljava/util/Collections;->reverse(Ljava/util/List;)V
  :L1
  .line 208
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    const/4 v1, 0
    invoke-direct { p0, v0, v1 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->checkRows(Ljava/util/List;I)Ljava/util/List;
    move-result-object v2
  :L2
    if-eqz p1, :L3
  .line 214
    iget-object p1, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    invoke-static { p1 }, Ljava/util/Collections;->reverse(Ljava/util/List;)V
  :L3
    return-object v2
.end method

.method static constructResult(Ljava/util/List;)Lcom/google/zxing/Result;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;",
      ">;)",
      "Lcom/google/zxing/Result;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .registers 8
  .line 392
    invoke-static { p0 }, Lcom/google/zxing/oned/rss/expanded/BitArrayBuilder;->buildBitArray(Ljava/util/List;)Lcom/google/zxing/common/BitArray;
    move-result-object v0
  .line 394
    invoke-static { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AbstractExpandedDecoder;->createDecoder(Lcom/google/zxing/common/BitArray;)Lcom/google/zxing/oned/rss/expanded/decoders/AbstractExpandedDecoder;
    move-result-object v0
  .line 395
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/decoders/AbstractExpandedDecoder;->parseInformation()Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
  .line 397
    invoke-interface { p0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
    invoke-virtual { v2 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getFinderPattern()Lcom/google/zxing/oned/rss/FinderPattern;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/google/zxing/oned/rss/FinderPattern;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object v2
  .line 398
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v3
    const/4 v4, 1
    sub-int/2addr v3, v4
    invoke-interface { p0, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getFinderPattern()Lcom/google/zxing/oned/rss/FinderPattern;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/FinderPattern;->getResultPoints()[Lcom/google/zxing/ResultPoint;
    move-result-object p0
  .line 400
    new-instance v3, Lcom/google/zxing/Result;
    const/4 v5, 4
    new-array v5, v5, [Lcom/google/zxing/ResultPoint;
    aget-object v6, v2, v1
    aput-object v6, v5, v1
    aget-object v2, v2, v4
    aput-object v2, v5, v4
    const/4 v2, 2
    aget-object v1, p0, v1
    aput-object v1, v5, v2
    const/4 v1, 3
    aget-object p0, p0, v4
    aput-object p0, v5, v1
    sget-object p0, Lcom/google/zxing/BarcodeFormat;->RSS_EXPANDED:Lcom/google/zxing/BarcodeFormat;
    const/4 v1, 0
    invoke-direct { v3, v0, v1, v5, p0 }, Lcom/google/zxing/Result;-><init>(Ljava/lang/String;[B[Lcom/google/zxing/ResultPoint;Lcom/google/zxing/BarcodeFormat;)V
  .line 406
    sget-object p0, Lcom/google/zxing/ResultMetadataType;->SYMBOLOGY_IDENTIFIER:Lcom/google/zxing/ResultMetadataType;
    const-string v0, "]e0"
    invoke-virtual { v3, p0, v0 }, Lcom/google/zxing/Result;->putMetadata(Lcom/google/zxing/ResultMetadataType;Ljava/lang/Object;)V
    return-object v3
.end method

.method private findNextPair(Lcom/google/zxing/common/BitArray;Ljava/util/List;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/common/BitArray;",
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;",
      ">;I)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 15
  .line 498
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getDecodeFinderCounters()[I
    move-result-object v0
    const/4 v1, 0
  .line 499
    aput v1, v0, v1
    const/4 v2, 1
  .line 500
    aput v1, v0, v2
    const/4 v3, 2
  .line 501
    aput v1, v0, v3
    const/4 v4, 3
  .line 502
    aput v1, v0, v4
  .line 504
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v5
    if-ltz p3, :L0
    goto :L2
  :L0
  .line 509
    invoke-interface { p2 }, Ljava/util/List;->isEmpty()Z
    move-result p3
    if-eqz p3, :L1
    move p3, v1
    goto :L2
  :L1
  .line 512
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result p3
    sub-int/2addr p3, v2
    invoke-interface { p2, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
  .line 513
    invoke-virtual { p3 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getFinderPattern()Lcom/google/zxing/oned/rss/FinderPattern;
    move-result-object p3
    invoke-virtual { p3 }, Lcom/google/zxing/oned/rss/FinderPattern;->getStartEnd()[I
    move-result-object p3
    aget p3, p3, v2
  :L2
  .line 515
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result p2
    rem-int/2addr p2, v3
    if-eqz p2, :L3
    move p2, v2
    goto :L4
  :L3
    move p2, v1
  :L4
  .line 516
    iget-boolean v6, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->startFromEven:Z
    if-eqz v6, :L5
    xor-int/lit8 p2, p2, 1
  :L5
    move v6, v1
  :L6
    if-ge p3, v5, :L8
  .line 522
    invoke-virtual { p1, p3 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v6
    xor-int/lit8 v7, v6, 1
    if-eqz v6, :L7
    move v6, v7
    goto :L8
  :L7
    add-int/lit8 p3, p3, 1
    move v6, v7
    goto :L6
  :L8
    move v8, v1
    move v7, v6
    move v6, p3
  :L9
    if-ge p3, v5, :L17
  .line 532
    invoke-virtual { p1, p3 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v9
    if-eq v9, v7, :L10
  .line 533
    aget v9, v0, v8
    add-int/2addr v9, v2
    aput v9, v0, v8
    goto :L16
  :L10
    if-ne v8, v4, :L14
    if-eqz p2, :L11
  .line 537
    invoke-static { v0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->reverseCounters([I)V
  :L11
  .line 540
    invoke-static { v0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->isFinderPattern([I)Z
    move-result v9
    if-eqz v9, :L12
  .line 541
    iget-object p1, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->startEnd:[I
    aput v6, p1, v1
  .line 542
    aput p3, p1, v2
    return-void
  :L12
    if-eqz p2, :L13
  .line 547
    invoke-static { v0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->reverseCounters([I)V
  :L13
  .line 550
    aget v9, v0, v1
    aget v10, v0, v2
    add-int/2addr v9, v10
    add-int/2addr v6, v9
  .line 551
    aget v9, v0, v3
    aput v9, v0, v1
  .line 552
    aget v9, v0, v4
    aput v9, v0, v2
  .line 553
    aput v1, v0, v3
  .line 554
    aput v1, v0, v4
    add-int/lit8 v8, v8, -1
    goto :L15
  :L14
    add-int/lit8 v8, v8, 1
  :L15
  .line 559
    aput v2, v0, v8
    xor-int/lit8 v7, v7, 1
  :L16
    add-int/lit8 p3, p3, 1
    goto :L9
  :L17
  .line 563
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method private static getNextSecondBar(Lcom/google/zxing/common/BitArray;I)I
  .registers 3
  .line 442
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v0
    if-eqz v0, :L0
  .line 443
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitArray;->getNextUnset(I)I
    move-result p1
  .line 444
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitArray;->getNextSet(I)I
    move-result p0
    goto :L1
  :L0
  .line 446
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitArray;->getNextSet(I)I
    move-result p1
  .line 447
    invoke-virtual { p0, p1 }, Lcom/google/zxing/common/BitArray;->getNextUnset(I)I
    move-result p0
  :L1
    return p0
.end method

.method private static isNotA1left(Lcom/google/zxing/oned/rss/FinderPattern;ZZ)Z
  .registers 3
  .line 739
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/FinderPattern;->getValue()I
    move-result p0
    if-nez p0, :L1
    if-eqz p1, :L1
    if-nez p2, :L0
    goto :L1
  :L0
    const/4 p0, 0
    goto :L2
  :L1
    const/4 p0, 1
  :L2
    return p0
.end method

.method private static isPartialRow(Ljava/lang/Iterable;Ljava/lang/Iterable;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Iterable<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;",
      ">;",
      "Ljava/lang/Iterable<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedRow;",
      ">;)Z"
    }
  .end annotation
  .registers 7
  .line 362
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L4
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;
  .line 364
    invoke-interface { p0 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
  .line 366
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;->getPairs()Ljava/util/List;
    move-result-object v3
    invoke-interface { v3 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L2
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L0
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
  .line 367
    invoke-virtual { v2, v4 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L2
    goto :L1
  :L3
    const/4 p0, 1
    return p0
  :L4
    const/4 p0, 0
    return p0
.end method

.method private static isValidSequence(Ljava/util/List;Z)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;",
      ">;Z)Z"
    }
  .end annotation
  .registers 10
  .line 253
    sget-object v0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->FINDER_PATTERN_SEQUENCES:[[I
    array-length v1, v0
    const/4 v2, 0
    move v3, v2
  :L0
    if-ge v3, v1, :L7
    aget-object v4, v0, v3
  .line 254
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v5
    array-length v6, v4
    if-eqz p1, :L1
    if-ne v5, v6, :L6
    goto :L2
  :L1
    if-gt v5, v6, :L6
  :L2
    move v5, v2
  :L3
  .line 257
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v6
    if-ge v5, v6, :L5
  .line 258
    invoke-interface { p0, v5 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
    invoke-virtual { v6 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getFinderPattern()Lcom/google/zxing/oned/rss/FinderPattern;
    move-result-object v6
    invoke-virtual { v6 }, Lcom/google/zxing/oned/rss/FinderPattern;->getValue()I
    move-result v6
    aget v7, v4, v5
    if-eq v6, v7, :L4
    goto :L6
  :L4
    add-int/lit8 v5, v5, 1
    goto :L3
  :L5
    const/4 p0, 1
    return p0
  :L6
    add-int/lit8 v3, v3, 1
    goto :L0
  :L7
    return v2
.end method

.method private static mayFollow(Ljava/util/List;I)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;",
      ">;I)Z"
    }
  .end annotation
  .registers 12
  .line 276
    invoke-interface { p0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    const/4 v1, 1
    if-eqz v0, :L0
    return v1
  :L0
  .line 280
    sget-object v0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->FINDER_PATTERN_SEQUENCES:[[I
    array-length v2, v0
    const/4 v3, 0
    move v4, v3
  :L1
    if-ge v4, v2, :L8
    aget-object v5, v0, v4
  .line 281
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v6
    add-int/2addr v6, v1
    array-length v7, v5
    if-gt v6, v7, :L7
  .line 283
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v6
  :L2
    array-length v7, v5
    if-ge v6, v7, :L7
  .line 284
    aget v7, v5, v6
    if-ne v7, p1, :L6
    move v7, v3
  :L3
  .line 288
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v8
    if-ge v7, v8, :L5
    sub-int v8, v6, v7
    sub-int/2addr v8, v1
  .line 289
    aget v8, v5, v8
  .line 290
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v9
    sub-int/2addr v9, v7
    sub-int/2addr v9, v1
    invoke-interface { p0, v9 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
    invoke-virtual { v9 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getFinderPattern()Lcom/google/zxing/oned/rss/FinderPattern;
    move-result-object v9
    invoke-virtual { v9 }, Lcom/google/zxing/oned/rss/FinderPattern;->getValue()I
    move-result v9
    if-eq v8, v9, :L4
    goto :L6
  :L4
    add-int/lit8 v7, v7, 1
    goto :L3
  :L5
    return v1
  :L6
    add-int/lit8 v6, v6, 1
    goto :L2
  :L7
    add-int/lit8 v4, v4, 1
    goto :L1
  :L8
    return v3
.end method

.method private parseFoundFinderPattern(Lcom/google/zxing/common/BitArray;IZLjava/util/List;)Lcom/google/zxing/oned/rss/FinderPattern;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/common/BitArray;",
      "IZ",
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;",
      ">;)",
      "Lcom/google/zxing/oned/rss/FinderPattern;"
    }
  .end annotation
  .catch Lcom/google/zxing/NotFoundException; { :L4 .. :L5 } :L9
  .registers 14
    const/4 v0, 0
    const/4 v1, 1
    if-eqz p3, :L2
  .line 587
    iget-object p3, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->startEnd:[I
    aget p3, p3, v0
    sub-int/2addr p3, v1
  :L0
    if-ltz p3, :L1
  .line 589
    invoke-virtual { p1, p3 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v2
    if-nez v2, :L1
    add-int/lit8 p3, p3, -1
    goto :L0
  :L1
    add-int/2addr p3, v1
  .line 594
    iget-object p1, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->startEnd:[I
    aget v2, p1, v0
    sub-int/2addr v2, p3
  .line 596
    aget p1, p1, v1
    move v7, p1
    move v6, p3
    goto :L3
  :L2
  .line 601
    iget-object p3, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->startEnd:[I
    aget v2, p3, v0
  .line 603
    aget p3, p3, v1
    add-int/2addr p3, v1
    invoke-virtual { p1, p3 }, Lcom/google/zxing/common/BitArray;->getNextUnset(I)I
    move-result p1
  .line 604
    iget-object p3, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->startEnd:[I
    aget p3, p3, v1
    sub-int p3, p1, p3
    move v7, p1
    move v6, v2
    move v2, p3
  :L3
  .line 608
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getDecodeFinderCounters()[I
    move-result-object p1
  .line 609
    array-length p3, p1
    sub-int/2addr p3, v1
    invoke-static { p1, v0, p1, v1, p3 }, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
  .line 611
    aput v2, p1, v0
    const/4 p3, 0
  :L4
  .line 614
    sget-object v2, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->FINDER_PATTERNS:[[I
    invoke-static { p1, v2 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->parseFinderValue([I[[I)I
    move-result v4
  :L5
  .line 620
    invoke-static { p4, v4 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->mayFollow(Ljava/util/List;I)Z
    move-result p1
    if-nez p1, :L6
    return-object p3
  :L6
  .line 626
    invoke-interface { p4 }, Ljava/util/List;->isEmpty()Z
    move-result p1
    if-nez p1, :L8
  .line 627
    invoke-interface { p4 }, Ljava/util/List;->size()I
    move-result p1
    sub-int/2addr p1, v1
    invoke-interface { p4, p1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
  .line 628
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getFinderPattern()Lcom/google/zxing/oned/rss/FinderPattern;
    move-result-object p4
    invoke-virtual { p4 }, Lcom/google/zxing/oned/rss/FinderPattern;->getStartEnd()[I
    move-result-object p4
    aget p4, p4, v0
  .line 629
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->getFinderPattern()Lcom/google/zxing/oned/rss/FinderPattern;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/google/zxing/oned/rss/FinderPattern;->getStartEnd()[I
    move-result-object p1
    aget p1, p1, v1
    sub-int p4, p1, p4
    int-to-float p4, p4
    const/high16 v0, 16752
    div-float/2addr p4, v0
    const/high16 v0, 16776
    mul-float/2addr p4, v0
    int-to-float p1, p1
    const/high16 v0, 16384
    mul-float/2addr p4, v0
    const v0, 1063675494
    mul-float/2addr v0, p4
    add-float/2addr v0, p1
    const v1, 1066192077
    mul-float/2addr p4, v1
    add-float/2addr p1, p4
    int-to-float p4, v6
    cmpg-float v0, p4, v0
    if-ltz v0, :L7
    cmpl-float p1, p4, p1
    if-lez p1, :L8
  :L7
    return-object p3
  :L8
  .line 639
    new-instance p1, Lcom/google/zxing/oned/rss/FinderPattern;
    filled-new-array { v6, v7 }, [I
    move-result-object v5
    move-object v3, p1
    move v8, p2
    invoke-direct/range { v3 .. v8 }, Lcom/google/zxing/oned/rss/FinderPattern;-><init>(I[IIII)V
    return-object p1
  :L9
    return-object p3
.end method

.method private static removePartialRows(Ljava/util/Collection;Ljava/util/Collection;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;",
      ">;",
      "Ljava/util/Collection<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedRow;",
      ">;)V"
    }
  .end annotation
  .registers 5
  .line 342
    invoke-interface { p1 }, Ljava/util/Collection;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
  .line 343
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;
  .line 344
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;->getPairs()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    invoke-interface { p0 }, Ljava/util/Collection;->size()I
    move-result v2
    if-eq v1, v2, :L0
  .line 346
    invoke-virtual { v0 }, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;->getPairs()Ljava/util/List;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
  .line 347
    invoke-interface { p0, v1 }, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
    goto :L0
  :L2
  .line 354
    invoke-interface { p1 }, Ljava/util/Iterator;->remove()V
    goto :L0
  :L3
    return-void
.end method

.method private static reverseCounters([I)V
  .registers 6
  .line 567
    array-length v0, p0
    const/4 v1, 0
  :L0
  .line 568
    div-int/lit8 v2, v0, 2
    if-ge v1, v2, :L1
  .line 569
    aget v2, p0, v1
    sub-int v3, v0, v1
    add-int/lit8 v3, v3, -1
  .line 570
    aget v4, p0, v3
    aput v4, p0, v1
  .line 571
    aput v2, p0, v3
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method private storeRow(I)V
  .registers 7
    const/4 v0, 0
    move v1, v0
    move v2, v1
  :L0
  .line 313
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    if-ge v1, v3, :L2
  .line 314
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    invoke-interface { v3, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;
  .line 315
    invoke-virtual { v3 }, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;->getRowNumber()I
    move-result v4
    if-le v4, p1, :L1
  .line 316
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-virtual { v3, v0 }, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;->isEquivalent(Ljava/util/List;)Z
    move-result v0
    goto :L2
  :L1
  .line 319
    iget-object v2, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-virtual { v3, v2 }, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;->isEquivalent(Ljava/util/List;)Z
    move-result v2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    if-nez v0, :L5
    if-eqz v2, :L3
    goto :L5
  :L3
  .line 331
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    iget-object v2, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    invoke-static { v0, v2 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->isPartialRow(Ljava/lang/Iterable;Ljava/lang/Iterable;)Z
    move-result v0
    if-eqz v0, :L4
    return-void
  :L4
  .line 335
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    new-instance v2, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-direct { v2, v3, p1 }, Lcom/google/zxing/oned/rss/expanded/ExpandedRow;-><init>(Ljava/util/List;I)V
    invoke-interface { v0, v1, v2 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  .line 337
    iget-object p1, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    invoke-static { p1, v0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->removePartialRows(Ljava/util/Collection;Ljava/util/Collection;)V
  :L5
    return-void
.end method

.method decodeDataCharacter(Lcom/google/zxing/common/BitArray;Lcom/google/zxing/oned/rss/FinderPattern;ZZ)Lcom/google/zxing/oned/rss/DataCharacter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .registers 20
    move-object/from16 v0, p1
  .line 646
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getDataCharacterCounters()[I
    move-result-object v1
    const/4 v2, 0
  .line 647
    invoke-static { v1, v2 }, Ljava/util/Arrays;->fill([II)V
    const/4 v3, 1
    if-eqz p4, :L0
  .line 650
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/oned/rss/FinderPattern;->getStartEnd()[I
    move-result-object v4
    aget v4, v4, v2
    invoke-static { v0, v4, v1 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->recordPatternInReverse(Lcom/google/zxing/common/BitArray;I[I)V
    goto :L2
  :L0
  .line 652
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/oned/rss/FinderPattern;->getStartEnd()[I
    move-result-object v4
    aget v4, v4, v3
    invoke-static { v0, v4, v1 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->recordPattern(Lcom/google/zxing/common/BitArray;I[I)V
  .line 654
    array-length v0, v1
    sub-int/2addr v0, v3
    move v4, v2
  :L1
    if-ge v4, v0, :L2
  .line 655
    aget v5, v1, v4
  .line 656
    aget v6, v1, v0
    aput v6, v1, v4
  .line 657
    aput v5, v1, v0
    add-int/lit8 v4, v4, 1
    add-int/lit8 v0, v0, -1
    goto :L1
  :L2
  .line 662
    invoke-static { v1 }, Lcom/google/zxing/common/detector/MathUtils;->sum([I)I
    move-result v0
    int-to-float v0, v0
    const/16 v4, 17
    int-to-float v5, v4
    div-float/2addr v0, v5
  .line 665
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/oned/rss/FinderPattern;->getStartEnd()[I
    move-result-object v5
    aget v5, v5, v3
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/oned/rss/FinderPattern;->getStartEnd()[I
    move-result-object v6
    aget v6, v6, v2
    sub-int/2addr v5, v6
    int-to-float v5, v5
    const/high16 v6, 16752
    div-float/2addr v5, v6
    sub-float v6, v0, v5
  .line 666
    invoke-static { v6 }, Ljava/lang/Math;->abs(F)F
    move-result v6
    div-float/2addr v6, v5
    const v5, 1050253722
    cmpl-float v6, v6, v5
    if-gtz v6, :L20
  .line 670
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getOddCounts()[I
    move-result-object v6
  .line 671
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getEvenCounts()[I
    move-result-object v7
  .line 672
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getOddRoundingErrors()[F
    move-result-object v8
  .line 673
    invoke-virtual { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getEvenRoundingErrors()[F
    move-result-object v9
    move v10, v2
  :L3
  .line 675
    array-length v11, v1
    if-ge v10, v11, :L10
  .line 676
    aget v11, v1, v10
    int-to-float v11, v11
    const/high16 v12, 16256
    mul-float/2addr v11, v12
    div-float/2addr v11, v0
    const/high16 v12, 16128
    add-float/2addr v12, v11
    float-to-int v12, v12
    if-ge v12, v3, :L5
    cmpg-float v12, v11, v5
    if-ltz v12, :L4
    move v12, v3
    goto :L7
  :L4
  .line 680
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
  :L5
    const/16 v13, 8
    if-le v12, v13, :L7
    const v12, 1091253043
    cmpl-float v12, v11, v12
    if-gtz v12, :L6
    move v12, v13
    goto :L7
  :L6
  .line 685
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
  :L7
  .line 689
    div-int/lit8 v13, v10, 2
    and-int/lit8 v14, v10, 1
    if-nez v14, :L8
  .line 691
    aput v12, v6, v13
    int-to-float v12, v12
    sub-float/2addr v11, v12
  .line 692
    aput v11, v8, v13
    goto :L9
  :L8
  .line 694
    aput v12, v7, v13
    int-to-float v12, v12
    sub-float/2addr v11, v12
  .line 695
    aput v11, v9, v13
  :L9
    add-int/lit8 v10, v10, 1
    goto :L3
  :L10
    move-object v10, p0
  .line 699
    invoke-direct { p0, v4 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->adjustOddEvenCounts(I)V
  .line 701
    invoke-virtual/range { p2 .. p2 }, Lcom/google/zxing/oned/rss/FinderPattern;->getValue()I
    move-result v0
    const/4 v1, 4
    mul-int/2addr v0, v1
    const/4 v4, 2
    if-eqz p3, :L11
    move v5, v2
    goto :L12
  :L11
    move v5, v4
  :L12
    add-int/2addr v0, v5
    xor-int/lit8 v5, p4, 1
    add-int/2addr v0, v5
    sub-int/2addr v0, v3
  .line 705
    array-length v5, v6
    sub-int/2addr v5, v3
    move v8, v2
    move v9, v8
  :L13
    if-ltz v5, :L15
  .line 706
    invoke-static/range { p2 .. p4 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->isNotA1left(Lcom/google/zxing/oned/rss/FinderPattern;ZZ)Z
    move-result v11
    if-eqz v11, :L14
  .line 707
    sget-object v11, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->WEIGHTS:[[I
    aget-object v11, v11, v0
    mul-int/lit8 v12, v5, 2
    aget v11, v11, v12
  .line 708
    aget v12, v6, v5
    mul-int/2addr v12, v11
    add-int/2addr v8, v12
  :L14
  .line 710
    aget v11, v6, v5
    add-int/2addr v9, v11
    add-int/lit8 v5, v5, -1
    goto :L13
  :L15
  .line 713
    array-length v5, v7
    sub-int/2addr v5, v3
    move v11, v2
  :L16
    if-ltz v5, :L18
  .line 714
    invoke-static/range { p2 .. p4 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->isNotA1left(Lcom/google/zxing/oned/rss/FinderPattern;ZZ)Z
    move-result v12
    if-eqz v12, :L17
  .line 715
    sget-object v12, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->WEIGHTS:[[I
    aget-object v12, v12, v0
    mul-int/lit8 v13, v5, 2
    add-int/2addr v13, v3
    aget v12, v12, v13
  .line 716
    aget v13, v7, v5
    mul-int/2addr v13, v12
    add-int/2addr v11, v13
  :L17
    add-int/lit8 v5, v5, -1
    goto :L16
  :L18
    add-int/2addr v8, v11
    and-int/lit8 v0, v9, 1
    if-nez v0, :L19
    const/16 v0, 13
    if-gt v9, v0, :L19
    if-lt v9, v1, :L19
    sub-int/2addr v0, v9
  .line 725
    div-int/2addr v0, v4
  .line 726
    sget-object v1, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->SYMBOL_WIDEST:[I
    aget v1, v1, v0
    rsub-int/lit8 v4, v1, 9
  .line 728
    invoke-static { v6, v1, v3 }, Lcom/google/zxing/oned/rss/RSSUtils;->getRSSvalue([IIZ)I
    move-result v1
  .line 729
    invoke-static { v7, v4, v2 }, Lcom/google/zxing/oned/rss/RSSUtils;->getRSSvalue([IIZ)I
    move-result v2
  .line 730
    sget-object v3, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->EVEN_TOTAL_SUBSET:[I
    aget v3, v3, v0
  .line 731
    sget-object v4, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->GSUM:[I
    aget v0, v4, v0
    mul-int/2addr v1, v3
    add-int/2addr v1, v2
    add-int/2addr v1, v0
  .line 734
    new-instance v0, Lcom/google/zxing/oned/rss/DataCharacter;
    invoke-direct { v0, v1, v8 }, Lcom/google/zxing/oned/rss/DataCharacter;-><init>(II)V
    return-object v0
  :L19
  .line 722
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
  :L20
    move-object v10, p0
  .line 667
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object v0
    throw v0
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
      Lcom/google/zxing/NotFoundException;,
      Lcom/google/zxing/FormatException;
    }
  .end annotation
  .catch Lcom/google/zxing/NotFoundException; { :L0 .. :L1 } :L2
  .registers 4
    const/4 p3, 0
  .line 137
    iput-boolean p3, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->startFromEven:Z
  :L0
  .line 139
    invoke-virtual { p0, p1, p2 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->decodeRow2pairs(ILcom/google/zxing/common/BitArray;)Ljava/util/List;
    move-result-object p3
    invoke-static { p3 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->constructResult(Ljava/util/List;)Lcom/google/zxing/Result;
    move-result-object p1
  :L1
    return-object p1
  :L2
    const/4 p3, 1
  .line 144
    iput-boolean p3, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->startFromEven:Z
  .line 145
    invoke-virtual { p0, p1, p2 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->decodeRow2pairs(ILcom/google/zxing/common/BitArray;)Ljava/util/List;
    move-result-object p1
    invoke-static { p1 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->constructResult(Ljava/util/List;)Lcom/google/zxing/Result;
    move-result-object p1
    return-object p1
.end method

.method decodeRow2pairs(ILcom/google/zxing/common/BitArray;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Lcom/google/zxing/common/BitArray;",
      ")",
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;",
      ">;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .catch Lcom/google/zxing/NotFoundException; { :L1 .. :L2 } :L3
  .registers 8
  .line 156
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    const/4 v0, 0
    move v1, v0
  :L0
    const/4 v2, 1
    if-nez v1, :L5
  :L1
  .line 160
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-virtual { p0, p2, v3, p1 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->retrieveNextPair(Lcom/google/zxing/common/BitArray;Ljava/util/List;I)Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
    move-result-object v4
    invoke-interface { v3, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    goto :L0
  :L3
    move-exception v1
  .line 162
    iget-object v3, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-interface { v3 }, Ljava/util/List;->isEmpty()Z
    move-result v3
    if-nez v3, :L4
    move v1, v2
    goto :L0
  :L4
  .line 163
    throw v1
  :L5
  .line 170
    invoke-direct { p0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->checkChecksum()Z
    move-result p2
    if-eqz p2, :L6
    iget-object p2, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-static { p2, v2 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->isValidSequence(Ljava/util/List;Z)Z
    move-result p2
    if-eqz p2, :L6
  .line 171
    iget-object p1, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    return-object p1
  :L6
  .line 174
    iget-object p2, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    invoke-interface { p2 }, Ljava/util/List;->isEmpty()Z
    move-result p2
  .line 175
    invoke-direct { p0, p1 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->storeRow(I)V
    if-nez p2, :L8
  .line 179
    invoke-direct { p0, v0 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->checkRows(Z)Ljava/util/List;
    move-result-object p1
    if-eqz p1, :L7
    return-object p1
  :L7
  .line 183
    invoke-direct { p0, v2 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->checkRows(Z)Ljava/util/List;
    move-result-object p1
    if-eqz p1, :L8
    return-object p1
  :L8
  .line 189
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
.end method

.method getRows()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedRow;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 387
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    return-object v0
.end method

.method public reset()V
  .registers 2
  .line 150
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->pairs:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
  .line 151
    iget-object v0, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->rows:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    return-void
.end method

.method retrieveNextPair(Lcom/google/zxing/common/BitArray;Ljava/util/List;I)Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/zxing/common/BitArray;",
      "Ljava/util/List<",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;",
      ">;I)",
      "Lcom/google/zxing/oned/rss/expanded/ExpandedPair;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/NotFoundException;
    }
  .end annotation
  .catch Lcom/google/zxing/NotFoundException; { :L4 .. :L5 } :L6
  .catch Lcom/google/zxing/NotFoundException; { :L9 .. :L10 } :L10
  .registers 12
  .line 455
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result v0
    rem-int/lit8 v0, v0, 2
    const/4 v1, 1
    const/4 v2, 0
    if-nez v0, :L0
    move v0, v1
    goto :L1
  :L0
    move v0, v2
  :L1
  .line 456
    iget-boolean v3, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->startFromEven:Z
    if-eqz v3, :L2
    xor-int/lit8 v0, v0, 1
  :L2
    const/4 v3, 0
    const/4 v4, -1
    move v5, v1
    move-object v6, v3
  :L3
  .line 466
    invoke-direct { p0, p1, p2, v4 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->findNextPair(Lcom/google/zxing/common/BitArray;Ljava/util/List;I)V
  .line 467
    invoke-direct { p0, p1, p3, v0, p2 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->parseFoundFinderPattern(Lcom/google/zxing/common/BitArray;IZLjava/util/List;)Lcom/google/zxing/oned/rss/FinderPattern;
    move-result-object v7
    if-nez v7, :L4
  .line 469
    iget-object v4, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->startEnd:[I
    aget v4, v4, v2
    invoke-static { p1, v4 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getNextSecondBar(Lcom/google/zxing/common/BitArray;I)I
    move-result v4
    goto :L7
  :L4
  .line 472
    invoke-virtual { p0, p1, v7, v0, v1 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->decodeDataCharacter(Lcom/google/zxing/common/BitArray;Lcom/google/zxing/oned/rss/FinderPattern;ZZ)Lcom/google/zxing/oned/rss/DataCharacter;
    move-result-object v6
  :L5
    move v5, v2
    goto :L7
  :L6
  .line 475
    iget-object v4, p0, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->startEnd:[I
    aget v4, v4, v2
    invoke-static { p1, v4 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->getNextSecondBar(Lcom/google/zxing/common/BitArray;I)I
    move-result v4
  :L7
    if-nez v5, :L3
  .line 483
    invoke-interface { p2 }, Ljava/util/List;->isEmpty()Z
    move-result p3
    if-nez p3, :L9
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result p3
    sub-int/2addr p3, v1
    invoke-interface { p2, p3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
    invoke-virtual { p2 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;->mustBeLast()Z
    move-result p2
    if-nez p2, :L8
    goto :L9
  :L8
  .line 484
    invoke-static { }, Lcom/google/zxing/NotFoundException;->getNotFoundInstance()Lcom/google/zxing/NotFoundException;
    move-result-object p1
    throw p1
  :L9
  .line 489
    invoke-virtual { p0, p1, v7, v0, v2 }, Lcom/google/zxing/oned/rss/expanded/RSSExpandedReader;->decodeDataCharacter(Lcom/google/zxing/common/BitArray;Lcom/google/zxing/oned/rss/FinderPattern;ZZ)Lcom/google/zxing/oned/rss/DataCharacter;
    move-result-object v3
  :L10
  .line 493
    new-instance p1, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;
    invoke-direct { p1, v6, v3, v7 }, Lcom/google/zxing/oned/rss/expanded/ExpandedPair;-><init>(Lcom/google/zxing/oned/rss/DataCharacter;Lcom/google/zxing/oned/rss/DataCharacter;Lcom/google/zxing/oned/rss/FinderPattern;)V
    return-object p1
.end method
