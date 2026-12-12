.class public final Lcom/google/android/material/color/utilities/TemperatureCache;
.super Ljava/lang/Object;
.source "TemperatureCache.java"

.field private final input:Lcom/google/android/material/color/utilities/Hct;

.field private precomputedComplement:Lcom/google/android/material/color/utilities/Hct;

.field private precomputedHctsByHue:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/android/material/color/utilities/Hct;",
      ">;"
    }
  .end annotation
.end field

.field private precomputedHctsByTemp:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/android/material/color/utilities/Hct;",
      ">;"
    }
  .end annotation
.end field

.field private precomputedTempsByHct:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Lcom/google/android/material/color/utilities/Hct;",
      "Ljava/lang/Double;",
      ">;"
    }
  .end annotation
.end field

.method public static synthetic $r8$lambda$hQjdIIwNZ3zUpaMt273Bn5gwl\u002dw(Ljava/lang/Double;Ljava/lang/Double;)I
  .registers 2
    invoke-virtual { p0, p1 }, Ljava/lang/Double;->compareTo(Ljava/lang/Double;)I
    move-result p0
    return p0
.end method

.method private constructor <init>()V
  .registers 2
  .line 46
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 47
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-direct { v0 }, Ljava/lang/UnsupportedOperationException;-><init>()V
    throw v0
.end method

.method public constructor <init>(Lcom/google/android/material/color/utilities/Hct;)V
  .registers 2
  .line 57
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 58
    iput-object p1, p0, Lcom/google/android/material/color/utilities/TemperatureCache;->input:Lcom/google/android/material/color/utilities/Hct;
    return-void
.end method

.method private getColdest()Lcom/google/android/material/color/utilities/Hct;
  .registers 3
  .line 256
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getHctsByTemp()Ljava/util/List;
    move-result-object v0
    const/4 v1, 0
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/color/utilities/Hct;
    return-object v0
.end method

.method private getHctsByHue()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/google/android/material/color/utilities/Hct;",
      ">;"
    }
  .end annotation
  .registers 10
  .line 265
    iget-object v0, p0, Lcom/google/android/material/color/utilities/TemperatureCache;->precomputedHctsByHue:Ljava/util/List;
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 268
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    const-wide/16 v1, 0
  :L1
    const-wide v3, 4645040803167600640L
    cmpg-double v3, v1, v3
    if-gtz v3, :L2
  .line 270
    iget-object v3, p0, Lcom/google/android/material/color/utilities/TemperatureCache;->input:Lcom/google/android/material/color/utilities/Hct;
    invoke-virtual { v3 }, Lcom/google/android/material/color/utilities/Hct;->getChroma()D
    move-result-wide v5
    iget-object v3, p0, Lcom/google/android/material/color/utilities/TemperatureCache;->input:Lcom/google/android/material/color/utilities/Hct;
    invoke-virtual { v3 }, Lcom/google/android/material/color/utilities/Hct;->getTone()D
    move-result-wide v7
    move-wide v3, v1
    invoke-static/range { v3 .. v8 }, Lcom/google/android/material/color/utilities/Hct;->from(DDD)Lcom/google/android/material/color/utilities/Hct;
    move-result-object v3
  .line 271
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-wide/high16 v3, 16368
    add-double/2addr v1, v3
    goto :L1
  :L2
  .line 273
    invoke-static { v0 }, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/color/utilities/TemperatureCache;->precomputedHctsByHue:Ljava/util/List;
    return-object v0
.end method

.method private getHctsByTemp()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/google/android/material/color/utilities/Hct;",
      ">;"
    }
  .end annotation
  .registers 4
  .line 289
    iget-object v0, p0, Lcom/google/android/material/color/utilities/TemperatureCache;->precomputedHctsByTemp:Ljava/util/List;
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 293
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getHctsByHue()Ljava/util/List;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 294
    iget-object v1, p0, Lcom/google/android/material/color/utilities/TemperatureCache;->input:Lcom/google/android/material/color/utilities/Hct;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 295
    new-instance v1, Lcom/google/android/material/color/utilities/TemperatureCache$$ExternalSyntheticLambda0;
    invoke-direct { v1, p0 }, Lcom/google/android/material/color/utilities/TemperatureCache$$ExternalSyntheticLambda0;-><init>(Lcom/google/android/material/color/utilities/TemperatureCache;)V
    new-instance v2, Lcom/google/android/material/color/utilities/TemperatureCache$$ExternalSyntheticLambda1;
    invoke-direct { v2 }, Lcom/google/android/material/color/utilities/TemperatureCache$$ExternalSyntheticLambda1;-><init>()V
  .line 296
    invoke-static { v1, v2 }, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;Ljava/util/Comparator;)Ljava/util/Comparator;
    move-result-object v1
  .line 297
    invoke-static { v0, v1 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 298
    iput-object v0, p0, Lcom/google/android/material/color/utilities/TemperatureCache;->precomputedHctsByTemp:Ljava/util/List;
    return-object v0
.end method

.method private getTempsByHct()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Lcom/google/android/material/color/utilities/Hct;",
      "Ljava/lang/Double;",
      ">;"
    }
  .end annotation
  .registers 6
  .line 304
    iget-object v0, p0, Lcom/google/android/material/color/utilities/TemperatureCache;->precomputedTempsByHct:Ljava/util/Map;
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 308
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getHctsByHue()Ljava/util/List;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
  .line 309
    iget-object v1, p0, Lcom/google/android/material/color/utilities/TemperatureCache;->input:Lcom/google/android/material/color/utilities/Hct;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 311
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
  .line 312
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/color/utilities/Hct;
  .line 313
    invoke-static { v2 }, Lcom/google/android/material/color/utilities/TemperatureCache;->rawTemperature(Lcom/google/android/material/color/utilities/Hct;)D
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v3
    invoke-interface { v1, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L1
  :L2
  .line 316
    iput-object v1, p0, Lcom/google/android/material/color/utilities/TemperatureCache;->precomputedTempsByHct:Ljava/util/Map;
    return-object v1
.end method

.method private getWarmest()Lcom/google/android/material/color/utilities/Hct;
  .registers 3
  .line 322
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getHctsByTemp()Ljava/util/List;
    move-result-object v0
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getHctsByTemp()Ljava/util/List;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/color/utilities/Hct;
    return-object v0
.end method

.method private static isBetween(DDD)Z
  .registers 9
    cmpg-double v0, p2, p4
    const/4 v1, 0
    const/4 v2, 1
    if-gez v0, :L1
    cmpg-double p2, p2, p0
    if-gtz p2, :L0
    cmpg-double p0, p0, p4
    if-gtz p0, :L0
    move v1, v2
  :L0
    return v1
  :L1
    cmpg-double p2, p2, p0
    if-lez p2, :L2
    cmpg-double p0, p0, p4
    if-gtz p0, :L3
  :L2
    move v1, v2
  :L3
    return v1
.end method

.method public static rawTemperature(Lcom/google/android/material/color/utilities/Hct;)D
  .registers 8
  .line 245
    invoke-virtual { p0 }, Lcom/google/android/material/color/utilities/Hct;->toInt()I
    move-result p0
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/ColorUtils;->labFromArgb(I)[D
    move-result-object p0
    const/4 v0, 2
  .line 246
    aget-wide v1, p0, v0
    const/4 v3, 1
    aget-wide v4, p0, v3
    invoke-static { v1, v2, v4, v5 }, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/Math;->toDegrees(D)D
    move-result-wide v1
    invoke-static { v1, v2 }, Lcom/google/android/material/color/utilities/MathUtils;->sanitizeDegreesDouble(D)D
    move-result-wide v1
  .line 247
    aget-wide v3, p0, v3
    aget-wide v5, p0, v0
    invoke-static { v3, v4, v5, v6 }, Ljava/lang/Math;->hypot(DD)D
    move-result-wide v3
    const-wide v5, 4607497670773933343L
  .line 250
    invoke-static { v3, v4, v5, v6 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v3
    const-wide v5, 4581421828931458171L
    mul-double/2addr v3, v5
    const-wide/high16 v5, 16457
    sub-double/2addr v1, v5
  .line 251
    invoke-static { v1, v2 }, Lcom/google/android/material/color/utilities/MathUtils;->sanitizeDegreesDouble(D)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v0
    mul-double/2addr v3, v0
    const-wide/high16 v0, -16416
    add-double/2addr v3, v0
    return-wide v3
.end method

.method public getAnalogousColors()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/google/android/material/color/utilities/Hct;",
      ">;"
    }
  .end annotation
  .registers 3
    const/4 v0, 5
    const/16 v1, 12
  .line 111
    invoke-virtual { p0, v0, v1 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getAnalogousColors(II)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public getAnalogousColors(II)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II)",
      "Ljava/util/List<",
      "Lcom/google/android/material/color/utilities/Hct;",
      ">;"
    }
  .end annotation
  .registers 21
    move-object/from16 v0, p0
    move/from16 v1, p1
    move/from16 v2, p2
  .line 127
    iget-object v3, v0, Lcom/google/android/material/color/utilities/TemperatureCache;->input:Lcom/google/android/material/color/utilities/Hct;
    invoke-virtual { v3 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Math;->round(D)J
    move-result-wide v3
    long-to-int v3, v3
  .line 128
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getHctsByHue()Ljava/util/List;
    move-result-object v4
    invoke-interface { v4, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/google/android/material/color/utilities/Hct;
  .line 129
    invoke-virtual { v0, v4 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getRelativeTemperature(Lcom/google/android/material/color/utilities/Hct;)D
    move-result-wide v5
  .line 131
    new-instance v7, Ljava/util/ArrayList;
    invoke-direct { v7 }, Ljava/util/ArrayList;-><init>()V
  .line 132
    invoke-interface { v7, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-wide/16 v8, 0
    const/4 v10, 0
    move-wide v12, v8
    move v11, v10
  :L0
    const/16 v14, 360
    if-ge v11, v14, :L1
    add-int v14, v3, v11
  .line 136
    invoke-static { v14 }, Lcom/google/android/material/color/utilities/MathUtils;->sanitizeDegreesInt(I)I
    move-result v14
  .line 137
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getHctsByHue()Ljava/util/List;
    move-result-object v15
    invoke-interface { v15, v14 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v14
    check-cast v14, Lcom/google/android/material/color/utilities/Hct;
  .line 138
    invoke-virtual { v0, v14 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getRelativeTemperature(Lcom/google/android/material/color/utilities/Hct;)D
    move-result-wide v14
    sub-double v5, v14, v5
  .line 139
    invoke-static { v5, v6 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v5
    add-double/2addr v12, v5
    add-int/lit8 v11, v11, 1
    move-wide v5, v14
    goto :L0
  :L1
    int-to-double v5, v2
    div-double/2addr v12, v5
  .line 147
    invoke-virtual { v0, v4 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getRelativeTemperature(Lcom/google/android/material/color/utilities/Hct;)D
    move-result-wide v4
    const/4 v11, 1
  :L2
  .line 148
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v15
    if-ge v15, v2, :L11
    add-int v15, v3, v11
  .line 149
    invoke-static { v15 }, Lcom/google/android/material/color/utilities/MathUtils;->sanitizeDegreesInt(I)I
    move-result v15
  .line 150
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getHctsByHue()Ljava/util/List;
    move-result-object v6
    invoke-interface { v6, v15 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/google/android/material/color/utilities/Hct;
  .line 151
    invoke-virtual { v0, v6 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getRelativeTemperature(Lcom/google/android/material/color/utilities/Hct;)D
    move-result-wide v16
    sub-double v4, v16, v4
  .line 152
    invoke-static { v4, v5 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v4
    add-double/2addr v8, v4
  .line 155
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v4
    int-to-double v4, v4
    mul-double/2addr v4, v12
    cmpl-double v4, v8, v4
    if-ltz v4, :L3
    const/4 v4, 1
    goto :L4
  :L3
    move v4, v10
  :L4
    const/4 v5, 1
  :L5
    if-eqz v4, :L8
  .line 166
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v4
    if-ge v4, v2, :L8
  .line 167
    invoke-interface { v7, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 168
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v4
    add-int/2addr v4, v5
    int-to-double v14, v4
    mul-double/2addr v14, v12
    cmpl-double v4, v8, v14
    if-ltz v4, :L6
    const/4 v4, 1
    goto :L7
  :L6
    move v4, v10
  :L7
    add-int/lit8 v5, v5, 1
    const/16 v14, 360
    goto :L5
  :L8
    add-int/lit8 v11, v11, 1
    const/16 v4, 360
    if-le v11, v4, :L10
  :L9
  .line 176
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v3
    if-ge v3, v2, :L11
  .line 177
    invoke-interface { v7, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L9
  :L10
    move v14, v4
    move-wide/from16 v4, v16
    goto :L2
  :L11
  .line 183
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 184
    iget-object v3, v0, Lcom/google/android/material/color/utilities/TemperatureCache;->input:Lcom/google/android/material/color/utilities/Hct;
    invoke-interface { v2, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    int-to-double v3, v1
    const-wide/high16 v5, 16368
    sub-double/2addr v3, v5
    const-wide/high16 v5, 16384
    div-double/2addr v3, v5
  .line 186
    invoke-static { v3, v4 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v3
    double-to-int v3, v3
    const/4 v4, 1
  :L12
    add-int/lit8 v5, v3, 1
    if-ge v4, v5, :L16
    rsub-int/lit8 v5, v4, 0
  :L13
    if-gez v5, :L14
  .line 190
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v6
    add-int/2addr v5, v6
    goto :L13
  :L14
  .line 192
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v6
    if-lt v5, v6, :L15
  .line 193
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v6
    rem-int/2addr v5, v6
  :L15
  .line 195
    invoke-interface { v7, v5 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/google/android/material/color/utilities/Hct;
    invoke-interface { v2, v10, v5 }, Ljava/util/List;->add(ILjava/lang/Object;)V
    add-int/lit8 v4, v4, 1
    goto :L12
  :L16
    sub-int/2addr v1, v3
    const/4 v6, 1
  :L17
    if-ge v6, v1, :L21
    move v3, v6
  :L18
    if-gez v3, :L19
  .line 202
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v4
    add-int/2addr v3, v4
    goto :L18
  :L19
  .line 204
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v4
    if-lt v3, v4, :L20
  .line 205
    invoke-interface { v7 }, Ljava/util/List;->size()I
    move-result v4
    rem-int/2addr v3, v4
  :L20
  .line 207
    invoke-interface { v7, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/android/material/color/utilities/Hct;
    invoke-interface { v2, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v6, v6, 1
    goto :L17
  :L21
    return-object v2
.end method

.method public getComplement()Lcom/google/android/material/color/utilities/Hct;
  .registers 27
    move-object/from16 v0, p0
  .line 68
    iget-object v1, v0, Lcom/google/android/material/color/utilities/TemperatureCache;->precomputedComplement:Lcom/google/android/material/color/utilities/Hct;
    if-eqz v1, :L0
    return-object v1
  :L0
  .line 72
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getColdest()Lcom/google/android/material/color/utilities/Hct;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v8
  .line 73
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getTempsByHct()Ljava/util/Map;
    move-result-object v1
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getColdest()Lcom/google/android/material/color/utilities/Hct;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Double;
    invoke-virtual { v1 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v10
  .line 75
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getWarmest()Lcom/google/android/material/color/utilities/Hct;
    move-result-object v1
    invoke-virtual { v1 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v12
  .line 76
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getTempsByHct()Ljava/util/Map;
    move-result-object v1
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getWarmest()Lcom/google/android/material/color/utilities/Hct;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Double;
    invoke-virtual { v1 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v1
    sub-double v14, v1, v10
  .line 78
    iget-object v1, v0, Lcom/google/android/material/color/utilities/TemperatureCache;->input:Lcom/google/android/material/color/utilities/Hct;
    invoke-virtual { v1 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v2
    move-wide v4, v8
    move-wide v6, v12
    invoke-static/range { v2 .. v7 }, Lcom/google/android/material/color/utilities/TemperatureCache;->isBetween(DDD)Z
    move-result v1
    if-eqz v1, :L1
    move-wide/from16 v16, v12
    goto :L2
  :L1
    move-wide/from16 v16, v8
  :L2
    if-eqz v1, :L3
    goto :L4
  :L3
    move-wide v8, v12
  :L4
  .line 83
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getHctsByHue()Ljava/util/List;
    move-result-object v1
    iget-object v2, v0, Lcom/google/android/material/color/utilities/TemperatureCache;->input:Lcom/google/android/material/color/utilities/Hct;
    invoke-virtual { v2 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v2
    invoke-static { v2, v3 }, Ljava/lang/Math;->round(D)J
    move-result-wide v2
    long-to-int v2, v2
    invoke-interface { v1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/android/material/color/utilities/Hct;
  .line 85
    iget-object v2, v0, Lcom/google/android/material/color/utilities/TemperatureCache;->input:Lcom/google/android/material/color/utilities/Hct;
    invoke-virtual { v0, v2 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getRelativeTemperature(Lcom/google/android/material/color/utilities/Hct;)D
    move-result-wide v2
    const-wide/high16 v12, 16368
    sub-double v18, v12, v2
    const-wide v2, 4652007308841189376L
    const-wide/16 v4, 0
    move-wide/from16 v20, v2
    move-wide/from16 v22, v4
  :L5
    const-wide v2, 4645040803167600640L
    cmpg-double v2, v22, v2
    if-gtz v2, :L8
    mul-double v2, v12, v22
    add-double v2, v16, v2
  .line 89
    invoke-static { v2, v3 }, Lcom/google/android/material/color/utilities/MathUtils;->sanitizeDegreesDouble(D)D
    move-result-wide v24
    move-wide/from16 v2, v24
    move-wide/from16 v4, v16
    move-wide v6, v8
  .line 90
    invoke-static/range { v2 .. v7 }, Lcom/google/android/material/color/utilities/TemperatureCache;->isBetween(DDD)Z
    move-result v2
    if-nez v2, :L6
    goto :L7
  :L6
  .line 93
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getHctsByHue()Ljava/util/List;
    move-result-object v2
    invoke-static/range { v24 .. v25 }, Ljava/lang/Math;->round(D)J
    move-result-wide v3
    long-to-int v3, v3
    invoke-interface { v2, v3 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/color/utilities/Hct;
  .line 94
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getTempsByHct()Ljava/util/Map;
    move-result-object v3
    invoke-interface { v3, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Double;
    invoke-virtual { v3 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v3
    sub-double/2addr v3, v10
    div-double/2addr v3, v14
    sub-double v3, v18, v3
  .line 95
    invoke-static { v3, v4 }, Ljava/lang/Math;->abs(D)D
    move-result-wide v3
    cmpg-double v5, v3, v20
    if-gez v5, :L7
    move-object v1, v2
    move-wide/from16 v20, v3
  :L7
    add-double v22, v22, v12
    goto :L5
  :L8
  .line 101
    iput-object v1, v0, Lcom/google/android/material/color/utilities/TemperatureCache;->precomputedComplement:Lcom/google/android/material/color/utilities/Hct;
    return-object v1
.end method

.method public getRelativeTemperature(Lcom/google/android/material/color/utilities/Hct;)D
  .registers 8
  .line 220
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getTempsByHct()Ljava/util/Map;
    move-result-object v0
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getWarmest()Lcom/google/android/material/color/utilities/Hct;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Double;
    invoke-virtual { v0 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v0
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getTempsByHct()Ljava/util/Map;
    move-result-object v2
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getColdest()Lcom/google/android/material/color/utilities/Hct;
    move-result-object v3
    invoke-interface { v2, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Double;
    invoke-virtual { v2 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v2
    sub-double/2addr v0, v2
  .line 221
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getTempsByHct()Ljava/util/Map;
    move-result-object v2
    invoke-interface { v2, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Double;
    invoke-virtual { p1 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v2
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getTempsByHct()Ljava/util/Map;
    move-result-object p1
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getColdest()Lcom/google/android/material/color/utilities/Hct;
    move-result-object v4
    invoke-interface { p1, v4 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Double;
    invoke-virtual { p1 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v4
    sub-double/2addr v2, v4
    const-wide/16 v4, 0
    cmpl-double p1, v0, v4
    if-nez p1, :L0
    const-wide/high16 v0, 16352
    return-wide v0
  :L0
    div-double/2addr v2, v0
    return-wide v2
.end method

.method synthetic lambda$getHctsByTemp$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dcolor\u002dutilities\u002dTemperatureCache(Lcom/google/android/material/color/utilities/Hct;)Ljava/lang/Double;
  .registers 3
  .line 296
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/TemperatureCache;->getTempsByHct()Ljava/util/Map;
    move-result-object v0
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Double;
    return-object p1
.end method
