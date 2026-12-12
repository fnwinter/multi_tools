.class final Lcom/google/zxing/maxicode/decoder/BitMatrixParser;
.super Ljava/lang/Object;
.source "BitMatrixParser.java"

.field private final static BITNR:[[I

.field private final bitMatrix:Lcom/google/zxing/common/BitMatrix;

.method static constructor <clinit>()V
  .registers 34
    const/16 v0, 30
  .line 28
    new-array v1, v0, [I
    fill-array-data v1, :L0
    new-array v2, v0, [I
    fill-array-data v2, :L1
    new-array v3, v0, [I
    fill-array-data v3, :L2
    new-array v4, v0, [I
    fill-array-data v4, :L3
    new-array v5, v0, [I
    fill-array-data v5, :L4
    new-array v6, v0, [I
    fill-array-data v6, :L5
    new-array v7, v0, [I
    fill-array-data v7, :L6
    new-array v8, v0, [I
    fill-array-data v8, :L7
    new-array v9, v0, [I
    fill-array-data v9, :L8
    new-array v10, v0, [I
    fill-array-data v10, :L9
    new-array v11, v0, [I
    fill-array-data v11, :L10
    new-array v12, v0, [I
    fill-array-data v12, :L11
    new-array v13, v0, [I
    fill-array-data v13, :L12
    new-array v14, v0, [I
    fill-array-data v14, :L13
    new-array v15, v0, [I
    fill-array-data v15, :L14
    move-object/from16 v16, v1
    new-array v1, v0, [I
    fill-array-data v1, :L15
    move-object/from16 v17, v1
    new-array v1, v0, [I
    fill-array-data v1, :L16
    move-object/from16 v18, v1
    new-array v1, v0, [I
    fill-array-data v1, :L17
    move-object/from16 v19, v1
    new-array v1, v0, [I
    fill-array-data v1, :L18
    move-object/from16 v20, v1
    new-array v1, v0, [I
    fill-array-data v1, :L19
    move-object/from16 v21, v1
    new-array v1, v0, [I
    fill-array-data v1, :L20
    move-object/from16 v22, v1
    new-array v1, v0, [I
    fill-array-data v1, :L21
    move-object/from16 v23, v1
    new-array v1, v0, [I
    fill-array-data v1, :L22
    move-object/from16 v24, v1
    new-array v1, v0, [I
    fill-array-data v1, :L23
    move-object/from16 v25, v1
    new-array v1, v0, [I
    fill-array-data v1, :L24
    move-object/from16 v26, v1
    new-array v1, v0, [I
    fill-array-data v1, :L25
    move-object/from16 v27, v1
    new-array v1, v0, [I
    fill-array-data v1, :L26
    move-object/from16 v28, v1
    new-array v1, v0, [I
    fill-array-data v1, :L27
    move-object/from16 v29, v1
    new-array v1, v0, [I
    fill-array-data v1, :L28
    move-object/from16 v30, v1
    new-array v1, v0, [I
    fill-array-data v1, :L29
    move-object/from16 v31, v1
    new-array v1, v0, [I
    fill-array-data v1, :L30
    move-object/from16 v32, v1
    new-array v1, v0, [I
    fill-array-data v1, :L31
    new-array v0, v0, [I
    fill-array-data v0, :L32
    move-object/from16 v33, v32
    move-object/from16 v32, v1
    move-object/from16 v1, v16
    move-object/from16 v16, v17
    move-object/from16 v17, v18
    move-object/from16 v18, v19
    move-object/from16 v19, v20
    move-object/from16 v20, v21
    move-object/from16 v21, v22
    move-object/from16 v22, v23
    move-object/from16 v23, v24
    move-object/from16 v24, v25
    move-object/from16 v25, v26
    move-object/from16 v26, v27
    move-object/from16 v27, v28
    move-object/from16 v28, v29
    move-object/from16 v29, v30
    move-object/from16 v30, v31
    move-object/from16 v31, v33
    move-object/from16 v33, v0
    filled-new-array/range { v1 .. v33 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/maxicode/decoder/BitMatrixParser;->BITNR:[[I
    return-void
  :L0
  .array-data 4
    121t 0t 0t 0t
    120t 0t 0t 0t
    127t 0t 0t 0t
    126t 0t 0t 0t
    -123t 0t 0t 0t
    -124t 0t 0t 0t
    -117t 0t 0t 0t
    -118t 0t 0t 0t
    -111t 0t 0t 0t
    -112t 0t 0t 0t
    -105t 0t 0t 0t
    -106t 0t 0t 0t
    -99t 0t 0t 0t
    -100t 0t 0t 0t
    -93t 0t 0t 0t
    -94t 0t 0t 0t
    -87t 0t 0t 0t
    -88t 0t 0t 0t
    -81t 0t 0t 0t
    -82t 0t 0t 0t
    -75t 0t 0t 0t
    -76t 0t 0t 0t
    -69t 0t 0t 0t
    -70t 0t 0t 0t
    -63t 0t 0t 0t
    -64t 0t 0t 0t
    -57t 0t 0t 0t
    -58t 0t 0t 0t
    -2t -1t -1t -1t
    -2t -1t -1t -1t
  .end array-data
  :L1
  .array-data 4
    123t 0t 0t 0t
    122t 0t 0t 0t
    -127t 0t 0t 0t
    -128t 0t 0t 0t
    -121t 0t 0t 0t
    -122t 0t 0t 0t
    -115t 0t 0t 0t
    -116t 0t 0t 0t
    -109t 0t 0t 0t
    -110t 0t 0t 0t
    -103t 0t 0t 0t
    -104t 0t 0t 0t
    -97t 0t 0t 0t
    -98t 0t 0t 0t
    -91t 0t 0t 0t
    -92t 0t 0t 0t
    -85t 0t 0t 0t
    -86t 0t 0t 0t
    -79t 0t 0t 0t
    -80t 0t 0t 0t
    -73t 0t 0t 0t
    -74t 0t 0t 0t
    -67t 0t 0t 0t
    -68t 0t 0t 0t
    -61t 0t 0t 0t
    -62t 0t 0t 0t
    -55t 0t 0t 0t
    -56t 0t 0t 0t
    48t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L2
  .array-data 4
    125t 0t 0t 0t
    124t 0t 0t 0t
    -125t 0t 0t 0t
    -126t 0t 0t 0t
    -119t 0t 0t 0t
    -120t 0t 0t 0t
    -113t 0t 0t 0t
    -114t 0t 0t 0t
    -107t 0t 0t 0t
    -108t 0t 0t 0t
    -101t 0t 0t 0t
    -102t 0t 0t 0t
    -95t 0t 0t 0t
    -96t 0t 0t 0t
    -89t 0t 0t 0t
    -90t 0t 0t 0t
    -83t 0t 0t 0t
    -84t 0t 0t 0t
    -77t 0t 0t 0t
    -78t 0t 0t 0t
    -71t 0t 0t 0t
    -72t 0t 0t 0t
    -65t 0t 0t 0t
    -66t 0t 0t 0t
    -59t 0t 0t 0t
    -60t 0t 0t 0t
    -53t 0t 0t 0t
    -54t 0t 0t 0t
    50t 3t 0t 0t
    49t 3t 0t 0t
  .end array-data
  :L3
  .array-data 4
    27t 1t 0t 0t
    26t 1t 0t 0t
    21t 1t 0t 0t
    20t 1t 0t 0t
    15t 1t 0t 0t
    14t 1t 0t 0t
    9t 1t 0t 0t
    8t 1t 0t 0t
    3t 1t 0t 0t
    2t 1t 0t 0t
    -3t 0t 0t 0t
    -4t 0t 0t 0t
    -9t 0t 0t 0t
    -10t 0t 0t 0t
    -15t 0t 0t 0t
    -16t 0t 0t 0t
    -21t 0t 0t 0t
    -22t 0t 0t 0t
    -27t 0t 0t 0t
    -28t 0t 0t 0t
    -33t 0t 0t 0t
    -34t 0t 0t 0t
    -39t 0t 0t 0t
    -40t 0t 0t 0t
    -45t 0t 0t 0t
    -46t 0t 0t 0t
    -51t 0t 0t 0t
    -52t 0t 0t 0t
    51t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L4
  .array-data 4
    29t 1t 0t 0t
    28t 1t 0t 0t
    23t 1t 0t 0t
    22t 1t 0t 0t
    17t 1t 0t 0t
    16t 1t 0t 0t
    11t 1t 0t 0t
    10t 1t 0t 0t
    5t 1t 0t 0t
    4t 1t 0t 0t
    -1t 0t 0t 0t
    -2t 0t 0t 0t
    -7t 0t 0t 0t
    -8t 0t 0t 0t
    -13t 0t 0t 0t
    -14t 0t 0t 0t
    -19t 0t 0t 0t
    -20t 0t 0t 0t
    -25t 0t 0t 0t
    -26t 0t 0t 0t
    -31t 0t 0t 0t
    -32t 0t 0t 0t
    -37t 0t 0t 0t
    -38t 0t 0t 0t
    -43t 0t 0t 0t
    -44t 0t 0t 0t
    -49t 0t 0t 0t
    -50t 0t 0t 0t
    53t 3t 0t 0t
    52t 3t 0t 0t
  .end array-data
  :L5
  .array-data 4
    31t 1t 0t 0t
    30t 1t 0t 0t
    25t 1t 0t 0t
    24t 1t 0t 0t
    19t 1t 0t 0t
    18t 1t 0t 0t
    13t 1t 0t 0t
    12t 1t 0t 0t
    7t 1t 0t 0t
    6t 1t 0t 0t
    1t 1t 0t 0t
    0t 1t 0t 0t
    -5t 0t 0t 0t
    -6t 0t 0t 0t
    -11t 0t 0t 0t
    -12t 0t 0t 0t
    -17t 0t 0t 0t
    -18t 0t 0t 0t
    -23t 0t 0t 0t
    -24t 0t 0t 0t
    -29t 0t 0t 0t
    -30t 0t 0t 0t
    -35t 0t 0t 0t
    -36t 0t 0t 0t
    -41t 0t 0t 0t
    -42t 0t 0t 0t
    -47t 0t 0t 0t
    -48t 0t 0t 0t
    54t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L6
  .array-data 4
    33t 1t 0t 0t
    32t 1t 0t 0t
    39t 1t 0t 0t
    38t 1t 0t 0t
    45t 1t 0t 0t
    44t 1t 0t 0t
    51t 1t 0t 0t
    50t 1t 0t 0t
    57t 1t 0t 0t
    56t 1t 0t 0t
    63t 1t 0t 0t
    62t 1t 0t 0t
    69t 1t 0t 0t
    68t 1t 0t 0t
    75t 1t 0t 0t
    74t 1t 0t 0t
    81t 1t 0t 0t
    80t 1t 0t 0t
    87t 1t 0t 0t
    86t 1t 0t 0t
    93t 1t 0t 0t
    92t 1t 0t 0t
    99t 1t 0t 0t
    98t 1t 0t 0t
    105t 1t 0t 0t
    104t 1t 0t 0t
    111t 1t 0t 0t
    110t 1t 0t 0t
    56t 3t 0t 0t
    55t 3t 0t 0t
  .end array-data
  :L7
  .array-data 4
    35t 1t 0t 0t
    34t 1t 0t 0t
    41t 1t 0t 0t
    40t 1t 0t 0t
    47t 1t 0t 0t
    46t 1t 0t 0t
    53t 1t 0t 0t
    52t 1t 0t 0t
    59t 1t 0t 0t
    58t 1t 0t 0t
    65t 1t 0t 0t
    64t 1t 0t 0t
    71t 1t 0t 0t
    70t 1t 0t 0t
    77t 1t 0t 0t
    76t 1t 0t 0t
    83t 1t 0t 0t
    82t 1t 0t 0t
    89t 1t 0t 0t
    88t 1t 0t 0t
    95t 1t 0t 0t
    94t 1t 0t 0t
    101t 1t 0t 0t
    100t 1t 0t 0t
    107t 1t 0t 0t
    106t 1t 0t 0t
    113t 1t 0t 0t
    112t 1t 0t 0t
    57t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L8
  .array-data 4
    37t 1t 0t 0t
    36t 1t 0t 0t
    43t 1t 0t 0t
    42t 1t 0t 0t
    49t 1t 0t 0t
    48t 1t 0t 0t
    55t 1t 0t 0t
    54t 1t 0t 0t
    61t 1t 0t 0t
    60t 1t 0t 0t
    67t 1t 0t 0t
    66t 1t 0t 0t
    73t 1t 0t 0t
    72t 1t 0t 0t
    79t 1t 0t 0t
    78t 1t 0t 0t
    85t 1t 0t 0t
    84t 1t 0t 0t
    91t 1t 0t 0t
    90t 1t 0t 0t
    97t 1t 0t 0t
    96t 1t 0t 0t
    103t 1t 0t 0t
    102t 1t 0t 0t
    109t 1t 0t 0t
    108t 1t 0t 0t
    115t 1t 0t 0t
    114t 1t 0t 0t
    59t 3t 0t 0t
    58t 3t 0t 0t
  .end array-data
  :L9
  .array-data 4
    -103t 1t 0t 0t
    -104t 1t 0t 0t
    -109t 1t 0t 0t
    -110t 1t 0t 0t
    -115t 1t 0t 0t
    -116t 1t 0t 0t
    -121t 1t 0t 0t
    -122t 1t 0t 0t
    79t 0t 0t 0t
    78t 0t 0t 0t
    -2t -1t -1t -1t
    -2t -1t -1t -1t
    13t 0t 0t 0t
    12t 0t 0t 0t
    37t 0t 0t 0t
    36t 0t 0t 0t
    2t 0t 0t 0t
    -1t -1t -1t -1t
    44t 0t 0t 0t
    43t 0t 0t 0t
    109t 0t 0t 0t
    108t 0t 0t 0t
    -127t 1t 0t 0t
    -128t 1t 0t 0t
    123t 1t 0t 0t
    122t 1t 0t 0t
    117t 1t 0t 0t
    116t 1t 0t 0t
    60t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L10
  .array-data 4
    -101t 1t 0t 0t
    -102t 1t 0t 0t
    -107t 1t 0t 0t
    -108t 1t 0t 0t
    -113t 1t 0t 0t
    -114t 1t 0t 0t
    -119t 1t 0t 0t
    -120t 1t 0t 0t
    81t 0t 0t 0t
    80t 0t 0t 0t
    40t 0t 0t 0t
    -2t -1t -1t -1t
    15t 0t 0t 0t
    14t 0t 0t 0t
    39t 0t 0t 0t
    38t 0t 0t 0t
    3t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    45t 0t 0t 0t
    111t 0t 0t 0t
    110t 0t 0t 0t
    -125t 1t 0t 0t
    -126t 1t 0t 0t
    125t 1t 0t 0t
    124t 1t 0t 0t
    119t 1t 0t 0t
    118t 1t 0t 0t
    62t 3t 0t 0t
    61t 3t 0t 0t
  .end array-data
  :L11
  .array-data 4
    -99t 1t 0t 0t
    -100t 1t 0t 0t
    -105t 1t 0t 0t
    -106t 1t 0t 0t
    -111t 1t 0t 0t
    -112t 1t 0t 0t
    -117t 1t 0t 0t
    -118t 1t 0t 0t
    83t 0t 0t 0t
    82t 0t 0t 0t
    41t 0t 0t 0t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    5t 0t 0t 0t
    4t 0t 0t 0t
    47t 0t 0t 0t
    46t 0t 0t 0t
    113t 0t 0t 0t
    112t 0t 0t 0t
    -123t 1t 0t 0t
    -124t 1t 0t 0t
    127t 1t 0t 0t
    126t 1t 0t 0t
    121t 1t 0t 0t
    120t 1t 0t 0t
    63t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L12
  .array-data 4
    -97t 1t 0t 0t
    -98t 1t 0t 0t
    -91t 1t 0t 0t
    -92t 1t 0t 0t
    -85t 1t 0t 0t
    -86t 1t 0t 0t
    103t 0t 0t 0t
    102t 0t 0t 0t
    55t 0t 0t 0t
    54t 0t 0t 0t
    16t 0t 0t 0t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    20t 0t 0t 0t
    19t 0t 0t 0t
    85t 0t 0t 0t
    84t 0t 0t 0t
    -79t 1t 0t 0t
    -80t 1t 0t 0t
    -73t 1t 0t 0t
    -74t 1t 0t 0t
    -67t 1t 0t 0t
    -68t 1t 0t 0t
    65t 3t 0t 0t
    64t 3t 0t 0t
  .end array-data
  :L13
  .array-data 4
    -95t 1t 0t 0t
    -96t 1t 0t 0t
    -89t 1t 0t 0t
    -90t 1t 0t 0t
    -83t 1t 0t 0t
    -84t 1t 0t 0t
    105t 0t 0t 0t
    104t 0t 0t 0t
    57t 0t 0t 0t
    56t 0t 0t 0t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    22t 0t 0t 0t
    21t 0t 0t 0t
    87t 0t 0t 0t
    86t 0t 0t 0t
    -77t 1t 0t 0t
    -78t 1t 0t 0t
    -71t 1t 0t 0t
    -72t 1t 0t 0t
    -65t 1t 0t 0t
    -66t 1t 0t 0t
    66t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L14
  .array-data 4
    -93t 1t 0t 0t
    -94t 1t 0t 0t
    -87t 1t 0t 0t
    -88t 1t 0t 0t
    -81t 1t 0t 0t
    -82t 1t 0t 0t
    107t 0t 0t 0t
    106t 0t 0t 0t
    59t 0t 0t 0t
    58t 0t 0t 0t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    23t 0t 0t 0t
    89t 0t 0t 0t
    88t 0t 0t 0t
    -75t 1t 0t 0t
    -76t 1t 0t 0t
    -69t 1t 0t 0t
    -70t 1t 0t 0t
    -63t 1t 0t 0t
    -64t 1t 0t 0t
    68t 3t 0t 0t
    67t 3t 0t 0t
  .end array-data
  :L15
  .array-data 4
    -31t 1t 0t 0t
    -32t 1t 0t 0t
    -37t 1t 0t 0t
    -38t 1t 0t 0t
    -43t 1t 0t 0t
    -44t 1t 0t 0t
    48t 0t 0t 0t
    -2t -1t -1t -1t
    30t 0t 0t 0t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    0t 0t 0t 0t
    53t 0t 0t 0t
    52t 0t 0t 0t
    -49t 1t 0t 0t
    -50t 1t 0t 0t
    -55t 1t 0t 0t
    -56t 1t 0t 0t
    -61t 1t 0t 0t
    -62t 1t 0t 0t
    69t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L16
  .array-data 4
    -29t 1t 0t 0t
    -30t 1t 0t 0t
    -35t 1t 0t 0t
    -36t 1t 0t 0t
    -41t 1t 0t 0t
    -42t 1t 0t 0t
    49t 0t 0t 0t
    -1t -1t -1t -1t
    -2t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -2t -1t -1t -1t
    -1t -1t -1t -1t
    -47t 1t 0t 0t
    -48t 1t 0t 0t
    -53t 1t 0t 0t
    -54t 1t 0t 0t
    -59t 1t 0t 0t
    -60t 1t 0t 0t
    71t 3t 0t 0t
    70t 3t 0t 0t
  .end array-data
  :L17
  .array-data 4
    -27t 1t 0t 0t
    -28t 1t 0t 0t
    -33t 1t 0t 0t
    -34t 1t 0t 0t
    -39t 1t 0t 0t
    -40t 1t 0t 0t
    51t 0t 0t 0t
    50t 0t 0t 0t
    31t 0t 0t 0t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    1t 0t 0t 0t
    -2t -1t -1t -1t
    42t 0t 0t 0t
    -45t 1t 0t 0t
    -46t 1t 0t 0t
    -51t 1t 0t 0t
    -52t 1t 0t 0t
    -57t 1t 0t 0t
    -58t 1t 0t 0t
    72t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L18
  .array-data 4
    -25t 1t 0t 0t
    -26t 1t 0t 0t
    -19t 1t 0t 0t
    -20t 1t 0t 0t
    -13t 1t 0t 0t
    -14t 1t 0t 0t
    97t 0t 0t 0t
    96t 0t 0t 0t
    61t 0t 0t 0t
    60t 0t 0t 0t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    26t 0t 0t 0t
    91t 0t 0t 0t
    90t 0t 0t 0t
    -7t 1t 0t 0t
    -8t 1t 0t 0t
    -1t 1t 0t 0t
    -2t 1t 0t 0t
    5t 2t 0t 0t
    4t 2t 0t 0t
    74t 3t 0t 0t
    73t 3t 0t 0t
  .end array-data
  :L19
  .array-data 4
    -23t 1t 0t 0t
    -24t 1t 0t 0t
    -17t 1t 0t 0t
    -18t 1t 0t 0t
    -11t 1t 0t 0t
    -12t 1t 0t 0t
    99t 0t 0t 0t
    98t 0t 0t 0t
    63t 0t 0t 0t
    62t 0t 0t 0t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    28t 0t 0t 0t
    27t 0t 0t 0t
    93t 0t 0t 0t
    92t 0t 0t 0t
    -5t 1t 0t 0t
    -6t 1t 0t 0t
    1t 2t 0t 0t
    0t 2t 0t 0t
    7t 2t 0t 0t
    6t 2t 0t 0t
    75t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L20
  .array-data 4
    -21t 1t 0t 0t
    -22t 1t 0t 0t
    -15t 1t 0t 0t
    -16t 1t 0t 0t
    -9t 1t 0t 0t
    -10t 1t 0t 0t
    101t 0t 0t 0t
    100t 0t 0t 0t
    65t 0t 0t 0t
    64t 0t 0t 0t
    17t 0t 0t 0t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    18t 0t 0t 0t
    29t 0t 0t 0t
    95t 0t 0t 0t
    94t 0t 0t 0t
    -3t 1t 0t 0t
    -4t 1t 0t 0t
    3t 2t 0t 0t
    2t 2t 0t 0t
    9t 2t 0t 0t
    8t 2t 0t 0t
    77t 3t 0t 0t
    76t 3t 0t 0t
  .end array-data
  :L21
  .array-data 4
    47t 2t 0t 0t
    46t 2t 0t 0t
    41t 2t 0t 0t
    40t 2t 0t 0t
    35t 2t 0t 0t
    34t 2t 0t 0t
    29t 2t 0t 0t
    28t 2t 0t 0t
    73t 0t 0t 0t
    72t 0t 0t 0t
    32t 0t 0t 0t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    -3t -1t -1t -1t
    10t 0t 0t 0t
    67t 0t 0t 0t
    66t 0t 0t 0t
    115t 0t 0t 0t
    114t 0t 0t 0t
    23t 2t 0t 0t
    22t 2t 0t 0t
    17t 2t 0t 0t
    16t 2t 0t 0t
    11t 2t 0t 0t
    10t 2t 0t 0t
    78t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L22
  .array-data 4
    49t 2t 0t 0t
    48t 2t 0t 0t
    43t 2t 0t 0t
    42t 2t 0t 0t
    37t 2t 0t 0t
    36t 2t 0t 0t
    31t 2t 0t 0t
    30t 2t 0t 0t
    75t 0t 0t 0t
    74t 0t 0t 0t
    -2t -1t -1t -1t
    -1t -1t -1t -1t
    7t 0t 0t 0t
    6t 0t 0t 0t
    35t 0t 0t 0t
    34t 0t 0t 0t
    11t 0t 0t 0t
    -2t -1t -1t -1t
    69t 0t 0t 0t
    68t 0t 0t 0t
    117t 0t 0t 0t
    116t 0t 0t 0t
    25t 2t 0t 0t
    24t 2t 0t 0t
    19t 2t 0t 0t
    18t 2t 0t 0t
    13t 2t 0t 0t
    12t 2t 0t 0t
    80t 3t 0t 0t
    79t 3t 0t 0t
  .end array-data
  :L23
  .array-data 4
    51t 2t 0t 0t
    50t 2t 0t 0t
    45t 2t 0t 0t
    44t 2t 0t 0t
    39t 2t 0t 0t
    38t 2t 0t 0t
    33t 2t 0t 0t
    32t 2t 0t 0t
    77t 0t 0t 0t
    76t 0t 0t 0t
    -2t -1t -1t -1t
    33t 0t 0t 0t
    9t 0t 0t 0t
    8t 0t 0t 0t
    25t 0t 0t 0t
    24t 0t 0t 0t
    -1t -1t -1t -1t
    -2t -1t -1t -1t
    71t 0t 0t 0t
    70t 0t 0t 0t
    119t 0t 0t 0t
    118t 0t 0t 0t
    27t 2t 0t 0t
    26t 2t 0t 0t
    21t 2t 0t 0t
    20t 2t 0t 0t
    15t 2t 0t 0t
    14t 2t 0t 0t
    81t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L24
  .array-data 4
    53t 2t 0t 0t
    52t 2t 0t 0t
    59t 2t 0t 0t
    58t 2t 0t 0t
    65t 2t 0t 0t
    64t 2t 0t 0t
    71t 2t 0t 0t
    70t 2t 0t 0t
    77t 2t 0t 0t
    76t 2t 0t 0t
    83t 2t 0t 0t
    82t 2t 0t 0t
    89t 2t 0t 0t
    88t 2t 0t 0t
    95t 2t 0t 0t
    94t 2t 0t 0t
    101t 2t 0t 0t
    100t 2t 0t 0t
    107t 2t 0t 0t
    106t 2t 0t 0t
    113t 2t 0t 0t
    112t 2t 0t 0t
    119t 2t 0t 0t
    118t 2t 0t 0t
    125t 2t 0t 0t
    124t 2t 0t 0t
    -125t 2t 0t 0t
    -126t 2t 0t 0t
    83t 3t 0t 0t
    82t 3t 0t 0t
  .end array-data
  :L25
  .array-data 4
    55t 2t 0t 0t
    54t 2t 0t 0t
    61t 2t 0t 0t
    60t 2t 0t 0t
    67t 2t 0t 0t
    66t 2t 0t 0t
    73t 2t 0t 0t
    72t 2t 0t 0t
    79t 2t 0t 0t
    78t 2t 0t 0t
    85t 2t 0t 0t
    84t 2t 0t 0t
    91t 2t 0t 0t
    90t 2t 0t 0t
    97t 2t 0t 0t
    96t 2t 0t 0t
    103t 2t 0t 0t
    102t 2t 0t 0t
    109t 2t 0t 0t
    108t 2t 0t 0t
    115t 2t 0t 0t
    114t 2t 0t 0t
    121t 2t 0t 0t
    120t 2t 0t 0t
    127t 2t 0t 0t
    126t 2t 0t 0t
    -123t 2t 0t 0t
    -124t 2t 0t 0t
    84t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L26
  .array-data 4
    57t 2t 0t 0t
    56t 2t 0t 0t
    63t 2t 0t 0t
    62t 2t 0t 0t
    69t 2t 0t 0t
    68t 2t 0t 0t
    75t 2t 0t 0t
    74t 2t 0t 0t
    81t 2t 0t 0t
    80t 2t 0t 0t
    87t 2t 0t 0t
    86t 2t 0t 0t
    93t 2t 0t 0t
    92t 2t 0t 0t
    99t 2t 0t 0t
    98t 2t 0t 0t
    105t 2t 0t 0t
    104t 2t 0t 0t
    111t 2t 0t 0t
    110t 2t 0t 0t
    117t 2t 0t 0t
    116t 2t 0t 0t
    123t 2t 0t 0t
    122t 2t 0t 0t
    -127t 2t 0t 0t
    -128t 2t 0t 0t
    -121t 2t 0t 0t
    -122t 2t 0t 0t
    86t 3t 0t 0t
    85t 3t 0t 0t
  .end array-data
  :L27
  .array-data 4
    -41t 2t 0t 0t
    -42t 2t 0t 0t
    -47t 2t 0t 0t
    -48t 2t 0t 0t
    -53t 2t 0t 0t
    -54t 2t 0t 0t
    -59t 2t 0t 0t
    -60t 2t 0t 0t
    -65t 2t 0t 0t
    -66t 2t 0t 0t
    -71t 2t 0t 0t
    -72t 2t 0t 0t
    -77t 2t 0t 0t
    -78t 2t 0t 0t
    -83t 2t 0t 0t
    -84t 2t 0t 0t
    -89t 2t 0t 0t
    -90t 2t 0t 0t
    -95t 2t 0t 0t
    -96t 2t 0t 0t
    -101t 2t 0t 0t
    -102t 2t 0t 0t
    -107t 2t 0t 0t
    -108t 2t 0t 0t
    -113t 2t 0t 0t
    -114t 2t 0t 0t
    -119t 2t 0t 0t
    -120t 2t 0t 0t
    87t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L28
  .array-data 4
    -39t 2t 0t 0t
    -40t 2t 0t 0t
    -45t 2t 0t 0t
    -46t 2t 0t 0t
    -51t 2t 0t 0t
    -52t 2t 0t 0t
    -57t 2t 0t 0t
    -58t 2t 0t 0t
    -63t 2t 0t 0t
    -64t 2t 0t 0t
    -69t 2t 0t 0t
    -70t 2t 0t 0t
    -75t 2t 0t 0t
    -76t 2t 0t 0t
    -81t 2t 0t 0t
    -82t 2t 0t 0t
    -87t 2t 0t 0t
    -88t 2t 0t 0t
    -93t 2t 0t 0t
    -94t 2t 0t 0t
    -99t 2t 0t 0t
    -100t 2t 0t 0t
    -105t 2t 0t 0t
    -106t 2t 0t 0t
    -111t 2t 0t 0t
    -112t 2t 0t 0t
    -117t 2t 0t 0t
    -118t 2t 0t 0t
    89t 3t 0t 0t
    88t 3t 0t 0t
  .end array-data
  :L29
  .array-data 4
    -37t 2t 0t 0t
    -38t 2t 0t 0t
    -43t 2t 0t 0t
    -44t 2t 0t 0t
    -49t 2t 0t 0t
    -50t 2t 0t 0t
    -55t 2t 0t 0t
    -56t 2t 0t 0t
    -61t 2t 0t 0t
    -62t 2t 0t 0t
    -67t 2t 0t 0t
    -68t 2t 0t 0t
    -73t 2t 0t 0t
    -74t 2t 0t 0t
    -79t 2t 0t 0t
    -80t 2t 0t 0t
    -85t 2t 0t 0t
    -86t 2t 0t 0t
    -91t 2t 0t 0t
    -92t 2t 0t 0t
    -97t 2t 0t 0t
    -98t 2t 0t 0t
    -103t 2t 0t 0t
    -104t 2t 0t 0t
    -109t 2t 0t 0t
    -110t 2t 0t 0t
    -115t 2t 0t 0t
    -116t 2t 0t 0t
    90t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L30
  .array-data 4
    -35t 2t 0t 0t
    -36t 2t 0t 0t
    -29t 2t 0t 0t
    -30t 2t 0t 0t
    -23t 2t 0t 0t
    -24t 2t 0t 0t
    -17t 2t 0t 0t
    -18t 2t 0t 0t
    -11t 2t 0t 0t
    -12t 2t 0t 0t
    -5t 2t 0t 0t
    -6t 2t 0t 0t
    1t 3t 0t 0t
    0t 3t 0t 0t
    7t 3t 0t 0t
    6t 3t 0t 0t
    13t 3t 0t 0t
    12t 3t 0t 0t
    19t 3t 0t 0t
    18t 3t 0t 0t
    25t 3t 0t 0t
    24t 3t 0t 0t
    31t 3t 0t 0t
    30t 3t 0t 0t
    37t 3t 0t 0t
    36t 3t 0t 0t
    43t 3t 0t 0t
    42t 3t 0t 0t
    92t 3t 0t 0t
    91t 3t 0t 0t
  .end array-data
  :L31
  .array-data 4
    -33t 2t 0t 0t
    -34t 2t 0t 0t
    -27t 2t 0t 0t
    -28t 2t 0t 0t
    -21t 2t 0t 0t
    -22t 2t 0t 0t
    -15t 2t 0t 0t
    -16t 2t 0t 0t
    -9t 2t 0t 0t
    -10t 2t 0t 0t
    -3t 2t 0t 0t
    -4t 2t 0t 0t
    3t 3t 0t 0t
    2t 3t 0t 0t
    9t 3t 0t 0t
    8t 3t 0t 0t
    15t 3t 0t 0t
    14t 3t 0t 0t
    21t 3t 0t 0t
    20t 3t 0t 0t
    27t 3t 0t 0t
    26t 3t 0t 0t
    33t 3t 0t 0t
    32t 3t 0t 0t
    39t 3t 0t 0t
    38t 3t 0t 0t
    45t 3t 0t 0t
    44t 3t 0t 0t
    93t 3t 0t 0t
    -3t -1t -1t -1t
  .end array-data
  :L32
  .array-data 4
    -31t 2t 0t 0t
    -32t 2t 0t 0t
    -25t 2t 0t 0t
    -26t 2t 0t 0t
    -19t 2t 0t 0t
    -20t 2t 0t 0t
    -13t 2t 0t 0t
    -14t 2t 0t 0t
    -7t 2t 0t 0t
    -8t 2t 0t 0t
    -1t 2t 0t 0t
    -2t 2t 0t 0t
    5t 3t 0t 0t
    4t 3t 0t 0t
    11t 3t 0t 0t
    10t 3t 0t 0t
    17t 3t 0t 0t
    16t 3t 0t 0t
    23t 3t 0t 0t
    22t 3t 0t 0t
    29t 3t 0t 0t
    28t 3t 0t 0t
    35t 3t 0t 0t
    34t 3t 0t 0t
    41t 3t 0t 0t
    40t 3t 0t 0t
    47t 3t 0t 0t
    46t 3t 0t 0t
    95t 3t 0t 0t
    94t 3t 0t 0t
  .end array-data
.end method

.method constructor <init>(Lcom/google/zxing/common/BitMatrix;)V
  .registers 2
  .line 69
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 70
    iput-object p1, p0, Lcom/google/zxing/maxicode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    return-void
.end method

.method readCodewords()[B
  .registers 12
    const/16 v0, 144
  .line 74
    new-array v0, v0, [B
  .line 75
    iget-object v1, p0, Lcom/google/zxing/maxicode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v1 }, Lcom/google/zxing/common/BitMatrix;->getHeight()I
    move-result v1
  .line 76
    iget-object v2, p0, Lcom/google/zxing/maxicode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v2 }, Lcom/google/zxing/common/BitMatrix;->getWidth()I
    move-result v2
    const/4 v3, 0
    move v4, v3
  :L0
    if-ge v4, v1, :L4
  .line 78
    sget-object v5, Lcom/google/zxing/maxicode/decoder/BitMatrixParser;->BITNR:[[I
    aget-object v5, v5, v4
    move v6, v3
  :L1
    if-ge v6, v2, :L3
  .line 80
    aget v7, v5, v6
    if-ltz v7, :L2
  .line 81
    iget-object v8, p0, Lcom/google/zxing/maxicode/decoder/BitMatrixParser;->bitMatrix:Lcom/google/zxing/common/BitMatrix;
    invoke-virtual { v8, v6, v4 }, Lcom/google/zxing/common/BitMatrix;->get(II)Z
    move-result v8
    if-eqz v8, :L2
  .line 82
    div-int/lit8 v8, v7, 6
    aget-byte v9, v0, v8
    rem-int/lit8 v7, v7, 6
    rsub-int/lit8 v7, v7, 5
    const/4 v10, 1
    shl-int v7, v10, v7
    int-to-byte v7, v7
    or-int/2addr v7, v9
    int-to-byte v7, v7
    aput-byte v7, v0, v8
  :L2
    add-int/lit8 v6, v6, 1
    goto :L1
  :L3
    add-int/lit8 v4, v4, 1
    goto :L0
  :L4
    return-object v0
.end method
