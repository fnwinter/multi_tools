.class public Lcom/google/android/material/color/utilities/HctSolver;
.super Ljava/lang/Object;
.source "HctSolver.java"

.field final static CRITICAL_PLANES:[D

.field final static LINRGB_FROM_SCALED_DISCOUNT:[[D

.field final static SCALED_DISCOUNT_FROM_LINRGB:[[D

.field final static Y_FROM_LINRGB:[D

.method static constructor <clinit>()V
  .registers 4
    const/4 v0, 3
  .line 32
    new-array v1, v0, [D
    fill-array-data v1, :L0
    new-array v2, v0, [D
    fill-array-data v2, :L1
    new-array v3, v0, [D
    fill-array-data v3, :L2
    filled-new-array { v1, v2, v3 }, [[D
    move-result-object v1
    sput-object v1, Lcom/google/android/material/color/utilities/HctSolver;->SCALED_DISCOUNT_FROM_LINRGB:[[D
  .line 45
    new-array v1, v0, [D
    fill-array-data v1, :L3
    new-array v2, v0, [D
    fill-array-data v2, :L4
    new-array v3, v0, [D
    fill-array-data v3, :L5
    filled-new-array { v1, v2, v3 }, [[D
    move-result-object v1
    sput-object v1, Lcom/google/android/material/color/utilities/HctSolver;->LINRGB_FROM_SCALED_DISCOUNT:[[D
  .line 58
    new-array v0, v0, [D
    fill-array-data v0, :L6
    sput-object v0, Lcom/google/android/material/color/utilities/HctSolver;->Y_FROM_LINRGB:[D
    const/16 v0, 255
  .line 60
    new-array v0, v0, [D
    fill-array-data v0, :L7
    sput-object v0, Lcom/google/android/material/color/utilities/HctSolver;->CRITICAL_PLANES:[D
    return-void
  :L0
  .array-data 8
    -128t -65t -7t 57t -87t -84t 83t 63t
    73t 44t 31t 118t -115t -109t 99t 63t
    -103t -84t 32t 109t 122t 82t 50t 63t
  .end array-data
  :L1
  .array-data 8
    103t -45t -85t 57t -51t 77t 67t 63t
    89t -84t 59t -2t 120t 102t 104t 63t
    -38t 104t 49t 101t 68t 111t 53t 63t
  .end array-data
  :L2
  .array-data 8
    29t -3t 30t 127t 84t -103t 26t 63t
    -19t 38t 23t 67t -44t -109t 65t 63t
    40t -56t -116t 38t 72t 4t 107t 63t
  .end array-data
  :L3
  .array-data 8
    64t 80t -38t 37t -31t 116t -107t 64t
    104t 56t 106t 82t -77t 49t -111t -64t
    65t -48t 78t -109t 94t 29t 29t -64t
  .end array-data
  :L4
  .array-data 8
    64t -126t -105t 53t 14t -3t 112t -64t
    80t -58t -18t -83t 67t 125t -127t 64t
    -86t 65t -45t -42t -16t 58t 64t -64t
  .end array-data
  :L5
  .array-data 8
    119t 53t 53t 40t -118t 101t -1t 63t
    -63t -13t 7t -114t 63t -106t 76t -64t
    -126t 79t -61t -73t -110t 75t 115t 64t
  .end array-data
  :L6
  .array-data 8
    -68t -106t -112t 15t 122t 54t -53t 63t
    -91t 44t 67t 28t -21t -30t -26t 63t
    93t 109t -59t -2t -78t 123t -78t 63t
  .end array-data
  :L7
  .array-data 8
    -30t 73t 30t 27t -57t 20t -113t 63t
    105t -73t 86t 84t -107t 79t -89t 63t
    45t -18t -14t 112t -4t 108t -77t 63t
    -90t -128t -70t 55t 46t 50t -69t 63t
    -114t 9t 65t -1t -81t 123t -63t 63t
    -53t -46t -92t -30t 72t 94t -59t 63t
    6t -100t 8t -58t -31t 64t -55t 63t
    67t 101t 108t -87t 122t 35t -51t 63t
    64t 23t 104t -58t 9t -125t -48t 63t
    -34t -5t 25t 56t 86t 116t -46t 63t
    -80t -64t -37t 82t -74t 103t -44t 63t
    -73t -89t 125t 13t -110t 117t -42t 63t
    -88t 22t -113t 69t 20t -95t -40t 63t
    -18t -24t 28t -108t -78t -22t -38t 63t
    -84t 100t 104t -16t -33t 82t -35t 63t
    38t -96t -81t -42t 12t -38t -33t 63t
    16t -101t -70t -75t 83t 64t -31t 63t
    51t -40t -39t -51t -115t -93t -30t 63t
    -68t 109t 44t -99t -23t 22t -28t 63t
    7t -18t -85t 13t -101t -102t -27t 63t
    -118t -25t 74t 22t -43t 46t -25t 63t
    33t -64t 117t -58t -55t -45t -24t 63t
    27t -125t -73t 80t -86t -119t -22t 63t
    96t -60t -104t 20t -89t 80t -20t 63t
    -85t -9t -53t -89t -17t 40t -18t 63t
    -80t 30t 92t 111t 89t 9t -16t 63t
    -20t -47t 56t 106t 15t 7t -15t 63t
    96t 15t 22t 121t -80t 13t -14t 63t
    19t 124t 26t -5t 82t 29t -13t 63t
    127t -103t 62t -3t 12t 54t -12t 63t
    114t 27t 95t 61t -12t 87t -11t 63t
    -55t -112t 32t 45t 30t -125t -10t 63t
    73t 31t -88t -12t -97t -73t -9t 63t
    -120t -78t 44t 117t -114t -11t -8t 63t
    -81t -88t 99t 75t -2t 60t -6t 63t
    30t -67t -53t -47t 3t -114t -5t 63t
    119t -82t -40t 34t -77t -24t -4t 63t
    -50t -30t 1t 27t 32t 77t -2t 63t
    15t 24t -74t 90t 94t -69t -1t 63t
    67t 0t 27t -92t -64t -103t 0t 64t
    82t -64t -85t 8t -50t 90t 1t 64t
    -109t -113t -103t -42t -32t 32t 2t 64t
    -77t -118t -34t 110t 2t -20t 2t 64t
    -107t -88t -91t 24t 60t -68t 3t 64t
    58t -50t 4t 2t -105t -111t 4t 64t
    64t -124t -82t 64t 28t 108t 5t 64t
    -23t -48t -101t -46t -44t 75t 6t 64t
    -18t -81t -82t -98t -55t 48t 7t 64t
    -29t -105t 77t 117t 3t 27t 8t 64t
    -35t 116t -8t 16t -117t 10t 9t 64t
    86t 120t -41t 22t 105t -1t 9t 64t
    74t 23t 68t 23t -90t -7t 10t 64t
    125t -119t 76t -114t 74t -7t 11t 64t
    -63t 22t 50t -28t 94t -2t 12t 64t
    -46t 121t -30t 109t -21t 8t 14t 64t
    -30t -101t 108t 109t -8t 24t 15t 64t
    110t 115t 56t 9t 71t 23t 16t 64t
    97t -76t 70t 61t -38t -92t 16t 64t
    80t -1t -30t -40t 57t 53t 17t 64t
    -14t 92t 116t -39t 105t -56t 17t 64t
    6t 88t -9t 51t 110t 94t 18t 64t
    -102t -80t 44t -43t 74t -9t 18t 64t
    -38t 111t -58t -95t 3t -109t 19t 64t
    42t 112t -109t 118t -100t 49t 20t 64t
    -22t 107t -87t 40t 25t -45t 20t 64t
    -114t -92t -115t -123t 125t 119t 21t 64t
    91t 50t 92t 83t -51t 30t 22t 64t
    67t 12t -18t 80t 12t -55t 22t 64t
    -92t -42t -3t 53t 62t 118t 23t 64t
    103t -122t 75t -77t 102t 38t 24t 64t
    -49t -27t -66t 114t -119t -39t 24t 64t
    22t 7t -119t 23t -86t -113t 25t 64t
    -98t -80t 68t 62t -52t 72t 26t 64t
    -103t -51t 21t 125t -13t 4t 27t 64t
    -94t -19t -57t 99t 35t -60t 27t 64t
    36t -35t -21t 123t 95t -122t 28t 64t
    20t 96t -12t 72t -85t 75t 29t 64t
    -91t 23t 82t 72t 10t 20t 30t 64t
    -119t -101t -114t -15t 127t -33t 30t 64t
    -74t -50t 102t -74t 15t -82t 31t 64t
    -65t 59t 114t -127t -34t 63t 32t 64t
    -18t -112t -69t -98t 69t -86t 32t 64t
    -95t 41t -122t -29t 62t 22t 33t 64t
    7t -117t -109t -3t -53t -125t 33t 64t
    -80t 113t -5t -105t -18t -14t 33t 64t
    104t -8t 54t 91t -88t 99t 34t 64t
    6t 116t 43t -19t -6t -43t 34t 64t
    -60t 6t 53t -15t -25t 73t 35t 64t
    -46t -19t 48t 8t 113t -65t 35t 64t
    -128t -117t -121t -48t -105t 54t 36t 64t
    120t 48t 54t -26t 93t -81t 36t 64t
    49t -90t -40t -30t -60t 41t 37t 64t
    -51t 124t -78t 93t -50t -91t 37t 64t
    111t 30t -72t -21t 123t 35t 38t 64t
    14t -86t -105t 31t -49t -94t 38t 64t
    -123t -105t -63t -119t -55t 35t 39t 64t
    -11t 38t 113t -72t 108t -90t 39t 64t
    -51t -100t -76t 55t -70t 42t 40t 64t
    -113t 76t 117t -111t -77t -80t 40t 64t
    -110t 115t 127t 77t 90t 56t 41t 64t
    -120t -27t -119t -15t -81t -63t 41t 64t
    22t -116t 61t 1t -74t 76t 42t 64t
    -17t -70t 60t -2t 109t -39t 42t 64t
    -41t 89t 42t 104t -39t 103t 43t 64t
    -37t -27t -80t -68t -7t -9t 43t 64t
    -23t 74t -119t 119t -48t -119t 44t 64t
    25t -105t -127t 18t 95t 29t 45t 64t
    -94t -120t -125t 5t -89t -78t 45t 64t
    -44t -9t -102t -58t -87t 73t 46t 64t
    -19t 29t -4t -55t 104t -30t 46t 64t
    2t -70t 9t -126t -27t 124t 47t 64t
    91t -118t -83t -81t -112t 12t 48t 64t
    11t -14t 96t -24t -114t 91t 48t 64t
    18t 8t -88t 33t 110t -85t 48t 64t
    -112t -84t 46t 17t 47t -4t 48t 64t
    68t 112t -58t 107t -46t 77t 49t 64t
    -94t 74t 105t -27t 88t -96t 49t 64t
    32t 66t 60t 49t -61t -13t 49t 64t
    -22t 6t -110t 1t 18t 72t 50t 64t
    112t -128t -19t 7t 70t -99t 50t 64t
    59t 78t 4t -11t 95t -13t 50t 64t
    56t 60t -63t 120t 96t 74t 51t 64t
    -9t -86t 70t 66t 72t -94t 51t 64t
    11t -20t -16t -1t 23t -5t 51t 64t
    6t -109t 88t 95t -48t 84t 52t 64t
    41t -69t 84t 13t 114t -81t 52t 64t
    79t 66t -3t -75t -3t 10t 53t 64t
    26t -7t -84t 4t 116t 103t 53t 64t
    -38t -56t 3t -92t -43t -60t 53t 64t
    108t -49t -24t 61t 35t 35t 54t 64t
    27t 113t -116t 123t 93t -126t 54t 64t
    31t 97t 106t 5t -123t -30t 54t 64t
    -100t -96t 75t -125t -102t 67t 55t 64t
    -106t 116t 72t -100t -98t -91t 55t 64t
    17t 83t -54t -10t -111t 8t 56t 64t
    84t -57t -115t 56t 117t 108t 56t 64t
    -11t 77t -92t 6t 73t -47t 56t 64t
    111t 40t 118t 5t 14t 55t 57t 64t
    -67t 40t -60t -40t -60t -99t 57t 64t
    31t 117t -87t 35t 110t 5t 58t 64t
    26t 68t -99t -120t 10t 110t 58t 64t
    1t -111t 116t -87t -102t -41t 58t 64t
    64t -55t 99t 39t 31t 66t 59t 64t
    68t 114t 0t -93t -104t -83t 59t 64t
    -89t -56t 66t -68t 7t 26t 60t 64t
    85t 88t -121t 18t 109t -121t 60t 64t
    15t -114t -112t 68t -55t -11t 60t 64t
    -124t 66t -120t -16t 28t 101t 61t 64t
    -67t 62t 1t -76t 104t -43t 61t 64t
    -79t -70t -8t 43t -83t 70t 62t 64t
    103t -43t -41t -12t -22t -72t 62t 64t
    63t 7t 117t -86t 34t 44t 63t 64t
    118t -114t 21t -24t 84t -96t 63t 64t
    -26t 106t 55t 36t -63t 10t 64t 64t
    -34t -22t -45t -78t -43t 69t 64t 64t
    18t 56t -83t 108t 104t -127t 64t 64t
    58t 99t 74t -98t 121t -67t 64t 64t
    -128t 69t -19t -109t 9t -6t 64t 64t
    89t 38t -109t -103t 24t 55t 65t 64t
    18t 95t -11t -6t -90t 116t 65t 64t
    -57t -5t -119t 3t -75t -78t 65t 64t
    -12t 89t -124t -2t 66t -15t 65t 64t
    -66t -60t -43t 54t 81t 48t 66t 64t
    -39t 14t 46t -9t -33t 111t 66t 64t
    43t 42t -4t -119t -17t -81t 66t 64t
    78t -67t 110t 57t -128t -16t 66t 64t
    -63t -74t 116t 79t -110t 49t 67t 64t
    31t -34t -67t 21t 38t 115t 67t 64t
    25t 99t -69t -43t 59t -75t 67t 64t
    -115t 106t -96t -40t -45t -9t 67t 64t
    121t -103t 98t 103t -18t 58t 68t 64t
    4t -98t -70t -54t -117t 126t 68t 64t
    -99t -74t 36t 75t -84t -62t 68t 64t
    60t 55t -31t 48t 80t 7t 69t 64t
    -85t 12t -11t -61t 119t 76t 69t 64t
    41t 62t 42t 76t 35t -110t 69t 64t
    21t 109t 16t 17t 83t -40t 69t 64t
    6t 83t -3t 89t 7t 31t 70t 64t
    14t 62t 13t 110t 64t 102t 70t 64t
    82t -117t 35t -108t -2t -83t 70t 64t
    3t 32t -21t 18t 66t -10t 70t 64t
    -76t -32t -42t 48t 11t 63t 71t 64t
    26t 39t 34t 52t 90t -120t 71t 64t
    57t 54t -47t 98t 47t -46t 71t 64t
    -1t -84t -79t 2t -117t 28t 72t 64t
    120t -9t 90t 89t 109t 103t 72t 64t
    101t -66t 46t -84t -42t -78t 72t 64t
    -126t 85t 89t 64t -57t -2t 72t 64t
    59t 40t -46t 90t 63t 75t 73t 64t
    25t 37t 92t 64t 63t -104t 73t 64t
    -64t 39t -122t 53t -57t -27t 73t 64t
    -115t 97t -85t 126t -41t 51t 74t 64t
    -9t -64t -13t 95t 112t -126t 74t 64t
    -127t 87t 84t 29t -110t -47t 74t 64t
    -127t -66t -113t -6t 60t 33t 75t 64t
    -102t 122t 54t 59t 113t 113t 75t 64t
    -29t 93t -89t 34t 47t -62t 75t 64t
    13t -23t 15t -12t 118t 19t 76t 64t
    28t -85t 108t -14t 72t 101t 76t 64t
    15t -96t -119t 96t -91t -73t 76t 64t
    104t -114t 2t -127t -116t 10t 77t 64t
    112t 99t 67t -106t -2t 93t 77t 64t
    -112t -114t -120t -30t -5t -79t 77t 64t
    93t 91t -33t -89t -124t 6t 78t 64t
    -95t 74t 38t 40t -103t 91t 78t 64t
    113t 106t 13t -91t 57t -79t 78t 64t
    16t -83t 22t 96t 102t 7t 79t 64t
    -50t 62t -106t -102t 31t 94t 79t 64t
    11t -37t -78t -107t 101t -75t 79t 64t
    -1t 15t 51t 73t -100t 6t 80t 64t
    -28t 112t -66t 104t -52t 50t 80t 64t
    40t -66t -53t 73t 67t 95t 80t 64t
    35t 18t -107t 12t 1t -116t 80t 64t
    -86t -101t 62t -47t 5t -71t 80t 64t
    -105t -59t -42t -73t 81t -26t 80t 64t
    -15t 93t 86t -32t -28t 19t 81t 64t
    -98t -68t -96t 106t -65t 65t 81t 64t
    -105t -23t -125t 118t -31t 111t 81t 64t
    -50t -62t -72t 35t 75t -98t 81t 64t
    126t 33t -29t -111t -4t -52t 81t 64t
    49t -1t -111t -32t -11t -5t 81t 64t
    83t -102t 63t 47t 55t 43t 82t 64t
    79t -102t 81t -99t -64t 90t 82t 64t
    97t 51t 25t 74t -110t -118t 82t 64t
    -22t 73t -45t 84t -84t -70t 82t 64t
    110t -107t -88t -36t 14t -21t 82t 64t
    53t -61t -83t 0t -70t 27t 83t 64t
    121t -104t -29t -33t -83t 76t 83t 64t
    75t 20t 55t -103t -22t 125t 83t 64t
    13t -111t -127t 75t 112t -81t 83t 64t
    -104t -27t -120t 21t 63t -31t 83t 64t
    2t -122t -1t 21t 87t 19t 84t 64t
    12t -92t -124t 107t -72t 69t 84t 64t
    58t 79t -92t 52t 99t 120t 84t 64t
    -110t -108t -41t -113t 87t -85t 84t 64t
    15t -98t -124t -101t -107t -34t 84t 64t
    -84t -47t -2t 117t 29t 18t 85t 64t
    47t -16t -122t 61t -17t 69t 85t 64t
    -96t 51t 75t 16t 11t 122t 85t 64t
    103t 109t 103t 12t 113t -82t 85t 64t
    25t 36t -27t 79t 33t -29t 85t 64t
    6t -79t -69t -8t 27t 24t 86t 64t
    111t 93t -48t 36t 97t 77t 86t 64t
    113t 127t -10t -15t -16t -126t 86t 64t
    -98t -106t -17t 125t -53t -72t 86t 64t
    93t 104t 107t -26t -16t -18t 86t 64t
    -4t 27t 8t 73t 97t 37t 87t 64t
    100t 86t 82t -61t 28t 92t 87t 64t
    -82t 85t -59t 114t 35t -109t 87t 64t
    79t 12t -53t 116t 117t -54t 87t 64t
    9t 60t -68t -26t 18t 2t 88t 64t
    -86t -112t -32t -27t -5t 57t 88t 64t
    104t -70t 110t -113t 48t 114t 88t 64t
    30t -120t -116t 0t -79t -86t 88t 64t
    41t 1t 79t 86t 125t -29t 88t 64t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static areInCyclicOrder(DDD)Z
  .registers 6
    sub-double/2addr p2, p0
  .line 370
    invoke-static { p2, p3 }, Lcom/google/android/material/color/utilities/HctSolver;->sanitizeRadians(D)D
    move-result-wide p2
    sub-double/2addr p4, p0
  .line 371
    invoke-static { p4, p5 }, Lcom/google/android/material/color/utilities/HctSolver;->sanitizeRadians(D)D
    move-result-wide p0
    cmpg-double p0, p2, p0
    if-gez p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method static bisectToLimit(DD)[D
  .registers 24
  .line 524
    invoke-static/range { p0 .. p3 }, Lcom/google/android/material/color/utilities/HctSolver;->bisectToSegment(DD)[[D
    move-result-object v0
    const/4 v1, 0
  .line 525
    aget-object v2, v0, v1
  .line 526
    invoke-static { v2 }, Lcom/google/android/material/color/utilities/HctSolver;->hueOf([D)D
    move-result-wide v3
    const/4 v5, 1
  .line 527
    aget-object v0, v0, v5
    move v6, v1
  :L0
    const/4 v7, 3
    if-ge v6, v7, :L8
  .line 529
    aget-wide v7, v2, v6
    aget-wide v9, v0, v6
    cmpl-double v11, v7, v9
    if-eqz v11, :L7
    cmpg-double v9, v7, v9
    if-gez v9, :L1
  .line 533
    invoke-static { v7, v8 }, Lcom/google/android/material/color/utilities/HctSolver;->trueDelinearized(D)D
    move-result-wide v7
    invoke-static { v7, v8 }, Lcom/google/android/material/color/utilities/HctSolver;->criticalPlaneBelow(D)I
    move-result v7
  .line 534
    aget-wide v8, v0, v6
    invoke-static { v8, v9 }, Lcom/google/android/material/color/utilities/HctSolver;->trueDelinearized(D)D
    move-result-wide v8
    invoke-static { v8, v9 }, Lcom/google/android/material/color/utilities/HctSolver;->criticalPlaneAbove(D)I
    move-result v8
    goto :L2
  :L1
  .line 536
    invoke-static { v7, v8 }, Lcom/google/android/material/color/utilities/HctSolver;->trueDelinearized(D)D
    move-result-wide v7
    invoke-static { v7, v8 }, Lcom/google/android/material/color/utilities/HctSolver;->criticalPlaneAbove(D)I
    move-result v7
  .line 537
    aget-wide v8, v0, v6
    invoke-static { v8, v9 }, Lcom/google/android/material/color/utilities/HctSolver;->trueDelinearized(D)D
    move-result-wide v8
    invoke-static { v8, v9 }, Lcom/google/android/material/color/utilities/HctSolver;->criticalPlaneBelow(D)I
    move-result v8
  :L2
    move v15, v1
    move v13, v7
    move v14, v8
  :L3
    const/16 v7, 8
    if-ge v15, v7, :L7
    sub-int v7, v14, v13
  .line 540
    invoke-static { v7 }, Ljava/lang/Math;->abs(I)I
    move-result v7
    if-gt v7, v5, :L4
    goto :L7
  :L4
    add-int v7, v13, v14
    int-to-double v7, v7
    const-wide/high16 v9, 16384
    div-double/2addr v7, v9
  .line 543
    invoke-static { v7, v8 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v7
    double-to-int v11, v7
  .line 544
    sget-object v7, Lcom/google/android/material/color/utilities/HctSolver;->CRITICAL_PLANES:[D
    aget-wide v8, v7, v11
  .line 545
    invoke-static { v2, v8, v9, v0, v6 }, Lcom/google/android/material/color/utilities/HctSolver;->setCoordinate([DD[DI)[D
    move-result-object v16
  .line 546
    invoke-static/range { v16 .. v16 }, Lcom/google/android/material/color/utilities/HctSolver;->hueOf([D)D
    move-result-wide v17
    move-wide v7, v3
    move-wide/from16 v9, p2
    move/from16 v19, v11
    move-wide/from16 v11, v17
  .line 547
    invoke-static/range { v7 .. v12 }, Lcom/google/android/material/color/utilities/HctSolver;->areInCyclicOrder(DDD)Z
    move-result v7
    if-eqz v7, :L5
    move-object/from16 v0, v16
    move/from16 v14, v19
    goto :L6
  :L5
    move-object/from16 v2, v16
    move-wide/from16 v3, v17
    move/from16 v13, v19
  :L6
    add-int/lit8 v15, v15, 1
    goto :L3
  :L7
    add-int/lit8 v6, v6, 1
    goto :L0
  :L8
  .line 559
    invoke-static { v2, v0 }, Lcom/google/android/material/color/utilities/HctSolver;->midpoint([D[D)[D
    move-result-object v0
    return-object v0
.end method

.method static bisectToSegment(DD)[[D
  .registers 26
    const/4 v0, 3
  .line 468
    new-array v0, v0, [D
    const/4 v1, 0
    const-wide/high16 v2, -16400
    aput-wide v2, v0, v1
    const/4 v4, 1
    aput-wide v2, v0, v4
    const/4 v5, 2
    aput-wide v2, v0, v5
    const-wide/16 v2, 0
    move-object v5, v0
    move v6, v1
    move v7, v6
    move-wide v15, v2
    move-wide/from16 v17, v15
    move v8, v4
  :L0
    const/16 v9, 12
    if-ge v6, v9, :L6
    move-wide/from16 v13, p0
  .line 475
    invoke-static { v13, v14, v6 }, Lcom/google/android/material/color/utilities/HctSolver;->nthVertex(DI)[D
    move-result-object v19
  .line 476
    aget-wide v9, v19, v1
    cmpg-double v9, v9, v2
    if-gez v9, :L1
    goto :L5
  :L1
  .line 479
    invoke-static/range { v19 .. v19 }, Lcom/google/android/material/color/utilities/HctSolver;->hueOf([D)D
    move-result-wide v20
    if-nez v7, :L2
    move v7, v4
    move-object/from16 v0, v19
    move-object v5, v0
    move-wide/from16 v15, v20
    move-wide/from16 v17, v15
    goto :L5
  :L2
    if-nez v8, :L3
    move-wide v9, v15
    move-wide/from16 v11, v20
    move-wide/from16 v13, v17
  .line 488
    invoke-static/range { v9 .. v14 }, Lcom/google/android/material/color/utilities/HctSolver;->areInCyclicOrder(DDD)Z
    move-result v9
    if-eqz v9, :L5
  :L3
    move-wide v9, v15
    move-wide/from16 v11, p2
    move-wide/from16 v13, v20
  .line 490
    invoke-static/range { v9 .. v14 }, Lcom/google/android/material/color/utilities/HctSolver;->areInCyclicOrder(DDD)Z
    move-result v8
    if-eqz v8, :L4
    move v8, v1
    move-object/from16 v5, v19
    move-wide/from16 v17, v20
    goto :L5
  :L4
    move v8, v1
    move-object/from16 v0, v19
    move-wide/from16 v15, v20
  :L5
    add-int/lit8 v6, v6, 1
    goto :L0
  :L6
  .line 499
    filled-new-array { v0, v5 }, [[D
    move-result-object v0
    return-object v0
.end method

.method static chromaticAdaptation(D)D
  .registers 6
  .line 347
    invoke-static { p0, p1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v0
    const-wide v2, 4601237667291888353L
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
  .line 348
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/MathUtils;->signum(D)I
    move-result p0
    int-to-double p0, p0
    const-wide/high16 v2, 16505
    mul-double/2addr p0, v2
    mul-double/2addr p0, v0
    const-wide v2, 4628329633800288993L
    add-double/2addr v0, v2
    div-double/2addr p0, v0
    return-wide p0
.end method

.method static criticalPlaneAbove(D)I
  .registers 4
    const-wide/high16 v0, 16352
    sub-double/2addr p0, v0
  .line 513
    invoke-static { p0, p1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide p0
    double-to-int p0, p0
    return p0
.end method

.method static criticalPlaneBelow(D)I
  .registers 4
    const-wide/high16 v0, 16352
    sub-double/2addr p0, v0
  .line 509
    invoke-static { p0, p1 }, Ljava/lang/Math;->floor(D)D
    move-result-wide p0
    double-to-int p0, p0
    return p0
.end method

.method static findResultByJ(DDD)I
  .registers 42
  .line 578
    invoke-static/range { p4 .. p5 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    const-wide/high16 v2, 16422
    mul-double/2addr v0, v2
  .line 582
    sget-object v4, Lcom/google/android/material/color/utilities/ViewingConditions;->DEFAULT:Lcom/google/android/material/color/utilities/ViewingConditions;
    const-wide v5, 4598895795485655695L
  .line 583
    invoke-virtual { v4 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getN()D
    move-result-wide v7
    invoke-static { v5, v6, v7, v8 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v5
    const-wide v7, 4610064722561534525L
    sub-double/2addr v7, v5
    const-wide v5, 4604750475001237340L
    invoke-static { v7, v8, v5, v6 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v5
    const-wide/high16 v7, 16368
    div-double v5, v7, v5
    const-wide/high16 v9, 16384
    add-double v11, p0, v9
  .line 584
    invoke-static { v11, v12 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v11
    const-wide v13, 4615739258092021350L
    add-double/2addr v11, v13
    const-wide/high16 v13, 16336
    mul-double/2addr v11, v13
    const-wide v13, 4660676196825845445L
    mul-double/2addr v11, v13
  .line 585
    invoke-virtual { v4 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getNc()D
    move-result-wide v13
    mul-double/2addr v11, v13
    invoke-virtual { v4 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getNcb()D
    move-result-wide v13
    mul-double/2addr v11, v13
  .line 586
    invoke-static/range { p0 .. p1 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v13
  .line 587
    invoke-static/range { p0 .. p1 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v15
    const/16 v17, 0
    move/from16 v9, v17
  :L0
    const/4 v10, 5
    if-ge v9, v10, :L9
    const-wide/high16 v20, 16473
    div-double v2, v0, v20
    const-wide/16 v20, 0
    cmpl-double v10, p2, v20
    if-eqz v10, :L2
    cmpl-double v10, v0, v20
    if-nez v10, :L1
    goto :L2
  :L1
  .line 593
    invoke-static { v2, v3 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v24
    div-double v24, p2, v24
    goto :L3
  :L2
    move-wide/from16 v24, v20
  :L3
    mul-double v7, v24, v5
    move-wide/from16 v24, v5
    const-wide v5, 4607682818758614130L
  .line 594
    invoke-static { v7, v8, v5, v6 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v5
  .line 596
    invoke-virtual { v4 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getAw()D
    move-result-wide v7
  .line 597
    invoke-virtual { v4 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getC()D
    move-result-wide v28
    const-wide/high16 v26, 16368
    div-double v28, v26, v28
    invoke-virtual { v4 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getZ()D
    move-result-wide v30
    move-wide/from16 p0, v0
    div-double v0, v28, v30
    invoke-static { v2, v3, v0, v1 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    mul-double/2addr v7, v0
  .line 598
    invoke-virtual { v4 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getNbb()D
    move-result-wide v0
    div-double/2addr v7, v0
    const-wide v0, 4599166011463297925L
    add-double/2addr v0, v7
    const-wide/high16 v2, 16439
    mul-double/2addr v0, v2
    mul-double/2addr v0, v5
    mul-double/2addr v2, v11
    const-wide/high16 v22, 16422
    mul-double v28, v5, v22
    mul-double v28, v28, v15
    add-double v2, v2, v28
    const-wide/high16 v28, 16475
    mul-double v5, v5, v28
    mul-double/2addr v5, v13
    add-double/2addr v2, v5
    div-double/2addr v0, v2
    mul-double v2, v0, v15
    mul-double/2addr v0, v13
    const-wide v5, 4646800021772042240L
    mul-double/2addr v7, v5
    const-wide v5, 4646641692097642496L
    mul-double/2addr v5, v2
    add-double/2addr v5, v7
    const-wide/high16 v28, 16498
    mul-double v28, v28, v0
    add-double v5, v5, v28
    const-wide v28, 4653885274701430784L
    div-double v5, v5, v28
    const-wide v30, 4651048534701768704L
    mul-double v30, v30, v2
    sub-double v30, v7, v30
    const-wide v32, 4643299176749203456L
    mul-double v32, v32, v0
    sub-double v30, v30, v32
    div-double v30, v30, v28
    const-wide v32, 4641944578423783424L
    mul-double v2, v2, v32
    sub-double/2addr v7, v2
    const-wide v2, 4663648937956081664L
    mul-double/2addr v0, v2
    sub-double/2addr v7, v0
    div-double v7, v7, v28
  .line 605
    invoke-static { v5, v6 }, Lcom/google/android/material/color/utilities/HctSolver;->inverseChromaticAdaptation(D)D
    move-result-wide v0
  .line 606
    invoke-static/range { v30 .. v31 }, Lcom/google/android/material/color/utilities/HctSolver;->inverseChromaticAdaptation(D)D
    move-result-wide v2
  .line 607
    invoke-static { v7, v8 }, Lcom/google/android/material/color/utilities/HctSolver;->inverseChromaticAdaptation(D)D
    move-result-wide v5
    const/4 v7, 3
  .line 608
    new-array v7, v7, [D
    aput-wide v0, v7, v17
    const/4 v0, 1
    aput-wide v2, v7, v0
    const/4 v1, 2
    aput-wide v5, v7, v1
    sget-object v2, Lcom/google/android/material/color/utilities/HctSolver;->LINRGB_FROM_SCALED_DISCOUNT:[[D
  .line 609
    invoke-static { v7, v2 }, Lcom/google/android/material/color/utilities/MathUtils;->matrixMultiply([D[[D)[D
    move-result-object v2
  .line 614
    aget-wide v5, v2, v17
    cmpg-double v3, v5, v20
    if-ltz v3, :L9
    aget-wide v7, v2, v0
    cmpg-double v3, v7, v20
    if-ltz v3, :L9
    aget-wide v28, v2, v1
    cmpg-double v3, v28, v20
    if-gez v3, :L4
    goto :L9
  :L4
  .line 617
    sget-object v3, Lcom/google/android/material/color/utilities/HctSolver;->Y_FROM_LINRGB:[D
    aget-wide v30, v3, v17
  .line 618
    aget-wide v32, v3, v0
  .line 619
    aget-wide v34, v3, v1
    mul-double v30, v30, v5
    mul-double v32, v32, v7
    add-double v30, v30, v32
    mul-double v34, v34, v28
    add-double v30, v30, v34
    cmpg-double v3, v30, v20
    if-gtz v3, :L5
    return v17
  :L5
    const/4 v3, 4
    if-eq v9, v3, :L7
    sub-double v5, v30, p4
  .line 624
    invoke-static { v5, v6 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v7
    const-wide v20, 4566758108544739836L
    cmpg-double v3, v7, v20
    if-gez v3, :L6
    goto :L7
  :L6
    move-wide/from16 v7, p0
    mul-double/2addr v5, v7
    const-wide/high16 v18, 16384
    mul-double v30, v30, v18
    div-double v5, v5, v30
    sub-double v0, v7, v5
    add-int/lit8 v9, v9, 1
    move-wide/from16 v2, v22
    move-wide/from16 v5, v24
    move-wide/from16 v7, v26
    goto/16 :L0
  :L7
  .line 625
    aget-wide v3, v2, v17
    const-wide v5, 4636737995042078065L
    cmpl-double v3, v3, v5
    if-gtz v3, :L9
    aget-wide v3, v2, v0
    cmpl-double v0, v3, v5
    if-gtz v0, :L9
    aget-wide v0, v2, v1
    cmpl-double v0, v0, v5
    if-lez v0, :L8
    goto :L9
  :L8
  .line 628
    invoke-static { v2 }, Lcom/google/android/material/color/utilities/ColorUtils;->argbFromLinrgb([D)I
    move-result v0
    return v0
  :L9
    return v17
.end method

.method static hueOf([D)D
  .registers 13
  .line 358
    sget-object v0, Lcom/google/android/material/color/utilities/HctSolver;->SCALED_DISCOUNT_FROM_LINRGB:[[D
    invoke-static { p0, v0 }, Lcom/google/android/material/color/utilities/MathUtils;->matrixMultiply([D[[D)[D
    move-result-object p0
    const/4 v0, 0
  .line 359
    aget-wide v0, p0, v0
    invoke-static { v0, v1 }, Lcom/google/android/material/color/utilities/HctSolver;->chromaticAdaptation(D)D
    move-result-wide v0
    const/4 v2, 1
  .line 360
    aget-wide v2, p0, v2
    invoke-static { v2, v3 }, Lcom/google/android/material/color/utilities/HctSolver;->chromaticAdaptation(D)D
    move-result-wide v2
    const/4 v4, 2
  .line 361
    aget-wide v4, p0, v4
    invoke-static { v4, v5 }, Lcom/google/android/material/color/utilities/HctSolver;->chromaticAdaptation(D)D
    move-result-wide v4
    const-wide/high16 v6, 16422
    mul-double v8, v0, v6
    const-wide/high16 v10, -16344
    mul-double/2addr v10, v2
    add-double/2addr v8, v10
    add-double/2addr v8, v4
    div-double/2addr v8, v6
    add-double/2addr v0, v2
    const-wide/high16 v2, 16384
    mul-double/2addr v4, v2
    sub-double/2addr v0, v4
    const-wide/high16 v2, 16418
    div-double/2addr v0, v2
  .line 366
    invoke-static { v0, v1, v8, v9 }, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v0
    return-wide v0
.end method

.method static intercept(DDD)D
  .registers 6
    sub-double/2addr p2, p0
    sub-double/2addr p4, p0
    div-double/2addr p2, p4
    return-wide p2
.end method

.method static inverseChromaticAdaptation(D)D
  .registers 8
  .line 563
    invoke-static { p0, p1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v0
    const-wide v2, 4628329633800288993L
    mul-double/2addr v2, v0
    const-wide/high16 v4, 16505
    sub-double/2addr v4, v0
    div-double/2addr v2, v4
    const-wide/16 v0, 0
  .line 564
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v0
  .line 565
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/MathUtils;->signum(D)I
    move-result p0
    int-to-double p0, p0
    const-wide v2, 4612543846927839427L
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    mul-double/2addr p0, v0
    return-wide p0
.end method

.method static isBounded(D)Z
  .registers 4
    const-wide/16 v0, 0
    cmpg-double v0, v0, p0
    if-gtz v0, :L0
    const-wide/high16 v0, 16473
    cmpg-double p0, p0, v0
    if-gtz p0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method static lerpPoint([DD[D)[D
  .registers 15
    const/4 v0, 0
  .line 388
    aget-wide v1, p0, v0
    aget-wide v3, p3, v0
    sub-double/2addr v3, v1
    mul-double/2addr v3, p1
    add-double/2addr v1, v3
    const/4 v3, 1
    aget-wide v4, p0, v3
    aget-wide v6, p3, v3
    sub-double/2addr v6, v4
    mul-double/2addr v6, p1
    add-double/2addr v4, v6
    const/4 v6, 2
    aget-wide v7, p0, v6
    aget-wide v9, p3, v6
    sub-double/2addr v9, v7
    mul-double/2addr v9, p1
    add-double/2addr v7, v9
    const/4 p0, 3
    new-array p0, p0, [D
    aput-wide v1, p0, v0
    aput-wide v4, p0, v3
    aput-wide v7, p0, v6
    return-object p0
.end method

.method static midpoint([D[D)[D
  .registers 13
    const/4 v0, 0
  .line 503
    aget-wide v1, p0, v0
    aget-wide v3, p1, v0
    add-double/2addr v1, v3
    const-wide/high16 v3, 16384
    div-double/2addr v1, v3
    const/4 v5, 1
    aget-wide v6, p0, v5
    aget-wide v8, p1, v5
    add-double/2addr v6, v8
    div-double/2addr v6, v3
    const/4 v8, 2
    aget-wide v9, p0, v8
    aget-wide p0, p1, v8
    add-double/2addr v9, p0
    div-double/2addr v9, v3
    const/4 p0, 3
    new-array p0, p0, [D
    aput-wide v1, p0, v0
    aput-wide v6, p0, v5
    aput-wide v9, p0, v8
    return-object p0
.end method

.method static nthVertex(DI)[D
  .registers 20
    move/from16 v0, p2
  .line 424
    sget-object v1, Lcom/google/android/material/color/utilities/HctSolver;->Y_FROM_LINRGB:[D
    const/4 v2, 0
    aget-wide v3, v1, v2
    const/4 v5, 1
  .line 425
    aget-wide v6, v1, v5
    const/4 v8, 2
  .line 426
    aget-wide v9, v1, v8
  .line 427
    rem-int/lit8 v1, v0, 4
    const-wide/16 v11, 0
    const-wide/high16 v13, 16473
    if-gt v1, v5, :L0
    move-wide v15, v11
    goto :L1
  :L0
    move-wide v15, v13
  :L1
  .line 428
    rem-int/lit8 v1, v0, 2
    if-nez v1, :L2
    goto :L3
  :L2
    move-wide v11, v13
  :L3
    const/4 v1, 3
    const/4 v13, 4
    if-ge v0, v13, :L5
    mul-double/2addr v6, v15
    sub-double v6, p0, v6
    mul-double/2addr v9, v11
    sub-double/2addr v6, v9
    div-double/2addr v6, v3
  .line 433
    invoke-static { v6, v7 }, Lcom/google/android/material/color/utilities/HctSolver;->isBounded(D)Z
    move-result v0
    if-eqz v0, :L4
  .line 434
    new-array v0, v1, [D
    aput-wide v6, v0, v2
    aput-wide v15, v0, v5
    aput-wide v11, v0, v8
    return-object v0
  :L4
  .line 436
    new-array v0, v1, [D
    fill-array-data v0, :L9
    return-object v0
  :L5
    const/16 v13, 8
    if-ge v0, v13, :L7
    mul-double/2addr v3, v11
    sub-double v3, p0, v3
    mul-double/2addr v9, v15
    sub-double/2addr v3, v9
    div-double/2addr v3, v6
  .line 442
    invoke-static { v3, v4 }, Lcom/google/android/material/color/utilities/HctSolver;->isBounded(D)Z
    move-result v0
    if-eqz v0, :L6
  .line 443
    new-array v0, v1, [D
    aput-wide v11, v0, v2
    aput-wide v3, v0, v5
    aput-wide v15, v0, v8
    return-object v0
  :L6
  .line 445
    new-array v0, v1, [D
    fill-array-data v0, :L10
    return-object v0
  :L7
    mul-double/2addr v3, v15
    sub-double v3, p0, v3
    mul-double/2addr v6, v11
    sub-double/2addr v3, v6
    div-double/2addr v3, v9
  .line 451
    invoke-static { v3, v4 }, Lcom/google/android/material/color/utilities/HctSolver;->isBounded(D)Z
    move-result v0
    if-eqz v0, :L8
  .line 452
    new-array v0, v1, [D
    aput-wide v15, v0, v2
    aput-wide v11, v0, v5
    aput-wide v3, v0, v8
    return-object v0
  :L8
  .line 454
    new-array v0, v1, [D
    fill-array-data v0, :L11
    return-object v0
  :L9
  .array-data 8
    0t 0t 0t 0t 0t 0t -16t -65t
    0t 0t 0t 0t 0t 0t -16t -65t
    0t 0t 0t 0t 0t 0t -16t -65t
  .end array-data
  :L10
  .array-data 8
    0t 0t 0t 0t 0t 0t -16t -65t
    0t 0t 0t 0t 0t 0t -16t -65t
    0t 0t 0t 0t 0t 0t -16t -65t
  .end array-data
  :L11
  .array-data 8
    0t 0t 0t 0t 0t 0t -16t -65t
    0t 0t 0t 0t 0t 0t -16t -65t
    0t 0t 0t 0t 0t 0t -16t -65t
  .end array-data
.end method

.method static sanitizeRadians(D)D
  .registers 4
    const-wide v0, 4627767455434157336L
    add-double/2addr p0, v0
    const-wide v0, 4618760256179416344L
    rem-double/2addr p0, v0
    return-wide p0
.end method

.method static setCoordinate([DD[DI)[D
  .registers 11
  .line 406
    aget-wide v0, p0, p4
    aget-wide v4, p3, p4
    move-wide v2, p1
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/color/utilities/HctSolver;->intercept(DDD)D
    move-result-wide p1
  .line 407
    invoke-static { p0, p1, p2, p3 }, Lcom/google/android/material/color/utilities/HctSolver;->lerpPoint([DD[D)[D
    move-result-object p0
    return-object p0
.end method

.method public static solveToCam(DDD)Lcom/google/android/material/color/utilities/Cam16;
  .registers 6
  .line 673
    invoke-static/range { p0 .. p5 }, Lcom/google/android/material/color/utilities/HctSolver;->solveToInt(DDD)I
    move-result p0
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/Cam16;->fromInt(I)Lcom/google/android/material/color/utilities/Cam16;
    move-result-object p0
    return-object p0
.end method

.method public static solveToInt(DDD)I
  .registers 14
    const-wide v0, 4547007122018943789L
    cmpg-double v2, p2, v0
    if-ltz v2, :L2
    cmpg-double v0, p4, v0
    if-ltz v0, :L2
    const-wide v0, 4636737284317761870L
    cmpl-double v0, p4, v0
    if-lez v0, :L0
    goto :L2
  :L0
  .line 651
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/MathUtils;->sanitizeDegreesDouble(D)D
    move-result-wide p0
    const-wide v0, 4640537203540230144L
    div-double/2addr p0, v0
    const-wide v0, 4614256656552045848L
    mul-double/2addr p0, v0
  .line 653
    invoke-static { p4, p5 }, Lcom/google/android/material/color/utilities/ColorUtils;->yFromLstar(D)D
    move-result-wide p4
    move-wide v2, p0
    move-wide v4, p2
    move-wide v6, p4
  .line 654
    invoke-static/range { v2 .. v7 }, Lcom/google/android/material/color/utilities/HctSolver;->findResultByJ(DDD)I
    move-result p2
    if-eqz p2, :L1
    return p2
  :L1
  .line 658
    invoke-static { p4, p5, p0, p1 }, Lcom/google/android/material/color/utilities/HctSolver;->bisectToLimit(DD)[D
    move-result-object p0
  .line 659
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/ColorUtils;->argbFromLinrgb([D)I
    move-result p0
    return p0
  :L2
  .line 649
    invoke-static { p4, p5 }, Lcom/google/android/material/color/utilities/ColorUtils;->argbFromLstar(D)I
    move-result p0
    return p0
.end method

.method static trueDelinearized(D)D
  .registers 4
    const-wide/high16 v0, 16473
    div-double/2addr p0, v0
    const-wide v0, 4569365555819558681L
    cmpg-double v0, p0, v0
    if-gtz v0, :L0
    const-wide v0, 4623462931452961751L
    mul-double/2addr p0, v0
    goto :L1
  :L0
    const-wide v0, 4601177619296856747L
  .line 341
    invoke-static { p0, p1, v0, v1 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide p0
    const-wide v0, 4607430116779522785L
    mul-double/2addr p0, v0
    const-wide v0, 4588087156379966505L
    sub-double/2addr p0, v0
  :L1
    const-wide v0, 4643176031446892544L
    mul-double/2addr p0, v0
    return-wide p0
.end method
