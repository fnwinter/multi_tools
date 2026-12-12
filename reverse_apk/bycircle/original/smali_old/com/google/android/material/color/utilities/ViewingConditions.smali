.class public final Lcom/google/android/material/color/utilities/ViewingConditions;
.super Ljava/lang/Object;
.source "ViewingConditions.java"

.field public final static DEFAULT:Lcom/google/android/material/color/utilities/ViewingConditions;

.field private final aw:D

.field private final c:D

.field private final fl:D

.field private final flRoot:D

.field private final n:D

.field private final nbb:D

.field private final nc:D

.field private final ncb:D

.field private final rgbD:[D

.field private final z:D

.method static constructor <clinit>()V
  .registers 2
    const-wide/high16 v0, 16457
  .line 40
    invoke-static { v0, v1 }, Lcom/google/android/material/color/utilities/ViewingConditions;->defaultWithBackgroundLstar(D)Lcom/google/android/material/color/utilities/ViewingConditions;
    move-result-object v0
    sput-object v0, Lcom/google/android/material/color/utilities/ViewingConditions;->DEFAULT:Lcom/google/android/material/color/utilities/ViewingConditions;
    return-void
.end method

.method private constructor <init>(DDDDDD[DDDD)V
  .registers 23
    move-object v0, p0
  .line 197
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    move-wide v1, p1
  .line 198
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/ViewingConditions;->n:D
    move-wide v1, p3
  .line 199
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/ViewingConditions;->aw:D
    move-wide v1, p5
  .line 200
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/ViewingConditions;->nbb:D
    move-wide v1, p7
  .line 201
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/ViewingConditions;->ncb:D
    move-wide v1, p9
  .line 202
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/ViewingConditions;->c:D
    move-wide v1, p11
  .line 203
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/ViewingConditions;->nc:D
    move-object/from16 v1, p13
  .line 204
    iput-object v1, v0, Lcom/google/android/material/color/utilities/ViewingConditions;->rgbD:[D
    move-wide/from16 v1, p14
  .line 205
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/ViewingConditions;->fl:D
    move-wide/from16 v1, p16
  .line 206
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/ViewingConditions;->flRoot:D
    move-wide/from16 v1, p18
  .line 207
    iput-wide v1, v0, Lcom/google/android/material/color/utilities/ViewingConditions;->z:D
    return-void
.end method

.method public static defaultWithBackgroundLstar(D)Lcom/google/android/material/color/utilities/ViewingConditions;
  .registers 10
  .line 174
    invoke-static { }, Lcom/google/android/material/color/utilities/ColorUtils;->whitePointD65()[D
    move-result-object v0
    const-wide/high16 v1, 16457
  .line 175
    invoke-static { v1, v2 }, Lcom/google/android/material/color/utilities/ColorUtils;->yFromLstar(D)D
    move-result-wide v1
    const-wide v3, 4634156444089534796L
    mul-double/2addr v1, v3
    const-wide/high16 v3, 16473
    div-double/2addr v1, v3
    const-wide/high16 v5, 16384
    const/4 v7, 0
    move-wide v3, p0
  .line 173
    invoke-static/range { v0 .. v7 }, Lcom/google/android/material/color/utilities/ViewingConditions;->make([DDDDZ)Lcom/google/android/material/color/utilities/ViewingConditions;
    move-result-object p0
    return-object p0
.end method

.method public static make([DDDDZ)Lcom/google/android/material/color/utilities/ViewingConditions;
  .registers 51
    move-wide/from16 v0, p1
    const-wide v2, 4591870180066957722L
    move-wide/from16 v4, p3
  .line 119
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->max(DD)D
    move-result-wide v4
  .line 121
    sget-object v6, Lcom/google/android/material/color/utilities/Cam16;->XYZ_TO_CAM16RGB:[[D
    const/4 v7, 0
  .line 123
    aget-wide v8, p0, v7
    aget-object v10, v6, v7
    aget-wide v11, v10, v7
    mul-double/2addr v11, v8
    const/4 v13, 1
    aget-wide v14, p0, v13
    aget-wide v16, v10, v13
    mul-double v16, v16, v14
    add-double v11, v11, v16
    const/16 v16, 2
    aget-wide v17, p0, v16
    aget-wide v19, v10, v16
    mul-double v19, v19, v17
    add-double v11, v11, v19
  .line 124
    aget-object v10, v6, v13
    aget-wide v19, v10, v7
    mul-double v19, v19, v8
    aget-wide v21, v10, v13
    mul-double v21, v21, v14
    add-double v19, v19, v21
    aget-wide v21, v10, v16
    mul-double v21, v21, v17
    add-double v19, v19, v21
  .line 125
    aget-object v6, v6, v16
    aget-wide v21, v6, v7
    mul-double v8, v8, v21
    aget-wide v21, v6, v13
    mul-double v14, v14, v21
    add-double/2addr v8, v14
    aget-wide v14, v6, v16
    mul-double v17, v17, v14
    add-double v8, v8, v17
    const-wide/high16 v14, 16420
    div-double v17, p5, v14
    const-wide v21, 4605380978949069210L
    add-double v34, v17, v21
    const-wide v17, 4606281698874543309L
    cmpl-double v6, v34, v17
    if-ltz v6, :L0
    sub-double v17, v34, v17
    mul-double v25, v17, v14
    const-wide v21, 4603489467105573601L
    const-wide v23, 4604390187031047700L
  .line 129
    invoke-static/range { v21 .. v26 }, Lcom/google/android/material/color/utilities/MathUtils;->lerp(DDD)D
    move-result-wide v14
    goto :L1
  :L0
    sub-double v17, v34, v21
    mul-double v25, v17, v14
    const-wide v21, 4602903999154015437L
    const-wide v23, 4603489467105573601L
  .line 130
    invoke-static/range { v21 .. v26 }, Lcom/google/android/material/color/utilities/MathUtils;->lerp(DDD)D
    move-result-wide v14
  :L1
    move-wide/from16 v32, v14
    const-wide/high16 v14, 16368
    if-eqz p7, :L2
    move-wide/from16 v25, v14
    goto :L3
  :L2
    neg-double v2, v0
    const-wide/high16 v21, 16453
    sub-double v2, v2, v21
    const-wide/high16 v21, 16471
    div-double v2, v2, v21
  .line 134
    invoke-static { v2, v3 }, Ljava/lang/Math;->exp(D)D
    move-result-wide v2
    const-wide v21, 4598675619503873138L
    mul-double v2, v2, v21
    sub-double v2, v14, v2
    mul-double v2, v2, v34
    move-wide/from16 v25, v2
  :L3
    const-wide/16 v21, 0
    const-wide/high16 v23, 16368
  .line 135
    invoke-static/range { v21 .. v26 }, Lcom/google/android/material/color/utilities/MathUtils;->clampDouble(DDD)D
    move-result-wide v2
    const-wide/high16 v21, 16473
    div-double v23, v21, v11
    mul-double v23, v23, v2
    add-double v23, v23, v14
    sub-double v23, v23, v2
    div-double v25, v21, v19
    mul-double v25, v25, v2
    add-double v25, v25, v14
    sub-double v25, v25, v2
    div-double v27, v21, v8
    mul-double v27, v27, v2
    add-double v27, v27, v14
    sub-double v27, v27, v2
    const/4 v2, 3
  .line 137
    new-array v3, v2, [D
    move-object/from16 v36, v3
    aput-wide v23, v3, v7
    aput-wide v25, v3, v13
    aput-wide v27, v3, v16
    const-wide/high16 v23, 16404
    mul-double v23, v23, v0
    add-double v25, v23, v14
    div-double v25, v14, v25
    mul-double v27, v25, v25
    mul-double v27, v27, v25
    mul-double v27, v27, v25
    sub-double v14, v14, v27
    mul-double v27, v27, v0
    const-wide v0, 4591870180066957722L
    mul-double/2addr v0, v14
    mul-double/2addr v0, v14
  .line 144
    invoke-static/range { v23 .. v24 }, Ljava/lang/Math;->cbrt(D)D
    move-result-wide v14
    mul-double/2addr v0, v14
    add-double v0, v27, v0
    move-wide/from16 v37, v0
  .line 145
    invoke-static { v4, v5 }, Lcom/google/android/material/color/utilities/ColorUtils;->yFromLstar(D)D
    move-result-wide v4
    aget-wide v14, p0, v13
    div-double/2addr v4, v14
    move-wide/from16 v24, v4
    const-wide v14, 4609344146621155246L
  .line 146
    invoke-static { v4, v5 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v17
    add-double v41, v17, v14
    const-wide v14, 4596373779694328218L
  .line 147
    invoke-static { v4, v5, v14, v15 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v4
    const-wide v14, 4604705439004963635L
    div-double/2addr v14, v4
    move-wide/from16 v28, v14
    move-wide/from16 v30, v14
  .line 149
    aget-wide v4, v3, v7
    mul-double/2addr v4, v0
    mul-double/2addr v4, v11
    div-double v4, v4, v21
    const-wide v10, 4601237667291888353L
  .line 151
    invoke-static { v4, v5, v10, v11 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v4
    aget-wide v17, v3, v13
    mul-double v17, v17, v0
    mul-double v17, v17, v19
    move-wide/from16 p0, v14
    div-double v13, v17, v21
  .line 152
    invoke-static { v13, v14, v10, v11 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v12
    aget-wide v14, v3, v16
    mul-double/2addr v14, v0
    mul-double/2addr v14, v8
    div-double v14, v14, v21
  .line 153
    invoke-static { v14, v15, v10, v11 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v8
    new-array v3, v2, [D
    aput-wide v4, v3, v7
    const/4 v4, 1
    aput-wide v12, v3, v4
    aput-wide v8, v3, v16
  .line 156
    aget-wide v5, v3, v7
    const-wide/high16 v8, 16505
    mul-double v10, v5, v8
    const-wide v12, 4628329633800288993L
    add-double/2addr v5, v12
    div-double/2addr v10, v5
    aget-wide v5, v3, v4
    mul-double v14, v5, v8
    add-double/2addr v5, v12
    div-double/2addr v14, v5
    aget-wide v5, v3, v16
    mul-double/2addr v8, v5
    add-double/2addr v5, v12
    div-double/2addr v8, v5
    new-array v2, v2, [D
    aput-wide v10, v2, v7
    aput-wide v14, v2, v4
    aput-wide v8, v2, v16
    const-wide/high16 v5, 16384
  .line 163
    aget-wide v7, v2, v7
    mul-double/2addr v7, v5
    aget-wide v3, v2, v4
    add-double/2addr v7, v3
    const-wide v3, 4587366580439587226L
    aget-wide v5, v2, v16
    mul-double/2addr v5, v3
    add-double/2addr v7, v5
    move-wide/from16 v14, p0
    mul-double v26, v7, v14
  .line 164
    new-instance v2, Lcom/google/android/material/color/utilities/ViewingConditions;
    move-object/from16 v23, v2
    const-wide/high16 v3, 16336
    invoke-static { v0, v1, v3, v4 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v39
    invoke-direct/range { v23 .. v42 }, Lcom/google/android/material/color/utilities/ViewingConditions;-><init>(DDDDDD[DDDD)V
    return-object v2
.end method

.method public getAw()D
  .registers 3
  .line 54
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/ViewingConditions;->aw:D
    return-wide v0
.end method

.method getC()D
  .registers 3
  .line 70
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/ViewingConditions;->c:D
    return-wide v0
.end method

.method getFl()D
  .registers 3
  .line 82
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/ViewingConditions;->fl:D
    return-wide v0
.end method

.method public getFlRoot()D
  .registers 3
  .line 86
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/ViewingConditions;->flRoot:D
    return-wide v0
.end method

.method public getN()D
  .registers 3
  .line 58
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/ViewingConditions;->n:D
    return-wide v0
.end method

.method public getNbb()D
  .registers 3
  .line 62
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/ViewingConditions;->nbb:D
    return-wide v0
.end method

.method getNc()D
  .registers 3
  .line 74
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/ViewingConditions;->nc:D
    return-wide v0
.end method

.method getNcb()D
  .registers 3
  .line 66
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/ViewingConditions;->ncb:D
    return-wide v0
.end method

.method public getRgbD()[D
  .registers 2
  .line 78
    iget-object v0, p0, Lcom/google/android/material/color/utilities/ViewingConditions;->rgbD:[D
    return-object v0
.end method

.method getZ()D
  .registers 3
  .line 90
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/ViewingConditions;->z:D
    return-wide v0
.end method
