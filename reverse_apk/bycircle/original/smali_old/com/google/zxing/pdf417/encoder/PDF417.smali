.class public final Lcom/google/zxing/pdf417/encoder/PDF417;
.super Ljava/lang/Object;
.source "PDF417.java"

.field private final static CODEWORD_TABLE:[[I

.field private final static DEFAULT_MODULE_WIDTH:F = 0.357F

.field private final static HEIGHT:F = 2.0F

.field private final static PREFERRED_RATIO:F = 3.0F

.field private final static START_PATTERN:I = 130728

.field private final static STOP_PATTERN:I = 260649

.field private barcodeMatrix:Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;

.field private compact:Z

.field private compaction:Lcom/google/zxing/pdf417/encoder/Compaction;

.field private encoding:Ljava/nio/charset/Charset;

.field private maxCols:I

.field private maxRows:I

.field private minCols:I

.field private minRows:I

.method static constructor <clinit>()V
  .registers 3
    const/16 v0, 929
  .line 44
    new-array v1, v0, [I
    fill-array-data v1, :L0
    new-array v2, v0, [I
    fill-array-data v2, :L1
    new-array v0, v0, [I
    fill-array-data v0, :L2
    filled-new-array { v1, v2, v0 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/pdf417/encoder/PDF417;->CODEWORD_TABLE:[[I
    return-void
  :L0
  .array-data 4
    -64t -43t 1t 0t
    -16t -22t 1t 0t
    124t -11t 1t 0t
    -32t -44t 1t 0t
    120t -22t 1t 0t
    62t -11t 1t 0t
    -64t -88t 1t 0t
    112t -44t 1t 0t
    96t -88t 1t 0t
    64t 80t 1t 0t
    48t -88t 1t 0t
    32t 80t 1t 0t
    -64t -83t 1t 0t
    -16t -42t 1t 0t
    124t -21t 1t 0t
    -32t -84t 1t 0t
    120t -42t 1t 0t
    62t -21t 1t 0t
    -64t 88t 1t 0t
    112t -84t 1t 0t
    96t 88t 1t 0t
    -64t 93t 1t 0t
    -16t -82t 1t 0t
    124t -41t 1t 0t
    -32t 92t 1t 0t
    120t -82t 1t 0t
    62t -41t 1t 0t
    112t 92t 1t 0t
    60t -82t 1t 0t
    -16t 94t 1t 0t
    124t -81t 1t 0t
    120t 94t 1t 0t
    62t -81t 1t 0t
    124t 95t 1t 0t
    -6t -11t 1t 0t
    -32t -46t 1t 0t
    120t -23t 1t 0t
    -66t -12t 1t 0t
    -64t -92t 1t 0t
    112t -46t 1t 0t
    60t -23t 1t 0t
    96t -92t 1t 0t
    56t -46t 1t 0t
    64t 72t 1t 0t
    48t -92t 1t 0t
    28t -46t 1t 0t
    32t 72t 1t 0t
    24t -92t 1t 0t
    16t 72t 1t 0t
    -32t -90t 1t 0t
    120t -45t 1t 0t
    -66t -23t 1t 0t
    -64t 76t 1t 0t
    112t -90t 1t 0t
    60t -45t 1t 0t
    96t 76t 1t 0t
    56t -90t 1t 0t
    30t -45t 1t 0t
    48t 76t 1t 0t
    28t -90t 1t 0t
    -32t 78t 1t 0t
    120t -89t 1t 0t
    -66t -45t 1t 0t
    112t 78t 1t 0t
    60t -89t 1t 0t
    56t 78t 1t 0t
    30t -89t 1t 0t
    120t 79t 1t 0t
    -66t -89t 1t 0t
    60t 79t 1t 0t
    30t 79t 1t 0t
    -64t -94t 1t 0t
    112t -47t 1t 0t
    -68t -24t 1t 0t
    96t -94t 1t 0t
    56t -47t 1t 0t
    -98t -24t 1t 0t
    64t 68t 1t 0t
    48t -94t 1t 0t
    28t -47t 1t 0t
    32t 68t 1t 0t
    24t -94t 1t 0t
    16t 68t 1t 0t
    8t 68t 1t 0t
    -64t 70t 1t 0t
    112t -93t 1t 0t
    -68t -47t 1t 0t
    96t 70t 1t 0t
    56t -93t 1t 0t
    -98t -47t 1t 0t
    48t 70t 1t 0t
    28t -93t 1t 0t
    24t 70t 1t 0t
    12t 70t 1t 0t
    112t 71t 1t 0t
    -68t -93t 1t 0t
    56t 71t 1t 0t
    -98t -93t 1t 0t
    28t 71t 1t 0t
    -68t 71t 1t 0t
    96t -95t 1t 0t
    -72t -48t 1t 0t
    94t -24t 1t 0t
    64t 66t 1t 0t
    48t -95t 1t 0t
    -100t -48t 1t 0t
    32t 66t 1t 0t
    24t -95t 1t 0t
    -114t -48t 1t 0t
    16t 66t 1t 0t
    12t -95t 1t 0t
    8t 66t 1t 0t
    6t -95t 1t 0t
    96t 67t 1t 0t
    -72t -95t 1t 0t
    -34t -48t 1t 0t
    48t 67t 1t 0t
    -100t -95t 1t 0t
    24t 67t 1t 0t
    -114t -95t 1t 0t
    12t 67t 1t 0t
    6t 67t 1t 0t
    -34t -95t 1t 0t
    -114t 67t 1t 0t
    64t 65t 1t 0t
    -80t -96t 1t 0t
    92t -48t 1t 0t
    32t 65t 1t 0t
    -104t -96t 1t 0t
    78t -48t 1t 0t
    16t 65t 1t 0t
    -116t -96t 1t 0t
    8t 65t 1t 0t
    -122t -96t 1t 0t
    4t 65t 1t 0t
    -80t 65t 1t 0t
    -104t 65t 1t 0t
    -116t 65t 1t 0t
    -96t 64t 1t 0t
    46t -48t 1t 0t
    76t -96t 1t 0t
    70t -96t 1t 0t
    -126t 64t 1t 0t
    -32t -54t 1t 0t
    120t -27t 1t 0t
    -66t -14t 1t 0t
    -64t -108t 1t 0t
    112t -54t 1t 0t
    60t -27t 1t 0t
    96t -108t 1t 0t
    56t -54t 1t 0t
    30t -27t 1t 0t
    64t 40t 1t 0t
    48t -108t 1t 0t
    32t 40t 1t 0t
    -32t -106t 1t 0t
    120t -53t 1t 0t
    -66t -27t 1t 0t
    -64t 44t 1t 0t
    112t -106t 1t 0t
    60t -53t 1t 0t
    96t 44t 1t 0t
    56t -106t 1t 0t
    48t 44t 1t 0t
    24t 44t 1t 0t
    -32t 46t 1t 0t
    120t -105t 1t 0t
    -66t -53t 1t 0t
    112t 46t 1t 0t
    60t -105t 1t 0t
    56t 46t 1t 0t
    28t 46t 1t 0t
    120t 47t 1t 0t
    -66t -105t 1t 0t
    60t 47t 1t 0t
    -66t 47t 1t 0t
    -64t -38t 1t 0t
    112t -19t 1t 0t
    -68t -10t 1t 0t
    96t -38t 1t 0t
    56t -19t 1t 0t
    -98t -10t 1t 0t
    64t -76t 1t 0t
    48t -38t 1t 0t
    28t -19t 1t 0t
    32t -76t 1t 0t
    24t -38t 1t 0t
    14t -19t 1t 0t
    16t -76t 1t 0t
    12t -38t 1t 0t
    -64t -110t 1t 0t
    112t -55t 1t 0t
    -68t -28t 1t 0t
    -64t -74t 1t 0t
    96t -110t 1t 0t
    56t -55t 1t 0t
    -98t -28t 1t 0t
    96t -74t 1t 0t
    56t -37t 1t 0t
    -98t -19t 1t 0t
    64t 108t 1t 0t
    32t 36t 1t 0t
    24t -110t 1t 0t
    14t -55t 1t 0t
    32t 108t 1t 0t
    24t -74t 1t 0t
    16t 108t 1t 0t
    -64t 38t 1t 0t
    112t -109t 1t 0t
    -68t -55t 1t 0t
    -64t 110t 1t 0t
    96t 38t 1t 0t
    56t -109t 1t 0t
    -98t -55t 1t 0t
    96t 110t 1t 0t
    56t -73t 1t 0t
    -98t -37t 1t 0t
    48t 110t 1t 0t
    24t 38t 1t 0t
    24t 110t 1t 0t
    112t 39t 1t 0t
    -68t -109t 1t 0t
    112t 111t 1t 0t
    56t 39t 1t 0t
    -98t -109t 1t 0t
    56t 111t 1t 0t
    -98t -73t 1t 0t
    28t 111t 1t 0t
    -68t 39t 1t 0t
    -68t 111t 1t 0t
    -98t 39t 1t 0t
    -98t 111t 1t 0t
    96t -39t 1t 0t
    -72t -20t 1t 0t
    94t -10t 1t 0t
    64t -78t 1t 0t
    48t -39t 1t 0t
    -100t -20t 1t 0t
    32t -78t 1t 0t
    24t -39t 1t 0t
    -114t -20t 1t 0t
    16t -78t 1t 0t
    12t -39t 1t 0t
    8t -78t 1t 0t
    4t -78t 1t 0t
    96t -111t 1t 0t
    -72t -56t 1t 0t
    94t -28t 1t 0t
    96t -77t 1t 0t
    48t -111t 1t 0t
    -100t -56t 1t 0t
    64t 102t 1t 0t
    32t 34t 1t 0t
    -100t -39t 1t 0t
    -114t -56t 1t 0t
    32t 102t 1t 0t
    16t 34t 1t 0t
    12t -111t 1t 0t
    16t 102t 1t 0t
    12t -77t 1t 0t
    6t -111t 1t 0t
    4t 34t 1t 0t
    96t 35t 1t 0t
    -72t -111t 1t 0t
    -34t -56t 1t 0t
    96t 103t 1t 0t
    48t 35t 1t 0t
    -100t -111t 1t 0t
    48t 103t 1t 0t
    -100t -77t 1t 0t
    -114t -111t 1t 0t
    24t 103t 1t 0t
    12t 35t 1t 0t
    6t 35t 1t 0t
    -72t 35t 1t 0t
    -34t -111t 1t 0t
    -72t 103t 1t 0t
    -100t 35t 1t 0t
    -100t 103t 1t 0t
    -114t 35t 1t 0t
    -114t 103t 1t 0t
    -34t 103t 1t 0t
    64t -79t 1t 0t
    -80t -40t 1t 0t
    92t -20t 1t 0t
    32t -79t 1t 0t
    -104t -40t 1t 0t
    78t -20t 1t 0t
    16t -79t 1t 0t
    -116t -40t 1t 0t
    8t -79t 1t 0t
    -122t -40t 1t 0t
    4t -79t 1t 0t
    2t -79t 1t 0t
    64t 33t 1t 0t
    -80t -112t 1t 0t
    92t -56t 1t 0t
    64t 99t 1t 0t
    32t 33t 1t 0t
    -104t -112t 1t 0t
    78t -56t 1t 0t
    32t 99t 1t 0t
    -104t -79t 1t 0t
    -50t -40t 1t 0t
    16t 99t 1t 0t
    8t 33t 1t 0t
    -122t -112t 1t 0t
    8t 99t 1t 0t
    -122t -79t 1t 0t
    4t 99t 1t 0t
    -80t 33t 1t 0t
    -36t -112t 1t 0t
    -80t 99t 1t 0t
    -104t 33t 1t 0t
    -50t -112t 1t 0t
    -104t 99t 1t 0t
    -50t -79t 1t 0t
    -116t 99t 1t 0t
    -122t 33t 1t 0t
    -122t 99t 1t 0t
    -36t 99t 1t 0t
    -50t 99t 1t 0t
    -96t -80t 1t 0t
    88t -40t 1t 0t
    46t -20t 1t 0t
    -112t -80t 1t 0t
    76t -40t 1t 0t
    -120t -80t 1t 0t
    70t -40t 1t 0t
    -124t -80t 1t 0t
    -126t -80t 1t 0t
    -96t 32t 1t 0t
    88t -112t 1t 0t
    46t -56t 1t 0t
    -96t 97t 1t 0t
    -112t 32t 1t 0t
    76t -112t 1t 0t
    -112t 97t 1t 0t
    -52t -80t 1t 0t
    70t -112t 1t 0t
    -120t 97t 1t 0t
    -124t 32t 1t 0t
    -124t 97t 1t 0t
    -126t 32t 1t 0t
    -40t 32t 1t 0t
    -40t 97t 1t 0t
    -52t 97t 1t 0t
    -58t 97t 1t 0t
    44t -40t 1t 0t
    38t -40t 1t 0t
    66t -80t 1t 0t
    44t -112t 1t 0t
    72t 32t 1t 0t
    -56t 96t 1t 0t
    -60t 96t 1t 0t
    -62t 96t 1t 0t
    -64t -118t 1t 0t
    112t -59t 1t 0t
    -68t -30t 1t 0t
    96t -118t 1t 0t
    56t -59t 1t 0t
    64t 20t 1t 0t
    48t -118t 1t 0t
    28t -59t 1t 0t
    32t 20t 1t 0t
    24t -118t 1t 0t
    16t 20t 1t 0t
    8t 20t 1t 0t
    -64t 22t 1t 0t
    112t -117t 1t 0t
    -68t -59t 1t 0t
    96t 22t 1t 0t
    56t -117t 1t 0t
    -98t -59t 1t 0t
    48t 22t 1t 0t
    28t -117t 1t 0t
    24t 22t 1t 0t
    12t 22t 1t 0t
    112t 23t 1t 0t
    -68t -117t 1t 0t
    56t 23t 1t 0t
    -98t -117t 1t 0t
    28t 23t 1t 0t
    -68t 23t 1t 0t
    -98t 23t 1t 0t
    96t -51t 1t 0t
    -72t -26t 1t 0t
    94t -13t 1t 0t
    64t -102t 1t 0t
    48t -51t 1t 0t
    -100t -26t 1t 0t
    32t -102t 1t 0t
    24t -51t 1t 0t
    -114t -26t 1t 0t
    16t -102t 1t 0t
    12t -51t 1t 0t
    8t -102t 1t 0t
    6t -51t 1t 0t
    96t -119t 1t 0t
    -72t -60t 1t 0t
    94t -30t 1t 0t
    96t -101t 1t 0t
    48t -119t 1t 0t
    -100t -60t 1t 0t
    64t 54t 1t 0t
    32t 18t 1t 0t
    -100t -51t 1t 0t
    -114t -60t 1t 0t
    32t 54t 1t 0t
    24t -101t 1t 0t
    12t -119t 1t 0t
    16t 54t 1t 0t
    8t 18t 1t 0t
    8t 54t 1t 0t
    96t 19t 1t 0t
    -72t -119t 1t 0t
    -34t -60t 1t 0t
    96t 55t 1t 0t
    48t 19t 1t 0t
    -34t -51t 1t 0t
    48t 55t 1t 0t
    -100t -101t 1t 0t
    -114t -119t 1t 0t
    24t 55t 1t 0t
    12t 19t 1t 0t
    12t 55t 1t 0t
    -72t 19t 1t 0t
    -34t -119t 1t 0t
    -72t 55t 1t 0t
    -100t 19t 1t 0t
    -100t 55t 1t 0t
    -114t 19t 1t 0t
    -34t 19t 1t 0t
    -34t 55t 1t 0t
    64t -35t 1t 0t
    -80t -18t 1t 0t
    92t -9t 1t 0t
    32t -35t 1t 0t
    -104t -18t 1t 0t
    78t -9t 1t 0t
    16t -35t 1t 0t
    -116t -18t 1t 0t
    8t -35t 1t 0t
    -122t -18t 1t 0t
    4t -35t 1t 0t
    64t -103t 1t 0t
    -80t -52t 1t 0t
    92t -26t 1t 0t
    64t -69t 1t 0t
    32t -103t 1t 0t
    -36t -18t 1t 0t
    78t -26t 1t 0t
    32t -69t 1t 0t
    -104t -35t 1t 0t
    -50t -18t 1t 0t
    16t -69t 1t 0t
    8t -103t 1t 0t
    -122t -52t 1t 0t
    8t -69t 1t 0t
    -122t -35t 1t 0t
    2t -103t 1t 0t
    64t 17t 1t 0t
    -80t -120t 1t 0t
    92t -60t 1t 0t
    64t 51t 1t 0t
    32t 17t 1t 0t
    -104t -120t 1t 0t
    78t -60t 1t 0t
    64t 119t 1t 0t
    32t 51t 1t 0t
    -104t -103t 1t 0t
    -50t -52t 1t 0t
    32t 119t 1t 0t
    -104t -69t 1t 0t
    -50t -35t 1t 0t
    -122t -120t 1t 0t
    16t 119t 1t 0t
    8t 51t 1t 0t
    -122t -103t 1t 0t
    8t 119t 1t 0t
    2t 17t 1t 0t
    -80t 17t 1t 0t
    -36t -120t 1t 0t
    -80t 51t 1t 0t
    -104t 17t 1t 0t
    -50t -120t 1t 0t
    -80t 119t 1t 0t
    -104t 51t 1t 0t
    -50t -103t 1t 0t
    -104t 119t 1t 0t
    -50t -69t 1t 0t
    -122t 17t 1t 0t
    -122t 51t 1t 0t
    -36t 17t 1t 0t
    -36t 51t 1t 0t
    -50t 17t 1t 0t
    -36t 119t 1t 0t
    -50t 51t 1t 0t
    -96t -36t 1t 0t
    88t -18t 1t 0t
    46t -9t 1t 0t
    -112t -36t 1t 0t
    76t -18t 1t 0t
    -120t -36t 1t 0t
    70t -18t 1t 0t
    -124t -36t 1t 0t
    -126t -36t 1t 0t
    -96t -104t 1t 0t
    88t -52t 1t 0t
    46t -26t 1t 0t
    -96t -71t 1t 0t
    -112t -104t 1t 0t
    110t -18t 1t 0t
    -112t -71t 1t 0t
    -52t -36t 1t 0t
    70t -52t 1t 0t
    -120t -71t 1t 0t
    -124t -104t 1t 0t
    -124t -71t 1t 0t
    -126t -104t 1t 0t
    -126t -71t 1t 0t
    -96t 16t 1t 0t
    88t -120t 1t 0t
    46t -60t 1t 0t
    -96t 49t 1t 0t
    -112t 16t 1t 0t
    76t -120t 1t 0t
    -96t 115t 1t 0t
    -112t 49t 1t 0t
    -52t -104t 1t 0t
    70t -120t 1t 0t
    -112t 115t 1t 0t
    -52t -71t 1t 0t
    -124t 16t 1t 0t
    -120t 115t 1t 0t
    -124t 49t 1t 0t
    -126t 16t 1t 0t
    -126t 49t 1t 0t
    -40t 16t 1t 0t
    110t -120t 1t 0t
    -40t 49t 1t 0t
    -52t 16t 1t 0t
    -40t 115t 1t 0t
    -52t 49t 1t 0t
    -58t 16t 1t 0t
    -52t 115t 1t 0t
    -58t 49t 1t 0t
    -18t 16t 1t 0t
    -18t 115t 1t 0t
    80t -36t 1t 0t
    44t -18t 1t 0t
    72t -36t 1t 0t
    38t -18t 1t 0t
    68t -36t 1t 0t
    66t -36t 1t 0t
    80t -104t 1t 0t
    44t -52t 1t 0t
    -48t -72t 1t 0t
    72t -104t 1t 0t
    38t -52t 1t 0t
    -56t -72t 1t 0t
    102t -36t 1t 0t
    -60t -72t 1t 0t
    66t -104t 1t 0t
    -62t -72t 1t 0t
    80t 16t 1t 0t
    44t -120t 1t 0t
    -48t 48t 1t 0t
    72t 16t 1t 0t
    38t -120t 1t 0t
    -48t 113t 1t 0t
    -56t 48t 1t 0t
    102t -104t 1t 0t
    -56t 113t 1t 0t
    -26t -72t 1t 0t
    66t 16t 1t 0t
    -60t 113t 1t 0t
    -62t 48t 1t 0t
    -62t 113t 1t 0t
    -20t 48t 1t 0t
    -20t 113t 1t 0t
    -26t 113t 1t 0t
    22t -18t 1t 0t
    34t -36t 1t 0t
    22t -52t 1t 0t
    36t -104t 1t 0t
    34t -104t 1t 0t
    40t 16t 1t 0t
    104t 48t 1t 0t
    -24t 112t 1t 0t
    34t 16t 1t 0t
    98t 48t 1t 0t
    96t -123t 1t 0t
    64t 10t 1t 0t
    48t -123t 1t 0t
    32t 10t 1t 0t
    24t -123t 1t 0t
    -114t -62t 1t 0t
    16t 10t 1t 0t
    12t -123t 1t 0t
    8t 10t 1t 0t
    6t -123t 1t 0t
    96t 11t 1t 0t
    -72t -123t 1t 0t
    -34t -62t 1t 0t
    48t 11t 1t 0t
    -100t -123t 1t 0t
    24t 11t 1t 0t
    -114t -123t 1t 0t
    12t 11t 1t 0t
    6t 11t 1t 0t
    -72t 11t 1t 0t
    -34t -123t 1t 0t
    -100t 11t 1t 0t
    -114t 11t 1t 0t
    -34t 11t 1t 0t
    64t -115t 1t 0t
    -80t -58t 1t 0t
    92t -29t 1t 0t
    32t -115t 1t 0t
    -104t -58t 1t 0t
    16t -115t 1t 0t
    -116t -58t 1t 0t
    8t -115t 1t 0t
    -122t -58t 1t 0t
    4t -115t 1t 0t
    64t 9t 1t 0t
    -80t -124t 1t 0t
    92t -62t 1t 0t
    64t 27t 1t 0t
    32t 9t 1t 0t
    -36t -58t 1t 0t
    78t -62t 1t 0t
    32t 27t 1t 0t
    -104t -115t 1t 0t
    -50t -58t 1t 0t
    16t 27t 1t 0t
    8t 9t 1t 0t
    -122t -124t 1t 0t
    8t 27t 1t 0t
    -122t -115t 1t 0t
    2t 9t 1t 0t
    -80t 9t 1t 0t
    -36t -124t 1t 0t
    -80t 27t 1t 0t
    -104t 9t 1t 0t
    -50t -124t 1t 0t
    -104t 27t 1t 0t
    -50t -115t 1t 0t
    -116t 27t 1t 0t
    -122t 9t 1t 0t
    -36t 9t 1t 0t
    -36t 27t 1t 0t
    -50t 9t 1t 0t
    -50t 27t 1t 0t
    -96t -50t 1t 0t
    88t -25t 1t 0t
    -82t -13t 1t 0t
    -112t -50t 1t 0t
    76t -25t 1t 0t
    -120t -50t 1t 0t
    70t -25t 1t 0t
    -124t -50t 1t 0t
    -126t -50t 1t 0t
    -96t -116t 1t 0t
    88t -58t 1t 0t
    -96t -99t 1t 0t
    -112t -116t 1t 0t
    76t -58t 1t 0t
    -112t -99t 1t 0t
    -52t -50t 1t 0t
    70t -58t 1t 0t
    -120t -99t 1t 0t
    -124t -116t 1t 0t
    -124t -99t 1t 0t
    -126t -116t 1t 0t
    -126t -99t 1t 0t
    -96t 8t 1t 0t
    88t -124t 1t 0t
    -96t 25t 1t 0t
    -112t 8t 1t 0t
    110t -58t 1t 0t
    -96t 59t 1t 0t
    -112t 25t 1t 0t
    -52t -116t 1t 0t
    70t -124t 1t 0t
    -112t 59t 1t 0t
    -52t -99t 1t 0t
    -124t 8t 1t 0t
    -120t 59t 1t 0t
    -124t 25t 1t 0t
    -126t 8t 1t 0t
    -126t 25t 1t 0t
    -40t 8t 1t 0t
    110t -124t 1t 0t
    -40t 25t 1t 0t
    -52t 8t 1t 0t
    -40t 59t 1t 0t
    -52t 25t 1t 0t
    -58t 8t 1t 0t
    -52t 59t 1t 0t
    -58t 25t 1t 0t
    -18t 8t 1t 0t
    -18t 25t 1t 0t
    -18t 59t 1t 0t
    80t -17t 1t 0t
    -84t -9t 1t 0t
    72t -17t 1t 0t
    -90t -9t 1t 0t
    68t -17t 1t 0t
    66t -17t 1t 0t
    80t -50t 1t 0t
    44t -25t 1t 0t
    -48t -34t 1t 0t
    108t -17t 1t 0t
    38t -25t 1t 0t
    -56t -34t 1t 0t
    102t -17t 1t 0t
    -60t -34t 1t 0t
    66t -50t 1t 0t
    -62t -34t 1t 0t
    80t -116t 1t 0t
    44t -58t 1t 0t
    -48t -100t 1t 0t
    72t -116t 1t 0t
    38t -58t 1t 0t
    -48t -67t 1t 0t
    -56t -100t 1t 0t
    102t -50t 1t 0t
    -56t -67t 1t 0t
    -26t -34t 1t 0t
    66t -116t 1t 0t
    -60t -67t 1t 0t
    -62t -100t 1t 0t
    -62t -67t 1t 0t
    80t 8t 1t 0t
    44t -124t 1t 0t
    -48t 24t 1t 0t
    72t 8t 1t 0t
    38t -124t 1t 0t
    -48t 57t 1t 0t
    -56t 24t 1t 0t
    102t -116t 1t 0t
    -48t 123t 1t 0t
    -56t 57t 1t 0t
    -26t -100t 1t 0t
    66t 8t 1t 0t
    -56t 123t 1t 0t
    -26t -67t 1t 0t
    -62t 24t 1t 0t
    -60t 123t 1t 0t
    108t 8t 1t 0t
    -20t 24t 1t 0t
    102t 8t 1t 0t
    -20t 57t 1t 0t
    -26t 24t 1t 0t
    -20t 123t 1t 0t
    -26t 57t 1t 0t
    -26t 123t 1t 0t
    40t -17t 1t 0t
    -106t -9t 1t 0t
    36t -17t 1t 0t
    34t -17t 1t 0t
    40t -50t 1t 0t
    22t -25t 1t 0t
    104t -34t 1t 0t
    54t -17t 1t 0t
    100t -34t 1t 0t
    34t -50t 1t 0t
    98t -34t 1t 0t
    40t -116t 1t 0t
    22t -58t 1t 0t
    104t -100t 1t 0t
    36t -116t 1t 0t
    -24t -68t 1t 0t
    100t -100t 1t 0t
    34t -116t 1t 0t
    -28t -68t 1t 0t
    98t -100t 1t 0t
    -30t -68t 1t 0t
    40t 8t 1t 0t
    22t -124t 1t 0t
    104t 24t 1t 0t
    54t -116t 1t 0t
    -24t 56t 1t 0t
    100t 24t 1t 0t
    34t 8t 1t 0t
    -24t 121t 1t 0t
    -28t 56t 1t 0t
    98t 24t 1t 0t
    -28t 121t 1t 0t
    -30t 56t 1t 0t
    -30t 121t 1t 0t
    118t 24t 1t 0t
    -10t 121t 1t 0t
    18t -17t 1t 0t
    52t -34t 1t 0t
    50t -34t 1t 0t
    52t -100t 1t 0t
    116t -68t 1t 0t
    114t -68t 1t 0t
    52t 24t 1t 0t
    116t 56t 1t 0t
    -12t 120t 1t 0t
    -14t 120t 1t 0t
    64t 5t 1t 0t
    32t 5t 1t 0t
    -104t -126t 1t 0t
    16t 5t 1t 0t
    8t 5t 1t 0t
    4t 5t 1t 0t
    -80t 5t 1t 0t
    -104t 5t 1t 0t
    -116t 5t 1t 0t
    -122t 5t 1t 0t
    -36t 5t 1t 0t
    -50t 5t 1t 0t
    -96t -122t 1t 0t
    -112t -122t 1t 0t
    76t -61t 1t 0t
    -120t -122t 1t 0t
    70t -61t 1t 0t
    -124t -122t 1t 0t
    -126t -122t 1t 0t
    -96t 4t 1t 0t
    88t -126t 1t 0t
    -96t 13t 1t 0t
    -40t -122t 1t 0t
    76t -126t 1t 0t
    -112t 13t 1t 0t
    -52t -122t 1t 0t
    -120t 13t 1t 0t
    -58t -122t 1t 0t
    -124t 13t 1t 0t
    -126t 4t 1t 0t
    -126t 13t 1t 0t
    -40t 4t 1t 0t
    110t -126t 1t 0t
    -40t 13t 1t 0t
    -18t -122t 1t 0t
    -52t 13t 1t 0t
    -58t 4t 1t 0t
    -58t 13t 1t 0t
    -18t 4t 1t 0t
    -18t 13t 1t 0t
    80t -57t 1t 0t
    72t -57t 1t 0t
    68t -57t 1t 0t
    66t -57t 1t 0t
    80t -122t 1t 0t
    -48t -114t 1t 0t
    108t -57t 1t 0t
    38t -61t 1t 0t
    -56t -114t 1t 0t
    102t -57t 1t 0t
    -60t -114t 1t 0t
    66t -122t 1t 0t
    -62t -114t 1t 0t
    80t 4t 1t 0t
    -48t 12t 1t 0t
    72t 4t 1t 0t
    38t -126t 1t 0t
    -48t 29t 1t 0t
    -56t 12t 1t 0t
    68t 4t 1t 0t
    -56t 29t 1t 0t
    -60t 12t 1t 0t
    66t 4t 1t 0t
    -60t 29t 1t 0t
    -62t 12t 1t 0t
    108t 4t 1t 0t
    -20t 12t 1t 0t
    102t 4t 1t 0t
    -20t 29t 1t 0t
    -26t 12t 1t 0t
    -26t 29t 1t 0t
    -88t -25t 1t 0t
    -92t -25t 1t 0t
    -94t -25t 1t 0t
    40t -57t 1t 0t
    104t -49t 1t 0t
    -74t -25t 1t 0t
    100t -49t 1t 0t
    34t -57t 1t 0t
    98t -49t 1t 0t
    40t -122t 1t 0t
    22t -61t 1t 0t
    104t -114t 1t 0t
    54t -57t 1t 0t
    -24t -98t 1t 0t
    100t -114t 1t 0t
    34t -122t 1t 0t
    -28t -98t 1t 0t
    98t -114t 1t 0t
    -30t -98t 1t 0t
    40t 4t 1t 0t
    22t -126t 1t 0t
    104t 12t 1t 0t
    54t -122t 1t 0t
    -24t 28t 1t 0t
    100t 12t 1t 0t
    34t 4t 1t 0t
    -24t 61t 1t 0t
    -28t 28t 1t 0t
    98t 12t 1t 0t
    -28t 61t 1t 0t
    -30t 28t 1t 0t
    54t 4t 1t 0t
    118t 12t 1t 0t
    -10t 28t 1t 0t
    -10t 61t 1t 0t
    -44t -9t 1t 0t
    -46t -9t 1t 0t
    -108t -25t 1t 0t
    -76t -17t 1t 0t
    -110t -25t 1t 0t
    -78t -17t 1t 0t
    20t -57t 1t 0t
    52t -49t 1t 0t
    18t -57t 1t 0t
    116t -33t 1t 0t
    50t -49t 1t 0t
    114t -33t 1t 0t
    20t -122t 1t 0t
    52t -114t 1t 0t
    18t -122t 1t 0t
    116t -98t 1t 0t
    50t -114t 1t 0t
    -12t -66t 1t 0t
  .end array-data
  :L1
  .array-data 4
    96t -11t 1t 0t
    -72t -6t 1t 0t
    64t -22t 1t 0t
    48t -11t 1t 0t
    -100t -6t 1t 0t
    32t -22t 1t 0t
    24t -11t 1t 0t
    -114t -6t 1t 0t
    16t -22t 1t 0t
    12t -11t 1t 0t
    8t -22t 1t 0t
    6t -11t 1t 0t
    4t -22t 1t 0t
    96t -21t 1t 0t
    -72t -11t 1t 0t
    -34t -6t 1t 0t
    64t -42t 1t 0t
    48t -21t 1t 0t
    -100t -11t 1t 0t
    32t -42t 1t 0t
    24t -21t 1t 0t
    -114t -11t 1t 0t
    16t -42t 1t 0t
    12t -21t 1t 0t
    8t -42t 1t 0t
    6t -21t 1t 0t
    4t -42t 1t 0t
    96t -41t 1t 0t
    -72t -21t 1t 0t
    -34t -11t 1t 0t
    64t -82t 1t 0t
    48t -41t 1t 0t
    -100t -21t 1t 0t
    32t -82t 1t 0t
    24t -41t 1t 0t
    -114t -21t 1t 0t
    16t -82t 1t 0t
    12t -41t 1t 0t
    8t -82t 1t 0t
    6t -41t 1t 0t
    4t -82t 1t 0t
    96t -81t 1t 0t
    -72t -41t 1t 0t
    -34t -21t 1t 0t
    64t 94t 1t 0t
    48t -81t 1t 0t
    -100t -41t 1t 0t
    32t 94t 1t 0t
    24t -81t 1t 0t
    -114t -41t 1t 0t
    16t 94t 1t 0t
    12t -81t 1t 0t
    8t 94t 1t 0t
    6t -81t 1t 0t
    96t 95t 1t 0t
    -72t -81t 1t 0t
    -34t -41t 1t 0t
    48t 95t 1t 0t
    -100t -81t 1t 0t
    24t 95t 1t 0t
    -114t -81t 1t 0t
    12t 95t 1t 0t
    -72t 95t 1t 0t
    -34t -81t 1t 0t
    -100t 95t 1t 0t
    -114t 95t 1t 0t
    64t -23t 1t 0t
    -80t -12t 1t 0t
    92t -6t 1t 0t
    32t -23t 1t 0t
    -104t -12t 1t 0t
    78t -6t 1t 0t
    16t -23t 1t 0t
    -116t -12t 1t 0t
    8t -23t 1t 0t
    -122t -12t 1t 0t
    4t -23t 1t 0t
    2t -23t 1t 0t
    64t -45t 1t 0t
    -80t -23t 1t 0t
    -36t -12t 1t 0t
    32t -45t 1t 0t
    -104t -23t 1t 0t
    -50t -12t 1t 0t
    16t -45t 1t 0t
    -116t -23t 1t 0t
    8t -45t 1t 0t
    -122t -23t 1t 0t
    4t -45t 1t 0t
    2t -45t 1t 0t
    64t -89t 1t 0t
    -80t -45t 1t 0t
    -36t -23t 1t 0t
    32t -89t 1t 0t
    -104t -45t 1t 0t
    -50t -23t 1t 0t
    16t -89t 1t 0t
    -116t -45t 1t 0t
    8t -89t 1t 0t
    -122t -45t 1t 0t
    4t -89t 1t 0t
    2t -89t 1t 0t
    64t 79t 1t 0t
    -80t -89t 1t 0t
    -36t -45t 1t 0t
    32t 79t 1t 0t
    -104t -89t 1t 0t
    -50t -45t 1t 0t
    16t 79t 1t 0t
    -116t -89t 1t 0t
    8t 79t 1t 0t
    -122t -89t 1t 0t
    4t 79t 1t 0t
    -80t 79t 1t 0t
    -36t -89t 1t 0t
    -104t 79t 1t 0t
    -50t -89t 1t 0t
    -116t 79t 1t 0t
    -122t 79t 1t 0t
    -36t 79t 1t 0t
    -50t 79t 1t 0t
    -96t -24t 1t 0t
    88t -12t 1t 0t
    46t -6t 1t 0t
    -112t -24t 1t 0t
    76t -12t 1t 0t
    -120t -24t 1t 0t
    70t -12t 1t 0t
    -124t -24t 1t 0t
    -126t -24t 1t 0t
    -96t -47t 1t 0t
    -40t -24t 1t 0t
    110t -12t 1t 0t
    -112t -47t 1t 0t
    -52t -24t 1t 0t
    -120t -47t 1t 0t
    -58t -24t 1t 0t
    -124t -47t 1t 0t
    -126t -47t 1t 0t
    -96t -93t 1t 0t
    -40t -47t 1t 0t
    -18t -24t 1t 0t
    -112t -93t 1t 0t
    -52t -47t 1t 0t
    -120t -93t 1t 0t
    -58t -47t 1t 0t
    -124t -93t 1t 0t
    -126t -93t 1t 0t
    -96t 71t 1t 0t
    -40t -93t 1t 0t
    -18t -47t 1t 0t
    -112t 71t 1t 0t
    -52t -93t 1t 0t
    -120t 71t 1t 0t
    -58t -93t 1t 0t
    -124t 71t 1t 0t
    -126t 71t 1t 0t
    -40t 71t 1t 0t
    -18t -93t 1t 0t
    -52t 71t 1t 0t
    -58t 71t 1t 0t
    -18t 71t 1t 0t
    80t -24t 1t 0t
    44t -12t 1t 0t
    72t -24t 1t 0t
    38t -12t 1t 0t
    68t -24t 1t 0t
    66t -24t 1t 0t
    -48t -48t 1t 0t
    108t -24t 1t 0t
    -56t -48t 1t 0t
    102t -24t 1t 0t
    -60t -48t 1t 0t
    -62t -48t 1t 0t
    -48t -95t 1t 0t
    -20t -48t 1t 0t
    -56t -95t 1t 0t
    -26t -48t 1t 0t
    -60t -95t 1t 0t
    -62t -95t 1t 0t
    -48t 67t 1t 0t
    -20t -95t 1t 0t
    -56t 67t 1t 0t
    -26t -95t 1t 0t
    -60t 67t 1t 0t
    -62t 67t 1t 0t
    -20t 67t 1t 0t
    -26t 67t 1t 0t
    40t -24t 1t 0t
    22t -12t 1t 0t
    36t -24t 1t 0t
    34t -24t 1t 0t
    104t -48t 1t 0t
    54t -24t 1t 0t
    100t -48t 1t 0t
    98t -48t 1t 0t
    -24t -96t 1t 0t
    118t -48t 1t 0t
    -28t -96t 1t 0t
    -30t -96t 1t 0t
    -24t 65t 1t 0t
    -10t -96t 1t 0t
    -28t 65t 1t 0t
    -30t 65t 1t 0t
    20t -24t 1t 0t
    18t -24t 1t 0t
    52t -48t 1t 0t
    50t -48t 1t 0t
    116t -96t 1t 0t
    114t -96t 1t 0t
    64t -27t 1t 0t
    -80t -14t 1t 0t
    92t -7t 1t 0t
    32t -27t 1t 0t
    -104t -14t 1t 0t
    78t -7t 1t 0t
    16t -27t 1t 0t
    -116t -14t 1t 0t
    8t -27t 1t 0t
    -122t -14t 1t 0t
    4t -27t 1t 0t
    2t -27t 1t 0t
    64t -53t 1t 0t
    -80t -27t 1t 0t
    -36t -14t 1t 0t
    32t -53t 1t 0t
    -104t -27t 1t 0t
    -50t -14t 1t 0t
    16t -53t 1t 0t
    -116t -27t 1t 0t
    8t -53t 1t 0t
    -122t -27t 1t 0t
    4t -53t 1t 0t
    2t -53t 1t 0t
    64t -105t 1t 0t
    -80t -53t 1t 0t
    -36t -27t 1t 0t
    32t -105t 1t 0t
    -104t -53t 1t 0t
    -50t -27t 1t 0t
    16t -105t 1t 0t
    -116t -53t 1t 0t
    8t -105t 1t 0t
    -122t -53t 1t 0t
    4t -105t 1t 0t
    2t -105t 1t 0t
    64t 47t 1t 0t
    -80t -105t 1t 0t
    -36t -53t 1t 0t
    32t 47t 1t 0t
    -104t -105t 1t 0t
    -50t -53t 1t 0t
    16t 47t 1t 0t
    -116t -105t 1t 0t
    8t 47t 1t 0t
    -122t -105t 1t 0t
    4t 47t 1t 0t
    -80t 47t 1t 0t
    -36t -105t 1t 0t
    -104t 47t 1t 0t
    -50t -105t 1t 0t
    -116t 47t 1t 0t
    -122t 47t 1t 0t
    -36t 47t 1t 0t
    -50t 47t 1t 0t
    -96t -10t 1t 0t
    88t -5t 1t 0t
    -16t 107t 1t 0t
    -112t -10t 1t 0t
    76t -5t 1t 0t
    -8t 105t 1t 0t
    -120t -10t 1t 0t
    70t -5t 1t 0t
    -4t 104t 1t 0t
    -124t -10t 1t 0t
    -126t -10t 1t 0t
    -96t -28t 1t 0t
    88t -14t 1t 0t
    46t -7t 1t 0t
    -96t -19t 1t 0t
    -112t -28t 1t 0t
    110t -5t 1t 0t
    -112t -19t 1t 0t
    -52t -10t 1t 0t
    70t -14t 1t 0t
    -120t -19t 1t 0t
    -124t -28t 1t 0t
    -124t -19t 1t 0t
    -126t -28t 1t 0t
    -126t -19t 1t 0t
    -96t -55t 1t 0t
    -40t -28t 1t 0t
    110t -14t 1t 0t
    -96t -37t 1t 0t
    -112t -55t 1t 0t
    -52t -28t 1t 0t
    -112t -37t 1t 0t
    -52t -19t 1t 0t
    -58t -28t 1t 0t
    -120t -37t 1t 0t
    -124t -55t 1t 0t
    -124t -37t 1t 0t
    -126t -55t 1t 0t
    -126t -37t 1t 0t
    -96t -109t 1t 0t
    -40t -55t 1t 0t
    -18t -28t 1t 0t
    -96t -73t 1t 0t
    -112t -109t 1t 0t
    -52t -55t 1t 0t
    -112t -73t 1t 0t
    -52t -37t 1t 0t
    -58t -55t 1t 0t
    -120t -73t 1t 0t
    -124t -109t 1t 0t
    -124t -73t 1t 0t
    -126t -109t 1t 0t
    -126t -73t 1t 0t
    -96t 39t 1t 0t
    -40t -109t 1t 0t
    -18t -55t 1t 0t
    -96t 111t 1t 0t
    -112t 39t 1t 0t
    -52t -109t 1t 0t
    -112t 111t 1t 0t
    -52t -73t 1t 0t
    -58t -109t 1t 0t
    -120t 111t 1t 0t
    -124t 39t 1t 0t
    -124t 111t 1t 0t
    -126t 39t 1t 0t
    -40t 39t 1t 0t
    -18t -109t 1t 0t
    -40t 111t 1t 0t
    -52t 39t 1t 0t
    -52t 111t 1t 0t
    -58t 39t 1t 0t
    -58t 111t 1t 0t
    -18t 39t 1t 0t
    80t -10t 1t 0t
    44t -5t 1t 0t
    -8t 101t 1t 0t
    72t -10t 1t 0t
    38t -5t 1t 0t
    -4t 100t 1t 0t
    68t -10t 1t 0t
    126t 100t 1t 0t
    66t -10t 1t 0t
    80t -28t 1t 0t
    44t -14t 1t 0t
    -48t -20t 1t 0t
    72t -28t 1t 0t
    38t -14t 1t 0t
    -56t -20t 1t 0t
    102t -10t 1t 0t
    -60t -20t 1t 0t
    66t -28t 1t 0t
    -62t -20t 1t 0t
    -48t -56t 1t 0t
    108t -28t 1t 0t
    -48t -39t 1t 0t
    -56t -56t 1t 0t
    102t -28t 1t 0t
    -56t -39t 1t 0t
    -26t -20t 1t 0t
    -60t -39t 1t 0t
    -62t -56t 1t 0t
    -62t -39t 1t 0t
    -48t -111t 1t 0t
    -20t -56t 1t 0t
    -48t -77t 1t 0t
    -56t -111t 1t 0t
    -26t -56t 1t 0t
    -56t -77t 1t 0t
    -26t -39t 1t 0t
    -60t -77t 1t 0t
    -62t -111t 1t 0t
    -62t -77t 1t 0t
    -48t 35t 1t 0t
    -20t -111t 1t 0t
    -48t 103t 1t 0t
    -56t 35t 1t 0t
    -26t -111t 1t 0t
    -56t 103t 1t 0t
    -26t -77t 1t 0t
    -60t 103t 1t 0t
    -62t 35t 1t 0t
    -62t 103t 1t 0t
    -20t 35t 1t 0t
    -20t 103t 1t 0t
    -26t 35t 1t 0t
    -26t 103t 1t 0t
    40t -10t 1t 0t
    22t -5t 1t 0t
    -4t 98t 1t 0t
    36t -10t 1t 0t
    126t 98t 1t 0t
    34t -10t 1t 0t
    40t -28t 1t 0t
    22t -14t 1t 0t
    104t -20t 1t 0t
    54t -10t 1t 0t
    100t -20t 1t 0t
    34t -28t 1t 0t
    98t -20t 1t 0t
    104t -56t 1t 0t
    54t -28t 1t 0t
    -24t -40t 1t 0t
    100t -56t 1t 0t
    -28t -40t 1t 0t
    98t -56t 1t 0t
    -30t -40t 1t 0t
    -24t -112t 1t 0t
    118t -56t 1t 0t
    -24t -79t 1t 0t
    -10t -40t 1t 0t
    -28t -79t 1t 0t
    -30t -112t 1t 0t
    -30t -79t 1t 0t
    -24t 33t 1t 0t
    -10t -112t 1t 0t
    -24t 99t 1t 0t
    -28t 33t 1t 0t
    -28t 99t 1t 0t
    -30t 33t 1t 0t
    -30t 99t 1t 0t
    -10t 33t 1t 0t
    -10t 99t 1t 0t
    20t -10t 1t 0t
    126t 97t 1t 0t
    18t -10t 1t 0t
    20t -28t 1t 0t
    52t -20t 1t 0t
    18t -28t 1t 0t
    50t -20t 1t 0t
    52t -56t 1t 0t
    116t -40t 1t 0t
    50t -56t 1t 0t
    114t -40t 1t 0t
    116t -112t 1t 0t
    -12t -80t 1t 0t
    114t -112t 1t 0t
    -14t -80t 1t 0t
    -12t 32t 1t 0t
    -12t 97t 1t 0t
    -14t 32t 1t 0t
    -14t 97t 1t 0t
    10t -10t 1t 0t
    10t -28t 1t 0t
    26t -20t 1t 0t
    26t -56t 1t 0t
    58t -40t 1t 0t
    58t -112t 1t 0t
    122t -80t 1t 0t
    -96t -30t 1t 0t
    88t -15t 1t 0t
    -82t -8t 1t 0t
    -112t -30t 1t 0t
    76t -15t 1t 0t
    -120t -30t 1t 0t
    70t -15t 1t 0t
    -124t -30t 1t 0t
    -126t -30t 1t 0t
    -96t -59t 1t 0t
    -40t -30t 1t 0t
    110t -15t 1t 0t
    -112t -59t 1t 0t
    -52t -30t 1t 0t
    -120t -59t 1t 0t
    -58t -30t 1t 0t
    -124t -59t 1t 0t
    -126t -59t 1t 0t
    -96t -117t 1t 0t
    -40t -59t 1t 0t
    -18t -30t 1t 0t
    -112t -117t 1t 0t
    -52t -59t 1t 0t
    -120t -117t 1t 0t
    -58t -59t 1t 0t
    -124t -117t 1t 0t
    -126t -117t 1t 0t
    -96t 23t 1t 0t
    -40t -117t 1t 0t
    -18t -59t 1t 0t
    -112t 23t 1t 0t
    -52t -117t 1t 0t
    -120t 23t 1t 0t
    -58t -117t 1t 0t
    -124t 23t 1t 0t
    -126t 23t 1t 0t
    -40t 23t 1t 0t
    -18t -117t 1t 0t
    -52t 23t 1t 0t
    -58t 23t 1t 0t
    -18t 23t 1t 0t
    80t -13t 1t 0t
    -84t -7t 1t 0t
    -8t 53t 1t 0t
    72t -13t 1t 0t
    -90t -7t 1t 0t
    -4t 52t 1t 0t
    68t -13t 1t 0t
    126t 52t 1t 0t
    66t -13t 1t 0t
    80t -30t 1t 0t
    44t -15t 1t 0t
    -48t -26t 1t 0t
    72t -30t 1t 0t
    38t -15t 1t 0t
    -56t -26t 1t 0t
    102t -13t 1t 0t
    -60t -26t 1t 0t
    66t -30t 1t 0t
    -62t -26t 1t 0t
    -48t -60t 1t 0t
    108t -30t 1t 0t
    -48t -51t 1t 0t
    -56t -60t 1t 0t
    102t -30t 1t 0t
    -56t -51t 1t 0t
    -26t -26t 1t 0t
    -60t -51t 1t 0t
    -62t -60t 1t 0t
    -62t -51t 1t 0t
    -48t -119t 1t 0t
    -20t -60t 1t 0t
    -48t -101t 1t 0t
    -56t -119t 1t 0t
    -26t -60t 1t 0t
    -56t -101t 1t 0t
    -26t -51t 1t 0t
    -60t -101t 1t 0t
    -62t -119t 1t 0t
    -62t -101t 1t 0t
    -48t 19t 1t 0t
    -20t -119t 1t 0t
    -48t 55t 1t 0t
    -56t 19t 1t 0t
    -26t -119t 1t 0t
    -56t 55t 1t 0t
    -26t -101t 1t 0t
    -60t 55t 1t 0t
    -62t 19t 1t 0t
    -62t 55t 1t 0t
    -20t 19t 1t 0t
    -20t 55t 1t 0t
    -26t 19t 1t 0t
    -26t 55t 1t 0t
    -88t -5t 1t 0t
    -16t 117t 1t 0t
    -4t -70t 1t 0t
    -92t -5t 1t 0t
    -8t 116t 1t 0t
    126t -70t 1t 0t
    -94t -5t 1t 0t
    124t 116t 1t 0t
    62t 116t 1t 0t
    40t -13t 1t 0t
    -106t -7t 1t 0t
    -4t 50t 1t 0t
    104t -9t 1t 0t
    -74t -5t 1t 0t
    -4t 118t 1t 0t
    126t 50t 1t 0t
    100t -9t 1t 0t
    34t -13t 1t 0t
    126t 118t 1t 0t
    98t -9t 1t 0t
    40t -30t 1t 0t
    22t -15t 1t 0t
    104t -26t 1t 0t
    36t -30t 1t 0t
    -24t -18t 1t 0t
    118t -9t 1t 0t
    34t -30t 1t 0t
    -28t -18t 1t 0t
    98t -26t 1t 0t
    -30t -18t 1t 0t
    104t -60t 1t 0t
    54t -30t 1t 0t
    -24t -52t 1t 0t
    100t -60t 1t 0t
    -24t -35t 1t 0t
    -28t -52t 1t 0t
    98t -60t 1t 0t
    -28t -35t 1t 0t
    -30t -52t 1t 0t
    -30t -35t 1t 0t
    -24t -120t 1t 0t
    118t -60t 1t 0t
    -24t -103t 1t 0t
    -28t -120t 1t 0t
    -24t -69t 1t 0t
    -28t -103t 1t 0t
    -30t -120t 1t 0t
    -28t -69t 1t 0t
    -30t -103t 1t 0t
    -30t -69t 1t 0t
    -24t 17t 1t 0t
    -10t -120t 1t 0t
    -24t 51t 1t 0t
    -28t 17t 1t 0t
    -24t 119t 1t 0t
    -28t 51t 1t 0t
    -30t 17t 1t 0t
    -28t 119t 1t 0t
    -30t 51t 1t 0t
    -30t 119t 1t 0t
    -10t 17t 1t 0t
    -10t 51t 1t 0t
    -108t -5t 1t 0t
    -8t 114t 1t 0t
    126t -71t 1t 0t
    -110t -5t 1t 0t
    124t 114t 1t 0t
    62t 114t 1t 0t
    20t -13t 1t 0t
    126t 49t 1t 0t
    52t -9t 1t 0t
    18t -13t 1t 0t
    126t 115t 1t 0t
    50t -9t 1t 0t
    20t -30t 1t 0t
    52t -26t 1t 0t
    18t -30t 1t 0t
    116t -18t 1t 0t
    50t -26t 1t 0t
    114t -18t 1t 0t
    52t -60t 1t 0t
    116t -52t 1t 0t
    50t -60t 1t 0t
    -12t -36t 1t 0t
    114t -52t 1t 0t
    -14t -36t 1t 0t
    116t -120t 1t 0t
    -12t -104t 1t 0t
    114t -120t 1t 0t
    -12t -71t 1t 0t
    -14t -104t 1t 0t
    -14t -71t 1t 0t
    -12t 16t 1t 0t
    -12t 49t 1t 0t
    -14t 16t 1t 0t
    -12t 115t 1t 0t
    -14t 49t 1t 0t
    -14t 115t 1t 0t
    -118t -5t 1t 0t
    124t 113t 1t 0t
    62t 113t 1t 0t
    10t -13t 1t 0t
    26t -9t 1t 0t
    10t -30t 1t 0t
    26t -26t 1t 0t
    58t -18t 1t 0t
    26t -60t 1t 0t
    58t -52t 1t 0t
    122t -36t 1t 0t
    58t -120t 1t 0t
    122t -104t 1t 0t
    -6t -72t 1t 0t
    122t 16t 1t 0t
    -6t 48t 1t 0t
    -6t 113t 1t 0t
    -66t 112t 1t 0t
    80t -31t 1t 0t
    -84t -16t 1t 0t
    72t -31t 1t 0t
    -90t -16t 1t 0t
    68t -31t 1t 0t
    66t -31t 1t 0t
    -48t -62t 1t 0t
    108t -31t 1t 0t
    -56t -62t 1t 0t
    102t -31t 1t 0t
    -60t -62t 1t 0t
    -62t -62t 1t 0t
    -48t -123t 1t 0t
    -20t -62t 1t 0t
    -56t -123t 1t 0t
    -26t -62t 1t 0t
    -60t -123t 1t 0t
    -62t -123t 1t 0t
    -48t 11t 1t 0t
    -20t -123t 1t 0t
    -56t 11t 1t 0t
    -26t -123t 1t 0t
    -60t 11t 1t 0t
    -62t 11t 1t 0t
    -20t 11t 1t 0t
    -26t 11t 1t 0t
    -88t -15t 1t 0t
    -42t -8t 1t 0t
    -4t 26t 1t 0t
    -92t -15t 1t 0t
    126t 26t 1t 0t
    -94t -15t 1t 0t
    40t -31t 1t 0t
    -106t -16t 1t 0t
    104t -29t 1t 0t
    36t -31t 1t 0t
    100t -29t 1t 0t
    34t -31t 1t 0t
    98t -29t 1t 0t
    104t -62t 1t 0t
    54t -31t 1t 0t
    -24t -58t 1t 0t
    100t -62t 1t 0t
    -28t -58t 1t 0t
    98t -62t 1t 0t
    -30t -58t 1t 0t
    -24t -124t 1t 0t
    118t -62t 1t 0t
    -24t -115t 1t 0t
    -28t -124t 1t 0t
    -28t -115t 1t 0t
    -30t -124t 1t 0t
    -30t -115t 1t 0t
    -24t 9t 1t 0t
    -10t -124t 1t 0t
    -24t 27t 1t 0t
    -28t 9t 1t 0t
    -28t 27t 1t 0t
    -30t 9t 1t 0t
    -30t 27t 1t 0t
    -10t 9t 1t 0t
    -10t 27t 1t 0t
    -44t -7t 1t 0t
    -8t 58t 1t 0t
    126t -99t 1t 0t
    -46t -7t 1t 0t
    124t 58t 1t 0t
    62t 58t 1t 0t
    -108t -15t 1t 0t
    126t 25t 1t 0t
    -76t -13t 1t 0t
    -110t -15t 1t 0t
    126t 59t 1t 0t
    -78t -13t 1t 0t
    20t -31t 1t 0t
    52t -29t 1t 0t
    18t -31t 1t 0t
    116t -25t 1t 0t
    50t -29t 1t 0t
    114t -25t 1t 0t
    52t -62t 1t 0t
    116t -58t 1t 0t
    50t -62t 1t 0t
    -12t -50t 1t 0t
    114t -58t 1t 0t
    -14t -50t 1t 0t
    116t -124t 1t 0t
    -12t -116t 1t 0t
    114t -124t 1t 0t
    -12t -99t 1t 0t
    -14t -116t 1t 0t
    -14t -99t 1t 0t
    -12t 8t 1t 0t
    -12t 25t 1t 0t
    -14t 8t 1t 0t
    -12t 59t 1t 0t
    -14t 25t 1t 0t
    -14t 59t 1t 0t
    -16t 122t 1t 0t
    124t -67t 1t 0t
    120t 122t 1t 0t
    62t -67t 1t 0t
    60t 122t 1t 0t
    30t 122t 1t 0t
    -54t -7t 1t 0t
    124t 57t 1t 0t
    -38t -5t 1t 0t
    124t 123t 1t 0t
    62t 57t 1t 0t
    62t 123t 1t 0t
    -118t -15t 1t 0t
    -102t -13t 1t 0t
    -70t -9t 1t 0t
    10t -31t 1t 0t
    26t -29t 1t 0t
    58t -25t 1t 0t
    122t -17t 1t 0t
    26t -62t 1t 0t
    58t -58t 1t 0t
    122t -50t 1t 0t
    -6t -34t 1t 0t
    58t -124t 1t 0t
    122t -116t 1t 0t
    -6t -100t 1t 0t
    -6t -67t 1t 0t
    122t 8t 1t 0t
    -6t 24t 1t 0t
    -6t 57t 1t 0t
    120t 121t 1t 0t
    -66t -68t 1t 0t
    60t 121t 1t 0t
    30t 121t 1t 0t
    -66t 56t 1t 0t
    -66t 121t 1t 0t
    -68t 120t 1t 0t
    -98t 120t 1t 0t
    94t 120t 1t 0t
    -88t -32t 1t 0t
    -92t -32t 1t 0t
    -94t -32t 1t 0t
    104t -63t 1t 0t
    -74t -32t 1t 0t
    100t -63t 1t 0t
    98t -63t 1t 0t
    -24t -126t 1t 0t
    118t -63t 1t 0t
    -28t -126t 1t 0t
    -30t -126t 1t 0t
    -24t 5t 1t 0t
    -10t -126t 1t 0t
    -28t 5t 1t 0t
    -30t 5t 1t 0t
    -10t 5t 1t 0t
    -44t -16t 1t 0t
    126t 13t 1t 0t
    -46t -16t 1t 0t
    -108t -32t 1t 0t
    -76t -31t 1t 0t
    -110t -32t 1t 0t
    -78t -31t 1t 0t
    52t -63t 1t 0t
    116t -61t 1t 0t
    50t -63t 1t 0t
    114t -61t 1t 0t
    116t -126t 1t 0t
    -12t -122t 1t 0t
    114t -126t 1t 0t
    -14t -122t 1t 0t
    -12t 4t 1t 0t
    -12t 13t 1t 0t
    -14t 4t 1t 0t
    -14t 13t 1t 0t
    -22t -8t 1t 0t
    124t 29t 1t 0t
    62t 29t 1t 0t
    -54t -16t 1t 0t
    -38t -15t 1t 0t
    -118t -32t 1t 0t
    -102t -31t 1t 0t
    -70t -29t 1t 0t
    26t -63t 1t 0t
    58t -61t 1t 0t
    122t -57t 1t 0t
    58t -126t 1t 0t
    122t -122t 1t 0t
    -6t -114t 1t 0t
    122t 4t 1t 0t
    -6t 12t 1t 0t
    -6t 29t 1t 0t
    120t 61t 1t 0t
    -66t -98t 1t 0t
    60t 61t 1t 0t
    30t 61t 1t 0t
    -66t 28t 1t 0t
    -66t 61t 1t 0t
    112t 125t 1t 0t
    -68t -66t 1t 0t
    56t 125t 1t 0t
    -98t -66t 1t 0t
    28t 125t 1t 0t
    14t 125t 1t 0t
    -68t 60t 1t 0t
    -68t 125t 1t 0t
    -98t 60t 1t 0t
    -98t 125t 1t 0t
    -72t 124t 1t 0t
    94t -66t 1t 0t
    -100t 124t 1t 0t
    -114t 124t 1t 0t
    94t 60t 1t 0t
    -34t 124t 1t 0t
    92t 124t 1t 0t
    78t 124t 1t 0t
    46t 124t 1t 0t
    -76t -64t 1t 0t
    -78t -64t 1t 0t
    116t -127t 1t 0t
    114t -127t 1t 0t
    -12t 2t 1t 0t
    -14t 2t 1t 0t
    -38t -32t 1t 0t
    -102t -64t 1t 0t
    -70t -63t 1t 0t
    58t -127t 1t 0t
    122t -125t 1t 0t
    122t 2t 1t 0t
    -6t 6t 1t 0t
    -66t 14t 1t 0t
    -68t 30t 1t 0t
    -98t 30t 1t 0t
    -72t 62t 1t 0t
    94t -97t 1t 0t
    -100t 62t 1t 0t
    -114t 62t 1t 0t
    94t 30t 1t 0t
    -34t 62t 1t 0t
    -80t 126t 1t 0t
    92t -65t 1t 0t
    -104t 126t 1t 0t
    78t -65t 1t 0t
    -116t 126t 1t 0t
    -122t 126t 1t 0t
    92t 62t 1t 0t
    -36t 126t 1t 0t
    78t 62t 1t 0t
    -50t 126t 1t 0t
    88t 126t 1t 0t
    46t -65t 1t 0t
    76t 126t 1t 0t
    70t 126t 1t 0t
    46t 62t 1t 0t
    110t 126t 1t 0t
    44t 126t 1t 0t
    38t 126t 1t 0t
    94t 15t 1t 0t
    92t 31t 1t 0t
    78t 31t 1t 0t
    88t 63t 1t 0t
    -82t -97t 1t 0t
    76t 63t 1t 0t
    70t 63t 1t 0t
    46t 31t 1t 0t
    110t 63t 1t 0t
    44t 63t 1t 0t
    38t 63t 1t 0t
  .end array-data
  :L2
  .array-data 4
    -32t -85t 1t 0t
    -8t -43t 1t 0t
    -64t 83t 1t 0t
    -16t -87t 1t 0t
    -4t -44t 1t 0t
    -32t 81t 1t 0t
    -8t -88t 1t 0t
    126t -44t 1t 0t
    -16t 80t 1t 0t
    124t -88t 1t 0t
    120t 80t 1t 0t
    -48t -6t 1t 0t
    -32t 91t 1t 0t
    -8t -83t 1t 0t
    -56t -6t 1t 0t
    -16t 89t 1t 0t
    -4t -84t 1t 0t
    -60t -6t 1t 0t
    -8t 88t 1t 0t
    126t -84t 1t 0t
    -62t -6t 1t 0t
    124t 88t 1t 0t
    -48t -11t 1t 0t
    -20t -6t 1t 0t
    -8t 93t 1t 0t
    -56t -11t 1t 0t
    -26t -6t 1t 0t
    -4t 92t 1t 0t
    -60t -11t 1t 0t
    126t 92t 1t 0t
    -62t -11t 1t 0t
    -48t -21t 1t 0t
    -20t -11t 1t 0t
    -56t -21t 1t 0t
    -26t -11t 1t 0t
    -60t -21t 1t 0t
    -62t -21t 1t 0t
    -48t -41t 1t 0t
    -20t -21t 1t 0t
    -56t -41t 1t 0t
    -26t -21t 1t 0t
    -60t -41t 1t 0t
    -62t -41t 1t 0t
    -48t -81t 1t 0t
    -20t -41t 1t 0t
    -56t -81t 1t 0t
    -26t -41t 1t 0t
    -60t -81t 1t 0t
    -64t 75t 1t 0t
    -16t -91t 1t 0t
    -4t -46t 1t 0t
    -32t 73t 1t 0t
    -8t -92t 1t 0t
    126t -46t 1t 0t
    -16t 72t 1t 0t
    124t -92t 1t 0t
    120t 72t 1t 0t
    62t -92t 1t 0t
    60t 72t 1t 0t
    104t -6t 1t 0t
    -16t 77t 1t 0t
    -4t -90t 1t 0t
    100t -6t 1t 0t
    -8t 76t 1t 0t
    126t -90t 1t 0t
    98t -6t 1t 0t
    124t 76t 1t 0t
    62t 76t 1t 0t
    -24t -12t 1t 0t
    118t -6t 1t 0t
    -4t 78t 1t 0t
    -28t -12t 1t 0t
    126t 78t 1t 0t
    -30t -12t 1t 0t
    -24t -23t 1t 0t
    -10t -12t 1t 0t
    -28t -23t 1t 0t
    -30t -23t 1t 0t
    -24t -45t 1t 0t
    -10t -23t 1t 0t
    -28t -45t 1t 0t
    -30t -45t 1t 0t
    -24t -89t 1t 0t
    -10t -45t 1t 0t
    -28t -89t 1t 0t
    -30t -89t 1t 0t
    -32t 69t 1t 0t
    -8t -94t 1t 0t
    126t -47t 1t 0t
    -16t 68t 1t 0t
    124t -94t 1t 0t
    120t 68t 1t 0t
    62t -94t 1t 0t
    60t 68t 1t 0t
    30t 68t 1t 0t
    52t -6t 1t 0t
    -8t 70t 1t 0t
    126t -93t 1t 0t
    50t -6t 1t 0t
    124t 70t 1t 0t
    62t 70t 1t 0t
    116t -12t 1t 0t
    126t 71t 1t 0t
    114t -12t 1t 0t
    -12t -24t 1t 0t
    -14t -24t 1t 0t
    -12t -47t 1t 0t
    -14t -47t 1t 0t
    -12t -93t 1t 0t
    -14t -93t 1t 0t
    -16t 66t 1t 0t
    124t -95t 1t 0t
    120t 66t 1t 0t
    62t -95t 1t 0t
    60t 66t 1t 0t
    30t 66t 1t 0t
    26t -6t 1t 0t
    124t 67t 1t 0t
    62t 67t 1t 0t
    58t -12t 1t 0t
    122t -24t 1t 0t
    -6t -48t 1t 0t
    120t 65t 1t 0t
    -66t -96t 1t 0t
    60t 65t 1t 0t
    30t 65t 1t 0t
    -66t 65t 1t 0t
    -68t 64t 1t 0t
    -98t 64t 1t 0t
    -64t 43t 1t 0t
    -16t -107t 1t 0t
    -4t -54t 1t 0t
    -32t 41t 1t 0t
    -8t -108t 1t 0t
    126t -54t 1t 0t
    -16t 40t 1t 0t
    124t -108t 1t 0t
    120t 40t 1t 0t
    62t -108t 1t 0t
    60t 40t 1t 0t
    104t -7t 1t 0t
    -16t 45t 1t 0t
    -4t -106t 1t 0t
    100t -7t 1t 0t
    -8t 44t 1t 0t
    126t -106t 1t 0t
    98t -7t 1t 0t
    124t 44t 1t 0t
    62t 44t 1t 0t
    -24t -14t 1t 0t
    118t -7t 1t 0t
    -4t 46t 1t 0t
    -28t -14t 1t 0t
    126t 46t 1t 0t
    -30t -14t 1t 0t
    -24t -27t 1t 0t
    -10t -14t 1t 0t
    -28t -27t 1t 0t
    -30t -27t 1t 0t
    -24t -53t 1t 0t
    -10t -27t 1t 0t
    -28t -53t 1t 0t
    -30t -53t 1t 0t
    -24t -105t 1t 0t
    -10t -53t 1t 0t
    -28t -105t 1t 0t
    -30t -105t 1t 0t
    -32t -75t 1t 0t
    -8t -38t 1t 0t
    126t -19t 1t 0t
    -64t 105t 1t 0t
    -16t -76t 1t 0t
    124t -38t 1t 0t
    -32t 104t 1t 0t
    120t -76t 1t 0t
    62t -38t 1t 0t
    112t 104t 1t 0t
    60t -76t 1t 0t
    56t 104t 1t 0t
    30t -76t 1t 0t
    28t 104t 1t 0t
    -32t 37t 1t 0t
    -8t -110t 1t 0t
    126t -55t 1t 0t
    -32t 109t 1t 0t
    -16t 36t 1t 0t
    124t -110t 1t 0t
    -16t 108t 1t 0t
    124t -74t 1t 0t
    62t -110t 1t 0t
    120t 108t 1t 0t
    60t 36t 1t 0t
    60t 108t 1t 0t
    30t 36t 1t 0t
    30t 108t 1t 0t
    52t -7t 1t 0t
    -8t 38t 1t 0t
    126t -109t 1t 0t
    116t -5t 1t 0t
    50t -7t 1t 0t
    -8t 110t 1t 0t
    124t 38t 1t 0t
    114t -5t 1t 0t
    124t 110t 1t 0t
    62t 38t 1t 0t
    62t 110t 1t 0t
    116t -14t 1t 0t
    126t 39t 1t 0t
    -12t -10t 1t 0t
    114t -14t 1t 0t
    126t 111t 1t 0t
    -14t -10t 1t 0t
    -12t -28t 1t 0t
    -12t -19t 1t 0t
    -14t -28t 1t 0t
    -14t -19t 1t 0t
    -12t -55t 1t 0t
    -12t -37t 1t 0t
    -14t -55t 1t 0t
    -14t -37t 1t 0t
    -12t -109t 1t 0t
    -14t -109t 1t 0t
    -64t 101t 1t 0t
    -16t -78t 1t 0t
    124t -39t 1t 0t
    -32t 100t 1t 0t
    120t -78t 1t 0t
    62t -39t 1t 0t
    112t 100t 1t 0t
    60t -78t 1t 0t
    56t 100t 1t 0t
    30t -78t 1t 0t
    28t 100t 1t 0t
    14t 100t 1t 0t
    -16t 34t 1t 0t
    124t -111t 1t 0t
    -16t 102t 1t 0t
    120t 34t 1t 0t
    62t -111t 1t 0t
    120t 102t 1t 0t
    62t -77t 1t 0t
    60t 102t 1t 0t
    30t 34t 1t 0t
    30t 102t 1t 0t
    26t -7t 1t 0t
    124t 35t 1t 0t
    58t -5t 1t 0t
    124t 103t 1t 0t
    62t 35t 1t 0t
    62t 103t 1t 0t
    58t -14t 1t 0t
    122t -10t 1t 0t
    122t -28t 1t 0t
    -6t -20t 1t 0t
    -6t -56t 1t 0t
    -6t -39t 1t 0t
    -6t -111t 1t 0t
    -32t 98t 1t 0t
    120t -79t 1t 0t
    -66t -40t 1t 0t
    112t 98t 1t 0t
    60t -79t 1t 0t
    56t 98t 1t 0t
    30t -79t 1t 0t
    28t 98t 1t 0t
    14t 98t 1t 0t
    120t 33t 1t 0t
    -66t -112t 1t 0t
    120t 99t 1t 0t
    60t 33t 1t 0t
    60t 99t 1t 0t
    30t 33t 1t 0t
    30t 99t 1t 0t
    -66t 33t 1t 0t
    -66t 99t 1t 0t
    112t 97t 1t 0t
    -68t -80t 1t 0t
    56t 97t 1t 0t
    -98t -80t 1t 0t
    28t 97t 1t 0t
    14t 97t 1t 0t
    -68t 32t 1t 0t
    -68t 97t 1t 0t
    -98t 32t 1t 0t
    -98t 97t 1t 0t
    -72t 96t 1t 0t
    94t -80t 1t 0t
    -100t 96t 1t 0t
    -114t 96t 1t 0t
    94t 32t 1t 0t
    -34t 96t 1t 0t
    92t 96t 1t 0t
    78t 96t 1t 0t
    -32t 21t 1t 0t
    -8t -118t 1t 0t
    126t -59t 1t 0t
    -16t 20t 1t 0t
    124t -118t 1t 0t
    120t 20t 1t 0t
    62t -118t 1t 0t
    60t 20t 1t 0t
    30t 20t 1t 0t
    -76t -8t 1t 0t
    -8t 22t 1t 0t
    126t -117t 1t 0t
    -78t -8t 1t 0t
    124t 22t 1t 0t
    62t 22t 1t 0t
    116t -15t 1t 0t
    126t 23t 1t 0t
    114t -15t 1t 0t
    -12t -30t 1t 0t
    -14t -30t 1t 0t
    -12t -59t 1t 0t
    -14t -59t 1t 0t
    -12t -117t 1t 0t
    -14t -117t 1t 0t
    -64t 53t 1t 0t
    -16t -102t 1t 0t
    124t -51t 1t 0t
    -32t 52t 1t 0t
    120t -102t 1t 0t
    62t -51t 1t 0t
    112t 52t 1t 0t
    60t -102t 1t 0t
    56t 52t 1t 0t
    30t -102t 1t 0t
    28t 52t 1t 0t
    14t 52t 1t 0t
    -16t 18t 1t 0t
    124t -119t 1t 0t
    -16t 54t 1t 0t
    120t 18t 1t 0t
    62t -119t 1t 0t
    120t 54t 1t 0t
    62t -101t 1t 0t
    60t 54t 1t 0t
    30t 18t 1t 0t
    30t 54t 1t 0t
    -102t -8t 1t 0t
    124t 19t 1t 0t
    -70t -7t 1t 0t
    124t 55t 1t 0t
    62t 19t 1t 0t
    62t 55t 1t 0t
    58t -15t 1t 0t
    122t -13t 1t 0t
    122t -30t 1t 0t
    -6t -26t 1t 0t
    -6t -60t 1t 0t
    -6t -51t 1t 0t
    -6t -119t 1t 0t
    -32t -70t 1t 0t
    120t -35t 1t 0t
    -66t -18t 1t 0t
    -64t 116t 1t 0t
    112t -70t 1t 0t
    60t -35t 1t 0t
    96t 116t 1t 0t
    56t -70t 1t 0t
    30t -35t 1t 0t
    48t 116t 1t 0t
    28t -70t 1t 0t
    24t 116t 1t 0t
    14t -70t 1t 0t
    12t 116t 1t 0t
    -32t 50t 1t 0t
    120t -103t 1t 0t
    -66t -52t 1t 0t
    -32t 118t 1t 0t
    112t 50t 1t 0t
    60t -103t 1t 0t
    112t 118t 1t 0t
    60t -69t 1t 0t
    30t -103t 1t 0t
    56t 118t 1t 0t
    28t 50t 1t 0t
    28t 118t 1t 0t
    14t 50t 1t 0t
    14t 118t 1t 0t
    120t 17t 1t 0t
    -66t -120t 1t 0t
    120t 51t 1t 0t
    60t 17t 1t 0t
    120t 119t 1t 0t
    60t 51t 1t 0t
    30t 17t 1t 0t
    60t 119t 1t 0t
    30t 51t 1t 0t
    30t 119t 1t 0t
    -66t 17t 1t 0t
    -66t 51t 1t 0t
    -66t 119t 1t 0t
    -64t 114t 1t 0t
    112t -71t 1t 0t
    -68t -36t 1t 0t
    96t 114t 1t 0t
    56t -71t 1t 0t
    -98t -36t 1t 0t
    48t 114t 1t 0t
    28t -71t 1t 0t
    24t 114t 1t 0t
    14t -71t 1t 0t
    12t 114t 1t 0t
    6t 114t 1t 0t
    112t 49t 1t 0t
    -68t -104t 1t 0t
    112t 115t 1t 0t
    56t 49t 1t 0t
    -98t -104t 1t 0t
    56t 115t 1t 0t
    -98t -71t 1t 0t
    28t 115t 1t 0t
    14t 49t 1t 0t
    14t 115t 1t 0t
    -68t 16t 1t 0t
    -68t 49t 1t 0t
    -98t 16t 1t 0t
    -68t 115t 1t 0t
    -98t 49t 1t 0t
    -98t 115t 1t 0t
    96t 113t 1t 0t
    -72t -72t 1t 0t
    94t -36t 1t 0t
    48t 113t 1t 0t
    -100t -72t 1t 0t
    24t 113t 1t 0t
    -114t -72t 1t 0t
    12t 113t 1t 0t
    6t 113t 1t 0t
    -72t 48t 1t 0t
    94t -104t 1t 0t
    -72t 113t 1t 0t
    -100t 48t 1t 0t
    -100t 113t 1t 0t
    -114t 48t 1t 0t
    -114t 113t 1t 0t
    94t 16t 1t 0t
    -34t 48t 1t 0t
    -34t 113t 1t 0t
    -80t 112t 1t 0t
    92t -72t 1t 0t
    -104t 112t 1t 0t
    78t -72t 1t 0t
    -116t 112t 1t 0t
    -122t 112t 1t 0t
    92t 48t 1t 0t
    -36t 112t 1t 0t
    78t 48t 1t 0t
    -50t 112t 1t 0t
    88t 112t 1t 0t
    46t -72t 1t 0t
    76t 112t 1t 0t
    70t 112t 1t 0t
    46t 48t 1t 0t
    110t 112t 1t 0t
    44t 112t 1t 0t
    38t 112t 1t 0t
    -16t 10t 1t 0t
    124t -123t 1t 0t
    120t 10t 1t 0t
    62t -123t 1t 0t
    60t 10t 1t 0t
    30t 10t 1t 0t
    124t 11t 1t 0t
    62t 11t 1t 0t
    -70t -16t 1t 0t
    122t -31t 1t 0t
    -6t -62t 1t 0t
    -6t -123t 1t 0t
    -32t 26t 1t 0t
    120t -115t 1t 0t
    -66t -58t 1t 0t
    112t 26t 1t 0t
    60t -115t 1t 0t
    56t 26t 1t 0t
    30t -115t 1t 0t
    28t 26t 1t 0t
    14t 26t 1t 0t
    120t 9t 1t 0t
    -66t -124t 1t 0t
    120t 27t 1t 0t
    60t 9t 1t 0t
    60t 27t 1t 0t
    30t 9t 1t 0t
    30t 27t 1t 0t
    -66t 9t 1t 0t
    -66t 27t 1t 0t
    -64t 58t 1t 0t
    112t -99t 1t 0t
    -68t -50t 1t 0t
    96t 58t 1t 0t
    56t -99t 1t 0t
    -98t -50t 1t 0t
    48t 58t 1t 0t
    28t -99t 1t 0t
    24t 58t 1t 0t
    14t -99t 1t 0t
    12t 58t 1t 0t
    6t 58t 1t 0t
    112t 25t 1t 0t
    -68t -116t 1t 0t
    112t 59t 1t 0t
    56t 25t 1t 0t
    -98t -116t 1t 0t
    56t 59t 1t 0t
    28t 25t 1t 0t
    28t 59t 1t 0t
    14t 25t 1t 0t
    14t 59t 1t 0t
    -68t 8t 1t 0t
    -68t 25t 1t 0t
    -98t 8t 1t 0t
    -68t 59t 1t 0t
    -98t 25t 1t 0t
    -98t 59t 1t 0t
    96t -67t 1t 0t
    -72t -34t 1t 0t
    94t -17t 1t 0t
    64t 122t 1t 0t
    48t -67t 1t 0t
    -100t -34t 1t 0t
    32t 122t 1t 0t
    24t -67t 1t 0t
    -114t -34t 1t 0t
    16t 122t 1t 0t
    12t -67t 1t 0t
    8t 122t 1t 0t
    6t -67t 1t 0t
    4t 122t 1t 0t
    96t 57t 1t 0t
    -72t -100t 1t 0t
    94t -50t 1t 0t
    96t 123t 1t 0t
    48t 57t 1t 0t
    -100t -100t 1t 0t
    48t 123t 1t 0t
    -100t -67t 1t 0t
    -114t -100t 1t 0t
    24t 123t 1t 0t
    12t 57t 1t 0t
    12t 123t 1t 0t
    6t 57t 1t 0t
    6t 123t 1t 0t
    -72t 24t 1t 0t
    94t -116t 1t 0t
    -72t 57t 1t 0t
    -100t 24t 1t 0t
    -72t 123t 1t 0t
    -100t 57t 1t 0t
    -114t 24t 1t 0t
    -100t 123t 1t 0t
    -114t 57t 1t 0t
    -114t 123t 1t 0t
    94t 8t 1t 0t
    -34t 24t 1t 0t
    -34t 57t 1t 0t
    -34t 123t 1t 0t
    64t 121t 1t 0t
    -80t -68t 1t 0t
    92t -34t 1t 0t
    32t 121t 1t 0t
    -104t -68t 1t 0t
    78t -34t 1t 0t
    16t 121t 1t 0t
    -116t -68t 1t 0t
    8t 121t 1t 0t
    -122t -68t 1t 0t
    4t 121t 1t 0t
    2t 121t 1t 0t
    -80t 56t 1t 0t
    92t -100t 1t 0t
    -80t 121t 1t 0t
    -104t 56t 1t 0t
    78t -100t 1t 0t
    -104t 121t 1t 0t
    -50t -68t 1t 0t
    -116t 121t 1t 0t
    -122t 56t 1t 0t
    -122t 121t 1t 0t
    92t 24t 1t 0t
    -36t 56t 1t 0t
    78t 24t 1t 0t
    -36t 121t 1t 0t
    -50t 56t 1t 0t
    -50t 121t 1t 0t
    -96t 120t 1t 0t
    88t -68t 1t 0t
    46t -34t 1t 0t
    -112t 120t 1t 0t
    76t -68t 1t 0t
    -120t 120t 1t 0t
    70t -68t 1t 0t
    -124t 120t 1t 0t
    -126t 120t 1t 0t
    88t 56t 1t 0t
    46t -100t 1t 0t
    -40t 120t 1t 0t
    76t 56t 1t 0t
    -52t 120t 1t 0t
    70t 56t 1t 0t
    -58t 120t 1t 0t
    46t 24t 1t 0t
    110t 56t 1t 0t
    -18t 120t 1t 0t
    80t 120t 1t 0t
    44t -68t 1t 0t
    72t 120t 1t 0t
    38t -68t 1t 0t
    68t 120t 1t 0t
    66t 120t 1t 0t
    44t 56t 1t 0t
    108t 120t 1t 0t
    38t 56t 1t 0t
    102t 120t 1t 0t
    40t 120t 1t 0t
    22t -68t 1t 0t
    36t 120t 1t 0t
    34t 120t 1t 0t
    22t 56t 1t 0t
    54t 120t 1t 0t
    120t 5t 1t 0t
    -66t -126t 1t 0t
    60t 5t 1t 0t
    30t 5t 1t 0t
    -66t 5t 1t 0t
    112t 13t 1t 0t
    -68t -122t 1t 0t
    56t 13t 1t 0t
    -98t -122t 1t 0t
    28t 13t 1t 0t
    14t 13t 1t 0t
    -68t 4t 1t 0t
    -68t 13t 1t 0t
    -98t 4t 1t 0t
    -98t 13t 1t 0t
    96t 29t 1t 0t
    -72t -114t 1t 0t
    94t -57t 1t 0t
    48t 29t 1t 0t
    -100t -114t 1t 0t
    24t 29t 1t 0t
    -114t -114t 1t 0t
    12t 29t 1t 0t
    6t 29t 1t 0t
    -72t 12t 1t 0t
    94t -122t 1t 0t
    -72t 29t 1t 0t
    -100t 12t 1t 0t
    -100t 29t 1t 0t
    -114t 12t 1t 0t
    -114t 29t 1t 0t
    94t 4t 1t 0t
    -34t 12t 1t 0t
    -34t 29t 1t 0t
    64t 61t 1t 0t
    -80t -98t 1t 0t
    92t -49t 1t 0t
    32t 61t 1t 0t
    -104t -98t 1t 0t
    78t -49t 1t 0t
    16t 61t 1t 0t
    -116t -98t 1t 0t
    8t 61t 1t 0t
    -122t -98t 1t 0t
    4t 61t 1t 0t
    2t 61t 1t 0t
    -80t 28t 1t 0t
    92t -114t 1t 0t
    -80t 61t 1t 0t
    -104t 28t 1t 0t
    78t -114t 1t 0t
    -104t 61t 1t 0t
    -50t -98t 1t 0t
    -116t 61t 1t 0t
    -122t 28t 1t 0t
    -122t 61t 1t 0t
    92t 12t 1t 0t
    -36t 28t 1t 0t
    78t 12t 1t 0t
    -36t 61t 1t 0t
    -50t 28t 1t 0t
    -50t 61t 1t 0t
    -96t -66t 1t 0t
    88t -33t 1t 0t
    -82t -17t 1t 0t
    -112t -66t 1t 0t
    76t -33t 1t 0t
    -120t -66t 1t 0t
    70t -33t 1t 0t
    -124t -66t 1t 0t
    -126t -66t 1t 0t
    -96t 60t 1t 0t
    88t -98t 1t 0t
    46t -49t 1t 0t
    -96t 125t 1t 0t
    -112t 60t 1t 0t
    76t -98t 1t 0t
    -112t 125t 1t 0t
    -52t -66t 1t 0t
    70t -98t 1t 0t
    -120t 125t 1t 0t
    -124t 60t 1t 0t
    -124t 125t 1t 0t
    -126t 60t 1t 0t
    -126t 125t 1t 0t
    88t 28t 1t 0t
    46t -114t 1t 0t
    -40t 60t 1t 0t
    76t 28t 1t 0t
    -40t 125t 1t 0t
    -52t 60t 1t 0t
    70t 28t 1t 0t
    -52t 125t 1t 0t
    -58t 60t 1t 0t
    -58t 125t 1t 0t
    46t 12t 1t 0t
    110t 28t 1t 0t
    -18t 60t 1t 0t
    -18t 125t 1t 0t
    80t -66t 1t 0t
    44t -33t 1t 0t
    72t -66t 1t 0t
    38t -33t 1t 0t
    68t -66t 1t 0t
    66t -66t 1t 0t
    80t 60t 1t 0t
    44t -98t 1t 0t
    -48t 124t 1t 0t
    72t 60t 1t 0t
    38t -98t 1t 0t
    -56t 124t 1t 0t
    102t -66t 1t 0t
    -60t 124t 1t 0t
    66t 60t 1t 0t
    -62t 124t 1t 0t
    44t 28t 1t 0t
    108t 60t 1t 0t
    38t 28t 1t 0t
    -20t 124t 1t 0t
    102t 60t 1t 0t
    -26t 124t 1t 0t
    40t -66t 1t 0t
    22t -33t 1t 0t
    36t -66t 1t 0t
    34t -66t 1t 0t
    40t 60t 1t 0t
    22t -98t 1t 0t
    104t 124t 1t 0t
    36t 60t 1t 0t
    100t 124t 1t 0t
    34t 60t 1t 0t
    98t 124t 1t 0t
    22t 28t 1t 0t
    54t 60t 1t 0t
    118t 124t 1t 0t
    20t -66t 1t 0t
    18t -66t 1t 0t
    20t 60t 1t 0t
    52t 124t 1t 0t
    18t 60t 1t 0t
    50t 124t 1t 0t
    -68t 2t 1t 0t
    -98t 2t 1t 0t
    -72t 6t 1t 0t
    94t -125t 1t 0t
    -100t 6t 1t 0t
    -114t 6t 1t 0t
    94t 2t 1t 0t
    -34t 6t 1t 0t
    -80t 14t 1t 0t
    92t -121t 1t 0t
    -104t 14t 1t 0t
    78t -121t 1t 0t
    -116t 14t 1t 0t
    -122t 14t 1t 0t
    92t 6t 1t 0t
    -36t 14t 1t 0t
    78t 6t 1t 0t
    -50t 14t 1t 0t
    -96t 30t 1t 0t
    88t -113t 1t 0t
    -82t -57t 1t 0t
    -112t 30t 1t 0t
    76t -113t 1t 0t
    -120t 30t 1t 0t
    70t -113t 1t 0t
    -124t 30t 1t 0t
    -126t 30t 1t 0t
    88t 14t 1t 0t
    46t -121t 1t 0t
    -40t 30t 1t 0t
    110t -113t 1t 0t
    -52t 30t 1t 0t
    70t 14t 1t 0t
    -58t 30t 1t 0t
    46t 6t 1t 0t
    110t 14t 1t 0t
    -18t 30t 1t 0t
    80t -97t 1t 0t
    -84t -49t 1t 0t
    72t -97t 1t 0t
    -90t -49t 1t 0t
    68t -97t 1t 0t
    66t -97t 1t 0t
    80t 30t 1t 0t
    44t -113t 1t 0t
    -48t 62t 1t 0t
    108t -97t 1t 0t
    38t -113t 1t 0t
    -56t 62t 1t 0t
    68t 30t 1t 0t
    -60t 62t 1t 0t
    66t 30t 1t 0t
    -62t 62t 1t 0t
    44t 14t 1t 0t
    108t 30t 1t 0t
    38t 14t 1t 0t
    -20t 62t 1t 0t
    102t 30t 1t 0t
    -26t 62t 1t 0t
    -88t -33t 1t 0t
    -42t -17t 1t 0t
    -92t -33t 1t 0t
    -94t -33t 1t 0t
    40t -97t 1t 0t
    -106t -49t 1t 0t
    104t -65t 1t 0t
    36t -97t 1t 0t
    100t -65t 1t 0t
    34t -97t 1t 0t
    98t -65t 1t 0t
    40t 30t 1t 0t
    22t -113t 1t 0t
    104t 62t 1t 0t
    36t 30t 1t 0t
    -24t 126t 1t 0t
    100t 62t 1t 0t
    34t 30t 1t 0t
    -28t 126t 1t 0t
    98t 62t 1t 0t
    -30t 126t 1t 0t
    22t 14t 1t 0t
    54t 30t 1t 0t
    118t 62t 1t 0t
    -10t 126t 1t 0t
    -108t -33t 1t 0t
    -110t -33t 1t 0t
    20t -97t 1t 0t
    52t -65t 1t 0t
    18t -97t 1t 0t
    50t -65t 1t 0t
    20t 30t 1t 0t
    52t 62t 1t 0t
    18t 30t 1t 0t
    116t 126t 1t 0t
    50t 62t 1t 0t
    114t 126t 1t 0t
    -118t -33t 1t 0t
    10t -97t 1t 0t
    26t -65t 1t 0t
    10t 30t 1t 0t
    26t 62t 1t 0t
    58t 126t 1t 0t
    92t 3t 1t 0t
    78t 3t 1t 0t
    88t 7t 1t 0t
    -82t -125t 1t 0t
    76t 7t 1t 0t
    70t 7t 1t 0t
    46t 3t 1t 0t
    110t 7t 1t 0t
    80t 15t 1t 0t
    -84t -121t 1t 0t
    72t 15t 1t 0t
    -90t -121t 1t 0t
    68t 15t 1t 0t
    66t 15t 1t 0t
    44t 7t 1t 0t
    108t 15t 1t 0t
    38t 7t 1t 0t
    102t 15t 1t 0t
    -88t -113t 1t 0t
    -42t -57t 1t 0t
    -92t -113t 1t 0t
    -94t -113t 1t 0t
    40t 15t 1t 0t
    -106t -121t 1t 0t
    104t 31t 1t 0t
    -74t -113t 1t 0t
    100t 31t 1t 0t
    34t 15t 1t 0t
    98t 31t 1t 0t
    22t 7t 1t 0t
    54t 15t 1t 0t
    118t 31t 1t 0t
    -44t -49t 1t 0t
    -46t -49t 1t 0t
    -108t -113t 1t 0t
    -76t -97t 1t 0t
    -110t -113t 1t 0t
    -78t -97t 1t 0t
    20t 15t 1t 0t
    52t 31t 1t 0t
    18t 15t 1t 0t
    116t 63t 1t 0t
    50t 31t 1t 0t
    114t 63t 1t 0t
    -54t -49t 1t 0t
    -118t -113t 1t 0t
    -102t -97t 1t 0t
    10t 15t 1t 0t
    26t 31t 1t 0t
    58t 63t 1t 0t
    -84t 3t 1t 0t
    -90t 3t 1t 0t
    -88t 7t 1t 0t
    -42t -125t 1t 0t
    -92t 7t 1t 0t
    -94t 7t 1t 0t
    -106t 3t 1t 0t
    -74t 7t 1t 0t
    -44t -121t 1t 0t
    -46t -121t 1t 0t
    -108t 7t 1t 0t
    -76t 15t 1t 0t
    -110t 7t 1t 0t
    -78t 15t 1t 0t
    -22t -57t 1t 0t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 2
    const/4 v0, 0
  .line 525
    invoke-direct { p0, v0 }, Lcom/google/zxing/pdf417/encoder/PDF417;-><init>(Z)V
    return-void
.end method

.method public constructor <init>(Z)V
  .registers 3
  .line 528
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 529
    iput-boolean p1, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->compact:Z
  .line 530
    sget-object p1, Lcom/google/zxing/pdf417/encoder/Compaction;->AUTO:Lcom/google/zxing/pdf417/encoder/Compaction;
    iput-object p1, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->compaction:Lcom/google/zxing/pdf417/encoder/Compaction;
    const/4 p1, 0
  .line 531
    iput-object p1, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->encoding:Ljava/nio/charset/Charset;
    const/4 p1, 2
  .line 532
    iput p1, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->minCols:I
    const/16 v0, 30
  .line 533
    iput v0, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->maxCols:I
  .line 534
    iput v0, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->maxRows:I
  .line 535
    iput p1, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->minRows:I
    return-void
.end method

.method private static calculateNumberOfRows(III)I
  .registers 5
    add-int/lit8 p0, p0, 1
    add-int/2addr p0, p1
  .line 553
    div-int p1, p0, p2
    add-int/lit8 v0, p1, 1
    mul-int v1, p2, v0
    add-int/2addr p0, p2
    if-lt v1, p0, :L0
    goto :L1
  :L0
    move p1, v0
  :L1
    return p1
.end method

.method private determineDimensions(II)[I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 13
  .line 703
    iget v0, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->minCols:I
    const/4 v1, 0
    const/4 v2, 0
  :L0
    iget v3, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->maxCols:I
    const/4 v4, 0
    const/4 v5, 2
    const/4 v6, 1
    if-gt v0, v3, :L5
  .line 705
    invoke-static { p1, p2, v0 }, Lcom/google/zxing/pdf417/encoder/PDF417;->calculateNumberOfRows(III)I
    move-result v3
  .line 707
    iget v7, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->minRows:I
    if-ge v3, v7, :L1
    goto :L5
  :L1
  .line 711
    iget v7, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->maxRows:I
    if-le v3, v7, :L2
    goto :L4
  :L2
    mul-int/lit8 v7, v0, 17
    add-int/lit8 v7, v7, 69
    int-to-float v7, v7
    const v8, 1052166324
    mul-float/2addr v7, v8
    int-to-float v8, v3
    const/high16 v9, 16384
    mul-float/2addr v8, v9
    div-float/2addr v7, v8
    if-eqz v2, :L3
    const/high16 v8, 16448
    sub-float v9, v7, v8
  .line 718
    invoke-static { v9 }, Ljava/lang/Math;->abs(F)F
    move-result v9
    sub-float v8, v1, v8
    invoke-static { v8 }, Ljava/lang/Math;->abs(F)F
    move-result v8
    cmpl-float v8, v9, v8
    if-lez v8, :L3
    goto :L4
  :L3
  .line 723
    new-array v1, v5, [I
    aput v0, v1, v4
    aput v3, v1, v6
    move-object v2, v1
    move v1, v7
  :L4
    add-int/lit8 v0, v0, 1
    goto :L0
  :L5
    if-nez v2, :L6
  .line 728
    iget v0, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->minCols:I
    invoke-static { p1, p2, v0 }, Lcom/google/zxing/pdf417/encoder/PDF417;->calculateNumberOfRows(III)I
    move-result p1
  .line 729
    iget p2, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->minRows:I
    if-ge p1, p2, :L6
  .line 730
    new-array v2, v5, [I
    iget p1, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->minCols:I
    aput p1, v2, v4
    aput p2, v2, v6
  :L6
    if-eqz v2, :L7
    return-object v2
  :L7
  .line 735
    new-instance p1, Lcom/google/zxing/WriterException;
    const-string p2, "Unable to fit message in columns"
    invoke-direct { p1, p2 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private static encodeChar(IILcom/google/zxing/pdf417/encoder/BarcodeRow;)V
  .registers 10
    add-int/lit8 v0, p1, -1
    const/4 v1, 1
    shl-int v0, v1, v0
    and-int v2, p0, v0
    const/4 v3, 0
    if-eqz v2, :L0
    move v2, v1
    goto :L1
  :L0
    move v2, v3
  :L1
    move v4, v3
    move v5, v4
  :L2
    if-ge v4, p1, :L7
    and-int v6, p0, v0
    if-eqz v6, :L3
    move v6, v1
    goto :L4
  :L3
    move v6, v3
  :L4
    if-ne v2, v6, :L5
    add-int/lit8 v5, v5, 1
    goto :L6
  :L5
  .line 585
    invoke-virtual { p2, v2, v5 }, Lcom/google/zxing/pdf417/encoder/BarcodeRow;->addBar(ZI)V
    move v5, v1
    move v2, v6
  :L6
    shr-int/lit8 v0, v0, 1
    add-int/lit8 v4, v4, 1
    goto :L2
  :L7
  .line 592
    invoke-virtual { p2, v2, v5 }, Lcom/google/zxing/pdf417/encoder/BarcodeRow;->addBar(ZI)V
    return-void
.end method

.method private encodeLowLevel(Ljava/lang/CharSequence;IIILcom/google/zxing/pdf417/encoder/BarcodeMatrix;)V
  .registers 16
    const/4 v0, 0
    move v1, v0
    move v2, v1
  :L0
    if-ge v1, p3, :L9
  .line 603
    rem-int/lit8 v3, v1, 3
  .line 604
    invoke-virtual { p5 }, Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;->startRow()V
    const v4, 130728
  .line 605
    invoke-virtual { p5 }, Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;->getCurrentRow()Lcom/google/zxing/pdf417/encoder/BarcodeRow;
    move-result-object v5
    const/16 v6, 17
    invoke-static { v4, v6, v5 }, Lcom/google/zxing/pdf417/encoder/PDF417;->encodeChar(IILcom/google/zxing/pdf417/encoder/BarcodeRow;)V
    const/4 v4, 1
    if-nez v3, :L2
  .line 610
    div-int/lit8 v5, v1, 3
    mul-int/lit8 v5, v5, 30
    add-int/lit8 v7, p3, -1
    div-int/lit8 v7, v7, 3
    add-int/2addr v7, v5
    add-int/lit8 v8, p2, -1
  :L1
    add-int/2addr v5, v8
    goto :L4
  :L2
    if-ne v3, v4, :L3
  .line 613
    div-int/lit8 v5, v1, 3
    mul-int/lit8 v5, v5, 30
    mul-int/lit8 v7, p4, 3
    add-int/2addr v7, v5
    add-int/lit8 v8, p3, -1
    rem-int/lit8 v9, v8, 3
    add-int/2addr v7, v9
  .line 614
    div-int/lit8 v8, v8, 3
    goto :L1
  :L3
  .line 616
    div-int/lit8 v5, v1, 3
    mul-int/lit8 v5, v5, 30
    add-int/lit8 v7, p2, -1
    add-int/2addr v7, v5
    mul-int/lit8 v8, p4, 3
    add-int/2addr v5, v8
    add-int/lit8 v8, p3, -1
  .line 617
    rem-int/lit8 v8, v8, 3
    goto :L1
  :L4
  .line 620
    sget-object v8, Lcom/google/zxing/pdf417/encoder/PDF417;->CODEWORD_TABLE:[[I
    aget-object v8, v8, v3
    aget v7, v8, v7
  .line 621
    invoke-virtual { p5 }, Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;->getCurrentRow()Lcom/google/zxing/pdf417/encoder/BarcodeRow;
    move-result-object v8
    invoke-static { v7, v6, v8 }, Lcom/google/zxing/pdf417/encoder/PDF417;->encodeChar(IILcom/google/zxing/pdf417/encoder/BarcodeRow;)V
    move v7, v0
  :L5
    if-ge v7, p2, :L6
  .line 624
    sget-object v8, Lcom/google/zxing/pdf417/encoder/PDF417;->CODEWORD_TABLE:[[I
    aget-object v8, v8, v3
    invoke-interface { p1, v2 }, Ljava/lang/CharSequence;->charAt(I)C
    move-result v9
    aget v8, v8, v9
  .line 625
    invoke-virtual { p5 }, Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;->getCurrentRow()Lcom/google/zxing/pdf417/encoder/BarcodeRow;
    move-result-object v9
    invoke-static { v8, v6, v9 }, Lcom/google/zxing/pdf417/encoder/PDF417;->encodeChar(IILcom/google/zxing/pdf417/encoder/BarcodeRow;)V
    add-int/lit8 v2, v2, 1
    add-int/lit8 v7, v7, 1
    goto :L5
  :L6
  .line 629
    iget-boolean v7, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->compact:Z
    const v8, 260649
    if-eqz v7, :L7
  .line 630
    invoke-virtual { p5 }, Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;->getCurrentRow()Lcom/google/zxing/pdf417/encoder/BarcodeRow;
    move-result-object v3
    invoke-static { v8, v4, v3 }, Lcom/google/zxing/pdf417/encoder/PDF417;->encodeChar(IILcom/google/zxing/pdf417/encoder/BarcodeRow;)V
    goto :L8
  :L7
  .line 632
    sget-object v4, Lcom/google/zxing/pdf417/encoder/PDF417;->CODEWORD_TABLE:[[I
    aget-object v3, v4, v3
    aget v3, v3, v5
  .line 633
    invoke-virtual { p5 }, Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;->getCurrentRow()Lcom/google/zxing/pdf417/encoder/BarcodeRow;
    move-result-object v4
    invoke-static { v3, v6, v4 }, Lcom/google/zxing/pdf417/encoder/PDF417;->encodeChar(IILcom/google/zxing/pdf417/encoder/BarcodeRow;)V
    const/16 v3, 18
  .line 635
    invoke-virtual { p5 }, Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;->getCurrentRow()Lcom/google/zxing/pdf417/encoder/BarcodeRow;
    move-result-object v4
    invoke-static { v8, v3, v4 }, Lcom/google/zxing/pdf417/encoder/PDF417;->encodeChar(IILcom/google/zxing/pdf417/encoder/BarcodeRow;)V
  :L8
    add-int/lit8 v1, v1, 1
    goto/16 :L0
  :L9
    return-void
.end method

.method private static getNumberOfPadCodewords(IIII)I
  .registers 4
    mul-int/2addr p2, p3
    sub-int/2addr p2, p1
    add-int/lit8 p1, p0, 1
    if-le p2, p1, :L0
    sub-int/2addr p2, p0
    add-int/lit8 p2, p2, -1
    goto :L1
  :L0
    const/4 p2, 0
  :L1
    return p2
.end method

.method public generateBarcodeLogic(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 646
    invoke-virtual { p0, p1, p2, v0 }, Lcom/google/zxing/pdf417/encoder/PDF417;->generateBarcodeLogic(Ljava/lang/String;IZ)V
    return-void
.end method

.method public generateBarcodeLogic(Ljava/lang/String;IZ)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 14
  .line 658
    invoke-static { p2 }, Lcom/google/zxing/pdf417/encoder/PDF417ErrorCorrection;->getErrorCorrectionCodewordCount(I)I
    move-result v0
  .line 659
    iget-object v1, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->compaction:Lcom/google/zxing/pdf417/encoder/Compaction;
    iget-object v2, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->encoding:Ljava/nio/charset/Charset;
    invoke-static { p1, v1, v2, p3 }, Lcom/google/zxing/pdf417/encoder/PDF417HighLevelEncoder;->encodeHighLevel(Ljava/lang/String;Lcom/google/zxing/pdf417/encoder/Compaction;Ljava/nio/charset/Charset;Z)Ljava/lang/String;
    move-result-object p3
  .line 660
    invoke-virtual { p3 }, Ljava/lang/String;->length()I
    move-result v1
  .line 662
    invoke-direct { p0, v1, v0 }, Lcom/google/zxing/pdf417/encoder/PDF417;->determineDimensions(II)[I
    move-result-object v2
    const/4 v3, 0
  .line 664
    aget v6, v2, v3
    const/4 v4, 1
  .line 665
    aget v7, v2, v4
  .line 667
    invoke-static { v1, v0, v6, v7 }, Lcom/google/zxing/pdf417/encoder/PDF417;->getNumberOfPadCodewords(IIII)I
    move-result v2
    add-int/2addr v0, v1
    add-int/2addr v0, v4
    const/16 v5, 929
    if-gt v0, v5, :L2
    add-int/2addr v1, v2
    add-int/2addr v1, v4
  .line 675
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
    int-to-char v0, v1
  .line 676
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 677
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L0
    if-ge v3, v2, :L1
    const/16 p3, 900
  .line 679
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    add-int/lit8 v3, v3, 1
    goto :L0
  :L1
  .line 681
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 684
    invoke-static { p1, p2 }, Lcom/google/zxing/pdf417/encoder/PDF417ErrorCorrection;->generateErrorCorrection(Ljava/lang/CharSequence;I)Ljava/lang/String;
    move-result-object p3
  .line 687
    new-instance v0, Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;
    invoke-direct { v0, v7, v6 }, Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;-><init>(II)V
    iput-object v0, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->barcodeMatrix:Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;
  .line 688
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    iget-object v9, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->barcodeMatrix:Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;
    move-object v4, p0
    move v8, p2
    invoke-direct/range { v4 .. v9 }, Lcom/google/zxing/pdf417/encoder/PDF417;->encodeLowLevel(Ljava/lang/CharSequence;IIILcom/google/zxing/pdf417/encoder/BarcodeMatrix;)V
    return-void
  :L2
  .line 671
    new-instance p2, Lcom/google/zxing/WriterException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string v0, "Encoded message contains too many code words, message too big ("
    invoke-direct { p3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 672
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result p1
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p3, " bytes)"
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public getBarcodeMatrix()Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;
  .registers 2
  .line 539
    iget-object v0, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->barcodeMatrix:Lcom/google/zxing/pdf417/encoder/BarcodeMatrix;
    return-object v0
.end method

.method public setCompact(Z)V
  .registers 2
  .line 767
    iput-boolean p1, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->compact:Z
    return-void
.end method

.method public setCompaction(Lcom/google/zxing/pdf417/encoder/Compaction;)V
  .registers 2
  .line 760
    iput-object p1, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->compaction:Lcom/google/zxing/pdf417/encoder/Compaction;
    return-void
.end method

.method public setDimensions(IIII)V
  .registers 5
  .line 750
    iput p1, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->maxCols:I
  .line 751
    iput p2, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->minCols:I
  .line 752
    iput p3, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->maxRows:I
  .line 753
    iput p4, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->minRows:I
    return-void
.end method

.method public setEncoding(Ljava/nio/charset/Charset;)V
  .registers 2
  .line 774
    iput-object p1, p0, Lcom/google/zxing/pdf417/encoder/PDF417;->encoding:Ljava/nio/charset/Charset;
    return-void
.end method
