.class public final Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;
.super Ljava/lang/Object;
.source "ErrorCorrection.java"

.field private final static ALOG:[I

.field private final static FACTORS:[[I

.field private final static FACTOR_SETS:[I

.field private final static LOG:[I

.field private final static MODULO_VALUE:I = 301

.method static constructor <clinit>()V
  .registers 21
    const/16 v0, 16
  .line 28
    new-array v0, v0, [I
    fill-array-data v0, :L3
    sput-object v0, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->FACTOR_SETS:[I
    const/16 v0, 15
    const/16 v1, 111
    const/16 v2, 228
    const/16 v3, 48
    const/16 v4, 62
  .line 34
    filled-new-array { v2, v3, v0, v1, v4 }, [I
    move-result-object v5
    const/4 v0, 7
    new-array v6, v0, [I
    fill-array-data v6, :L4
    const/16 v0, 10
    new-array v7, v0, [I
    fill-array-data v7, :L5
    const/16 v0, 11
    new-array v8, v0, [I
    fill-array-data v8, :L6
    const/16 v0, 12
    new-array v9, v0, [I
    fill-array-data v9, :L7
    const/16 v0, 14
    new-array v10, v0, [I
    fill-array-data v10, :L8
    const/16 v0, 18
    new-array v11, v0, [I
    fill-array-data v11, :L9
    const/16 v0, 20
    new-array v12, v0, [I
    fill-array-data v12, :L10
    const/16 v0, 24
    new-array v13, v0, [I
    fill-array-data v13, :L11
    const/16 v0, 28
    new-array v14, v0, [I
    fill-array-data v14, :L12
    const/16 v0, 36
    new-array v15, v0, [I
    fill-array-data v15, :L13
    const/16 v0, 42
    new-array v0, v0, [I
    fill-array-data v0, :L14
    new-array v1, v3, [I
    fill-array-data v1, :L15
    const/16 v2, 56
    new-array v2, v2, [I
    fill-array-data v2, :L16
    new-array v3, v4, [I
    fill-array-data v3, :L17
    const/16 v4, 68
    new-array v4, v4, [I
    fill-array-data v4, :L18
    move-object/from16 v16, v0
    move-object/from16 v17, v1
    move-object/from16 v18, v2
    move-object/from16 v19, v3
    move-object/from16 v20, v4
    filled-new-array/range { v5 .. v20 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->FACTORS:[[I
    const/16 v0, 256
  .line 77
    new-array v0, v0, [I
    sput-object v0, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->LOG:[I
    const/16 v0, 255
  .line 78
    new-array v1, v0, [I
    sput-object v1, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->ALOG:[I
    const/4 v1, 1
    const/4 v2, 0
  :L0
    if-ge v2, v0, :L2
  .line 82
    sget-object v3, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->ALOG:[I
    aput v1, v3, v2
  .line 83
    sget-object v3, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->LOG:[I
    aput v2, v3, v1
    mul-int/lit8 v1, v1, 2
    const/16 v3, 256
    if-lt v1, v3, :L1
    xor-int/lit16 v1, v1, 301
  :L1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L2
    return-void
  :L3
  .array-data 4
    5t 0t 0t 0t
    7t 0t 0t 0t
    10t 0t 0t 0t
    11t 0t 0t 0t
    12t 0t 0t 0t
    14t 0t 0t 0t
    18t 0t 0t 0t
    20t 0t 0t 0t
    24t 0t 0t 0t
    28t 0t 0t 0t
    36t 0t 0t 0t
    42t 0t 0t 0t
    48t 0t 0t 0t
    56t 0t 0t 0t
    62t 0t 0t 0t
    68t 0t 0t 0t
  .end array-data
  :L4
  .array-data 4
    23t 0t 0t 0t
    68t 0t 0t 0t
    -112t 0t 0t 0t
    -122t 0t 0t 0t
    -16t 0t 0t 0t
    92t 0t 0t 0t
    -2t 0t 0t 0t
  .end array-data
  :L5
  .array-data 4
    28t 0t 0t 0t
    24t 0t 0t 0t
    -71t 0t 0t 0t
    -90t 0t 0t 0t
    -33t 0t 0t 0t
    -8t 0t 0t 0t
    116t 0t 0t 0t
    -1t 0t 0t 0t
    110t 0t 0t 0t
    61t 0t 0t 0t
  .end array-data
  :L6
  .array-data 4
    -81t 0t 0t 0t
    -118t 0t 0t 0t
    -51t 0t 0t 0t
    12t 0t 0t 0t
    -62t 0t 0t 0t
    -88t 0t 0t 0t
    39t 0t 0t 0t
    -11t 0t 0t 0t
    60t 0t 0t 0t
    97t 0t 0t 0t
    120t 0t 0t 0t
  .end array-data
  :L7
  .array-data 4
    41t 0t 0t 0t
    -103t 0t 0t 0t
    -98t 0t 0t 0t
    91t 0t 0t 0t
    61t 0t 0t 0t
    42t 0t 0t 0t
    -114t 0t 0t 0t
    -43t 0t 0t 0t
    97t 0t 0t 0t
    -78t 0t 0t 0t
    100t 0t 0t 0t
    -14t 0t 0t 0t
  .end array-data
  :L8
  .array-data 4
    -100t 0t 0t 0t
    97t 0t 0t 0t
    -64t 0t 0t 0t
    -4t 0t 0t 0t
    95t 0t 0t 0t
    9t 0t 0t 0t
    -99t 0t 0t 0t
    119t 0t 0t 0t
    -118t 0t 0t 0t
    45t 0t 0t 0t
    18t 0t 0t 0t
    -70t 0t 0t 0t
    83t 0t 0t 0t
    -71t 0t 0t 0t
  .end array-data
  :L9
  .array-data 4
    83t 0t 0t 0t
    -61t 0t 0t 0t
    100t 0t 0t 0t
    39t 0t 0t 0t
    -68t 0t 0t 0t
    75t 0t 0t 0t
    66t 0t 0t 0t
    61t 0t 0t 0t
    -15t 0t 0t 0t
    -43t 0t 0t 0t
    109t 0t 0t 0t
    -127t 0t 0t 0t
    94t 0t 0t 0t
    -2t 0t 0t 0t
    -31t 0t 0t 0t
    48t 0t 0t 0t
    90t 0t 0t 0t
    -68t 0t 0t 0t
  .end array-data
  :L10
  .array-data 4
    15t 0t 0t 0t
    -61t 0t 0t 0t
    -12t 0t 0t 0t
    9t 0t 0t 0t
    -23t 0t 0t 0t
    71t 0t 0t 0t
    -88t 0t 0t 0t
    2t 0t 0t 0t
    -68t 0t 0t 0t
    -96t 0t 0t 0t
    -103t 0t 0t 0t
    -111t 0t 0t 0t
    -3t 0t 0t 0t
    79t 0t 0t 0t
    108t 0t 0t 0t
    82t 0t 0t 0t
    27t 0t 0t 0t
    -82t 0t 0t 0t
    -70t 0t 0t 0t
    -84t 0t 0t 0t
  .end array-data
  :L11
  .array-data 4
    52t 0t 0t 0t
    -66t 0t 0t 0t
    88t 0t 0t 0t
    -51t 0t 0t 0t
    109t 0t 0t 0t
    39t 0t 0t 0t
    -80t 0t 0t 0t
    21t 0t 0t 0t
    -101t 0t 0t 0t
    -59t 0t 0t 0t
    -5t 0t 0t 0t
    -33t 0t 0t 0t
    -101t 0t 0t 0t
    21t 0t 0t 0t
    5t 0t 0t 0t
    -84t 0t 0t 0t
    -2t 0t 0t 0t
    124t 0t 0t 0t
    12t 0t 0t 0t
    -75t 0t 0t 0t
    -72t 0t 0t 0t
    96t 0t 0t 0t
    50t 0t 0t 0t
    -63t 0t 0t 0t
  .end array-data
  :L12
  .array-data 4
    -45t 0t 0t 0t
    -25t 0t 0t 0t
    43t 0t 0t 0t
    97t 0t 0t 0t
    71t 0t 0t 0t
    96t 0t 0t 0t
    103t 0t 0t 0t
    -82t 0t 0t 0t
    37t 0t 0t 0t
    -105t 0t 0t 0t
    -86t 0t 0t 0t
    53t 0t 0t 0t
    75t 0t 0t 0t
    34t 0t 0t 0t
    -7t 0t 0t 0t
    121t 0t 0t 0t
    17t 0t 0t 0t
    -118t 0t 0t 0t
    110t 0t 0t 0t
    -43t 0t 0t 0t
    -115t 0t 0t 0t
    -120t 0t 0t 0t
    120t 0t 0t 0t
    -105t 0t 0t 0t
    -23t 0t 0t 0t
    -88t 0t 0t 0t
    93t 0t 0t 0t
    -1t 0t 0t 0t
  .end array-data
  :L13
  .array-data 4
    -11t 0t 0t 0t
    127t 0t 0t 0t
    -14t 0t 0t 0t
    -38t 0t 0t 0t
    -126t 0t 0t 0t
    -6t 0t 0t 0t
    -94t 0t 0t 0t
    -75t 0t 0t 0t
    102t 0t 0t 0t
    120t 0t 0t 0t
    84t 0t 0t 0t
    -77t 0t 0t 0t
    -36t 0t 0t 0t
    -5t 0t 0t 0t
    80t 0t 0t 0t
    -74t 0t 0t 0t
    -27t 0t 0t 0t
    18t 0t 0t 0t
    2t 0t 0t 0t
    4t 0t 0t 0t
    68t 0t 0t 0t
    33t 0t 0t 0t
    101t 0t 0t 0t
    -119t 0t 0t 0t
    95t 0t 0t 0t
    119t 0t 0t 0t
    115t 0t 0t 0t
    44t 0t 0t 0t
    -81t 0t 0t 0t
    -72t 0t 0t 0t
    59t 0t 0t 0t
    25t 0t 0t 0t
    -31t 0t 0t 0t
    98t 0t 0t 0t
    81t 0t 0t 0t
    112t 0t 0t 0t
  .end array-data
  :L14
  .array-data 4
    77t 0t 0t 0t
    -63t 0t 0t 0t
    -119t 0t 0t 0t
    31t 0t 0t 0t
    19t 0t 0t 0t
    38t 0t 0t 0t
    22t 0t 0t 0t
    -103t 0t 0t 0t
    -9t 0t 0t 0t
    105t 0t 0t 0t
    122t 0t 0t 0t
    2t 0t 0t 0t
    -11t 0t 0t 0t
    -123t 0t 0t 0t
    -14t 0t 0t 0t
    8t 0t 0t 0t
    -81t 0t 0t 0t
    95t 0t 0t 0t
    100t 0t 0t 0t
    9t 0t 0t 0t
    -89t 0t 0t 0t
    105t 0t 0t 0t
    -42t 0t 0t 0t
    111t 0t 0t 0t
    57t 0t 0t 0t
    121t 0t 0t 0t
    21t 0t 0t 0t
    1t 0t 0t 0t
    -3t 0t 0t 0t
    57t 0t 0t 0t
    54t 0t 0t 0t
    101t 0t 0t 0t
    -8t 0t 0t 0t
    -54t 0t 0t 0t
    69t 0t 0t 0t
    50t 0t 0t 0t
    -106t 0t 0t 0t
    -79t 0t 0t 0t
    -30t 0t 0t 0t
    5t 0t 0t 0t
    9t 0t 0t 0t
    5t 0t 0t 0t
  .end array-data
  :L15
  .array-data 4
    -11t 0t 0t 0t
    -124t 0t 0t 0t
    -84t 0t 0t 0t
    -33t 0t 0t 0t
    96t 0t 0t 0t
    32t 0t 0t 0t
    117t 0t 0t 0t
    22t 0t 0t 0t
    -18t 0t 0t 0t
    -123t 0t 0t 0t
    -18t 0t 0t 0t
    -25t 0t 0t 0t
    -51t 0t 0t 0t
    -68t 0t 0t 0t
    -19t 0t 0t 0t
    87t 0t 0t 0t
    -65t 0t 0t 0t
    106t 0t 0t 0t
    16t 0t 0t 0t
    -109t 0t 0t 0t
    118t 0t 0t 0t
    23t 0t 0t 0t
    37t 0t 0t 0t
    90t 0t 0t 0t
    -86t 0t 0t 0t
    -51t 0t 0t 0t
    -125t 0t 0t 0t
    88t 0t 0t 0t
    120t 0t 0t 0t
    100t 0t 0t 0t
    66t 0t 0t 0t
    -118t 0t 0t 0t
    -70t 0t 0t 0t
    -16t 0t 0t 0t
    82t 0t 0t 0t
    44t 0t 0t 0t
    -80t 0t 0t 0t
    87t 0t 0t 0t
    -69t 0t 0t 0t
    -109t 0t 0t 0t
    -96t 0t 0t 0t
    -81t 0t 0t 0t
    69t 0t 0t 0t
    -43t 0t 0t 0t
    92t 0t 0t 0t
    -3t 0t 0t 0t
    -31t 0t 0t 0t
    19t 0t 0t 0t
  .end array-data
  :L16
  .array-data 4
    -81t 0t 0t 0t
    9t 0t 0t 0t
    -33t 0t 0t 0t
    -18t 0t 0t 0t
    12t 0t 0t 0t
    17t 0t 0t 0t
    -36t 0t 0t 0t
    -48t 0t 0t 0t
    100t 0t 0t 0t
    29t 0t 0t 0t
    -81t 0t 0t 0t
    -86t 0t 0t 0t
    -26t 0t 0t 0t
    -64t 0t 0t 0t
    -41t 0t 0t 0t
    -21t 0t 0t 0t
    -106t 0t 0t 0t
    -97t 0t 0t 0t
    36t 0t 0t 0t
    -33t 0t 0t 0t
    38t 0t 0t 0t
    -56t 0t 0t 0t
    -124t 0t 0t 0t
    54t 0t 0t 0t
    -28t 0t 0t 0t
    -110t 0t 0t 0t
    -38t 0t 0t 0t
    -22t 0t 0t 0t
    117t 0t 0t 0t
    -53t 0t 0t 0t
    29t 0t 0t 0t
    -24t 0t 0t 0t
    -112t 0t 0t 0t
    -18t 0t 0t 0t
    22t 0t 0t 0t
    -106t 0t 0t 0t
    -55t 0t 0t 0t
    117t 0t 0t 0t
    62t 0t 0t 0t
    -49t 0t 0t 0t
    -92t 0t 0t 0t
    13t 0t 0t 0t
    -119t 0t 0t 0t
    -11t 0t 0t 0t
    127t 0t 0t 0t
    67t 0t 0t 0t
    -9t 0t 0t 0t
    28t 0t 0t 0t
    -101t 0t 0t 0t
    43t 0t 0t 0t
    -53t 0t 0t 0t
    107t 0t 0t 0t
    -23t 0t 0t 0t
    53t 0t 0t 0t
    -113t 0t 0t 0t
    46t 0t 0t 0t
  .end array-data
  :L17
  .array-data 4
    -14t 0t 0t 0t
    93t 0t 0t 0t
    -87t 0t 0t 0t
    50t 0t 0t 0t
    -112t 0t 0t 0t
    -46t 0t 0t 0t
    39t 0t 0t 0t
    118t 0t 0t 0t
    -54t 0t 0t 0t
    -68t 0t 0t 0t
    -55t 0t 0t 0t
    -67t 0t 0t 0t
    -113t 0t 0t 0t
    108t 0t 0t 0t
    -60t 0t 0t 0t
    37t 0t 0t 0t
    -71t 0t 0t 0t
    112t 0t 0t 0t
    -122t 0t 0t 0t
    -26t 0t 0t 0t
    -11t 0t 0t 0t
    63t 0t 0t 0t
    -59t 0t 0t 0t
    -66t 0t 0t 0t
    -6t 0t 0t 0t
    106t 0t 0t 0t
    -71t 0t 0t 0t
    -35t 0t 0t 0t
    -81t 0t 0t 0t
    64t 0t 0t 0t
    114t 0t 0t 0t
    71t 0t 0t 0t
    -95t 0t 0t 0t
    44t 0t 0t 0t
    -109t 0t 0t 0t
    6t 0t 0t 0t
    27t 0t 0t 0t
    -38t 0t 0t 0t
    51t 0t 0t 0t
    63t 0t 0t 0t
    87t 0t 0t 0t
    10t 0t 0t 0t
    40t 0t 0t 0t
    -126t 0t 0t 0t
    -68t 0t 0t 0t
    17t 0t 0t 0t
    -93t 0t 0t 0t
    31t 0t 0t 0t
    -80t 0t 0t 0t
    -86t 0t 0t 0t
    4t 0t 0t 0t
    107t 0t 0t 0t
    -24t 0t 0t 0t
    7t 0t 0t 0t
    94t 0t 0t 0t
    -90t 0t 0t 0t
    -32t 0t 0t 0t
    124t 0t 0t 0t
    86t 0t 0t 0t
    47t 0t 0t 0t
    11t 0t 0t 0t
    -52t 0t 0t 0t
  .end array-data
  :L18
  .array-data 4
    -36t 0t 0t 0t
    -28t 0t 0t 0t
    -83t 0t 0t 0t
    89t 0t 0t 0t
    -5t 0t 0t 0t
    -107t 0t 0t 0t
    -97t 0t 0t 0t
    56t 0t 0t 0t
    89t 0t 0t 0t
    33t 0t 0t 0t
    -109t 0t 0t 0t
    -12t 0t 0t 0t
    -102t 0t 0t 0t
    36t 0t 0t 0t
    73t 0t 0t 0t
    127t 0t 0t 0t
    -43t 0t 0t 0t
    -120t 0t 0t 0t
    -8t 0t 0t 0t
    -76t 0t 0t 0t
    -22t 0t 0t 0t
    -59t 0t 0t 0t
    -98t 0t 0t 0t
    -79t 0t 0t 0t
    68t 0t 0t 0t
    122t 0t 0t 0t
    93t 0t 0t 0t
    -43t 0t 0t 0t
    15t 0t 0t 0t
    -96t 0t 0t 0t
    -29t 0t 0t 0t
    -20t 0t 0t 0t
    66t 0t 0t 0t
    -117t 0t 0t 0t
    -103t 0t 0t 0t
    -71t 0t 0t 0t
    -54t 0t 0t 0t
    -89t 0t 0t 0t
    -77t 0t 0t 0t
    25t 0t 0t 0t
    -36t 0t 0t 0t
    -24t 0t 0t 0t
    96t 0t 0t 0t
    -46t 0t 0t 0t
    -25t 0t 0t 0t
    -120t 0t 0t 0t
    -33t 0t 0t 0t
    -17t 0t 0t 0t
    -75t 0t 0t 0t
    -15t 0t 0t 0t
    59t 0t 0t 0t
    52t 0t 0t 0t
    -84t 0t 0t 0t
    25t 0t 0t 0t
    49t 0t 0t 0t
    -24t 0t 0t 0t
    -45t 0t 0t 0t
    -67t 0t 0t 0t
    64t 0t 0t 0t
    54t 0t 0t 0t
    108t 0t 0t 0t
    -103t 0t 0t 0t
    -124t 0t 0t 0t
    63t 0t 0t 0t
    96t 0t 0t 0t
    103t 0t 0t 0t
    82t 0t 0t 0t
    -70t 0t 0t 0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .line 91
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static createECCBlock(Ljava/lang/CharSequence;I)Ljava/lang/String;
  .registers 13
    const/4 v0, 0
    move v1, v0
  :L0
  .line 138
    sget-object v2, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->FACTOR_SETS:[I
    array-length v3, v2
    if-ge v1, v3, :L2
  .line 139
    aget v2, v2, v1
    if-ne v2, p1, :L1
    goto :L3
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    const/4 v1, -1
  :L3
    if-ltz v1, :L16
  .line 148
    sget-object v2, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->FACTORS:[[I
    aget-object v1, v2, v1
  .line 149
    new-array v2, p1, [C
    move v3, v0
  :L4
    if-ge v3, p1, :L5
  .line 151
    aput-char v0, v2, v3
    add-int/lit8 v3, v3, 1
    goto :L4
  :L5
    move v3, v0
  :L6
  .line 153
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v4
    if-ge v3, v4, :L13
    add-int/lit8 v4, p1, -1
  .line 154
    aget-char v5, v2, v4
    invoke-interface { p0, v3 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v6
    xor-int/2addr v5, v6
  :L7
    if-lez v4, :L10
    if-eqz v5, :L8
  .line 156
    aget v6, v1, v4
    if-eqz v6, :L8
    add-int/lit8 v7, v4, -1
  .line 157
    aget-char v7, v2, v7
    sget-object v8, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->ALOG:[I
    sget-object v9, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->LOG:[I
    aget v10, v9, v5
    aget v6, v9, v6
    add-int/2addr v10, v6
    rem-int/lit16 v10, v10, 255
    aget v6, v8, v10
    xor-int/2addr v6, v7
    int-to-char v6, v6
    aput-char v6, v2, v4
    goto :L9
  :L8
    add-int/lit8 v6, v4, -1
  .line 159
    aget-char v6, v2, v6
    aput-char v6, v2, v4
  :L9
    add-int/lit8 v4, v4, -1
    goto :L7
  :L10
    if-eqz v5, :L11
  .line 162
    aget v4, v1, v0
    if-eqz v4, :L11
  .line 163
    sget-object v6, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->ALOG:[I
    sget-object v7, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->LOG:[I
    aget v5, v7, v5
    aget v4, v7, v4
    add-int/2addr v5, v4
    rem-int/lit16 v5, v5, 255
    aget v4, v6, v5
    int-to-char v4, v4
    aput-char v4, v2, v0
    goto :L12
  :L11
  .line 165
    aput-char v0, v2, v0
  :L12
    add-int/lit8 v3, v3, 1
    goto :L6
  :L13
  .line 168
    new-array p0, p1, [C
  :L14
    if-ge v0, p1, :L15
    sub-int v1, p1, v0
    add-int/lit8 v1, v1, -1
  .line 170
    aget-char v1, v2, v1
    aput-char v1, p0, v0
    add-int/lit8 v0, v0, 1
    goto :L14
  :L15
  .line 172
    invoke-static { p0 }, Ljava/lang/String;->valueOf([C)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L16
  .line 145
    new-instance p0, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Illegal number of error correction codewords specified: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static encodeECC200(Ljava/lang/String;Lcom/google/zxing/datamatrix/encoder/SymbolInfo;)Ljava/lang/String;
  .registers 13
  .line 102
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataCapacity()I
    move-result v1
    if-ne v0, v1, :L9
  .line 106
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataCapacity()I
    move-result v1
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getErrorCodewords()I
    move-result v2
    add-int/2addr v1, v2
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 107
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  .line 108
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getInterleavedBlockCount()I
    move-result v1
    const/4 v2, 1
    if-ne v1, v2, :L0
  .line 110
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getErrorCodewords()I
    move-result p1
    invoke-static { p0, p1 }, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->createECCBlock(Ljava/lang/CharSequence;I)Ljava/lang/String;
    move-result-object p0
  .line 111
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :L8
  :L0
  .line 113
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->capacity()I
    move-result v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->setLength(I)V
  .line 114
    new-array v2, v1, [I
  .line 115
    new-array v3, v1, [I
    const/4 v4, 0
    move v5, v4
  :L1
    if-ge v5, v1, :L2
    add-int/lit8 v6, v5, 1
  .line 117
    invoke-virtual { p1, v6 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataLengthForInterleavedBlock(I)I
    move-result v7
    aput v7, v2, v5
  .line 118
    invoke-virtual { p1, v6 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getErrorLengthForInterleavedBlock(I)I
    move-result v7
    aput v7, v3, v5
    move v5, v6
    goto :L1
  :L2
    move v5, v4
  :L3
    if-ge v5, v1, :L8
  .line 121
    new-instance v6, Ljava/lang/StringBuilder;
    aget v7, v2, v5
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(I)V
    move v7, v5
  :L4
  .line 122
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataCapacity()I
    move-result v8
    if-ge v7, v8, :L5
  .line 123
    invoke-virtual { p0, v7 }, Ljava/lang/String;->charAt(I)C
    move-result v8
    invoke-virtual { v6, v8 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/2addr v7, v1
    goto :L4
  :L5
  .line 125
    invoke-virtual { v6 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    aget v7, v3, v5
    invoke-static { v6, v7 }, Lcom/google/zxing/datamatrix/encoder/ErrorCorrection;->createECCBlock(Ljava/lang/CharSequence;I)Ljava/lang/String;
    move-result-object v6
    move v8, v4
    move v7, v5
  :L6
  .line 127
    aget v9, v3, v5
    mul-int/2addr v9, v1
    if-ge v7, v9, :L7
  .line 128
    invoke-virtual { p1 }, Lcom/google/zxing/datamatrix/encoder/SymbolInfo;->getDataCapacity()I
    move-result v9
    add-int/2addr v9, v7
    add-int/lit8 v10, v8, 1
    invoke-virtual { v6, v8 }, Ljava/lang/String;->charAt(I)C
    move-result v8
    invoke-virtual { v0, v9, v8 }, Ljava/lang/StringBuilder;->setCharAt(IC)V
    add-int/2addr v7, v1
    move v8, v10
    goto :L6
  :L7
    add-int/lit8 v5, v5, 1
    goto :L3
  :L8
  .line 132
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L9
  .line 103
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "The number of codewords does not match the selected symbol"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method
