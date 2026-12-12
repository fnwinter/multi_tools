.class public Lcom/google/android/material/color/utilities/ColorUtils;
.super Ljava/lang/Object;
.source "ColorUtils.java"

.field final static SRGB_TO_XYZ:[[D

.field final static WHITE_POINT_D65:[D

.field final static XYZ_TO_SRGB:[[D

.method static constructor <clinit>()V
  .registers 4
    const/4 v0, 3
  .line 35
    new-array v1, v0, [D
    fill-array-data v1, :L0
    new-array v2, v0, [D
    fill-array-data v2, :L1
    new-array v3, v0, [D
    fill-array-data v3, :L2
    filled-new-array { v1, v2, v3 }, [[D
    move-result-object v1
    sput-object v1, Lcom/google/android/material/color/utilities/ColorUtils;->SRGB_TO_XYZ:[[D
  .line 42
    new-array v1, v0, [D
    fill-array-data v1, :L3
    new-array v2, v0, [D
    fill-array-data v2, :L4
    new-array v3, v0, [D
    fill-array-data v3, :L5
    filled-new-array { v1, v2, v3 }, [[D
    move-result-object v1
    sput-object v1, Lcom/google/android/material/color/utilities/ColorUtils;->XYZ_TO_SRGB:[[D
  .line 55
    new-array v0, v0, [D
    fill-array-data v0, :L6
    sput-object v0, Lcom/google/android/material/color/utilities/ColorUtils;->WHITE_POINT_D65:[D
    return-void
  :L0
  .array-data 8
    -106t 124t 71t -24t -62t 99t -38t 63t
    121t 44t 75t -82t 65t -29t -42t 63t
    94t 93t 62t 39t -9t 26t -57t 63t
  .end array-data
  :L1
  .array-data 8
    -68t -106t -112t 15t 122t 54t -53t 63t
    -91t 44t 67t 28t -21t -30t -26t 63t
    93t 109t -59t -2t -78t 123t -78t 63t
  .end array-data
  :L2
  .array-data 8
    37t 28t 64t -32t -3t -56t -109t 63t
    -50t 52t -60t 37t -123t -127t -66t 63t
    48t -57t -64t 116t 57t 105t -18t 63t
  .end array-data
  :L3
  .array-data 8
    43t -109t -38t 80t 87t -18t 9t 64t
    -100t -120t -13t -35t 70t -102t -8t -65t
    -108t 91t -30t -17t 55t -19t -33t -65t
  .end array-data
  :L4
  .array-data 8
    -124t 26t -19t -26t 60t 3t -17t -65t
    29t 120t 4t 90t -96t 3t -2t 63t
    103t -45t -64t -79t 30t 72t -91t 63t
  .end array-data
  :L5
  .array-data 8
    -17t -26t -29t -15t 88t 122t -84t 63t
    2t -96t -13t -102t 52t 27t -54t -65t
    -4t 29t -124t 123t 53t -22t -16t 63t
  .end array-data
  :L6
  .array-data 8
    94t -70t 73t 12t 2t -61t 87t 64t
    0t 0t 0t 0t 0t 0t 89t 64t
    -115t -105t 110t 18t -125t 56t 91t 64t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static alphaFromArgb(I)I
  .registers 1
    shr-int/lit8 p0, p0, 24
    and-int/lit16 p0, p0, 255
    return p0
.end method

.method public static argbFromLab(DDD)I
  .registers 15
  .line 117
    sget-object v0, Lcom/google/android/material/color/utilities/ColorUtils;->WHITE_POINT_D65:[D
    const-wide/high16 v1, 16432
    add-double/2addr p0, v1
    const-wide/high16 v1, 16477
    div-double/2addr p0, v1
    const-wide v1, 4647503709213818880L
    div-double/2addr p2, v1
    add-double/2addr p2, p0
    const-wide/high16 v1, 16489
    div-double/2addr p4, v1
    sub-double p4, p0, p4
  .line 121
    invoke-static { p2, p3 }, Lcom/google/android/material/color/utilities/ColorUtils;->labInvf(D)D
    move-result-wide p2
  .line 122
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/ColorUtils;->labInvf(D)D
    move-result-wide p0
  .line 123
    invoke-static { p4, p5 }, Lcom/google/android/material/color/utilities/ColorUtils;->labInvf(D)D
    move-result-wide p4
    const/4 v1, 0
  .line 124
    aget-wide v1, v0, v1
    mul-double v3, p2, v1
    const/4 p2, 1
  .line 125
    aget-wide p2, v0, p2
    mul-double v5, p0, p2
    const/4 p0, 2
  .line 126
    aget-wide p0, v0, p0
    mul-double v7, p4, p0
  .line 127
    invoke-static/range { v3 .. v8 }, Lcom/google/android/material/color/utilities/ColorUtils;->argbFromXyz(DDD)I
    move-result p0
    return p0
.end method

.method public static argbFromLinrgb([D)I
  .registers 5
    const/4 v0, 0
  .line 64
    aget-wide v0, p0, v0
    invoke-static { v0, v1 }, Lcom/google/android/material/color/utilities/ColorUtils;->delinearized(D)I
    move-result v0
    const/4 v1, 1
  .line 65
    aget-wide v1, p0, v1
    invoke-static { v1, v2 }, Lcom/google/android/material/color/utilities/ColorUtils;->delinearized(D)I
    move-result v1
    const/4 v2, 2
  .line 66
    aget-wide v2, p0, v2
    invoke-static { v2, v3 }, Lcom/google/android/material/color/utilities/ColorUtils;->delinearized(D)I
    move-result p0
  .line 67
    invoke-static { v0, v1, p0 }, Lcom/google/android/material/color/utilities/ColorUtils;->argbFromRgb(III)I
    move-result p0
    return p0
.end method

.method public static argbFromLstar(D)I
  .registers 2
  .line 164
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/ColorUtils;->yFromLstar(D)D
    move-result-wide p0
  .line 165
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/ColorUtils;->delinearized(D)I
    move-result p0
  .line 166
    invoke-static { p0, p0, p0 }, Lcom/google/android/material/color/utilities/ColorUtils;->argbFromRgb(III)I
    move-result p0
    return p0
.end method

.method public static argbFromRgb(III)I
  .registers 4
    and-int/lit16 p0, p0, 255
    shl-int/lit8 p0, p0, 16
    const/high16 v0, -256
    or-int/2addr p0, v0
    and-int/lit16 p1, p1, 255
    shl-int/lit8 p1, p1, 8
    or-int/2addr p0, p1
    and-int/lit16 p1, p2, 255
    or-int/2addr p0, p1
    return p0
.end method

.method public static argbFromXyz(DDD)I
  .registers 17
  .line 97
    sget-object v0, Lcom/google/android/material/color/utilities/ColorUtils;->XYZ_TO_SRGB:[[D
    const/4 v1, 0
  .line 98
    aget-object v2, v0, v1
    aget-wide v3, v2, v1
    mul-double/2addr v3, p0
    const/4 v5, 1
    aget-wide v6, v2, v5
    mul-double/2addr v6, p2
    add-double/2addr v3, v6
    const/4 v6, 2
    aget-wide v7, v2, v6
    mul-double/2addr v7, p4
    add-double/2addr v3, v7
  .line 99
    aget-object v2, v0, v5
    aget-wide v7, v2, v1
    mul-double/2addr v7, p0
    aget-wide v9, v2, v5
    mul-double/2addr v9, p2
    add-double/2addr v7, v9
    aget-wide v9, v2, v6
    mul-double/2addr v9, p4
    add-double/2addr v7, v9
  .line 100
    aget-object v0, v0, v6
    aget-wide v1, v0, v1
    mul-double/2addr v1, p0
    aget-wide v9, v0, v5
    mul-double/2addr v9, p2
    add-double/2addr v1, v9
    aget-wide v5, v0, v6
    mul-double/2addr v5, p4
    add-double/2addr v1, v5
  .line 101
    invoke-static { v3, v4 }, Lcom/google/android/material/color/utilities/ColorUtils;->delinearized(D)I
    move-result v0
  .line 102
    invoke-static { v7, v8 }, Lcom/google/android/material/color/utilities/ColorUtils;->delinearized(D)I
    move-result v3
  .line 103
    invoke-static { v1, v2 }, Lcom/google/android/material/color/utilities/ColorUtils;->delinearized(D)I
    move-result v1
  .line 104
    invoke-static { v0, v3, v1 }, Lcom/google/android/material/color/utilities/ColorUtils;->argbFromRgb(III)I
    move-result v0
    return v0
.end method

.method public static blueFromArgb(I)I
  .registers 1
    and-int/lit16 p0, p0, 255
    return p0
.end method

.method public static delinearized(D)I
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
  .line 237
    invoke-static { p0, p1, v0, v1 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide p0
    const-wide v0, 4607430116779522785L
    mul-double/2addr p0, v0
    const-wide v0, 4588087156379966505L
    sub-double/2addr p0, v0
  :L1
    const-wide v0, 4643176031446892544L
    mul-double/2addr p0, v0
  .line 239
    invoke-static { p0, p1 }, Ljava/lang/Math;->round(D)J
    move-result-wide p0
    long-to-int p0, p0
    const/4 p1, 0
    const/16 v0, 255
    invoke-static { p1, v0, p0 }, Lcom/google/android/material/color/utilities/MathUtils;->clampInt(III)I
    move-result p0
    return p0
.end method

.method public static greenFromArgb(I)I
  .registers 1
    shr-int/lit8 p0, p0, 8
    and-int/lit16 p0, p0, 255
    return p0
.end method

.method public static isOpaque(I)Z
  .registers 2
  .line 92
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/ColorUtils;->alphaFromArgb(I)I
    move-result p0
    const/16 v0, 255
    if-lt p0, v0, :L0
    const/4 p0, 1
    goto :L1
  :L0
    const/4 p0, 0
  :L1
    return p0
.end method

.method static labF(D)D
  .registers 4
    const-wide v0, 4576259018578689238L
    cmpl-double v0, p0, v0
    if-lez v0, :L0
    const-wide v0, 4599676419421066581L
  .line 255
    invoke-static { p0, p1, v0, v1 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide p0
    return-wide p0
  :L0
    const-wide v0, 4651156694067819558L
    mul-double/2addr p0, v0
    const-wide/high16 v0, 16432
    add-double/2addr p0, v0
    const-wide/high16 v0, 16477
    div-double/2addr p0, v0
    return-wide p0
.end method

.method public static labFromArgb(I)[D
  .registers 18
  .line 137
    invoke-static/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/ColorUtils;->redFromArgb(I)I
    move-result v0
    invoke-static { v0 }, Lcom/google/android/material/color/utilities/ColorUtils;->linearized(I)D
    move-result-wide v0
  .line 138
    invoke-static/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/ColorUtils;->greenFromArgb(I)I
    move-result v2
    invoke-static { v2 }, Lcom/google/android/material/color/utilities/ColorUtils;->linearized(I)D
    move-result-wide v2
  .line 139
    invoke-static/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/ColorUtils;->blueFromArgb(I)I
    move-result v4
    invoke-static { v4 }, Lcom/google/android/material/color/utilities/ColorUtils;->linearized(I)D
    move-result-wide v4
  .line 140
    sget-object v6, Lcom/google/android/material/color/utilities/ColorUtils;->SRGB_TO_XYZ:[[D
    const/4 v7, 0
  .line 141
    aget-object v8, v6, v7
    aget-wide v9, v8, v7
    mul-double/2addr v9, v0
    const/4 v11, 1
    aget-wide v12, v8, v11
    mul-double/2addr v12, v2
    add-double/2addr v9, v12
    const/4 v12, 2
    aget-wide v13, v8, v12
    mul-double/2addr v13, v4
    add-double/2addr v9, v13
  .line 142
    aget-object v8, v6, v11
    aget-wide v13, v8, v7
    mul-double/2addr v13, v0
    aget-wide v15, v8, v11
    mul-double/2addr v15, v2
    add-double/2addr v13, v15
    aget-wide v15, v8, v12
    mul-double/2addr v15, v4
    add-double/2addr v13, v15
  .line 143
    aget-object v6, v6, v12
    aget-wide v15, v6, v7
    mul-double/2addr v15, v0
    aget-wide v0, v6, v11
    mul-double/2addr v0, v2
    add-double/2addr v15, v0
    aget-wide v0, v6, v12
    mul-double/2addr v0, v4
    add-double/2addr v15, v0
  .line 144
    sget-object v0, Lcom/google/android/material/color/utilities/ColorUtils;->WHITE_POINT_D65:[D
  .line 145
    aget-wide v1, v0, v7
    div-double/2addr v9, v1
  .line 146
    aget-wide v1, v0, v11
    div-double/2addr v13, v1
  .line 147
    aget-wide v1, v0, v12
    div-double/2addr v15, v1
  .line 148
    invoke-static { v9, v10 }, Lcom/google/android/material/color/utilities/ColorUtils;->labF(D)D
    move-result-wide v0
  .line 149
    invoke-static { v13, v14 }, Lcom/google/android/material/color/utilities/ColorUtils;->labF(D)D
    move-result-wide v2
  .line 150
    invoke-static/range { v15 .. v16 }, Lcom/google/android/material/color/utilities/ColorUtils;->labF(D)D
    move-result-wide v4
    const-wide/high16 v8, 16477
    mul-double/2addr v8, v2
    const-wide/high16 v13, 16432
    sub-double/2addr v8, v13
    const-wide v13, 4647503709213818880L
    sub-double/2addr v0, v2
    mul-double/2addr v0, v13
    const-wide/high16 v13, 16489
    sub-double/2addr v2, v4
    mul-double/2addr v2, v13
    const/4 v4, 3
  .line 154
    new-array v4, v4, [D
    aput-wide v8, v4, v7
    aput-wide v0, v4, v11
    aput-wide v2, v4, v12
    return-object v4
.end method

.method static labInvf(D)D
  .registers 6
    mul-double v0, p0, p0
    mul-double/2addr v0, p0
    const-wide v2, 4576259018578689238L
    cmpl-double v2, v0, v2
    if-lez v2, :L0
    return-wide v0
  :L0
    const-wide/high16 v0, 16477
    mul-double/2addr p0, v0
    const-wide/high16 v0, 16432
    sub-double/2addr p0, v0
    const-wide v0, 4651156694067819558L
    div-double/2addr p0, v0
    return-wide p0
.end method

.method public static linearized(I)D
  .registers 7
    int-to-double v0, p0
    const-wide v2, 4643176031446892544L
    div-double/2addr v0, v2
    const-wide v2, 4585990271170090765L
    cmpg-double p0, v0, v2
    const-wide/high16 v2, 16473
    if-gtz p0, :L1
    const-wide v4, 4623462931452961751L
    div-double/2addr v0, v4
  :L0
    mul-double/2addr v0, v2
    return-wide v0
  :L1
    const-wide v4, 4588087156379966505L
    add-double/2addr v0, v4
    const-wide v4, 4607430116779522785L
    div-double/2addr v0, v4
    const-wide v4, 4612586738352862003L
  .line 221
    invoke-static { v0, v1, v4, v5 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    goto :L0
.end method

.method public static lstarFromArgb(I)D
  .registers 5
  .line 176
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/ColorUtils;->xyzFromArgb(I)[D
    move-result-object p0
    const/4 v0, 1
    aget-wide v0, p0, v0
    const-wide/high16 v2, 16473
    div-double/2addr v0, v2
  .line 177
    invoke-static { v0, v1 }, Lcom/google/android/material/color/utilities/ColorUtils;->labF(D)D
    move-result-wide v0
    const-wide/high16 v2, 16477
    mul-double/2addr v0, v2
    const-wide/high16 v2, 16432
    sub-double/2addr v0, v2
    return-wide v0
.end method

.method public static lstarFromY(D)D
  .registers 4
    const-wide/high16 v0, 16473
    div-double/2addr p0, v0
  .line 207
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/ColorUtils;->labF(D)D
    move-result-wide p0
    const-wide/high16 v0, 16477
    mul-double/2addr p0, v0
    const-wide/high16 v0, 16432
    sub-double/2addr p0, v0
    return-wide p0
.end method

.method public static redFromArgb(I)I
  .registers 1
    shr-int/lit8 p0, p0, 16
    and-int/lit16 p0, p0, 255
    return p0
.end method

.method public static whitePointD65()[D
  .registers 1
  .line 248
    sget-object v0, Lcom/google/android/material/color/utilities/ColorUtils;->WHITE_POINT_D65:[D
    return-object v0
.end method

.method public static xyzFromArgb(I)[D
  .registers 8
  .line 109
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/ColorUtils;->redFromArgb(I)I
    move-result v0
    invoke-static { v0 }, Lcom/google/android/material/color/utilities/ColorUtils;->linearized(I)D
    move-result-wide v0
  .line 110
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/ColorUtils;->greenFromArgb(I)I
    move-result v2
    invoke-static { v2 }, Lcom/google/android/material/color/utilities/ColorUtils;->linearized(I)D
    move-result-wide v2
  .line 111
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/ColorUtils;->blueFromArgb(I)I
    move-result p0
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/ColorUtils;->linearized(I)D
    move-result-wide v4
    const/4 p0, 3
  .line 112
    new-array p0, p0, [D
    const/4 v6, 0
    aput-wide v0, p0, v6
    const/4 v0, 1
    aput-wide v2, p0, v0
    const/4 v0, 2
    aput-wide v4, p0, v0
    sget-object v0, Lcom/google/android/material/color/utilities/ColorUtils;->SRGB_TO_XYZ:[[D
    invoke-static { p0, v0 }, Lcom/google/android/material/color/utilities/MathUtils;->matrixMultiply([D[[D)[D
    move-result-object p0
    return-object p0
.end method

.method public static yFromLstar(D)D
  .registers 4
    const-wide/high16 v0, 16432
    add-double/2addr p0, v0
    const-wide/high16 v0, 16477
    div-double/2addr p0, v0
  .line 192
    invoke-static { p0, p1 }, Lcom/google/android/material/color/utilities/ColorUtils;->labInvf(D)D
    move-result-wide p0
    const-wide/high16 v0, 16473
    mul-double/2addr p0, v0
    return-wide p0
.end method
