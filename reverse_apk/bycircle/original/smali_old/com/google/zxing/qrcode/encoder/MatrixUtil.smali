.class final Lcom/google/zxing/qrcode/encoder/MatrixUtil;
.super Ljava/lang/Object;
.source "MatrixUtil.java"

.field private final static POSITION_ADJUSTMENT_PATTERN:[[I

.field private final static POSITION_ADJUSTMENT_PATTERN_COORDINATE_TABLE:[[I

.field private final static POSITION_DETECTION_PATTERN:[[I

.field private final static TYPE_INFO_COORDINATES:[[I

.field private final static TYPE_INFO_MASK_PATTERN:I = 21522

.field private final static TYPE_INFO_POLY:I = 1335

.field private final static VERSION_INFO_POLY:I = 7973

.method static constructor <clinit>()V
  .registers 44
    const/4 v0, 7
  .line 30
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
    filled-new-array/range { v1 .. v7 }, [[I
    move-result-object v1
    sput-object v1, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->POSITION_DETECTION_PATTERN:[[I
    const/4 v1, 1
  .line 40
    filled-new-array { v1, v1, v1, v1, v1 }, [I
    move-result-object v2
    const/4 v3, 0
    filled-new-array { v1, v3, v3, v3, v1 }, [I
    move-result-object v4
    filled-new-array { v1, v3, v1, v3, v1 }, [I
    move-result-object v5
    filled-new-array { v1, v3, v3, v3, v1 }, [I
    move-result-object v6
    filled-new-array { v1, v1, v1, v1, v1 }, [I
    move-result-object v7
    filled-new-array { v2, v4, v5, v6, v7 }, [[I
    move-result-object v2
    sput-object v2, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->POSITION_ADJUSTMENT_PATTERN:[[I
  .line 49
    new-array v2, v0, [I
    move-object v4, v2
    fill-array-data v2, :L7
    new-array v2, v0, [I
    move-object v5, v2
    fill-array-data v2, :L8
    new-array v2, v0, [I
    move-object v6, v2
    fill-array-data v2, :L9
    new-array v2, v0, [I
    move-object v7, v2
    fill-array-data v2, :L10
    new-array v2, v0, [I
    move-object v8, v2
    fill-array-data v2, :L11
    new-array v2, v0, [I
    move-object v9, v2
    fill-array-data v2, :L12
    new-array v2, v0, [I
    move-object v10, v2
    fill-array-data v2, :L13
    new-array v2, v0, [I
    move-object v11, v2
    fill-array-data v2, :L14
    new-array v2, v0, [I
    move-object v12, v2
    fill-array-data v2, :L15
    new-array v2, v0, [I
    move-object v13, v2
    fill-array-data v2, :L16
    new-array v2, v0, [I
    move-object v14, v2
    fill-array-data v2, :L17
    new-array v2, v0, [I
    move-object v15, v2
    fill-array-data v2, :L18
    new-array v2, v0, [I
    move-object/from16 v16, v2
    fill-array-data v2, :L19
    new-array v2, v0, [I
    move-object/from16 v17, v2
    fill-array-data v2, :L20
    new-array v2, v0, [I
    move-object/from16 v18, v2
    fill-array-data v2, :L21
    new-array v2, v0, [I
    move-object/from16 v19, v2
    fill-array-data v2, :L22
    new-array v2, v0, [I
    move-object/from16 v20, v2
    fill-array-data v2, :L23
    new-array v2, v0, [I
    move-object/from16 v21, v2
    fill-array-data v2, :L24
    new-array v2, v0, [I
    move-object/from16 v22, v2
    fill-array-data v2, :L25
    new-array v2, v0, [I
    move-object/from16 v23, v2
    fill-array-data v2, :L26
    new-array v2, v0, [I
    move-object/from16 v24, v2
    fill-array-data v2, :L27
    new-array v2, v0, [I
    move-object/from16 v25, v2
    fill-array-data v2, :L28
    new-array v2, v0, [I
    move-object/from16 v26, v2
    fill-array-data v2, :L29
    new-array v2, v0, [I
    move-object/from16 v27, v2
    fill-array-data v2, :L30
    new-array v2, v0, [I
    move-object/from16 v28, v2
    fill-array-data v2, :L31
    new-array v2, v0, [I
    move-object/from16 v29, v2
    fill-array-data v2, :L32
    new-array v2, v0, [I
    move-object/from16 v30, v2
    fill-array-data v2, :L33
    new-array v2, v0, [I
    move-object/from16 v31, v2
    fill-array-data v2, :L34
    new-array v2, v0, [I
    move-object/from16 v32, v2
    fill-array-data v2, :L35
    new-array v2, v0, [I
    move-object/from16 v33, v2
    fill-array-data v2, :L36
    new-array v2, v0, [I
    move-object/from16 v34, v2
    fill-array-data v2, :L37
    new-array v2, v0, [I
    move-object/from16 v35, v2
    fill-array-data v2, :L38
    new-array v2, v0, [I
    move-object/from16 v36, v2
    fill-array-data v2, :L39
    new-array v2, v0, [I
    move-object/from16 v37, v2
    fill-array-data v2, :L40
    new-array v2, v0, [I
    move-object/from16 v38, v2
    fill-array-data v2, :L41
    new-array v2, v0, [I
    move-object/from16 v39, v2
    fill-array-data v2, :L42
    new-array v2, v0, [I
    move-object/from16 v40, v2
    fill-array-data v2, :L43
    new-array v2, v0, [I
    move-object/from16 v41, v2
    fill-array-data v2, :L44
    new-array v2, v0, [I
    move-object/from16 v42, v2
    fill-array-data v2, :L45
    new-array v2, v0, [I
    move-object/from16 v43, v2
    fill-array-data v2, :L46
    filled-new-array/range { v4 .. v43 }, [[I
    move-result-object v2
    sput-object v2, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->POSITION_ADJUSTMENT_PATTERN_COORDINATE_TABLE:[[I
    const/16 v2, 8
  .line 93
    filled-new-array { v2, v3 }, [I
    move-result-object v4
    filled-new-array { v2, v1 }, [I
    move-result-object v5
    const/4 v6, 2
    filled-new-array { v2, v6 }, [I
    move-result-object v6
    const/4 v7, 3
    filled-new-array { v2, v7 }, [I
    move-result-object v7
    const/4 v8, 4
    filled-new-array { v2, v8 }, [I
    move-result-object v8
    const/4 v9, 5
    filled-new-array { v2, v9 }, [I
    move-result-object v9
    filled-new-array { v2, v0 }, [I
    move-result-object v10
    filled-new-array { v2, v2 }, [I
    move-result-object v11
    filled-new-array { v0, v2 }, [I
    move-result-object v12
    const/4 v0, 5
    filled-new-array { v0, v2 }, [I
    move-result-object v13
    const/4 v0, 4
    filled-new-array { v0, v2 }, [I
    move-result-object v14
    const/4 v0, 3
    filled-new-array { v0, v2 }, [I
    move-result-object v15
    const/4 v0, 2
    filled-new-array { v0, v2 }, [I
    move-result-object v16
    filled-new-array { v1, v2 }, [I
    move-result-object v17
    filled-new-array { v3, v2 }, [I
    move-result-object v18
    filled-new-array/range { v4 .. v18 }, [[I
    move-result-object v0
    sput-object v0, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->TYPE_INFO_COORDINATES:[[I
    return-void
  :L0
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L1
  .array-data 4
    1t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L2
  .array-data 4
    1t 0t 0t 0t
    0t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    0t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L3
  .array-data 4
    1t 0t 0t 0t
    0t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    0t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L4
  .array-data 4
    1t 0t 0t 0t
    0t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    0t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L5
  .array-data 4
    1t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L6
  .array-data 4
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
    1t 0t 0t 0t
  .end array-data
  :L7
  .array-data 4
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L8
  .array-data 4
    6t 0t 0t 0t
    18t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L9
  .array-data 4
    6t 0t 0t 0t
    22t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L10
  .array-data 4
    6t 0t 0t 0t
    26t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L11
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L12
  .array-data 4
    6t 0t 0t 0t
    34t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L13
  .array-data 4
    6t 0t 0t 0t
    22t 0t 0t 0t
    38t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L14
  .array-data 4
    6t 0t 0t 0t
    24t 0t 0t 0t
    42t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L15
  .array-data 4
    6t 0t 0t 0t
    26t 0t 0t 0t
    46t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L16
  .array-data 4
    6t 0t 0t 0t
    28t 0t 0t 0t
    50t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L17
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    54t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L18
  .array-data 4
    6t 0t 0t 0t
    32t 0t 0t 0t
    58t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L19
  .array-data 4
    6t 0t 0t 0t
    34t 0t 0t 0t
    62t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L20
  .array-data 4
    6t 0t 0t 0t
    26t 0t 0t 0t
    46t 0t 0t 0t
    66t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L21
  .array-data 4
    6t 0t 0t 0t
    26t 0t 0t 0t
    48t 0t 0t 0t
    70t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L22
  .array-data 4
    6t 0t 0t 0t
    26t 0t 0t 0t
    50t 0t 0t 0t
    74t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L23
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    54t 0t 0t 0t
    78t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L24
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    56t 0t 0t 0t
    82t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L25
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    58t 0t 0t 0t
    86t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L26
  .array-data 4
    6t 0t 0t 0t
    34t 0t 0t 0t
    62t 0t 0t 0t
    90t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L27
  .array-data 4
    6t 0t 0t 0t
    28t 0t 0t 0t
    50t 0t 0t 0t
    72t 0t 0t 0t
    94t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L28
  .array-data 4
    6t 0t 0t 0t
    26t 0t 0t 0t
    50t 0t 0t 0t
    74t 0t 0t 0t
    98t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L29
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    54t 0t 0t 0t
    78t 0t 0t 0t
    102t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L30
  .array-data 4
    6t 0t 0t 0t
    28t 0t 0t 0t
    54t 0t 0t 0t
    80t 0t 0t 0t
    106t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L31
  .array-data 4
    6t 0t 0t 0t
    32t 0t 0t 0t
    58t 0t 0t 0t
    84t 0t 0t 0t
    110t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L32
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    58t 0t 0t 0t
    86t 0t 0t 0t
    114t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L33
  .array-data 4
    6t 0t 0t 0t
    34t 0t 0t 0t
    62t 0t 0t 0t
    90t 0t 0t 0t
    118t 0t 0t 0t
    -1t -1t -1t -1t
    -1t -1t -1t -1t
  .end array-data
  :L34
  .array-data 4
    6t 0t 0t 0t
    26t 0t 0t 0t
    50t 0t 0t 0t
    74t 0t 0t 0t
    98t 0t 0t 0t
    122t 0t 0t 0t
    -1t -1t -1t -1t
  .end array-data
  :L35
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    54t 0t 0t 0t
    78t 0t 0t 0t
    102t 0t 0t 0t
    126t 0t 0t 0t
    -1t -1t -1t -1t
  .end array-data
  :L36
  .array-data 4
    6t 0t 0t 0t
    26t 0t 0t 0t
    52t 0t 0t 0t
    78t 0t 0t 0t
    104t 0t 0t 0t
    -126t 0t 0t 0t
    -1t -1t -1t -1t
  .end array-data
  :L37
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    56t 0t 0t 0t
    82t 0t 0t 0t
    108t 0t 0t 0t
    -122t 0t 0t 0t
    -1t -1t -1t -1t
  .end array-data
  :L38
  .array-data 4
    6t 0t 0t 0t
    34t 0t 0t 0t
    60t 0t 0t 0t
    86t 0t 0t 0t
    112t 0t 0t 0t
    -118t 0t 0t 0t
    -1t -1t -1t -1t
  .end array-data
  :L39
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    58t 0t 0t 0t
    86t 0t 0t 0t
    114t 0t 0t 0t
    -114t 0t 0t 0t
    -1t -1t -1t -1t
  .end array-data
  :L40
  .array-data 4
    6t 0t 0t 0t
    34t 0t 0t 0t
    62t 0t 0t 0t
    90t 0t 0t 0t
    118t 0t 0t 0t
    -110t 0t 0t 0t
    -1t -1t -1t -1t
  .end array-data
  :L41
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    54t 0t 0t 0t
    78t 0t 0t 0t
    102t 0t 0t 0t
    126t 0t 0t 0t
    -106t 0t 0t 0t
  .end array-data
  :L42
  .array-data 4
    6t 0t 0t 0t
    24t 0t 0t 0t
    50t 0t 0t 0t
    76t 0t 0t 0t
    102t 0t 0t 0t
    -128t 0t 0t 0t
    -102t 0t 0t 0t
  .end array-data
  :L43
  .array-data 4
    6t 0t 0t 0t
    28t 0t 0t 0t
    54t 0t 0t 0t
    80t 0t 0t 0t
    106t 0t 0t 0t
    -124t 0t 0t 0t
    -98t 0t 0t 0t
  .end array-data
  :L44
  .array-data 4
    6t 0t 0t 0t
    32t 0t 0t 0t
    58t 0t 0t 0t
    84t 0t 0t 0t
    110t 0t 0t 0t
    -120t 0t 0t 0t
    -94t 0t 0t 0t
  .end array-data
  :L45
  .array-data 4
    6t 0t 0t 0t
    26t 0t 0t 0t
    54t 0t 0t 0t
    82t 0t 0t 0t
    110t 0t 0t 0t
    -118t 0t 0t 0t
    -90t 0t 0t 0t
  .end array-data
  :L46
  .array-data 4
    6t 0t 0t 0t
    30t 0t 0t 0t
    58t 0t 0t 0t
    86t 0t 0t 0t
    114t 0t 0t 0t
    -114t 0t 0t 0t
    -86t 0t 0t 0t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .line 118
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static buildMatrix(Lcom/google/zxing/common/BitArray;Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;Lcom/google/zxing/qrcode/decoder/Version;ILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 5
  .line 137
    invoke-static { p4 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->clearMatrix(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 138
    invoke-static { p2, p4 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedBasicPatterns(Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 140
    invoke-static { p1, p3, p4 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedTypeInfo(Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;ILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 142
    invoke-static { p2, p4 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->maybeEmbedVersionInfo(Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 144
    invoke-static { p0, p3, p4 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedDataBits(Lcom/google/zxing/common/BitArray;ILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
    return-void
.end method

.method static calculateBCHCode(II)I
  .registers 4
    if-eqz p1, :L2
  .line 310
    invoke-static { p1 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->findMSBSet(I)I
    move-result v0
    add-int/lit8 v1, v0, -1
    shl-int/2addr p0, v1
  :L0
  .line 313
    invoke-static { p0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->findMSBSet(I)I
    move-result v1
    if-lt v1, v0, :L1
  .line 314
    invoke-static { p0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->findMSBSet(I)I
    move-result v1
    sub-int/2addr v1, v0
    shl-int v1, p1, v1
    xor-int/2addr p0, v1
    goto :L0
  :L1
    return p0
  :L2
  .line 306
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "0 polynomial"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method static clearMatrix(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .registers 2
    const/4 v0, -1
  .line 127
    invoke-virtual { p0, v0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->clear(B)V
    return-void
.end method

.method static embedBasicPatterns(Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 2
  .line 155
    invoke-static { p1 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedPositionDetectionPatternsAndSeparators(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 157
    invoke-static { p1 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedDarkDotAtLeftBottomCorner(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 160
    invoke-static { p0, p1 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->maybeEmbedPositionAdjustmentPatterns(Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 162
    invoke-static { p1 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedTimingPatterns(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
    return-void
.end method

.method private static embedDarkDotAtLeftBottomCorner(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 4
  .line 378
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v0
    const/16 v1, 8
    sub-int/2addr v0, v1
    invoke-virtual { p0, v1, v0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->get(II)B
    move-result v0
    if-eqz v0, :L0
  .line 381
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v0
    sub-int/2addr v0, v1
    const/4 v2, 1
    invoke-virtual { p0, v1, v0, v2 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(III)V
    return-void
  :L0
  .line 379
    new-instance p0, Lcom/google/zxing/WriterException;
    invoke-direct { p0 }, Lcom/google/zxing/WriterException;-><init>()V
    throw p0
.end method

.method static embedDataBits(Lcom/google/zxing/common/BitArray;ILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 13
  .line 228
    invoke-virtual { p2 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result v0
    add-int/lit8 v0, v0, -1
  .line 229
    invoke-virtual { p2 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v1
    add-int/lit8 v1, v1, -1
    const/4 v2, 0
    const/4 v3, -1
    move v4, v2
    move v5, v3
  :L0
    if-lez v0, :L10
    const/4 v6, 6
    if-ne v0, v6, :L1
    add-int/lit8 v0, v0, -1
  :L1
    if-ltz v1, :L9
  .line 235
    invoke-virtual { p2 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v6
    if-ge v1, v6, :L9
    move v6, v2
  :L2
    const/4 v7, 2
    if-ge v6, v7, :L8
    sub-int v7, v0, v6
  .line 239
    invoke-virtual { p2, v7, v1 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->get(II)B
    move-result v8
    invoke-static { v8 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->isEmpty(I)Z
    move-result v8
    if-nez v8, :L3
    goto :L7
  :L3
  .line 243
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v8
    if-ge v4, v8, :L4
  .line 244
    invoke-virtual { p0, v4 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v8
    add-int/lit8 v4, v4, 1
    goto :L5
  :L4
    move v8, v2
  :L5
    if-eq p1, v3, :L6
  .line 253
    invoke-static { p1, v7, v1 }, Lcom/google/zxing/qrcode/encoder/MaskUtil;->getDataMaskBit(III)Z
    move-result v9
    if-eqz v9, :L6
    xor-int/lit8 v8, v8, 1
  :L6
  .line 256
    invoke-virtual { p2, v7, v1, v8 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(IIZ)V
  :L7
    add-int/lit8 v6, v6, 1
    goto :L2
  :L8
    add-int/2addr v1, v5
    goto :L1
  :L9
    neg-int v5, v5
    add-int/2addr v1, v5
    add-int/lit8 v0, v0, -2
    goto :L0
  :L10
  .line 265
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result p1
    if-ne v4, p1, :L11
    return-void
  :L11
  .line 266
    new-instance p1, Lcom/google/zxing/WriterException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "Not all bits consumed: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    const/16 v0, 47
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result p0
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private static embedHorizontalSeparationPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 7
    const/4 v0, 0
    move v1, v0
  :L0
    const/16 v2, 8
    if-ge v1, v2, :L2
    add-int v2, p0, v1
  .line 388
    invoke-virtual { p2, v2, p1 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->get(II)B
    move-result v3
    invoke-static { v3 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->isEmpty(I)Z
    move-result v3
    if-eqz v3, :L1
  .line 391
    invoke-virtual { p2, v2, p1, v0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(III)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 389
    new-instance p0, Lcom/google/zxing/WriterException;
    invoke-direct { p0 }, Lcom/google/zxing/WriterException;-><init>()V
    throw p0
  :L2
    return-void
.end method

.method private static embedPositionAdjustmentPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .registers 11
    const/4 v0, 0
    move v1, v0
  :L0
    const/4 v2, 5
    if-ge v1, v2, :L3
  .line 408
    sget-object v3, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->POSITION_ADJUSTMENT_PATTERN:[[I
    aget-object v3, v3, v1
    move v4, v0
  :L1
    if-ge v4, v2, :L2
    add-int v5, p0, v4
    add-int v6, p1, v1
  .line 410
    aget v7, v3, v4
    invoke-virtual { p2, v5, v6, v7 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(III)V
    add-int/lit8 v4, v4, 1
    goto :L1
  :L2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
    return-void
.end method

.method private static embedPositionDetectionPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .registers 11
    const/4 v0, 0
    move v1, v0
  :L0
    const/4 v2, 7
    if-ge v1, v2, :L3
  .line 417
    sget-object v3, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->POSITION_DETECTION_PATTERN:[[I
    aget-object v3, v3, v1
    move v4, v0
  :L1
    if-ge v4, v2, :L2
    add-int v5, p0, v4
    add-int v6, p1, v1
  .line 419
    aget v7, v3, v4
    invoke-virtual { p2, v5, v6, v7 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(III)V
    add-int/lit8 v4, v4, 1
    goto :L1
  :L2
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
    return-void
.end method

.method private static embedPositionDetectionPatternsAndSeparators(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 4
  .line 427
    sget-object v0, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->POSITION_DETECTION_PATTERN:[[I
    const/4 v1, 0
    aget-object v0, v0, v1
    array-length v0, v0
  .line 429
    invoke-static { v1, v1, p0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedPositionDetectionPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 431
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result v2
    sub-int/2addr v2, v0
    invoke-static { v2, v1, p0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedPositionDetectionPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 433
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result v2
    sub-int/2addr v2, v0
    invoke-static { v1, v2, p0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedPositionDetectionPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
    const/4 v0, 7
  .line 438
    invoke-static { v1, v0, p0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedHorizontalSeparationPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 440
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result v2
    add-int/lit8 v2, v2, -8
    invoke-static { v2, v0, p0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedHorizontalSeparationPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 443
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result v2
    add-int/lit8 v2, v2, -8
    invoke-static { v1, v2, p0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedHorizontalSeparationPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 448
    invoke-static { v0, v1, p0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedVerticalSeparationPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 450
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v2
    add-int/lit8 v2, v2, -8
    invoke-static { v2, v1, p0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedVerticalSeparationPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .line 452
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v1
    sub-int/2addr v1, v0
    invoke-static { v0, v1, p0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedVerticalSeparationPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
    return-void
.end method

.method private static embedTimingPatterns(Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .registers 7
    const/16 v0, 8
    move v1, v0
  :L0
  .line 363
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result v2
    sub-int/2addr v2, v0
    if-ge v1, v2, :L3
    add-int/lit8 v2, v1, 1
  .line 364
    rem-int/lit8 v3, v2, 2
    const/4 v4, 6
  .line 366
    invoke-virtual { p0, v1, v4 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->get(II)B
    move-result v5
    invoke-static { v5 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->isEmpty(I)Z
    move-result v5
    if-eqz v5, :L1
  .line 367
    invoke-virtual { p0, v1, v4, v3 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(III)V
  :L1
  .line 370
    invoke-virtual { p0, v4, v1 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->get(II)B
    move-result v5
    invoke-static { v5 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->isEmpty(I)Z
    move-result v5
    if-eqz v5, :L2
  .line 371
    invoke-virtual { p0, v4, v1, v3 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(III)V
  :L2
    move v1, v2
    goto :L0
  :L3
    return-void
.end method

.method static embedTypeInfo(Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;ILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 8
  .line 168
    new-instance v0, Lcom/google/zxing/common/BitArray;
    invoke-direct { v0 }, Lcom/google/zxing/common/BitArray;-><init>()V
  .line 169
    invoke-static { p0, p1, v0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->makeTypeInfoBits(Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;ILcom/google/zxing/common/BitArray;)V
    const/4 p0, 0
    move p1, p0
  :L0
  .line 171
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    if-ge p1, v1, :L3
  .line 174
    invoke-virtual { v0 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result v1
    const/4 v2, 1
    sub-int/2addr v1, v2
    sub-int/2addr v1, p1
    invoke-virtual { v0, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v1
  .line 177
    sget-object v3, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->TYPE_INFO_COORDINATES:[[I
    aget-object v3, v3, p1
  .line 178
    aget v4, v3, p0
  .line 179
    aget v3, v3, v2
  .line 180
    invoke-virtual { p2, v4, v3, v1 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(IIZ)V
    const/16 v3, 8
    if-ge p1, v3, :L1
  .line 186
    invoke-virtual { p2 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getWidth()I
    move-result v4
    sub-int/2addr v4, p1
    sub-int/2addr v4, v2
    move v2, v3
    move v3, v4
    goto :L2
  :L1
  .line 191
    invoke-virtual { p2 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v2
    add-int/lit8 v2, v2, -7
    add-int/lit8 v4, p1, -8
    add-int/2addr v2, v4
  :L2
  .line 193
    invoke-virtual { p2, v3, v2, v1 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(IIZ)V
    add-int/lit8 p1, p1, 1
    goto :L0
  :L3
    return-void
.end method

.method private static embedVerticalSeparationPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 7
    const/4 v0, 0
    move v1, v0
  :L0
    const/4 v2, 7
    if-ge v1, v2, :L2
    add-int v2, p1, v1
  .line 399
    invoke-virtual { p2, p0, v2 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->get(II)B
    move-result v3
    invoke-static { v3 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->isEmpty(I)Z
    move-result v3
    if-eqz v3, :L1
  .line 402
    invoke-virtual { p2, p0, v2, v0 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(III)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 400
    new-instance p0, Lcom/google/zxing/WriterException;
    invoke-direct { p0 }, Lcom/google/zxing/WriterException;-><init>()V
    throw p0
  :L2
    return-void
.end method

.method static findMSBSet(I)I
  .registers 1
  .line 276
    invoke-static { p0 }, Ljava/lang/Integer;->numberOfLeadingZeros(I)I
    move-result p0
    rsub-int/lit8 p0, p0, 32
    return p0
.end method

.method private static isEmpty(I)Z
  .registers 2
    const/4 v0, -1
    if-ne p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method static makeTypeInfoBits(Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;ILcom/google/zxing/common/BitArray;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 4
  .line 325
    invoke-static { p1 }, Lcom/google/zxing/qrcode/encoder/QRCode;->isValidMaskPattern(I)Z
    move-result v0
    if-eqz v0, :L1
  .line 328
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/ErrorCorrectionLevel;->getBits()I
    move-result p0
    shl-int/lit8 p0, p0, 3
    or-int/2addr p0, p1
    const/4 p1, 5
  .line 329
    invoke-virtual { p2, p0, p1 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
    const/16 p1, 1335
  .line 331
    invoke-static { p0, p1 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->calculateBCHCode(II)I
    move-result p0
    const/16 p1, 10
  .line 332
    invoke-virtual { p2, p0, p1 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
  .line 334
    new-instance p0, Lcom/google/zxing/common/BitArray;
    invoke-direct { p0 }, Lcom/google/zxing/common/BitArray;-><init>()V
    const/16 p1, 21522
    const/16 v0, 15
  .line 335
    invoke-virtual { p0, p1, v0 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
  .line 336
    invoke-virtual { p2, p0 }, Lcom/google/zxing/common/BitArray;->xor(Lcom/google/zxing/common/BitArray;)V
  .line 338
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result p0
    if-ne p0, v0, :L0
    return-void
  :L0
  .line 339
    new-instance p0, Lcom/google/zxing/WriterException;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "should not happen but we got: "
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result p2
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
  :L1
  .line 326
    new-instance p0, Lcom/google/zxing/WriterException;
    const-string p1, "Invalid mask pattern"
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method static makeVersionInfoBits(Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/common/BitArray;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 4
  .line 346
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionNumber()I
    move-result v0
    const/4 v1, 6
    invoke-virtual { p1, v0, v1 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
  .line 347
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionNumber()I
    move-result p0
    const/16 v0, 7973
    invoke-static { p0, v0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->calculateBCHCode(II)I
    move-result p0
    const/16 v0, 12
  .line 348
    invoke-virtual { p1, p0, v0 }, Lcom/google/zxing/common/BitArray;->appendBits(II)V
  .line 350
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result p0
    const/16 v0, 18
    if-ne p0, v0, :L0
    return-void
  :L0
  .line 351
    new-instance p0, Lcom/google/zxing/WriterException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "should not happen but we got: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lcom/google/zxing/common/BitArray;->getSize()I
    move-result p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/google/zxing/WriterException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method private static maybeEmbedPositionAdjustmentPatterns(Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .registers 10
  .line 458
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionNumber()I
    move-result v0
    const/4 v1, 2
    if-ge v0, v1, :L0
    return-void
  :L0
  .line 461
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionNumber()I
    move-result p0
    add-int/lit8 p0, p0, -1
  .line 462
    sget-object v0, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->POSITION_ADJUSTMENT_PATTERN_COORDINATE_TABLE:[[I
    aget-object p0, v0, p0
  .line 463
    array-length v0, p0
    const/4 v1, 0
    move v2, v1
  :L1
    if-ge v2, v0, :L5
    aget v3, p0, v2
    if-ltz v3, :L4
  .line 465
    array-length v4, p0
    move v5, v1
  :L2
    if-ge v5, v4, :L4
    aget v6, p0, v5
    if-ltz v6, :L3
  .line 466
    invoke-virtual { p1, v6, v3 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->get(II)B
    move-result v7
    invoke-static { v7 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->isEmpty(I)Z
    move-result v7
    if-eqz v7, :L3
    add-int/lit8 v6, v6, -2
    add-int/lit8 v7, v3, -2
  .line 470
    invoke-static { v6, v7, p1 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->embedPositionAdjustmentPattern(IILcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  :L3
    add-int/lit8 v5, v5, 1
    goto :L2
  :L4
    add-int/lit8 v2, v2, 1
    goto :L1
  :L5
    return-void
.end method

.method static maybeEmbedVersionInfo(Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/qrcode/encoder/ByteMatrix;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/zxing/WriterException;
    }
  .end annotation
  .registers 8
  .line 200
    invoke-virtual { p0 }, Lcom/google/zxing/qrcode/decoder/Version;->getVersionNumber()I
    move-result v0
    const/4 v1, 7
    if-ge v0, v1, :L0
    return-void
  :L0
  .line 203
    new-instance v0, Lcom/google/zxing/common/BitArray;
    invoke-direct { v0 }, Lcom/google/zxing/common/BitArray;-><init>()V
  .line 204
    invoke-static { p0, v0 }, Lcom/google/zxing/qrcode/encoder/MatrixUtil;->makeVersionInfoBits(Lcom/google/zxing/qrcode/decoder/Version;Lcom/google/zxing/common/BitArray;)V
    const/4 p0, 0
    const/16 v1, 17
    move v2, p0
  :L1
    const/4 v3, 6
    if-ge v2, v3, :L4
    move v3, p0
  :L2
    const/4 v4, 3
    if-ge v3, v4, :L3
  .line 210
    invoke-virtual { v0, v1 }, Lcom/google/zxing/common/BitArray;->get(I)Z
    move-result v4
    add-int/lit8 v1, v1, -1
  .line 213
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v5
    add-int/lit8 v5, v5, -11
    add-int/2addr v5, v3
    invoke-virtual { p1, v2, v5, v4 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(IIZ)V
  .line 215
    invoke-virtual { p1 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->getHeight()I
    move-result v5
    add-int/lit8 v5, v5, -11
    add-int/2addr v5, v3
    invoke-virtual { p1, v5, v2, v4 }, Lcom/google/zxing/qrcode/encoder/ByteMatrix;->set(IIZ)V
    add-int/lit8 v3, v3, 1
    goto :L2
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-void
.end method
