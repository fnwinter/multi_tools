.class public final Lcom/google/android/material/color/utilities/Cam16;
.super Ljava/lang/Object;
.source "Cam16.java"

.field final static CAM16RGB_TO_XYZ:[[D

.field final static XYZ_TO_CAM16RGB:[[D

.field private final astar:D

.field private final bstar:D

.field private final chroma:D

.field private final hue:D

.field private final j:D

.field private final jstar:D

.field private final m:D

.field private final q:D

.field private final s:D

.field private final tempArray:[D

.method static constructor <clinit>()V
  .registers 4
    const/4 v0, 3
  .line 45
    new-array v1, v0, [D
    fill-array-data v1, :L0
    new-array v2, v0, [D
    fill-array-data v2, :L1
    new-array v3, v0, [D
    fill-array-data v3, :L2
    filled-new-array { v1, v2, v3 }, [[D
    move-result-object v1
    sput-object v1, Lcom/google/android/material/color/utilities/Cam16;->XYZ_TO_CAM16RGB:[[D
  .line 52
    new-array v1, v0, [D
    fill-array-data v1, :L3
    new-array v2, v0, [D
    fill-array-data v2, :L4
    new-array v0, v0, [D
    fill-array-data v0, :L5
    filled-new-array { v1, v2, v0 }, [[D
    move-result-object v0
    sput-object v0, Lcom/google/android/material/color/utilities/Cam16;->CAM16RGB_TO_XYZ:[[D
    return-void
  :L0
  .array-data 8
    110t -66t 17t -35t -77t -82t -39t 63t
    43t -64t 119t -101t 55t -50t -28t 63t
    35t -10t 9t -96t 24t 89t -86t -65t
  .end array-data
  :L1
  .array-data 8
    -99t 15t -49t 18t 100t 4t -48t -65t
    65t -125t 77t -99t 71t 69t -13t 63t
    -41t 20t -56t -20t 44t 122t -89t 63t
  .end array-data
  :L2
  .array-data 8
    -122t -82t 68t -96t -6t 7t 97t -65t
    17t -56t 37t -114t 60t 16t -87t 63t
    45t -24t -67t 49t 4t -128t -18t 63t
  .end array-data
  :L3
  .array-data 8
    103t -12t -2t -102t 7t -53t -3t 63t
    23t -46t -122t 104t 25t 46t -16t -65t
    -31t 58t -116t 106t -115t 24t -61t 63t
  .end array-data
  :L4
  .array-data 8
    70t 115t -24t 29t 60t -51t -40t 63t
    25t 116t -33t -67t -27t -30t -29t 63t
    36t 111t -21t 52t -13t 96t -126t -65t
  .end array-data
  :L5
  .array-data 8
    110t -89t -83t 17t -63t 56t -112t -65t
    57t -50t -81t -34t -113t 120t -95t -65t
    -98t 109t 127t 120t -89t -52t -16t 63t
  .end array-data
.end method

.method private constructor <init>(DDDDDDDDD)V
  .registers 22
    move-object v0, p0
  .line 175
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v1, 3
  .line 72
    new-array v1, v1, [D
    fill-array-data v1, :L0
    iput-object v1, v0, Lcom/google/android/material/color/utilities/Cam16;->tempArray:[D
    move-wide v1, p1
  .line 176
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/Cam16;->hue:D
    move-wide v1, p3
  .line 177
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/Cam16;->chroma:D
    move-wide v1, p5
  .line 178
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/Cam16;->j:D
    move-wide v1, p7
  .line 179
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/Cam16;->q:D
    move-wide v1, p9
  .line 180
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/Cam16;->m:D
    move-wide v1, p11
  .line 181
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/Cam16;->s:D
    move-wide/from16 v1, p13
  .line 182
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/Cam16;->jstar:D
    move-wide/from16 v1, p15
  .line 183
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/Cam16;->astar:D
    move-wide/from16 v1, p17
  .line 184
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/Cam16;->bstar:D
    return-void
  :L0
  .array-data 8
    0t 0t 0t 0t 0t 0t 0t 0t
    0t 0t 0t 0t 0t 0t 0t 0t
    0t 0t 0t 0t 0t 0t 0t 0t
  .end array-data
.end method

.method public static fromInt(I)Lcom/google/android/material/color/utilities/Cam16;
  .registers 2
  .line 193
    sget-object v0, Lcom/google/android/material/color/utilities/ViewingConditions;->DEFAULT:Lcom/google/android/material/color/utilities/ViewingConditions;
    invoke-static { p0, v0 }, Lcom/google/android/material/color/utilities/Cam16;->fromIntInViewingConditions(ILcom/google/android/material/color/utilities/ViewingConditions;)Lcom/google/android/material/color/utilities/Cam16;
    move-result-object p0
    return-object p0
.end method

.method static fromIntInViewingConditions(ILcom/google/android/material/color/utilities/ViewingConditions;)Lcom/google/android/material/color/utilities/Cam16;
  .registers 20
    move/from16 v0, p0
    const/high16 v1, 255
    and-int/2addr v1, v0
    shr-int/lit8 v1, v1, 16
    const v2, 65280
    and-int/2addr v2, v0
    shr-int/lit8 v2, v2, 8
    and-int/lit16 v0, v0, 255
  .line 211
    invoke-static { v1 }, Lcom/google/android/material/color/utilities/ColorUtils;->linearized(I)D
    move-result-wide v3
  .line 212
    invoke-static { v2 }, Lcom/google/android/material/color/utilities/ColorUtils;->linearized(I)D
    move-result-wide v1
  .line 213
    invoke-static { v0 }, Lcom/google/android/material/color/utilities/ColorUtils;->linearized(I)D
    move-result-wide v5
    const-wide v7, 4601099658084187286L
    mul-double/2addr v7, v3
    const-wide v9, 4600113940642081913L
    mul-double/2addr v9, v1
    add-double/2addr v7, v9
    const-wide v9, 4595671593572523358L
    mul-double/2addr v9, v5
    add-double v11, v7, v9
    const-wide v7, 4596827742536767164L
    mul-double/2addr v7, v3
    const-wide v9, 4604617168452267173L
    mul-double/2addr v9, v1
    add-double/2addr v7, v9
    const-wide v9, 4589866978952703325L
    mul-double/2addr v9, v5
    add-double v13, v7, v9
    const-wide v7, 4581226238680505381L
    mul-double/2addr v3, v7
    const-wide v7, 4593251078828733646L
    mul-double/2addr v1, v7
    add-double/2addr v3, v1
    const-wide v0, 4606735164339439408L
    mul-double/2addr v5, v0
    add-double v15, v3, v5
    move-object/from16 v17, p1
  .line 218
    invoke-static/range { v11 .. v17 }, Lcom/google/android/material/color/utilities/Cam16;->fromXyzInViewingConditions(DDDLcom/google/android/material/color/utilities/ViewingConditions;)Lcom/google/android/material/color/utilities/Cam16;
    move-result-object v0
    return-object v0
.end method

.method static fromJch(DDD)Lcom/google/android/material/color/utilities/Cam16;
  .registers 13
  .line 304
    sget-object v6, Lcom/google/android/material/color/utilities/ViewingConditions;->DEFAULT:Lcom/google/android/material/color/utilities/ViewingConditions;
    move-wide v0, p0
    move-wide v2, p2
    move-wide v4, p4
    invoke-static/range { v0 .. v6 }, Lcom/google/android/material/color/utilities/Cam16;->fromJchInViewingConditions(DDDLcom/google/android/material/color/utilities/ViewingConditions;)Lcom/google/android/material/color/utilities/Cam16;
    move-result-object p0
    return-object p0
.end method

.method private static fromJchInViewingConditions(DDDLcom/google/android/material/color/utilities/ViewingConditions;)Lcom/google/android/material/color/utilities/Cam16;
  .registers 30
    move-wide/from16 v5, p0
    move-wide/from16 v3, p2
    move-wide/from16 v1, p4
  .line 317
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getC()D
    move-result-wide v7
    const-wide/high16 v11, 16400
    div-double v7, v11, v7
    const-wide/high16 v9, 16473
    div-double v13, p0, v9
  .line 318
    invoke-static { v13, v14 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v9
    mul-double/2addr v7, v9
  .line 319
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getAw()D
    move-result-wide v9
    add-double/2addr v9, v11
    mul-double/2addr v7, v9
  .line 320
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getFlRoot()D
    move-result-wide v9
    mul-double/2addr v7, v9
  .line 321
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getFlRoot()D
    move-result-wide v9
    mul-double v15, p2, v9
    move-wide v9, v15
  .line 322
    invoke-static { v13, v14 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v13
    div-double v13, p2, v13
  .line 324
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getC()D
    move-result-wide v17
    mul-double v13, v13, v17
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getAw()D
    move-result-wide v17
    add-double v17, v17, v11
    div-double v13, v13, v17
    invoke-static { v13, v14 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v11
    const-wide/high16 v13, 16457
    mul-double/2addr v11, v13
  .line 326
    invoke-static/range { p4 .. p5 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v17
    const-wide v13, 4610334938539176756L
    mul-double v13, v13, p0
    const-wide v19, 4574720472685930873L
    mul-double v19, v19, p0
    const-wide/high16 v21, 16368
    add-double v19, v19, v21
    div-double v13, v13, v19
    const-wide v19, 4582228873984682964L
    mul-double v15, v15, v19
  .line 328
    invoke-static/range { v15 .. v16 }, Ljava/lang/Math;->log1p(D)D
    move-result-wide v15
    const-wide v19, 4631369514167189216L
    mul-double v19, v19, v15
  .line 329
    invoke-static/range { v17 .. v18 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v15
    mul-double v15, v15, v19
  .line 330
    invoke-static/range { v17 .. v18 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v17
    mul-double v17, v17, v19
  .line 331
    new-instance v19, Lcom/google/android/material/color/utilities/Cam16;
    move-object/from16 v0, v19
    invoke-direct/range { v0 .. v18 }, Lcom/google/android/material/color/utilities/Cam16;-><init>(DDDDDDDDD)V
    return-object v19
.end method

.method public static fromUcs(DDD)Lcom/google/android/material/color/utilities/Cam16;
  .registers 13
  .line 345
    sget-object v6, Lcom/google/android/material/color/utilities/ViewingConditions;->DEFAULT:Lcom/google/android/material/color/utilities/ViewingConditions;
    move-wide v0, p0
    move-wide v2, p2
    move-wide v4, p4
    invoke-static/range { v0 .. v6 }, Lcom/google/android/material/color/utilities/Cam16;->fromUcsInViewingConditions(DDDLcom/google/android/material/color/utilities/ViewingConditions;)Lcom/google/android/material/color/utilities/Cam16;
    move-result-object p0
    return-object p0
.end method

.method public static fromUcsInViewingConditions(DDDLcom/google/android/material/color/utilities/ViewingConditions;)Lcom/google/android/material/color/utilities/Cam16;
  .registers 18
  .line 361
    invoke-static/range { p2 .. p5 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v0
    const-wide v2, 4582228873984682964L
    mul-double/2addr v0, v2
  .line 362
    invoke-static { v0, v1 }, Ljava/lang/Math;->expm1(D)D
    move-result-wide v0
    div-double/2addr v0, v2
  .line 363
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getFlRoot()D
    move-result-wide v2
    div-double v6, v0, v2
    move-wide v0, p2
    move-wide v2, p4
  .line 364
    invoke-static { v2, v3, p2, p3 }, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v0
    const-wide v2, 4633260481411531256L
    mul-double/2addr v0, v2
    const-wide/16 v2, 0
    cmpg-double v2, v0, v2
    if-gez v2, :L0
    const-wide v2, 4645040803167600640L
    add-double/2addr v0, v2
  :L0
    move-wide v8, v0
    const-wide/high16 v0, 16473
    sub-double v0, p0, v0
    const-wide v2, 4574720472685930873L
    mul-double/2addr v0, v2
    const-wide/high16 v2, 16368
    sub-double/2addr v2, v0
    div-double v4, p0, v2
    move-object/from16 v10, p6
  .line 369
    invoke-static/range { v4 .. v10 }, Lcom/google/android/material/color/utilities/Cam16;->fromJchInViewingConditions(DDDLcom/google/android/material/color/utilities/ViewingConditions;)Lcom/google/android/material/color/utilities/Cam16;
    move-result-object v0
    return-object v0
.end method

.method static fromXyzInViewingConditions(DDDLcom/google/android/material/color/utilities/ViewingConditions;)Lcom/google/android/material/color/utilities/Cam16;
  .registers 45
  .line 224
    sget-object v0, Lcom/google/android/material/color/utilities/Cam16;->XYZ_TO_CAM16RGB:[[D
    const/4 v1, 0
  .line 225
    aget-object v2, v0, v1
    aget-wide v3, v2, v1
    mul-double v3, v3, p0
    const/4 v5, 1
    aget-wide v6, v2, v5
    mul-double v6, v6, p2
    add-double/2addr v3, v6
    const/4 v6, 2
    aget-wide v7, v2, v6
    mul-double v7, v7, p4
    add-double/2addr v3, v7
  .line 226
    aget-object v2, v0, v5
    aget-wide v7, v2, v1
    mul-double v7, v7, p0
    aget-wide v9, v2, v5
    mul-double v9, v9, p2
    add-double/2addr v7, v9
    aget-wide v9, v2, v6
    mul-double v9, v9, p4
    add-double/2addr v7, v9
  .line 227
    aget-object v0, v0, v6
    aget-wide v9, v0, v1
    mul-double v9, v9, p0
    aget-wide v11, v0, v5
    mul-double v11, v11, p2
    add-double/2addr v9, v11
    aget-wide v11, v0, v6
    mul-double v11, v11, p4
    add-double/2addr v9, v11
  .line 230
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getRgbD()[D
    move-result-object v0
    aget-wide v1, v0, v1
    mul-double/2addr v1, v3
  .line 231
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getRgbD()[D
    move-result-object v0
    aget-wide v3, v0, v5
    mul-double/2addr v3, v7
  .line 232
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getRgbD()[D
    move-result-object v0
    aget-wide v5, v0, v6
    mul-double/2addr v5, v9
  .line 235
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getFl()D
    move-result-wide v7
    invoke-static { v1, v2 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v9
    mul-double/2addr v7, v9
    const-wide/high16 v9, 16473
    div-double/2addr v7, v9
    const-wide v11, 4601237667291888353L
    invoke-static { v7, v8, v11, v12 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v7
  .line 236
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getFl()D
    move-result-wide v13
    invoke-static { v3, v4 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v15
    mul-double/2addr v13, v15
    div-double/2addr v13, v9
    invoke-static { v13, v14, v11, v12 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v13
  .line 237
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getFl()D
    move-result-wide v15
    invoke-static { v5, v6 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v17
    mul-double v15, v15, v17
    move-wide/from16 p0, v5
    div-double v5, v15, v9
    invoke-static { v5, v6, v11, v12 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v5
  .line 238
    invoke-static { v1, v2 }, Ljava/lang/Math;->signum(D)D
    move-result-wide v0
    const-wide/high16 v11, 16505
    mul-double/2addr v0, v11
    mul-double/2addr v0, v7
    const-wide v15, 4628329633800288993L
    add-double/2addr v7, v15
    div-double/2addr v0, v7
  .line 239
    invoke-static { v3, v4 }, Ljava/lang/Math;->signum(D)D
    move-result-wide v2
    mul-double/2addr v2, v11
    mul-double/2addr v2, v13
    add-double/2addr v13, v15
    div-double/2addr v2, v13
  .line 240
    invoke-static/range { p0 .. p1 }, Ljava/lang/Math;->signum(D)D
    move-result-wide v7
    mul-double/2addr v7, v11
    mul-double/2addr v7, v5
    add-double/2addr v5, v15
    div-double/2addr v7, v5
    const-wide/high16 v4, 16422
    mul-double v11, v0, v4
    const-wide/high16 v13, -16344
    mul-double/2addr v13, v2
    add-double/2addr v11, v13
    add-double/2addr v11, v7
    div-double/2addr v11, v4
    add-double v4, v0, v2
    const-wide/high16 v13, 16384
    mul-double v15, v7, v13
    sub-double/2addr v4, v15
    const-wide/high16 v15, 16418
    div-double/2addr v4, v15
    const-wide/high16 v15, 16436
    mul-double v17, v0, v15
    mul-double/2addr v2, v15
    add-double v17, v17, v2
    const-wide/high16 v19, 16437
    mul-double v19, v19, v7
    add-double v17, v17, v19
    div-double v17, v17, v15
    const-wide/high16 v19, 16452
    mul-double v0, v0, v19
    add-double/2addr v0, v2
    add-double/2addr v0, v7
    div-double/2addr v0, v15
  .line 252
    invoke-static { v4, v5, v11, v12 }, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v2
  .line 253
    invoke-static { v2, v3 }, Ljava/lang/Math;->toDegrees(D)D
    move-result-wide v2
    const-wide/16 v6, 0
    cmpg-double v6, v2, v6
    const-wide v7, 4645040803167600640L
    if-gez v6, :L1
    add-double/2addr v2, v7
  :L0
    move-wide/from16 v20, v2
    goto :L2
  :L1
    cmpl-double v6, v2, v7
    if-ltz v6, :L0
    sub-double/2addr v2, v7
    goto :L0
  :L2
  .line 258
    invoke-static/range { v20 .. v21 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v2
  .line 261
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getNbb()D
    move-result-wide v15
    mul-double/2addr v0, v15
  .line 267
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getAw()D
    move-result-wide v15
    div-double/2addr v0, v15
  .line 268
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getC()D
    move-result-wide v15
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getZ()D
    move-result-wide v22
    mul-double v13, v15, v22
  .line 266
    invoke-static { v0, v1, v13, v14 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    mul-double v24, v0, v9
  .line 271
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getC()D
    move-result-wide v0
    const-wide/high16 v13, 16400
    div-double v0, v13, v0
    div-double v9, v24, v9
  .line 272
    invoke-static { v9, v10 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v15
    mul-double/2addr v0, v15
  .line 273
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getAw()D
    move-result-wide v15
    add-double/2addr v15, v13
    mul-double/2addr v0, v15
  .line 274
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getFlRoot()D
    move-result-wide v15
    mul-double v26, v0, v15
    const-wide v0, 4626362123713081508L
    cmpg-double v0, v20, v0
    if-gez v0, :L3
    add-double v7, v20, v7
    goto :L4
  :L3
    move-wide/from16 v7, v20
  :L4
  .line 278
    invoke-static { v7, v8 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v0
    const-wide/high16 v6, 16384
    add-double/2addr v0, v6
    invoke-static { v0, v1 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v0
    const-wide v6, 4615739258092021350L
    add-double/2addr v0, v6
    const-wide/high16 v6, 16336
    mul-double/2addr v0, v6
    const-wide v6, 4660676196825845445L
    mul-double/2addr v0, v6
  .line 279
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getNc()D
    move-result-wide v6
    mul-double/2addr v0, v6
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getNcb()D
    move-result-wide v6
    mul-double/2addr v0, v6
  .line 280
    invoke-static { v11, v12, v4, v5 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v4
    mul-double/2addr v0, v4
    const-wide v4, 4599166011463297925L
    add-double v17, v17, v4
    div-double v0, v0, v17
    const-wide v4, 4598895795485655695L
  .line 282
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getN()D
    move-result-wide v6
    invoke-static { v4, v5, v6, v7 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v4
    const-wide v6, 4610064722561534525L
    sub-double/2addr v6, v4
    const-wide v4, 4604750475001237340L
    invoke-static { v6, v7, v4, v5 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v4
    const-wide v6, 4606281698874543309L
    invoke-static { v0, v1, v6, v7 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    mul-double/2addr v4, v0
  .line 284
    invoke-static { v9, v10 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    mul-double/2addr v0, v4
    move-wide/from16 v22, v0
  .line 285
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getFlRoot()D
    move-result-wide v6
    mul-double/2addr v0, v6
    move-wide/from16 v28, v0
  .line 287
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getC()D
    move-result-wide v6
    mul-double/2addr v4, v6
    invoke-virtual/range { p6 .. p6 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getAw()D
    move-result-wide v6
    add-double/2addr v6, v13
    div-double/2addr v4, v6
    invoke-static { v4, v5 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v4
    const-wide/high16 v6, 16457
    mul-double v30, v4, v6
    const-wide v4, 4610334938539176756L
    mul-double v4, v4, v24
    const-wide v6, 4574720472685930873L
    mul-double v6, v6, v24
    const-wide/high16 v8, 16368
    add-double/2addr v6, v8
    div-double v32, v4, v6
    const-wide v4, 4582228873984682964L
    mul-double/2addr v0, v4
  .line 291
    invoke-static { v0, v1 }, Ljava/lang/Math;->log1p(D)D
    move-result-wide v0
    const-wide v4, 4631369514167189216L
    mul-double/2addr v0, v4
  .line 292
    invoke-static { v2, v3 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v4
    mul-double v34, v0, v4
  .line 293
    invoke-static { v2, v3 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v2
    mul-double v36, v0, v2
  .line 295
    new-instance v0, Lcom/google/android/material/color/utilities/Cam16;
    move-object/from16 v19, v0
    invoke-direct/range { v19 .. v37 }, Lcom/google/android/material/color/utilities/Cam16;-><init>(DDDDDDDDD)V
    return-object v0
.end method

.method public distance(Lcom/google/android/material/color/utilities/Cam16;)D
  .registers 10
  .line 80
    invoke-virtual { p0 }, Lcom/google/android/material/color/utilities/Cam16;->getJstar()D
    move-result-wide v0
    invoke-virtual { p1 }, Lcom/google/android/material/color/utilities/Cam16;->getJstar()D
    move-result-wide v2
    sub-double/2addr v0, v2
  .line 81
    invoke-virtual { p0 }, Lcom/google/android/material/color/utilities/Cam16;->getAstar()D
    move-result-wide v2
    invoke-virtual { p1 }, Lcom/google/android/material/color/utilities/Cam16;->getAstar()D
    move-result-wide v4
    sub-double/2addr v2, v4
  .line 82
    invoke-virtual { p0 }, Lcom/google/android/material/color/utilities/Cam16;->getBstar()D
    move-result-wide v4
    invoke-virtual { p1 }, Lcom/google/android/material/color/utilities/Cam16;->getBstar()D
    move-result-wide v6
    sub-double/2addr v4, v6
    mul-double/2addr v0, v0
    mul-double/2addr v2, v2
    add-double/2addr v0, v2
    mul-double/2addr v4, v4
    add-double/2addr v0, v4
  .line 83
    invoke-static { v0, v1 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    const-wide v2, 4603849755075763241L
  .line 84
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    const-wide v2, 4609028894647239311L
    mul-double/2addr v0, v2
    return-wide v0
.end method

.method public getAstar()D
  .registers 3
  .line 141
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/Cam16;->astar:D
    return-wide v0
.end method

.method public getBstar()D
  .registers 3
  .line 146
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/Cam16;->bstar:D
    return-wide v0
.end method

.method public getChroma()D
  .registers 3
  .line 95
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/Cam16;->chroma:D
    return-wide v0
.end method

.method public getHue()D
  .registers 3
  .line 90
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/Cam16;->hue:D
    return-wide v0
.end method

.method public getJ()D
  .registers 3
  .line 100
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/Cam16;->j:D
    return-wide v0
.end method

.method public getJstar()D
  .registers 3
  .line 136
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/Cam16;->jstar:D
    return-wide v0
.end method

.method public getM()D
  .registers 3
  .line 121
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/Cam16;->m:D
    return-wide v0
.end method

.method public getQ()D
  .registers 3
  .line 111
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/Cam16;->q:D
    return-wide v0
.end method

.method public getS()D
  .registers 3
  .line 131
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/Cam16;->s:D
    return-wide v0
.end method

.method public toInt()I
  .registers 2
  .line 377
    sget-object v0, Lcom/google/android/material/color/utilities/ViewingConditions;->DEFAULT:Lcom/google/android/material/color/utilities/ViewingConditions;
    invoke-virtual { p0, v0 }, Lcom/google/android/material/color/utilities/Cam16;->viewed(Lcom/google/android/material/color/utilities/ViewingConditions;)I
    move-result v0
    return v0
.end method

.method viewed(Lcom/google/android/material/color/utilities/ViewingConditions;)I
  .registers 9
  .line 387
    iget-object v0, p0, Lcom/google/android/material/color/utilities/Cam16;->tempArray:[D
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/color/utilities/Cam16;->xyzInViewingConditions(Lcom/google/android/material/color/utilities/ViewingConditions;[D)[D
    move-result-object p1
    const/4 v0, 0
  .line 388
    aget-wide v1, p1, v0
    const/4 v0, 1
    aget-wide v3, p1, v0
    const/4 v0, 2
    aget-wide v5, p1, v0
    invoke-static/range { v1 .. v6 }, Lcom/google/android/material/color/utilities/ColorUtils;->argbFromXyz(DDD)I
    move-result p1
    return p1
.end method

.method xyzInViewingConditions(Lcom/google/android/material/color/utilities/ViewingConditions;[D)[D
  .registers 23
  .line 393
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/Cam16;->getChroma()D
    move-result-wide v0
    const-wide/16 v2, 0
    cmpl-double v0, v0, v2
    const-wide/high16 v4, 16473
    if-eqz v0, :L1
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/Cam16;->getJ()D
    move-result-wide v0
    cmpl-double v0, v0, v2
    if-nez v0, :L0
    goto :L1
  :L0
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/Cam16;->getChroma()D
    move-result-wide v0
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/Cam16;->getJ()D
    move-result-wide v6
    div-double/2addr v6, v4
    invoke-static { v6, v7 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v6
    div-double/2addr v0, v6
    goto :L2
  :L1
    move-wide v0, v2
  :L2
    const-wide v6, 4598895795485655695L
  .line 397
    invoke-virtual/range { p1 .. p1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getN()D
    move-result-wide v8
    invoke-static { v6, v7, v8, v9 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v6
    const-wide v8, 4610064722561534525L
    sub-double/2addr v8, v6
    const-wide v6, 4604750475001237340L
    invoke-static { v8, v9, v6, v7 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v6
    div-double/2addr v0, v6
    const-wide v6, 4607682818758614130L
  .line 396
    invoke-static { v0, v1, v6, v7 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
  .line 398
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/Cam16;->getHue()D
    move-result-wide v6
    invoke-static { v6, v7 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v6
    const-wide/high16 v8, 16384
    add-double/2addr v8, v6
  .line 400
    invoke-static { v8, v9 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v8
    const-wide v10, 4615739258092021350L
    add-double/2addr v8, v10
    const-wide/high16 v10, 16336
    mul-double/2addr v8, v10
  .line 402
    invoke-virtual/range { p1 .. p1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getAw()D
    move-result-wide v10
  .line 403
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/Cam16;->getJ()D
    move-result-wide v12
    div-double/2addr v12, v4
    const-wide/high16 v14, 16368
    invoke-virtual/range { p1 .. p1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getC()D
    move-result-wide v16
    div-double v14, v14, v16
    invoke-virtual/range { p1 .. p1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getZ()D
    move-result-wide v16
    div-double v14, v14, v16
    invoke-static { v12, v13, v14, v15 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v12
    mul-double/2addr v10, v12
    const-wide v12, 4660676196825845445L
    mul-double/2addr v8, v12
  .line 404
    invoke-virtual/range { p1 .. p1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getNc()D
    move-result-wide v12
    mul-double/2addr v8, v12
    invoke-virtual/range { p1 .. p1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getNcb()D
    move-result-wide v12
    mul-double/2addr v8, v12
  .line 405
    invoke-virtual/range { p1 .. p1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getNbb()D
    move-result-wide v12
    div-double/2addr v10, v12
  .line 407
    invoke-static { v6, v7 }, Ljava/lang/Math;->sin(D)D
    move-result-wide v12
  .line 408
    invoke-static { v6, v7 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v6
    const-wide v14, 4599166011463297925L
    add-double/2addr v14, v10
    const-wide/high16 v16, 16439
    mul-double v14, v14, v16
    mul-double/2addr v14, v0
    mul-double v8, v8, v16
    const-wide/high16 v16, 16422
    mul-double v16, v16, v0
    mul-double v16, v16, v6
    add-double v8, v8, v16
    const-wide/high16 v16, 16475
    mul-double v0, v0, v16
    mul-double/2addr v0, v12
    add-double/2addr v8, v0
    div-double/2addr v14, v8
    mul-double/2addr v6, v14
    mul-double/2addr v14, v12
    const-wide v0, 4646800021772042240L
    mul-double/2addr v10, v0
    const-wide v0, 4646641692097642496L
    mul-double/2addr v0, v6
    add-double/2addr v0, v10
    const-wide/high16 v8, 16498
    mul-double/2addr v8, v14
    add-double/2addr v0, v8
    const-wide v8, 4653885274701430784L
    div-double/2addr v0, v8
    const-wide v12, 4651048534701768704L
    mul-double/2addr v12, v6
    sub-double v12, v10, v12
    const-wide v16, 4643299176749203456L
    mul-double v16, v16, v14
    sub-double v12, v12, v16
    div-double/2addr v12, v8
    const-wide v16, 4641944578423783424L
    mul-double v6, v6, v16
    sub-double/2addr v10, v6
    const-wide v6, 4663648937956081664L
    mul-double/2addr v14, v6
    sub-double/2addr v10, v14
    div-double/2addr v10, v8
  .line 417
    invoke-static { v0, v1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v6
    const-wide v8, 4628329633800288993L
    mul-double/2addr v6, v8
    invoke-static { v0, v1 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v14
    const-wide/high16 v16, 16505
    sub-double v14, v16, v14
    div-double/2addr v6, v14
    invoke-static { v2, v3, v6, v7 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v6
  .line 419
    invoke-static { v0, v1 }, Ljava/lang/Math;->signum(D)D
    move-result-wide v0
    invoke-virtual/range { p1 .. p1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getFl()D
    move-result-wide v14
    div-double v14, v4, v14
    mul-double/2addr v0, v14
    const-wide v14, 4612543846927839427L
    invoke-static { v6, v7, v14, v15 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v6
    mul-double/2addr v0, v6
  .line 420
    invoke-static { v12, v13 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v6
    mul-double/2addr v6, v8
    invoke-static { v12, v13 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v18
    sub-double v18, v16, v18
    div-double v6, v6, v18
    invoke-static { v2, v3, v6, v7 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v6
  .line 422
    invoke-static { v12, v13 }, Ljava/lang/Math;->signum(D)D
    move-result-wide v12
    invoke-virtual/range { p1 .. p1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getFl()D
    move-result-wide v18
    div-double v18, v4, v18
    mul-double v12, v12, v18
    invoke-static { v6, v7, v14, v15 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v6
    mul-double/2addr v12, v6
  .line 423
    invoke-static { v10, v11 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v6
    mul-double/2addr v6, v8
    invoke-static { v10, v11 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v8
    sub-double v16, v16, v8
    div-double v6, v6, v16
    invoke-static { v2, v3, v6, v7 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v2
  .line 425
    invoke-static { v10, v11 }, Ljava/lang/Math;->signum(D)D
    move-result-wide v6
    invoke-virtual/range { p1 .. p1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getFl()D
    move-result-wide v8
    div-double/2addr v4, v8
    mul-double/2addr v6, v4
    invoke-static { v2, v3, v14, v15 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v2
    mul-double/2addr v6, v2
  .line 426
    invoke-virtual/range { p1 .. p1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getRgbD()[D
    move-result-object v2
    const/4 v3, 0
    aget-wide v4, v2, v3
    div-double/2addr v0, v4
  .line 427
    invoke-virtual/range { p1 .. p1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getRgbD()[D
    move-result-object v2
    const/4 v4, 1
    aget-wide v8, v2, v4
    div-double/2addr v12, v8
  .line 428
    invoke-virtual/range { p1 .. p1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->getRgbD()[D
    move-result-object v2
    const/4 v5, 2
    aget-wide v8, v2, v5
    div-double/2addr v6, v8
  .line 430
    sget-object v2, Lcom/google/android/material/color/utilities/Cam16;->CAM16RGB_TO_XYZ:[[D
  .line 431
    aget-object v8, v2, v3
    aget-wide v9, v8, v3
    mul-double/2addr v9, v0
    aget-wide v14, v8, v4
    mul-double/2addr v14, v12
    add-double/2addr v9, v14
    aget-wide v14, v8, v5
    mul-double/2addr v14, v6
    add-double/2addr v9, v14
  .line 432
    aget-object v8, v2, v4
    aget-wide v14, v8, v3
    mul-double/2addr v14, v0
    aget-wide v16, v8, v4
    mul-double v16, v16, v12
    add-double v14, v14, v16
    aget-wide v16, v8, v5
    mul-double v16, v16, v6
    add-double v14, v14, v16
  .line 433
    aget-object v2, v2, v5
    aget-wide v16, v2, v3
    mul-double v0, v0, v16
    aget-wide v16, v2, v4
    mul-double v12, v12, v16
    add-double/2addr v0, v12
    aget-wide v11, v2, v5
    mul-double/2addr v6, v11
    add-double/2addr v0, v6
    if-eqz p2, :L3
  .line 436
    aput-wide v9, p2, v3
  .line 437
    aput-wide v14, p2, v4
  .line 438
    aput-wide v0, p2, v5
    return-object p2
  :L3
    const/4 v2, 3
  .line 441
    new-array v2, v2, [D
    aput-wide v9, v2, v3
    aput-wide v14, v2, v4
    aput-wide v0, v2, v5
    return-object v2
.end method
