.class final Lcom/google/zxing/pdf417/encoder/PDF417ErrorCorrection;
.super Ljava/lang/Object;
.source "PDF417ErrorCorrection.java"

.field private final static EC_COEFFICIENTS:[[I

.method static constructor <clinit>()V
  .registers 11
    const/16 v0, 27
    const/16 v1, 917
  .line 35
    filled-new-array { v0, v1 }, [I
    move-result-object v2
    const/16 v0, 723
    const/16 v1, 809
    const/16 v3, 522
    const/16 v4, 568
    filled-new-array { v3, v4, v0, v1 }, [I
    move-result-object v3
    const/16 v0, 8
    new-array v4, v0, [I
    fill-array-data v4, :L0
    const/16 v0, 16
    new-array v5, v0, [I
    fill-array-data v5, :L1
    const/16 v0, 32
    new-array v6, v0, [I
    fill-array-data v6, :L2
    const/16 v0, 64
    new-array v7, v0, [I
    fill-array-data v7, :L3
    const/16 v0, 128
    new-array v8, v0, [I
    fill-array-data v8, :L4
    const/16 v0, 256
    new-array v9, v0, [I
    fill-array-data v9, :L5
    const/16 v0, 512
    new-array v10, v0, [I
    fill-array-data v10, :L6
    filled-new-array/range { v2 .. v10 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/pdf417/encoder/PDF417ErrorCorrection;->EC_COEFFICIENTS:[[I
    return-void
  :L0
  .array-data 4
    -19t 0t 0t 0t
    52t 1t 0t 0t
    -76t 1t 0t 0t
    28t 1t 0t 0t
    -122t 2t 0t 0t
    -115t 2t 0t 0t
    -84t 1t 0t 0t
    123t 1t 0t 0t
  .end array-data
  :L1
  .array-data 4
    18t 1t 0t 0t
    50t 2t 0t 0t
    -24t 0t 0t 0t
    -13t 2t 0t 0t
    87t 2t 0t 0t
    12t 2t 0t 0t
    33t 3t 0t 0t
    -124t 0t 0t 0t
    39t 1t 0t 0t
    116t 0t 0t 0t
    -70t 1t 0t 0t
    -84t 1t 0t 0t
    39t 1t 0t 0t
    42t 0t 0t 0t
    -80t 0t 0t 0t
    65t 0t 0t 0t
  .end array-data
  :L2
  .array-data 4
    105t 1t 0t 0t
    63t 2t 0t 0t
    -102t 3t 0t 0t
    13t 2t 0t 0t
    -80t 0t 0t 0t
    74t 2t 0t 0t
    -128t 2t 0t 0t
    65t 1t 0t 0t
    24t 2t 0t 0t
    -26t 2t 0t 0t
    -91t 2t 0t 0t
    -26t 2t 0t 0t
    -81t 2t 0t 0t
    28t 1t 0t 0t
    -63t 0t 0t 0t
    5t 2t 0t 0t
    17t 1t 0t 0t
    -18t 1t 0t 0t
    7t 1t 0t 0t
    -109t 0t 0t 0t
    81t 2t 0t 0t
    32t 3t 0t 0t
    59t 2t 0t 0t
    64t 1t 0t 0t
    35t 3t 0t 0t
    -123t 0t 0t 0t
    -25t 0t 0t 0t
    -122t 1t 0t 0t
    -83t 2t 0t 0t
    74t 1t 0t 0t
    63t 0t 0t 0t
    -102t 1t 0t 0t
  .end array-data
  :L3
  .array-data 4
    27t 2t 0t 0t
    -90t 1t 0t 0t
    6t 0t 0t 0t
    93t 0t 0t 0t
    94t 3t 0t 0t
    3t 3t 0t 0t
    -59t 1t 0t 0t
    106t 0t 0t 0t
    98t 2t 0t 0t
    31t 1t 0t 0t
    107t 0t 0t 0t
    -7t 1t 0t 0t
    -35t 2t 0t 0t
    109t 3t 0t 0t
    125t 1t 0t 0t
    100t 2t 0t 0t
    -45t 2t 0t 0t
    -36t 1t 0t 0t
    -50t 1t 0t 0t
    -84t 0t 0t 0t
    -82t 1t 0t 0t
    97t 2t 0t 0t
    90t 3t 0t 0t
    54t 3t 0t 0t
    31t 2t 0t 0t
    120t 1t 0t 0t
    -1t 1t 0t 0t
    -112t 1t 0t 0t
    -96t 2t 0t 0t
    -6t 2t 0t 0t
    27t 1t 0t 0t
    -72t 0t 0t 0t
    -72t 1t 0t 0t
    35t 0t 0t 0t
    7t 2t 0t 0t
    31t 0t 0t 0t
    -52t 1t 0t 0t
    82t 2t 0t 0t
    -31t 0t 0t 0t
    23t 2t 0t 0t
    5t 2t 0t 0t
    96t 1t 0t 0t
    93t 2t 0t 0t
    -98t 0t 0t 0t
    -117t 2t 0t 0t
    -55t 0t 0t 0t
    -24t 1t 0t 0t
    -10t 1t 0t 0t
    -120t 2t 0t 0t
    -35t 2t 0t 0t
    -51t 2t 0t 0t
    83t 0t 0t 0t
    -108t 1t 0t 0t
    97t 0t 0t 0t
    24t 1t 0t 0t
    3t 3t 0t 0t
    72t 3t 0t 0t
    117t 2t 0t 0t
    4t 0t 0t 0t
    125t 1t 0t 0t
    75t 3t 0t 0t
    111t 2t 0t 0t
    8t 1t 0t 0t
    31t 2t 0t 0t
  .end array-data
  :L4
  .array-data 4
    9t 2t 0t 0t
    54t 1t 0t 0t
    96t 3t 0t 0t
    35t 2t 0t 0t
    90t 3t 0t 0t
    68t 2t 0t 0t
    40t 1t 0t 0t
    123t 1t 0t 0t
    53t 0t 0t 0t
    11t 3t 0t 0t
    -127t 3t 0t 0t
    -68t 1t 0t 0t
    -112t 1t 0t 0t
    -99t 3t 0t 0t
    -19t 2t 0t 0t
    -97t 1t 0t 0t
    54t 3t 0t 0t
    93t 0t 0t 0t
    -39t 0t 0t 0t
    -48t 0t 0t 0t
    -96t 3t 0t 0t
    -12t 0t 0t 0t
    71t 2t 0t 0t
    108t 2t 0t 0t
    -10t 0t 0t 0t
    -108t 0t 0t 0t
    -65t 1t 0t 0t
    119t 2t 0t 0t
    36t 1t 0t 0t
    -116t 3t 0t 0t
    -22t 1t 0t 0t
    -64t 2t 0t 0t
    4t 2t 0t 0t
    2t 1t 0t 0t
    -55t 1t 0t 0t
    -117t 3t 0t 0t
    82t 2t 0t 0t
    -45t 2t 0t 0t
    -94t 2t 0t 0t
    36t 1t 0t 0t
    16t 1t 0t 0t
    96t 0t 0t 0t
    -84t 2t 0t 0t
    -80t 1t 0t 0t
    -82t 2t 0t 0t
    94t 2t 0t 0t
    92t 3t 0t 0t
    57t 2t 0t 0t
    -63t 0t 0t 0t
    -37t 0t 0t 0t
    -127t 0t 0t 0t
    -70t 0t 0t 0t
    -20t 0t 0t 0t
    31t 1t 0t 0t
    -64t 0t 0t 0t
    7t 3t 0t 0t
    22t 1t 0t 0t
    -83t 0t 0t 0t
    40t 0t 0t 0t
    123t 1t 0t 0t
    -56t 2t 0t 0t
    -49t 1t 0t 0t
    -122t 2t 0t 0t
    8t 3t 0t 0t
    -85t 0t 0t 0t
    -21t 1t 0t 0t
    41t 1t 0t 0t
    -5t 2t 0t 0t
    -100t 0t 0t 0t
    -36t 2t 0t 0t
    95t 0t 0t 0t
    14t 1t 0t 0t
    -65t 1t 0t 0t
    90t 0t 0t 0t
    -5t 1t 0t 0t
    48t 0t 0t 0t
    -28t 0t 0t 0t
    53t 3t 0t 0t
    40t 3t 0t 0t
    -126t 3t 0t 0t
    16t 3t 0t 0t
    -105t 2t 0t 0t
    115t 2t 0t 0t
    122t 1t 0t 0t
    126t 1t 0t 0t
    6t 1t 0t 0t
    124t 1t 0t 0t
    90t 2t 0t 0t
    -14t 2t 0t 0t
    80t 1t 0t 0t
    89t 0t 0t 0t
    102t 2t 0t 0t
    87t 0t 0t 0t
    -80t 1t 0t 0t
    -98t 2t 0t 0t
    104t 2t 0t 0t
    -99t 0t 0t 0t
    118t 1t 0t 0t
    -14t 0t 0t 0t
    -42t 2t 0t 0t
    88t 2t 0t 0t
    13t 1t 0t 0t
    119t 1t 0t 0t
    -126t 3t 0t 0t
    77t 3t 0t 0t
    -58t 1t 0t 0t
    98t 1t 0t 0t
    -126t 0t 0t 0t
    46t 3t 0t 0t
    75t 2t 0t 0t
    36t 3t 0t 0t
    34t 0t 0t 0t
    -45t 0t 0t 0t
    74t 1t 0t 0t
    27t 2t 0t 0t
    41t 1t 0t 0t
    59t 3t 0t 0t
    97t 3t 0t 0t
    37t 0t 0t 0t
    5t 2t 0t 0t
    66t 3t 0t 0t
    59t 1t 0t 0t
    38t 2t 0t 0t
    86t 0t 0t 0t
    33t 3t 0t 0t
    4t 0t 0t 0t
    108t 0t 0t 0t
    27t 2t 0t 0t
  .end array-data
  :L5
  .array-data 4
    12t 2t 0t 0t
    126t 3t 0t 0t
    75t 0t 0t 0t
    -2t 2t 0t 0t
    114t 3t 0t 0t
    89t 3t 0t 0t
    74t 0t 0t 0t
    -52t 0t 0t 0t
    82t 0t 0t 0t
    74t 2t 0t 0t
    -60t 2t 0t 0t
    -6t 0t 0t 0t
    -119t 3t 0t 0t
    18t 3t 0t 0t
    -118t 0t 0t 0t
    -48t 2t 0t 0t
    90t 3t 0t 0t
    -62t 0t 0t 0t
    55t 1t 0t 0t
    -111t 3t 0t 0t
    19t 1t 0t 0t
    -66t 0t 0t 0t
    119t 1t 0t 0t
    82t 3t 0t 0t
    -74t 1t 0t 0t
    -35t 2t 0t 0t
    -62t 0t 0t 0t
    24t 1t 0t 0t
    -55t 0t 0t 0t
    24t 1t 0t 0t
    60t 3t 0t 0t
    -11t 2t 0t 0t
    -58t 2t 0t 0t
    46t 3t 0t 0t
    -105t 3t 0t 0t
    89t 0t 0t 0t
    68t 0t 0t 0t
    57t 2t 0t 0t
    11t 0t 0t 0t
    -52t 0t 0t 0t
    28t 3t 0t 0t
    93t 2t 0t 0t
    28t 2t 0t 0t
    -111t 3t 0t 0t
    33t 3t 0t 0t
    -68t 2t 0t 0t
    31t 3t 0t 0t
    -119t 0t 0t 0t
    -73t 1t 0t 0t
    -94t 1t 0t 0t
    80t 2t 0t 0t
    -100t 2t 0t 0t
    97t 1t 0t 0t
    91t 3t 0t 0t
    114t 1t 0t 0t
    -74t 2t 0t 0t
    69t 1t 0t 0t
    -16t 0t 0t 0t
    -40t 0t 0t 0t
    1t 1t 0t 0t
    28t 1t 0t 0t
    37t 2t 0t 0t
    -47t 0t 0t 0t
    116t 3t 0t 0t
    59t 1t 0t 0t
    70t 0t 0t 0t
    73t 1t 0t 0t
    25t 3t 0t 0t
    -22t 1t 0t 0t
    18t 1t 0t 0t
    109t 3t 0t 0t
    -94t 0t 0t 0t
    -19t 2t 0t 0t
    44t 3t 0t 0t
    -84t 2t 0t 0t
    -51t 1t 0t 0t
    78t 1t 0t 0t
    120t 1t 0t 0t
    81t 3t 0t 0t
    9t 2t 0t 0t
    51t 1t 0t 0t
    35t 1t 0t 0t
    35t 3t 0t 0t
    -56t 2t 0t 0t
    19t 0t 0t 0t
    102t 1t 0t 0t
    -113t 1t 0t 0t
    -116t 3t 0t 0t
    103t 0t 0t 0t
    -1t 1t 0t 0t
    51t 0t 0t 0t
    8t 0t 0t 0t
    5t 2t 0t 0t
    -31t 0t 0t 0t
    33t 1t 0t 0t
    -42t 1t 0t 0t
    125t 2t 0t 0t
    -37t 2t 0t 0t
    66t 0t 0t 0t
    -1t 0t 0t 0t
    -107t 3t 0t 0t
    13t 1t 0t 0t
    -49t 1t 0t 0t
    62t 3t 0t 0t
    -38t 2t 0t 0t
    -79t 1t 0t 0t
    80t 3t 0t 0t
    73t 2t 0t 0t
    -120t 0t 0t 0t
    26t 2t 0t 0t
    -118t 3t 0t 0t
    90t 0t 0t 0t
    2t 0t 0t 0t
    34t 1t 0t 0t
    -25t 2t 0t 0t
    -57t 0t 0t 0t
    -113t 2t 0t 0t
    -121t 3t 0t 0t
    73t 1t 0t 0t
    49t 0t 0t 0t
    34t 3t 0t 0t
    68t 2t 0t 0t
    99t 1t 0t 0t
    76t 2t 0t 0t
    -68t 0t 0t 0t
    -50t 1t 0t 0t
    10t 0t 0t 0t
    -122t 0t 0t 0t
    116t 2t 0t 0t
    64t 1t 0t 0t
    -33t 1t 0t 0t
    -126t 0t 0t 0t
    -29t 2t 0t 0t
    71t 0t 0t 0t
    7t 1t 0t 0t
    62t 1t 0t 0t
    118t 1t 0t 0t
    89t 2t 0t 0t
    -64t 0t 0t 0t
    93t 2t 0t 0t
    -114t 0t 0t 0t
    -95t 2t 0t 0t
    -81t 2t 0t 0t
    -22t 0t 0t 0t
    -46t 2t 0t 0t
    -128t 1t 0t 0t
    -79t 0t 0t 0t
    -16t 2t 0t 0t
    95t 2t 0t 0t
    -128t 2t 0t 0t
    -57t 1t 0t 0t
    -63t 0t 0t 0t
    -79t 2t 0t 0t
    -61t 2t 0t 0t
    37t 3t 0t 0t
    -127t 2t 0t 0t
    48t 0t 0t 0t
    60t 0t 0t 0t
    -36t 2t 0t 0t
    109t 2t 0t 0t
    127t 3t 0t 0t
    32t 2t 0t 0t
    5t 1t 0t 0t
    84t 3t 0t 0t
    -113t 2t 0t 0t
    53t 1t 0t 0t
    -71t 2t 0t 0t
    -13t 2t 0t 0t
    -12t 2t 0t 0t
    60t 0t 0t 0t
    -25t 0t 0t 0t
    5t 3t 0t 0t
    -78t 1t 0t 0t
    -91t 1t 0t 0t
    -42t 2t 0t 0t
    16t 2t 0t 0t
    -9t 1t 0t 0t
    118t 0t 0t 0t
    49t 0t 0t 0t
    27t 3t 0t 0t
    32t 0t 0t 0t
    -112t 0t 0t 0t
    -12t 1t 0t 0t
    -18t 0t 0t 0t
    68t 3t 0t 0t
    -118t 1t 0t 0t
    24t 1t 0t 0t
    54t 2t 0t 0t
    63t 1t 0t 0t
    9t 0t 0t 0t
    -121t 2t 0t 0t
    38t 2t 0t 0t
    73t 0t 0t 0t
    -110t 3t 0t 0t
    86t 1t 0t 0t
    126t 0t 0t 0t
    32t 0t 0t 0t
    -87t 2t 0t 0t
    75t 1t 0t 0t
    24t 3t 0t 0t
    108t 2t 0t 0t
    60t 0t 0t 0t
    97t 2t 0t 0t
    -71t 1t 0t 0t
    -76t 0t 0t 0t
    23t 3t 0t 0t
    125t 3t 0t 0t
    -14t 2t 0t 0t
    93t 2t 0t 0t
    127t 1t 0t 0t
    -28t 0t 0t 0t
    -19t 2t 0t 0t
    -8t 2t 0t 0t
    -43t 0t 0t 0t
    54t 0t 0t 0t
    41t 1t 0t 0t
    -122t 0t 0t 0t
    54t 0t 0t 0t
    66t 3t 0t 0t
    43t 1t 0t 0t
    -102t 3t 0t 0t
    -65t 0t 0t 0t
    -114t 3t 0t 0t
    20t 2t 0t 0t
    97t 2t 0t 0t
    61t 3t 0t 0t
    -67t 0t 0t 0t
    20t 0t 0t 0t
    -89t 0t 0t 0t
    29t 0t 0t 0t
    104t 3t 0t 0t
    -63t 1t 0t 0t
    83t 0t 0t 0t
    -110t 1t 0t 0t
    41t 0t 0t 0t
    -112t 2t 0t 0t
    -7t 1t 0t 0t
    67t 2t 0t 0t
    -31t 1t 0t 0t
    -83t 0t 0t 0t
    -108t 1t 0t 0t
    -5t 0t 0t 0t
    -80t 2t 0t 0t
    95t 0t 0t 0t
    -15t 1t 0t 0t
    43t 2t 0t 0t
    -126t 2t 0t 0t
    31t 2t 0t 0t
    51t 1t 0t 0t
    -97t 0t 0t 0t
    -100t 3t 0t 0t
    46t 2t 0t 0t
    -120t 2t 0t 0t
    55t 0t 0t 0t
    -15t 1t 0t 0t
    10t 0t 0t 0t
  .end array-data
  :L6
  .array-data 4
    96t 1t 0t 0t
    77t 0t 0t 0t
    117t 1t 0t 0t
    -8t 1t 0t 0t
    35t 0t 0t 0t
    87t 2t 0t 0t
    -84t 1t 0t 0t
    -49t 0t 0t 0t
    -103t 1t 0t 0t
    62t 2t 0t 0t
    118t 0t 0t 0t
    -14t 1t 0t 0t
    29t 1t 0t 0t
    124t 1t 0t 0t
    94t 1t 0t 0t
    -20t 1t 0t 0t
    -59t 0t 0t 0t
    9t 1t 0t 0t
    -104t 3t 0t 0t
    -101t 0t 0t 0t
    -110t 3t 0t 0t
    43t 1t 0t 0t
    -27t 0t 0t 0t
    -125t 2t 0t 0t
    38t 1t 0t 0t
    103t 3t 0t 0t
    50t 1t 0t 0t
    88t 0t 0t 0t
    87t 0t 0t 0t
    -63t 0t 0t 0t
    96t 1t 0t 0t
    13t 3t 0t 0t
    78t 3t 0t 0t
    75t 0t 0t 0t
    71t 1t 0t 0t
    8t 2t 0t 0t
    -77t 1t 0t 0t
    31t 2t 0t 0t
    -53t 0t 0t 0t
    -102t 2t 0t 0t
    -7t 0t 0t 0t
    90t 1t 0t 0t
    13t 3t 0t 0t
    109t 2t 0t 0t
    -128t 2t 0t 0t
    12t 1t 0t 0t
    26t 3t 0t 0t
    22t 2t 0t 0t
    27t 2t 0t 0t
    13t 3t 0t 0t
    -104t 1t 0t 0t
    -122t 1t 0t 0t
    -124t 2t 0t 0t
    102t 0t 0t 0t
    -36t 1t 0t 0t
    -13t 1t 0t 0t
    34t 1t 0t 0t
    120t 2t 0t 0t
    33t 2t 0t 0t
    37t 0t 0t 0t
    90t 3t 0t 0t
    -108t 3t 0t 0t
    40t 2t 0t 0t
    41t 0t 0t 0t
    30t 2t 0t 0t
    33t 1t 0t 0t
    122t 0t 0t 0t
    16t 1t 0t 0t
    127t 1t 0t 0t
    32t 3t 0t 0t
    -27t 1t 0t 0t
    98t 0t 0t 0t
    -16t 2t 0t 0t
    -40t 1t 0t 0t
    -7t 2t 0t 0t
    107t 0t 0t 0t
    16t 3t 0t 0t
    92t 3t 0t 0t
    -110t 2t 0t 0t
    -27t 2t 0t 0t
    34t 1t 0t 0t
    -52t 0t 0t 0t
    -87t 2t 0t 0t
    -105t 1t 0t 0t
    87t 3t 0t 0t
    85t 0t 0t 0t
    99t 0t 0t 0t
    62t 0t 0t 0t
    -30t 1t 0t 0t
    -76t 0t 0t 0t
    20t 0t 0t 0t
    41t 1t 0t 0t
    -61t 1t 0t 0t
    81t 2t 0t 0t
    -111t 3t 0t 0t
    -114t 0t 0t 0t
    40t 3t 0t 0t
    -84t 2t 0t 0t
    31t 1t 0t 0t
    24t 2t 0t 0t
    49t 2t 0t 0t
    76t 0t 0t 0t
    -115t 2t 0t 0t
    -125t 3t 0t 0t
    -39t 2t 0t 0t
    55t 2t 0t 0t
    -24t 2t 0t 0t
    -122t 1t 0t 0t
    1t 2t 0t 0t
    -64t 0t 0t 0t
    4t 2t 0t 0t
    2t 1t 0t 0t
    -16t 0t 0t 0t
    6t 2t 0t 0t
    26t 3t 0t 0t
    -117t 1t 0t 0t
    0t 3t 0t 0t
    80t 3t 0t 0t
    51t 0t 0t 0t
    98t 2t 0t 0t
    -128t 1t 0t 0t
    -88t 0t 0t 0t
    -66t 0t 0t 0t
    58t 3t 0t 0t
    72t 1t 0t 0t
    84t 2t 0t 0t
    18t 3t 0t 0t
    47t 1t 0t 0t
    58t 2t 0t 0t
    125t 1t 0t 0t
    -97t 1t 0t 0t
    -127t 2t 0t 0t
    -100t 0t 0t 0t
    -19t 0t 0t 0t
    -105t 0t 0t 0t
    -83t 1t 0t 0t
    19t 2t 0t 0t
    -49t 0t 0t 0t
    -92t 2t 0t 0t
    -58t 2t 0t 0t
    89t 0t 0t 0t
    -88t 0t 0t 0t
    48t 1t 0t 0t
    -110t 1t 0t 0t
    40t 0t 0t 0t
    -60t 2t 0t 0t
    63t 2t 0t 0t
    -94t 0t 0t 0t
    96t 3t 0t 0t
    -27t 0t 0t 0t
    65t 0t 0t 0t
    93t 3t 0t 0t
    73t 3t 0t 0t
    0t 2t 0t 0t
    -92t 0t 0t 0t
    -35t 1t 0t 0t
    -35t 0t 0t 0t
    92t 0t 0t 0t
    102t 1t 0t 0t
    17t 3t 0t 0t
    32t 1t 0t 0t
    101t 1t 0t 0t
    82t 3t 0t 0t
    68t 3t 0t 0t
    59t 3t 0t 0t
    -32t 2t 0t 0t
    -61t 2t 0t 0t
    94t 0t 0t 0t
    8t 0t 0t 0t
    -18t 1t 0t 0t
    114t 0t 0t 0t
    9t 2t 0t 0t
    2t 0t 0t 0t
    -13t 1t 0t 0t
    83t 3t 0t 0t
    31t 2t 0t 0t
    -104t 0t 0t 0t
    -39t 2t 0t 0t
    3t 3t 0t 0t
    95t 0t 0t 0t
    -8t 0t 0t 0t
    105t 1t 0t 0t
    66t 2t 0t 0t
    67t 1t 0t 0t
    88t 3t 0t 0t
    29t 3t 0t 0t
    33t 1t 0t 0t
    51t 0t 0t 0t
    -84t 2t 0t 0t
    -46t 1t 0t 0t
    21t 2t 0t 0t
    52t 3t 0t 0t
    -99t 2t 0t 0t
    45t 0t 0t 0t
    -122t 3t 0t 0t
    -60t 1t 0t 0t
    -89t 0t 0t 0t
    86t 1t 0t 0t
    -12t 0t 0t 0t
    -83t 0t 0t 0t
    35t 0t 0t 0t
    -49t 1t 0t 0t
    -117t 2t 0t 0t
    51t 0t 0t 0t
    -69t 2t 0t 0t
    79t 2t 0t 0t
    -60t 1t 0t 0t
    66t 2t 0t 0t
    37t 0t 0t 0t
    124t 0t 0t 0t
    42t 1t 0t 0t
    76t 1t 0t 0t
    40t 2t 0t 0t
    43t 0t 0t 0t
    -85t 1t 0t 0t
    119t 0t 0t 0t
    -106t 2t 0t 0t
    9t 3t 0t 0t
    -37t 1t 0t 0t
    82t 3t 0t 0t
    -4t 2t 0t 0t
    108t 1t 0t 0t
    66t 2t 0t 0t
    -113t 3t 0t 0t
    27t 1t 0t 0t
    -57t 2t 0t 0t
    -40t 1t 0t 0t
    -92t 1t 0t 0t
    -11t 0t 0t 0t
    32t 1t 0t 0t
    82t 2t 0t 0t
    -118t 1t 0t 0t
    -1t 1t 0t 0t
    71t 1t 0t 0t
    77t 2t 0t 0t
    9t 3t 0t 0t
    -69t 2t 0t 0t
    -80t 2t 0t 0t
    43t 0t 0t 0t
    -104t 1t 0t 0t
    74t 3t 0t 0t
    127t 1t 0t 0t
    -47t 2t 0t 0t
    9t 2t 0t 0t
    48t 2t 0t 0t
    -124t 2t 0t 0t
    -54t 2t 0t 0t
    47t 2t 0t 0t
    62t 0t 0t 0t
    -111t 0t 0t 0t
    105t 3t 0t 0t
    -105t 2t 0t 0t
    -55t 2t 0t 0t
    -97t 0t 0t 0t
    -96t 2t 0t 0t
    -39t 2t 0t 0t
    112t 2t 0t 0t
    59t 0t 0t 0t
    -63t 0t 0t 0t
    -95t 1t 0t 0t
    -98t 0t 0t 0t
    -47t 0t 0t 0t
    51t 2t 0t 0t
    52t 2t 0t 0t
    87t 1t 0t 0t
    -75t 2t 0t 0t
    109t 0t 0t 0t
    96t 2t 0t 0t
    51t 2t 0t 0t
    109t 1t 0t 0t
    -75t 0t 0t 0t
    4t 3t 0t 0t
    -91t 2t 0t 0t
    54t 1t 0t 0t
    -8t 0t 0t 0t
    97t 1t 0t 0t
    -60t 2t 0t 0t
    -102t 1t 0t 0t
    67t 2t 0t 0t
    102t 3t 0t 0t
    105t 2t 0t 0t
    73t 3t 0t 0t
    120t 2t 0t 0t
    92t 3t 0t 0t
    33t 1t 0t 0t
    24t 2t 0t 0t
    35t 0t 0t 0t
    9t 3t 0t 0t
    106t 2t 0t 0t
    74t 2t 0t 0t
    -88t 1t 0t 0t
    65t 3t 0t 0t
    77t 0t 0t 0t
    85t 2t 0t 0t
    90t 1t 0t 0t
    13t 1t 0t 0t
    -11t 2t 0t 0t
    120t 2t 0t 0t
    -73t 2t 0t 0t
    -17t 2t 0t 0t
    75t 1t 0t 0t
    -9t 0t 0t 0t
    -72t 0t 0t 0t
    45t 0t 0t 0t
    19t 3t 0t 0t
    -88t 2t 0t 0t
    18t 0t 0t 0t
    66t 0t 0t 0t
    -105t 1t 0t 0t
    113t 1t 0t 0t
    54t 0t 0t 0t
    -20t 1t 0t 0t
    -28t 0t 0t 0t
    101t 2t 0t 0t
    62t 3t 0t 0t
    -102t 3t 0t 0t
    -75t 1t 0t 0t
    7t 2t 0t 0t
    -124t 2t 0t 0t
    -119t 3t 0t 0t
    21t 3t 0t 0t
    -92t 1t 0t 0t
    49t 1t 0t 0t
    -71t 1t 0t 0t
    -49t 0t 0t 0t
    44t 1t 0t 0t
    124t 3t 0t 0t
    59t 3t 0t 0t
    -115t 0t 0t 0t
    25t 2t 0t 0t
    125t 1t 0t 0t
    -106t 2t 0t 0t
    1t 2t 0t 0t
    56t 0t 0t 0t
    -4t 0t 0t 0t
    85t 1t 0t 0t
    -14t 0t 0t 0t
    29t 3t 0t 0t
    70t 3t 0t 0t
    69t 3t 0t 0t
    -48t 2t 0t 0t
    -32t 0t 0t 0t
    51t 1t 0t 0t
    119t 2t 0t 0t
    61t 0t 0t 0t
    87t 0t 0t 0t
    48t 2t 0t 0t
    54t 1t 0t 0t
    -12t 2t 0t 0t
    -103t 2t 0t 0t
    -115t 1t 0t 0t
    40t 3t 0t 0t
    83t 3t 0t 0t
    53t 1t 0t 0t
    -39t 1t 0t 0t
    27t 3t 0t 0t
    122t 1t 0t 0t
    31t 0t 0t 0t
    -121t 2t 0t 0t
    -109t 3t 0t 0t
    -53t 1t 0t 0t
    38t 3t 0t 0t
    78t 2t 0t 0t
    -37t 2t 0t 0t
    -87t 1t 0t 0t
    -40t 0t 0t 0t
    36t 2t 0t 0t
    -7t 0t 0t 0t
    65t 1t 0t 0t
    113t 3t 0t 0t
    -69t 2t 0t 0t
    23t 2t 0t 0t
    -95t 2t 0t 0t
    14t 3t 0t 0t
    -46t 0t 0t 0t
    47t 3t 0t 0t
    -119t 3t 0t 0t
    47t 1t 0t 0t
    75t 3t 0t 0t
    -102t 3t 0t 0t
    25t 1t 0t 0t
    73t 0t 0t 0t
    -43t 1t 0t 0t
    23t 3t 0t 0t
    -108t 2t 0t 0t
    -94t 0t 0t 0t
    -14t 1t 0t 0t
    52t 1t 0t 0t
    -101t 0t 0t 0t
    -90t 1t 0t 0t
    -117t 3t 0t 0t
    49t 3t 0t 0t
    -69t 0t 0t 0t
    62t 0t 0t 0t
    16t 0t 0t 0t
    -87t 1t 0t 0t
    23t 2t 0t 0t
    80t 1t 0t 0t
    30t 1t 0t 0t
    -75t 1t 0t 0t
    119t 1t 0t 0t
    17t 1t 0t 0t
    98t 2t 0t 0t
    40t 1t 0t 0t
    -73t 0t 0t 0t
    -101t 3t 0t 0t
    116t 0t 0t 0t
    -101t 2t 0t 0t
    -17t 2t 0t 0t
    97t 1t 0t 0t
    62t 0t 0t 0t
    110t 1t 0t 0t
    -77t 2t 0t 0t
    123t 1t 0t 0t
    -81t 2t 0t 0t
    74t 3t 0t 0t
    37t 0t 0t 0t
    101t 1t 0t 0t
    -48t 2t 0t 0t
    -26t 2t 0t 0t
    74t 1t 0t 0t
    5t 0t 0t 0t
    39t 0t 0t 0t
    -101t 3t 0t 0t
    55t 1t 0t 0t
    -88t 1t 0t 0t
    -14t 0t 0t 0t
    -19t 2t 0t 0t
    65t 1t 0t 0t
    54t 0t 0t 0t
    -99t 2t 0t 0t
    60t 1t 0t 0t
    86t 1t 0t 0t
    43t 1t 0t 0t
    22t 2t 0t 0t
    105t 0t 0t 0t
    -101t 2t 0t 0t
    -24t 1t 0t 0t
    -128t 2t 0t 0t
    -96t 2t 0t 0t
    64t 2t 0t 0t
    28t 2t 0t 0t
    60t 1t 0t 0t
    -26t 1t 0t 0t
    -47t 2t 0t 0t
    98t 2t 0t 0t
    46t 0t 0t 0t
    -112t 2t 0t 0t
    -65t 1t 0t 0t
    -85t 0t 0t 0t
    104t 2t 0t 0t
    -48t 1t 0t 0t
    -66t 0t 0t 0t
    19t 2t 0t 0t
    41t 1t 0t 0t
    65t 1t 0t 0t
    -6t 2t 0t 0t
    -16t 2t 0t 0t
    21t 2t 0t 0t
    -81t 0t 0t 0t
    -122t 0t 0t 0t
    14t 0t 0t 0t
    125t 1t 0t 0t
    -79t 1t 0t 0t
    -51t 2t 0t 0t
    45t 0t 0t 0t
    111t 0t 0t 0t
    20t 0t 0t 0t
    84t 2t 0t 0t
    28t 1t 0t 0t
    -32t 2t 0t 0t
    -118t 0t 0t 0t
    -122t 2t 0t 0t
    -101t 1t 0t 0t
    109t 3t 0t 0t
    -99t 2t 0t 0t
    -115t 0t 0t 0t
    -105t 3t 0t 0t
    45t 0t 0t 0t
    12t 3t 0t 0t
    -105t 1t 0t 0t
    -92t 0t 0t 0t
    76t 1t 0t 0t
    -125t 3t 0t 0t
    -91t 0t 0t 0t
    -42t 2t 0t 0t
    88t 2t 0t 0t
    69t 1t 0t 0t
    -14t 1t 0t 0t
    -113t 2t 0t 0t
    101t 1t 0t 0t
    -16t 2t 0t 0t
    0t 3t 0t 0t
    -33t 0t 0t 0t
    81t 3t 0t 0t
    -121t 2t 0t 0t
    63t 0t 0t 0t
    54t 1t 0t 0t
    95t 3t 0t 0t
    -5t 0t 0t 0t
    110t 1t 0t 0t
    48t 1t 0t 0t
    26t 1t 0t 0t
    -30t 2t 0t 0t
    -93t 2t 0t 0t
    -102t 1t 0t 0t
    -123t 1t 0t 0t
    -12t 0t 0t 0t
    31t 0t 0t 0t
    121t 0t 0t 0t
    47t 1t 0t 0t
    7t 1t 0t 0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .line 127
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static generateErrorCorrection(Ljava/lang/CharSequence;I)Ljava/lang/String;
  .registers 12
  .line 178
    invoke-static { p1 }, Lcom/google/zxing/pdf417/encoder/PDF417ErrorCorrection;->getErrorCorrectionCodewordCount(I)I
    move-result v0
  .line 179
    new-array v1, v0, [C
  .line 180
    invoke-interface { p0 }, Ljava/lang/CharSequence;->length()I
    move-result v2
    const/4 v3, 0
    move v4, v3
  :L0
    const/4 v5, 1
    if-ge v4, v2, :L3
  .line 182
    invoke-interface { p0, v4 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v6
    add-int/lit8 v7, v0, -1
    aget-char v8, v1, v7
    add-int/2addr v6, v8
    rem-int/lit16 v6, v6, 929
  :L1
    if-lt v7, v5, :L2
  .line 186
    sget-object v8, Lcom/google/zxing/pdf417/encoder/PDF417ErrorCorrection;->EC_COEFFICIENTS:[[I
    aget-object v8, v8, p1
    aget v8, v8, v7
    mul-int/2addr v8, v6
    rem-int/lit16 v8, v8, 929
    rsub-int v8, v8, 929
    add-int/lit8 v9, v7, -1
  .line 188
    aget-char v9, v1, v9
    add-int/2addr v9, v8
    rem-int/lit16 v9, v9, 929
    int-to-char v8, v9
    aput-char v8, v1, v7
    add-int/lit8 v7, v7, -1
    goto :L1
  :L2
  .line 190
    sget-object v5, Lcom/google/zxing/pdf417/encoder/PDF417ErrorCorrection;->EC_COEFFICIENTS:[[I
    aget-object v5, v5, p1
    aget v5, v5, v3
    mul-int/2addr v6, v5
    rem-int/lit16 v6, v6, 929
    rsub-int v5, v6, 929
  .line 192
    rem-int/lit16 v5, v5, 929
    int-to-char v5, v5
    aput-char v5, v1, v3
    add-int/lit8 v4, v4, 1
    goto :L0
  :L3
  .line 194
    new-instance p0, Ljava/lang/StringBuilder;
    invoke-direct { p0, v0 }, Ljava/lang/StringBuilder;-><init>(I)V
    sub-int/2addr v0, v5
  :L4
    if-ltz v0, :L6
  .line 196
    aget-char p1, v1, v0
    if-eqz p1, :L5
    rsub-int p1, p1, 929
    int-to-char p1, p1
  .line 197
    aput-char p1, v1, v0
  :L5
  .line 199
    aget-char p1, v1, v0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v0, v0, -1
    goto :L4
  :L6
  .line 201
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method static getErrorCorrectionCodewordCount(I)I
  .registers 2
    if-ltz p0, :L0
    const/16 v0, 8
    if-gt p0, v0, :L0
    const/4 v0, 1
    add-int/2addr p0, v0
    shl-int p0, v0, p0
    return p0
  :L0
  .line 139
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "Error correction level must be between 0 and 8!"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method static getRecommendedMinimumErrorCorrectionLevel(I)I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 2
    if-lez p0, :L4
    const/16 v0, 40
    if-gt p0, v0, :L0
    const/4 p0, 2
    return p0
  :L0
    const/16 v0, 160
    if-gt p0, v0, :L1
    const/4 p0, 3
    return p0
  :L1
    const/16 v0, 320
    if-gt p0, v0, :L2
    const/4 p0, 4
    return p0
  :L2
    const/16 v0, 863
    if-gt p0, v0, :L3
    const/4 p0, 5
    return p0
  :L3
  .line 167
    new-instance p0, Lcom/google/zxing/WriterException;
    const-string v0, "No recommendation possible"
    invoke-direct { p0, v0 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
  :L4
  .line 153
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "n must be > 0"
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method
