.class public Lcom/bigkoo/pickerview/utils/LunarCalendar;
.super Ljava/lang/Object;
.source "LunarCalendar.java"

.field private final static DAYS_BEFORE_MONTH:[I

.field private final static LUNAR_INFO:[I

.field public final static MAX_YEAR:I = 2099

.field public final static MIN_YEAR:I = 1900

.field private static lunar_month_days:[I

.field private static solar_1_1:[I

.method static constructor <clinit>()V
  .registers 1
    const/16 v0, 13
  .line 26
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/bigkoo/pickerview/utils/LunarCalendar;->DAYS_BEFORE_MONTH:[I
    const/16 v0, 200
  .line 39
    new-array v0, v0, [I
    fill-array-data v0, :L1
    sput-object v0, Lcom/bigkoo/pickerview/utils/LunarCalendar;->LUNAR_INFO:[I
    const/16 v0, 225
  .line 62
    new-array v0, v0, [I
    fill-array-data v0, :L2
    sput-object v0, Lcom/bigkoo/pickerview/utils/LunarCalendar;->solar_1_1:[I
    const/16 v0, 225
  .line 96
    new-array v0, v0, [I
    fill-array-data v0, :L3
    sput-object v0, Lcom/bigkoo/pickerview/utils/LunarCalendar;->lunar_month_days:[I
    return-void
  :L0
  .array-data 4
    0t 0t 0t 0t
    31t 0t 0t 0t
    59t 0t 0t 0t
    90t 0t 0t 0t
    120t 0t 0t 0t
    -105t 0t 0t 0t
    -75t 0t 0t 0t
    -44t 0t 0t 0t
    -13t 0t 0t 0t
    17t 1t 0t 0t
    48t 1t 0t 0t
    78t 1t 0t 0t
    109t 1t 0t 0t
  .end array-data
  :L1
  .array-data 4
    -65t -74t -124t 0t
    83t -82t 4t 0t
    72t 87t 10t 0t
    -67t 38t 85t 0t
    80t 38t 13t 0t
    68t -107t 13t 0t
    -71t -86t 70t 0t
    77t 106t 5t 0t
    66t -83t 9t 0t
    -74t -82t 36t 0t
    74t -82t 4t 0t
    -66t 77t 106t 0t
    82t 77t 10t 0t
    70t 37t 13t 0t
    -70t 82t 93t 0t
    78t 84t 11t 0t
    67t 106t 13t 0t
    55t 109t 41t 0t
    75t 91t 9t 0t
    -63t -101t 116t 0t
    84t -105t 4t 0t
    72t 75t 10t 0t
    -68t 37t 91t 0t
    80t -91t 6t 0t
    69t -44t 6t 0t
    -72t -38t 74t 0t
    77t -74t 2t 0t
    66t 87t 9t 0t
    -73t -105t 36t 0t
    74t -105t 4t 0t
    62t 75t 102t 0t
    81t 74t 13t 0t
    70t -91t 14t 0t
    -70t -44t 86t 0t
    78t -83t 5t 0t
    68t -74t 2t 0t
    56t 55t 57t 0t
    75t 46t 9t 0t
    -65t -106t 124t 0t
    83t -107t 12t 0t
    72t 74t 13t 0t
    59t -91t 109t 0t
    79t 85t 11t 0t
    69t 106t 5t 0t
    -71t -83t 74t 0t
    77t 93t 2t 0t
    66t 45t 9t 0t
    -74t -107t 44t 0t
    74t -107t 10t 0t
    -67t 74t 123t 0t
    81t -54t 6t 0t
    70t 85t 11t 0t
    -69t 90t 85t 0t
    78t -38t 4t 0t
    67t 91t 10t 0t
    -72t 43t 53t 0t
    76t 43t 5t 0t
    63t -107t -118t 0t
    82t -107t 14t 0t
    72t -86t 6t 0t
    60t -43t 106t 0t
    79t -75t 10t 0t
    69t -74t 4t 0t
    57t 87t 74t 0t
    77t 87t 10t 0t
    66t 38t 5t 0t
    53t -109t 62t 0t
    73t -107t 13t 0t
    -66t -86t 117t 0t
    81t 106t 5t 0t
    70t 109t 9t 0t
    -69t -82t 84t 0t
    79t -83t 4t 0t
    67t 77t 10t 0t
    -73t 38t 77t 0t
    75t 37t 13t 0t
    -65t 82t -115t 0t
    82t 84t 11t 0t
    71t 106t 11t 0t
    60t 109t 105t 0t
    80t 91t 9t 0t
    69t -101t 4t 0t
    -71t 75t 74t 0t
    77t 75t 10t 0t
    -62t 37t -85t 0t
    84t -91t 6t 0t
    73t -44t 6t 0t
    61t -38t 106t 0t
    81t -74t 10t 0t
    70t 87t 9t 0t
    -69t -105t 84t 0t
    79t -105t 4t 0t
    68t 75t 6t 0t
    55t -91t 54t 0t
    74t -91t 14t 0t
    -65t -78t -122t 0t
    83t -84t 5t 0t
    71t -74t 10t 0t
    -68t 54t 89t 0t
    80t 46t 9t 0t
    69t -106t 12t 0t
    -72t 74t 77t 0t
    76t 74t 13t 0t
    65t -91t 13t 0t
    -74t -86t 37t 0t
    73t 106t 5t 0t
    -67t -83t 122t 0t
    82t 93t 2t 0t
    71t 45t 9t 0t
    -70t -107t 92t 0t
    78t -107t 10t 0t
    67t 74t 11t 0t
    55t 85t 75t 0t
    74t -43t 10t 0t
    -65t 90t -107t 0t
    83t -70t 4t 0t
    72t 91t 10t 0t
    -68t 43t 101t 0t
    80t 43t 5t 0t
    69t -109t 10t 0t
    -71t 74t 71t 0t
    76t -86t 6t 0t
    65t -43t 10t 0t
    -74t -38t 36t 0t
    74t -74t 4t 0t
    61t 87t 106t 0t
    81t 78t 10t 0t
    70t 38t 13t 0t
    58t -109t 94t 0t
    77t 83t 13t 0t
    67t -86t 5t 0t
    55t -75t 54t 0t
    75t 109t 9t 0t
    -65t -82t -76t 0t
    83t -83t 4t 0t
    72t 77t 10t 0t
    -68t 37t 109t 0t
    79t 37t 13t 0t
    68t 82t 13t 0t
    56t -86t 93t 0t
    76t 90t 11t 0t
    65t 109t 5t 0t
    -74t -83t 36t 0t
    74t -101t 4t 0t
    -66t 75t 122t 0t
    81t 75t 10t 0t
    70t -91t 10t 0t
    -70t 82t 91t 0t
    78t -46t 6t 0t
    66t -38t 10t 0t
    55t 91t 53t 0t
    75t 55t 9t 0t
    -63t -105t -124t 0t
    83t -105t 4t 0t
    72t 75t 6t 0t
    60t -91t 102t 0t
    79t -91t 14t 0t
    68t -86t 6t 0t
    56t -74t 74t 0t
    76t -82t 10t 0t
    66t 46t 9t 0t
    53t -105t 60t 0t
    73t -106t 12t 0t
    -67t 74t 125t 0t
    81t 74t 13t 0t
    69t -91t 13t 0t
    -70t -86t 85t 0t
    78t 106t 5t 0t
    67t 109t 10t 0t
    -73t 46t 69t 0t
    75t 45t 5t 0t
    -65t -107t -118t 0t
    83t -107t 10t 0t
    71t 74t 11t 0t
    59t 85t 107t 0t
    79t -43t 10t 0t
    69t 90t 5t 0t
    56t 93t 74t 0t
    76t 91t 10t 0t
    66t 43t 5t 0t
    -74t -109t 58t 0t
    73t -109t 6t 0t
    -67t 41t 119t 0t
    81t -86t 6t 0t
    70t -43t 10t 0t
    -70t -38t 84t 0t
    78t -74t 4t 0t
    67t 87t 10t 0t
    56t 39t 69t 0t
    74t 38t 13t 0t
    62t -109t -114t 0t
    82t 82t 13t 0t
    71t -86t 13t 0t
    59t -75t 102t 0t
    79t 109t 5t 0t
    69t -82t 4t 0t
    -71t 78t 74t 0t
    76t 77t 10t 0t
    65t 21t 13t 0t
    -75t -110t 45t 0t
  .end array-data
  :L2
  .array-data 4
    95t 7t 0t 0t
    76t -64t 14t 0t
    63t -62t 14t 0t
    53t -60t 14t 0t
    73t -58t 14t 0t
    62t -56t 14t 0t
    81t -54t 14t 0t
    70t -52t 14t 0t
    58t -50t 14t 0t
    77t -48t 14t 0t
    66t -46t 14t 0t
    54t -44t 14t 0t
    74t -42t 14t 0t
    63t -40t 14t 0t
    83t -38t 14t 0t
    72t -36t 14t 0t
    61t -34t 14t 0t
    80t -32t 14t 0t
    68t -30t 14t 0t
    57t -28t 14t 0t
    77t -26t 14t 0t
    66t -24t 14t 0t
    54t -22t 14t 0t
    74t -20t 14t 0t
    62t -18t 14t 0t
    82t -16t 14t 0t
    70t -14t 14t 0t
    58t -12t 14t 0t
    78t -10t 14t 0t
    67t -8t 14t 0t
    55t -6t 14t 0t
    75t -4t 14t 0t
    65t -2t 14t 0t
    84t 0t 15t 0t
    72t 2t 15t 0t
    60t 4t 15t 0t
    80t 6t 15t 0t
    69t 8t 15t 0t
    56t 10t 15t 0t
    77t 12t 15t 0t
    66t 14t 15t 0t
    55t 16t 15t 0t
    74t 18t 15t 0t
    62t 20t 15t 0t
    81t 22t 15t 0t
    70t 24t 15t 0t
    58t 26t 15t 0t
    78t 28t 15t 0t
    68t 30t 15t 0t
    56t 32t 15t 0t
    75t 34t 15t 0t
    63t 36t 15t 0t
    83t 38t 15t 0t
    72t 40t 15t 0t
    59t 42t 15t 0t
    79t 44t 15t 0t
    69t 46t 15t 0t
    57t 48t 15t 0t
    77t 50t 15t 0t
    66t 52t 15t 0t
    54t 54t 15t 0t
    74t 56t 15t 0t
    61t 58t 15t 0t
    81t 60t 15t 0t
    70t 62t 15t 0t
    59t 64t 15t 0t
    78t 66t 15t 0t
    67t 68t 15t 0t
    56t 70t 15t 0t
    76t 72t 15t 0t
    63t 74t 15t 0t
    82t 76t 15t 0t
    72t 78t 15t 0t
    60t 80t 15t 0t
    79t 82t 15t 0t
    69t 84t 15t 0t
    57t 86t 15t 0t
    77t 88t 15t 0t
    66t 90t 15t 0t
    53t 92t 15t 0t
    73t 94t 15t 0t
    62t 96t 15t 0t
    81t 98t 15t 0t
    70t 100t 15t 0t
    59t 102t 15t 0t
    79t 104t 15t 0t
    67t 106t 15t 0t
    55t 108t 15t 0t
    75t 110t 15t 0t
    63t 112t 15t 0t
    82t 114t 15t 0t
    71t 116t 15t 0t
    60t 118t 15t 0t
    80t 120t 15t 0t
    69t 122t 15t 0t
    57t 124t 15t 0t
    77t 126t 15t 0t
    66t -128t 15t 0t
    84t -126t 15t 0t
    73t -124t 15t 0t
    61t -122t 15t 0t
    81t -120t 15t 0t
    70t -118t 15t 0t
    59t -116t 15t 0t
    79t -114t 15t 0t
    68t -112t 15t 0t
    55t -110t 15t 0t
    74t -108t 15t 0t
    63t -106t 15t 0t
    83t -104t 15t 0t
    71t -102t 15t 0t
    60t -100t 15t 0t
    80t -98t 15t 0t
    69t -96t 15t 0t
    56t -94t 15t 0t
    76t -92t 15t 0t
    65t -90t 15t 0t
    54t -88t 15t 0t
    73t -86t 15t 0t
    61t -84t 15t 0t
    82t -82t 15t 0t
    71t -80t 15t 0t
    58t -78t 15t 0t
    78t -76t 15t 0t
    67t -74t 15t 0t
    55t -72t 15t 0t
    74t -70t 15t 0t
    63t -68t 15t 0t
    83t -66t 15t 0t
    72t -64t 15t 0t
    60t -62t 15t 0t
    80t -60t 15t 0t
    69t -58t 15t 0t
    57t -56t 15t 0t
    76t -54t 15t 0t
    65t -52t 15t 0t
    54t -50t 15t 0t
    74t -48t 15t 0t
    61t -46t 15t 0t
    81t -44t 15t 0t
    70t -42t 15t 0t
    58t -40t 15t 0t
    77t -38t 15t 0t
    67t -36t 15t 0t
    55t -34t 15t 0t
    75t -32t 15t 0t
    63t -30t 15t 0t
    83t -28t 15t 0t
    72t -26t 15t 0t
    60t -24t 15t 0t
    79t -22t 15t 0t
    68t -20t 15t 0t
    56t -18t 15t 0t
    76t -16t 15t 0t
    65t -14t 15t 0t
    54t -12t 15t 0t
    74t -10t 15t 0t
    62t -8t 15t 0t
    81t -6t 15t 0t
    70t -4t 15t 0t
    58t -2t 15t 0t
    78t 0t 16t 0t
    66t 2t 16t 0t
    55t 4t 16t 0t
    75t 6t 16t 0t
    65t 8t 16t 0t
    83t 10t 16t 0t
    72t 12t 16t 0t
    60t 14t 16t 0t
    79t 16t 16t 0t
    68t 18t 16t 0t
    56t 20t 16t 0t
    76t 22t 16t 0t
    66t 24t 16t 0t
    53t 26t 16t 0t
    73t 28t 16t 0t
    61t 30t 16t 0t
    81t 32t 16t 0t
    69t 34t 16t 0t
    58t 36t 16t 0t
    78t 38t 16t 0t
    67t 40t 16t 0t
    55t 42t 16t 0t
    75t 44t 16t 0t
    63t 46t 16t 0t
    83t 48t 16t 0t
    71t 50t 16t 0t
    59t 52t 16t 0t
    79t 54t 16t 0t
    69t 56t 16t 0t
    56t 58t 16t 0t
    76t 60t 16t 0t
    66t 62t 16t 0t
    54t 64t 16t 0t
    73t 66t 16t 0t
    61t 68t 16t 0t
    81t 70t 16t 0t
    70t 72t 16t 0t
    58t 74t 16t 0t
    78t 76t 16t 0t
    67t 78t 16t 0t
    56t 80t 16t 0t
    74t 82t 16t 0t
    62t 84t 16t 0t
    82t 86t 16t 0t
    71t 88t 16t 0t
    59t 90t 16t 0t
    79t 92t 16t 0t
    69t 94t 16t 0t
    57t 96t 16t 0t
    76t 98t 16t 0t
    65t 100t 16t 0t
    53t 102t 16t 0t
    73t 104t 16t 0t
    61t 106t 16t 0t
    81t 108t 16t 0t
    71t 110t 16t 0t
    60t 112t 16t 0t
    79t 114t 16t 0t
    68t 116t 16t 0t
    56t 118t 16t 0t
    76t 120t 16t 0t
    63t 122t 16t 0t
    83t 124t 16t 0t
    72t 126t 16t 0t
  .end array-data
  :L3
  .array-data 4
    95t 7t 0t 0t
    -108t 22t 0t 0t
    -86t 22t 0t 0t
    -43t 74t 0t 0t
    -74t 10t 0t 0t
    -73t -60t 0t 0t
    -82t 4t 0t 0t
    86t 10t 0t 0t
    42t -75t 0t 0t
    42t 29t 0t 0t
    84t 13t 0t 0t
    -86t 117t 0t 0t
    106t 21t 0t 0t
    109t 9t 1t 0t
    92t 9t 0t 0t
    -82t 20t 0t 0t
    77t -86t 0t 0t
    76t 26t 0t 0t
    42t 27t 0t 0t
    85t -115t 0t 0t
    -44t 10t 0t 0t
    90t 19t 0t 0t
    93t 73t 0t 0t
    92t 9t 0t 0t
    -101t -44t 0t 0t
    -102t 20t 0t 0t
    74t 26t 0t 0t
    -91t -70t 0t 0t
    -88t 22t 0t 0t
    -44t 26t 0t 0t
    -38t 82t 0t 0t
    -74t 18t 0t 0t
    55t -23t 0t 0t
    46t 9t 0t 0t
    -106t 20t 0t 0t
    75t -74t 0t 0t
    74t 13t 0t 0t
    -88t 13t 0t 0t
    -75t -107t 0t 0t
    108t 5t 0t 0t
    -82t 18t 0t 0t
    47t 73t 0t 0t
    46t 9t 0t 0t
    -106t -52t 0t 0t
    -108t 26t 0t 0t
    74t 29t 0t 0t
    -87t -83t 0t 0t
    90t 11t 0t 0t
    108t 5t 0t 0t
    110t 114t 0t 0t
    92t 18t 0t 0t
    45t -7t 0t 0t
    42t 25t 0t 0t
    -108t 26t 0t 0t
    74t -37t 0t 0t
    -86t 22t 0t 0t
    -44t 10t 0t 0t
    91t -107t 0t 0t
    -70t 4t 0t 0t
    90t 18t 0t 0t
    43t 89t 0t 0t
    42t 21t 0t 0t
    -107t -10t 0t 0t
    -108t 13t 0t 0t
    -86t 22t 0t 0t
    -75t -86t 0t 0t
    -76t 9t 0t 0t
    -74t 20t 0t 0t
    87t 106t 0t 0t
    86t 10t 0t 0t
    42t 21t 1t 0t
    42t 29t 0t 0t
    84t 13t 0t 0t
    -86t -43t 0t 0t
    106t 21t 0t 0t
    108t 9t 0t 0t
    -82t -108t 0t 0t
    -82t 20t 0t 0t
    76t 10t 0t 0t
    38t 125t 0t 0t
    42t 27t 0t 0t
    85t -21t 0t 0t
    -44t 10t 0t 0t
    -38t 18t 0t 0t
    93t -87t 0t 0t
    90t 9t 0t 0t
    -102t 20t 0t 0t
    77t -102t 0t 0t
    74t 26t 0t 0t
    -91t 26t 1t 0t
    -88t 22t 0t 0t
    -44t 22t 0t 0t
    -38t -46t 0t 0t
    -74t 18t 0t 0t
    54t 9t 0t 0t
    -105t -108t 0t 0t
    -106t 20t 0t 0t
    75t 86t 1t 0t
    74t 13t 0t 0t
    -88t 13t 0t 0t
    -76t -43t 0t 0t
    108t 21t 0t 0t
    -82t 18t 0t 0t
    47t -87t 0t 0t
    46t 9t 0t 0t
    -106t 12t 0t 0t
    74t 109t 0t 0t
    74t 29t 0t 0t
    101t 13t 1t 0t
    88t 11t 0t 0t
    108t 21t 0t 0t
    109t -78t 0t 0t
    92t 18t 0t 0t
    44t 25t 0t 0t
    -107t -102t 0t 0t
    -108t 26t 0t 0t
    74t 27t 0t 0t
    85t 75t 0t 0t
    -44t 10t 0t 0t
    91t -11t 0t 0t
    -70t 4t 0t 0t
    90t 18t 0t 0t
    43t -71t 0t 0t
    42t 21t 0t 0t
    -108t 22t 0t 0t
    -86t -106t 0t 0t
    -86t 21t 0t 0t
    -75t 42t 1t 0t
    116t 9t 0t 0t
    -74t 20t 0t 0t
    87t -54t 0t 0t
    86t 10t 0t 0t
    38t 21t 0t 0t
    -107t -114t 0t 0t
    84t 13t 0t 0t
    -86t 21t 0t 0t
    -75t 73t 0t 0t
    108t 9t 0t 0t
    -82t -44t 0t 0t
    -100t 20t 0t 0t
    76t 26t 0t 0t
    38t -67t 0t 0t
    -90t 26t 0t 0t
    84t 11t 0t 0t
    106t 109t 0t 0t
    -38t 18t 0t 0t
    93t 105t 1t 0t
    90t 9t 0t 0t
    -102t 20t 0t 0t
    75t -38t 0t 0t
    74t 26t 0t 0t
    -92t 26t 0t 0t
    84t -69t 0t 0t
    -76t 22t 0t 0t
    -38t 10t 0t 0t
    91t 73t 0t 0t
    54t 9t 0t 0t
    -105t -12t 0t 0t
    -106t 20t 0t 0t
    74t 21t 0t 0t
    -91t -74t 0t 0t
    -92t 13t 0t 0t
    -76t 21t 0t 0t
    -74t 106t 0t 0t
    110t 18t 0t 0t
    47t 9t 1t 0t
    46t 9t 0t 0t
    -106t 12t 0t 0t
    74t -51t 0t 0t
    74t 29t 0t 0t
    100t 13t 0t 0t
    108t -107t 0t 0t
    92t 21t 0t 0t
    92t 18t 0t 0t
    46t 121t 0t 0t
    44t 25t 0t 0t
    -107t -6t 0t 0t
    -108t 26t 0t 0t
    74t 27t 0t 0t
    85t -85t 0t 0t
    -44t 10t 0t 0t
    -38t 20t 0t 0t
    93t -118t 0t 0t
    90t 10t 0t 0t
    43t 21t 1t 0t
    42t 21t 0t 0t
    -108t 22t 0t 0t
    -86t -42t 0t 0t
    -86t 21t 0t 0t
    -76t 10t 0t 0t
    -70t -108t 0t 0t
    -74t 20t 0t 0t
    86t 10t 0t 0t
    39t 117t 0t 0t
    38t 13t 0t 0t
    83t -18t 0t 0t
    84t 13t 0t 0t
    -86t 21t 0t 0t
    -75t -87t 0t 0t
    108t 9t 0t 0t
    -82t 20t 0t 0t
    78t -118t 0t 0t
    76t 26t 0t 0t
    38t 29t 1t 0t
    -92t 26t 0t 0t
    84t 27t 0t 0t
    106t -51t 0t 0t
    -38t 10t 0t 0t
    92t 9t 0t 0t
    -99t -108t 0t 0t
    -102t 20t 0t 0t
    42t 26t 0t 0t
    37t 91t 0t 0t
    -92t 26t 0t 0t
    82t -5t 0t 0t
    -76t 22t 0t 0t
    -70t 10t 0t 0t
    91t -87t 0t 0t
    54t 9t 0t 0t
    -106t 20t 0t 0t
    75t -102t 0t 0t
    74t 21t 0t 0t
    -91t 54t 1t 0t
    -92t 13t 0t 0t
    -84t 21t 0t 0t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 1
  .line 12
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static daysInLunarMonth(II)I
  .registers 3
  .line 401
    sget-object v0, Lcom/bigkoo/pickerview/utils/LunarCalendar;->LUNAR_INFO:[I
    add-int/lit16 p0, p0, -1900
    aget p0, v0, p0
    const/high16 v0, 16
    shr-int p1, v0, p1
    and-int/2addr p0, p1
    if-nez p0, :L0
    const/16 p0, 29
    return p0
  :L0
    const/16 p0, 30
    return p0
.end method

.method private static daysInLunarYear(I)I
  .registers 4
  .line 382
    invoke-static { p0 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->leapMonth(I)I
    move-result v0
    if-eqz v0, :L0
    const/16 v0, 377
    goto :L1
  :L0
    const/16 v0, 348
  :L1
  .line 385
    sget-object v1, Lcom/bigkoo/pickerview/utils/LunarCalendar;->LUNAR_INFO:[I
    add-int/lit16 p0, p0, -1900
    aget p0, v1, p0
    const v1, 1048448
    and-int/2addr p0, v1
    const/high16 v1, 8
  :L2
    const/4 v2, 7
    if-le v1, v2, :L4
    and-int v2, p0, v1
    if-eqz v2, :L3
    add-int/lit8 v0, v0, 1
  :L3
    shr-int/lit8 v1, v1, 1
    goto :L2
  :L4
    return v0
.end method

.method public final static daysInMonth(II)I
  .registers 3
    const/4 v0, 0
  .line 341
    invoke-static { p0, p1, v0 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->daysInMonth(IIZ)I
    move-result p0
    return p0
.end method

.method public final static daysInMonth(IIZ)I
  .registers 7
  .line 353
    invoke-static { p0 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->leapMonth(I)I
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L0
    if-le p1, v0, :L0
    move v3, v1
    goto :L1
  :L0
    move v3, v2
  :L1
    if-nez p2, :L2
    add-int/2addr p1, v3
  .line 363
    invoke-static { p0, p1 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->daysInLunarMonth(II)I
    move-result p0
    return p0
  :L2
    if-eqz v0, :L3
    if-ne v0, p1, :L3
    add-int/2addr p1, v1
  .line 367
    invoke-static { p0, p1 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->daysInLunarMonth(II)I
    move-result p0
    return p0
  :L3
    return v2
.end method

.method private static getBitInt(III)I
  .registers 4
    const/4 v0, 1
    shl-int p1, v0, p1
    sub-int/2addr p1, v0
    shl-int/2addr p1, p2
    and-int/2addr p0, p1
    shr-int/2addr p0, p2
    return p0
.end method

.method public static leapMonth(I)I
  .registers 2
  .line 414
    sget-object v0, Lcom/bigkoo/pickerview/utils/LunarCalendar;->LUNAR_INFO:[I
    add-int/lit16 p0, p0, -1900
    aget p0, v0, p0
    const/high16 v0, 240
    and-int/2addr p0, v0
    shr-int/lit8 p0, p0, 20
    return p0
.end method

.method public final static lunarToSolar(IIIZ)[I
  .registers 12
    const/16 v0, 1900
    if-lt p0, v0, :L21
    const/16 v0, 2099
    if-gt p0, v0, :L21
    const/4 v0, 1
    if-lt p1, v0, :L21
    const/16 v1, 12
    if-gt p1, v1, :L21
    if-lt p2, v0, :L21
    const/16 v1, 30
    if-gt p2, v1, :L21
  .line 150
    sget-object v1, Lcom/bigkoo/pickerview/utils/LunarCalendar;->LUNAR_INFO:[I
    add-int/lit16 v2, p0, -1900
    aget v1, v1, v2
    and-int/lit8 v3, v1, 31
    add-int/lit8 v4, v3, -1
    and-int/lit8 v1, v1, 96
    shr-int/lit8 v1, v1, 5
    const/4 v5, 2
    if-ne v1, v5, :L0
    add-int/lit8 v4, v3, 30
  :L0
    move v1, v0
  :L1
    const/high16 v3, 8
    if-ge v1, p1, :L4
  .line 156
    sget-object v6, Lcom/bigkoo/pickerview/utils/LunarCalendar;->LUNAR_INFO:[I
    aget v6, v6, v2
    add-int/lit8 v7, v1, -1
    shr-int/2addr v3, v7
    and-int/2addr v3, v6
    if-nez v3, :L2
    add-int/lit8 v4, v4, 29
    goto :L3
  :L2
    add-int/lit8 v4, v4, 30
  :L3
    add-int/lit8 v1, v1, 1
    goto :L1
  :L4
    add-int/2addr v4, p2
  .line 163
    sget-object p2, Lcom/bigkoo/pickerview/utils/LunarCalendar;->LUNAR_INFO:[I
    aget p2, p2, v2
    const/high16 v1, 240
    and-int/2addr v1, p2
    shr-int/lit8 v1, v1, 20
    if-eqz v1, :L7
    if-gt p1, v1, :L5
    if-ne p1, v1, :L7
    if-eqz p3, :L7
  :L5
    sub-int/2addr p1, v0
    shr-int p1, v3, p1
    and-int/2addr p1, p2
    if-nez p1, :L6
    add-int/lit8 v4, v4, 29
    goto :L7
  :L6
    add-int/lit8 v4, v4, 30
  :L7
    const/16 p1, 366
    if-gt v4, p1, :L8
  .line 175
    rem-int/lit8 p1, p0, 4
    if-eqz p1, :L10
    const/16 p1, 365
    if-le v4, p1, :L10
  :L8
    add-int/lit8 p0, p0, 1
  .line 177
    rem-int/lit8 p1, p0, 4
    if-ne p1, v0, :L9
    add-int/lit16 v4, v4, -366
    goto :L10
  :L9
    add-int/lit16 v4, v4, -365
  :L10
    const/4 p1, 3
  .line 183
    new-array p1, p1, [I
    move p2, v0
  :L11
    const/16 p3, 13
    if-ge p2, p3, :L20
  .line 185
    sget-object p3, Lcom/bigkoo/pickerview/utils/LunarCalendar;->DAYS_BEFORE_MONTH:[I
    aget v1, p3, p2
  .line 186
    rem-int/lit8 v2, p0, 4
    if-nez v2, :L12
    if-le p2, v5, :L12
    add-int/lit8 v1, v1, 1
  :L12
    if-nez v2, :L13
    if-ne p2, v5, :L13
    add-int/lit8 v3, v1, 1
    if-ne v3, v4, :L13
  .line 191
    aput p2, p1, v0
    add-int/lit8 v4, v4, -31
  .line 192
    aput v4, p1, v5
    goto :L20
  :L13
    if-lt v1, v4, :L19
  .line 197
    aput p2, p1, v0
    add-int/lit8 v1, p2, -1
  .line 198
    aget v1, p3, v1
    if-nez v2, :L14
    if-le p2, v5, :L14
    add-int/lit8 v3, v1, 1
    goto :L15
  :L14
    move v3, v1
  :L15
    if-le v4, v3, :L16
    sub-int/2addr v4, v3
  .line 203
    aput v4, p1, v5
    goto :L20
  :L16
    if-ne v4, v3, :L18
    if-nez v2, :L17
    if-ne p2, v5, :L17
  .line 206
    aget p2, p3, p2
    sub-int/2addr p2, v1
    add-int/2addr p2, v0
    aput p2, p1, v5
    goto :L20
  :L17
  .line 208
    aget p2, p3, p2
    sub-int/2addr p2, v1
    aput p2, p1, v5
    goto :L20
  :L18
  .line 211
    aput v4, p1, v5
    goto :L20
  :L19
    add-int/lit8 p2, p2, 1
    goto :L11
  :L20
    const/4 p2, 0
  .line 215
    aput p0, p1, p2
    return-object p1
  :L21
  .line 143
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "Illegal lunar date, must be like that:\n\tyear : 1900~2099\n\tmonth : 1~12\n\tday : 1~30"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static solarToInt(III)J
  .registers 5
    add-int/lit8 p1, p1, 9
  .line 423
    rem-int/lit8 p1, p1, 12
  .line 424
    div-int/lit8 v0, p1, 10
    sub-int/2addr p0, v0
    mul-int/lit16 v0, p0, 365
  .line 425
    div-int/lit8 v1, p0, 4
    add-int/2addr v0, v1
    div-int/lit8 v1, p0, 100
    sub-int/2addr v0, v1
    div-int/lit16 p0, p0, 400
    add-int/2addr v0, p0
    mul-int/lit16 p1, p1, 306
    add-int/lit8 p1, p1, 5
    div-int/lit8 p1, p1, 10
    add-int/2addr v0, p1
    add-int/lit8 p2, p2, -1
    add-int/2addr v0, p2
    int-to-long p0, v0
    return-wide p0
.end method

.method public final static solarToLunar(III)[I
  .registers 14
    const/4 v0, 4
  .line 221
    new-array v1, v0, [I
  .line 223
    sget-object v2, Lcom/bigkoo/pickerview/utils/LunarCalendar;->solar_1_1:[I
    const/4 v3, 0
    aget v4, v2, v3
    sub-int v4, p0, v4
    shl-int/lit8 v5, p0, 9
    shl-int/lit8 v6, p1, 5
    or-int/2addr v5, v6
    or-int/2addr v5, p2
  .line 227
    aget v6, v2, v4
    if-le v6, v5, :L0
    add-int/lit8 v4, v4, -1
  :L0
  .line 230
    aget v2, v2, v4
    const/16 v5, 12
    const/16 v6, 9
  .line 231
    invoke-static { v2, v5, v6 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->getBitInt(III)I
    move-result v5
    const/4 v6, 5
  .line 232
    invoke-static { v2, v0, v6 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->getBitInt(III)I
    move-result v7
  .line 233
    invoke-static { v2, v6, v3 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->getBitInt(III)I
    move-result v2
  .line 234
    invoke-static { p0, p1, p2 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->solarToInt(III)J
    move-result-wide p0
  .line 235
    invoke-static { v5, v7, v2 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->solarToInt(III)J
    move-result-wide v5
    sub-long/2addr p0, v5
  .line 237
    sget-object p2, Lcom/bigkoo/pickerview/utils/LunarCalendar;->lunar_month_days:[I
    aget p2, p2, v4
    const/16 v2, 13
  .line 238
    invoke-static { p2, v0, v2 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->getBitInt(III)I
    move-result v0
  .line 240
    sget-object v5, Lcom/bigkoo/pickerview/utils/LunarCalendar;->solar_1_1:[I
    aget v5, v5, v3
    add-int/2addr v4, v5
    const-wide/16 v5, 1
    add-long/2addr p0, v5
    const/4 v5, 1
    move v6, v3
    move v7, v5
  :L1
    if-ge v6, v2, :L4
    rsub-int/lit8 v8, v6, 12
  .line 246
    invoke-static { p2, v5, v8 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->getBitInt(III)I
    move-result v8
    if-ne v8, v5, :L2
    const/16 v8, 30
    goto :L3
  :L2
    const/16 v8, 29
  :L3
    int-to-long v8, v8
    cmp-long v10, p0, v8
    if-lez v10, :L4
    add-int/lit8 v7, v7, 1
    sub-long/2addr p0, v8
    add-int/lit8 v6, v6, 1
    goto :L1
  :L4
    long-to-int p0, p0
  .line 255
    aput v4, v1, v3
  .line 256
    aput v7, v1, v5
    if-eqz v0, :L5
    if-le v7, v0, :L5
    add-int/lit8 p1, v7, -1
  .line 259
    aput p1, v1, v5
    add-int/2addr v0, v5
    if-ne v7, v0, :L5
    move v3, v5
  :L5
    const/4 p1, 2
  .line 265
    aput p0, v1, p1
    const/4 p0, 3
  .line 266
    aput v3, v1, p0
    return-object v1
.end method

.method public final static solarToLunarDeprecated(III)[I
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 11
  .line 284
    new-instance v0, Ljava/util/GregorianCalendar;
    const/16 v1, 31
    const/16 v2, 1900
    const/4 v3, 0
    invoke-direct { v0, v2, v3, v1 }, Ljava/util/GregorianCalendar;-><init>(III)V
    invoke-virtual { v0 }, Ljava/util/GregorianCalendar;->getTime()Ljava/util/Date;
    move-result-object v0
  .line 285
    new-instance v1, Ljava/util/GregorianCalendar;
    add-int/lit8 v4, p1, -1
    invoke-direct { v1, p0, v4, p2 }, Ljava/util/GregorianCalendar;-><init>(III)V
    invoke-virtual { v1 }, Ljava/util/GregorianCalendar;->getTime()Ljava/util/Date;
    move-result-object v1
  .line 286
    invoke-virtual { v1 }, Ljava/util/Date;->getTime()J
    move-result-wide v4
    invoke-virtual { v0 }, Ljava/util/Date;->getTime()J
    move-result-wide v0
    sub-long/2addr v4, v0
    const-wide/32 v0, 86400000
    div-long/2addr v4, v0
    long-to-int v0, v4
    move v1, v3
  :L0
    const/16 v4, 2099
    if-gt v2, v4, :L1
    if-lez v0, :L1
  .line 292
    invoke-static { v2 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->daysInLunarYear(I)I
    move-result v1
    sub-int/2addr v0, v1
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    if-gez v0, :L2
    add-int/2addr v0, v1
    add-int/lit8 v2, v2, -1
  :L2
  .line 303
    invoke-static { v2 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->leapMonth(I)I
    move-result v1
    const/4 v4, 1
    move v6, v3
    move v5, v4
  :L3
    const/16 v7, 13
    if-gt v5, v7, :L4
    if-lez v0, :L4
  .line 308
    invoke-static { v2, v5 }, Lcom/bigkoo/pickerview/utils/LunarCalendar;->daysInLunarMonth(II)I
    move-result v6
    sub-int/2addr v0, v6
    add-int/lit8 v5, v5, 1
    goto :L3
  :L4
    if-eqz v1, :L5
    if-le v5, v1, :L5
    add-int/lit8 v5, v5, -1
  .line 314
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v7, "-"
    invoke-virtual { p0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "====>"
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    const-string p1, "----------->"
    invoke-static { p1, p0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    if-ne v5, v1, :L5
    move v3, v4
  :L5
    if-gez v0, :L6
    add-int/2addr v0, v6
    add-int/lit8 v5, v5, -1
  :L6
    add-int/2addr v0, v4
  .line 327
    filled-new-array { v2, v5, v0, v3 }, [I
    move-result-object p0
    return-object p0
.end method
