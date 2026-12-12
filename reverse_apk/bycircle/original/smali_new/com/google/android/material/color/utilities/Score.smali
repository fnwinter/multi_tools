.class public final Lcom/google/android/material/color/utilities/Score;
.super Ljava/lang/Object;
.source "Score.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/color/utilities/Score$ScoredHCT;,
    Lcom/google/android/material/color/utilities/Score$ScoredComparator;
  }
.end annotation

.field private final static BLUE_500:I = -12417548

.field private final static CUTOFF_CHROMA:D = 5.0D

.field private final static CUTOFF_EXCITED_PROPORTION:D = 0.01D

.field private final static MAX_COLOR_COUNT:I = 4

.field private final static TARGET_CHROMA:D = 48.0D

.field private final static WEIGHT_CHROMA_ABOVE:D = 0.3D

.field private final static WEIGHT_CHROMA_BELOW:D = 0.1D

.field private final static WEIGHT_PROPORTION:D = 0.7D

.method private constructor <init>()V
  .registers 1
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static score(Ljava/util/Map;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;)",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 4
    const v0, -12417548
    const/4 v1, 1
    const/4 v2, 4
  .line 53
    invoke-static { p0, v2, v0, v1 }, Lcom/google/android/material/color/utilities/Score;->score(Ljava/util/Map;IIZ)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static score(Ljava/util/Map;I)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;I)",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 4
    const v0, -12417548
    const/4 v1, 1
  .line 57
    invoke-static { p0, p1, v0, v1 }, Lcom/google/android/material/color/utilities/Score;->score(Ljava/util/Map;IIZ)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static score(Ljava/util/Map;II)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;II)",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 4
    const/4 v0, 1
  .line 62
    invoke-static { p0, p1, p2, v0 }, Lcom/google/android/material/color/utilities/Score;->score(Ljava/util/Map;IIZ)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static score(Ljava/util/Map;IIZ)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;IIZ)",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 16
  .line 87
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    const/16 v1, 360
  .line 88
    new-array v2, v1, [I
  .line 90
    invoke-interface { p0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p0
    invoke-interface { p0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p0
    const-wide/16 v3, 0
  :L0
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L1
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/util/Map$Entry;
  .line 91
    invoke-interface { v5 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/Integer;
    invoke-virtual { v6 }, Ljava/lang/Integer;->intValue()I
    move-result v6
    invoke-static { v6 }, Lcom/google/android/material/color/utilities/Hct;->fromInt(I)Lcom/google/android/material/color/utilities/Hct;
    move-result-object v6
  .line 92
    invoke-interface { v0, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 93
    invoke-virtual { v6 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v6
    invoke-static { v6, v7 }, Ljava/lang/Math;->floor(D)D
    move-result-wide v6
    double-to-int v6, v6
  .line 94
    invoke-interface { v5 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/Integer;
    invoke-virtual { v5 }, Ljava/lang/Integer;->intValue()I
    move-result v5
  .line 95
    aget v7, v2, v6
    add-int/2addr v7, v5
    aput v7, v2, v6
    int-to-double v5, v5
    add-double/2addr v3, v5
    goto :L0
  :L1
  .line 100
    new-array p0, v1, [D
    const/4 v5, 0
  :L2
    if-ge v5, v1, :L5
  .line 102
    aget v6, v2, v5
    int-to-double v6, v6
    div-double/2addr v6, v3
    add-int/lit8 v8, v5, -14
  :L3
    add-int/lit8 v9, v5, 16
    if-ge v8, v9, :L4
  .line 104
    invoke-static { v8 }, Lcom/google/android/material/color/utilities/MathUtils;->sanitizeDegreesInt(I)I
    move-result v9
  .line 105
    aget-wide v10, p0, v9
    add-double/2addr v10, v6
    aput-wide v10, p0, v9
    add-int/lit8 v8, v8, 1
    goto :L3
  :L4
    add-int/lit8 v5, v5, 1
    goto :L2
  :L5
  .line 111
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 112
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L6
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L10
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/color/utilities/Hct;
  .line 113
    invoke-virtual { v2 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Math;->round(D)J
    move-result-wide v3
    long-to-int v3, v3
    invoke-static { v3 }, Lcom/google/android/material/color/utilities/MathUtils;->sanitizeDegreesInt(I)I
    move-result v3
  .line 114
    aget-wide v3, p0, v3
    if-eqz p3, :L7
  .line 115
    invoke-virtual { v2 }, Lcom/google/android/material/color/utilities/Hct;->getChroma()D
    move-result-wide v5
    const-wide/high16 v7, 16404
    cmpg-double v5, v5, v7
    if-ltz v5, :L6
    const-wide v5, 4576918229304087675L
    cmpg-double v5, v3, v5
    if-gtz v5, :L7
    goto :L6
  :L7
    const-wide/high16 v5, 16473
    mul-double/2addr v3, v5
    const-wide v5, 4604480259023595110L
    mul-double/2addr v3, v5
  .line 121
    invoke-virtual { v2 }, Lcom/google/android/material/color/utilities/Hct;->getChroma()D
    move-result-wide v5
    const-wide/high16 v7, 16456
    cmpg-double v5, v5, v7
    if-gez v5, :L8
    const-wide v5, 4591870180066957722L
    goto :L9
  :L8
    const-wide v5, 4599075939470750515L
  :L9
  .line 122
    invoke-virtual { v2 }, Lcom/google/android/material/color/utilities/Hct;->getChroma()D
    move-result-wide v9
    sub-double/2addr v9, v7
    mul-double/2addr v9, v5
    add-double/2addr v3, v9
  .line 124
    new-instance v5, Lcom/google/android/material/color/utilities/Score$ScoredHCT;
    invoke-direct { v5, v2, v3, v4 }, Lcom/google/android/material/color/utilities/Score$ScoredHCT;-><init>(Lcom/google/android/material/color/utilities/Hct;D)V
    invoke-interface { v1, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L6
  :L10
  .line 127
    new-instance p0, Lcom/google/android/material/color/utilities/Score$ScoredComparator;
    invoke-direct { p0 }, Lcom/google/android/material/color/utilities/Score$ScoredComparator;-><init>()V
    invoke-static { v1, p0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
  .line 133
    new-instance p0, Ljava/util/ArrayList;
    invoke-direct { p0 }, Ljava/util/ArrayList;-><init>()V
    const/16 p3, 90
  :L11
    const/16 v0, 15
    if-lt p3, v0, :L18
  .line 135
    invoke-interface { p0 }, Ljava/util/List;->clear()V
  .line 136
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L12
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L16
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/android/material/color/utilities/Score$ScoredHCT;
  .line 137
    iget-object v2, v2, Lcom/google/android/material/color/utilities/Score$ScoredHCT;->hct:Lcom/google/android/material/color/utilities/Hct;
  .line 139
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
  :L13
    invoke-interface { v3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L14
    invoke-interface { v3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/google/android/material/color/utilities/Hct;
  .line 140
    invoke-virtual { v2 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v5
    invoke-virtual { v4 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v7
    invoke-static { v5, v6, v7, v8 }, Lcom/google/android/material/color/utilities/MathUtils;->differenceDegrees(DD)D
    move-result-wide v4
    int-to-double v6, p3
    cmpg-double v4, v4, v6
    if-gez v4, :L13
    goto :L15
  :L14
  .line 146
    invoke-interface { p0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L15
  .line 148
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v2
    if-lt v2, p1, :L12
  :L16
  .line 152
    invoke-interface { p0 }, Ljava/util/List;->size()I
    move-result v0
    if-lt v0, p1, :L17
    goto :L18
  :L17
    add-int/lit8 p3, p3, -1
    goto :L11
  :L18
  .line 156
    new-instance p1, Ljava/util/ArrayList;
    invoke-direct { p1 }, Ljava/util/ArrayList;-><init>()V
  .line 157
    invoke-interface { p0 }, Ljava/util/List;->isEmpty()Z
    move-result p3
    if-eqz p3, :L19
  .line 158
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p0
    invoke-interface { p1, p0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object p1
  :L19
  .line 161
    invoke-interface { p0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p0
  :L20
    invoke-interface { p0 }, Ljava/util/Iterator;->hasNext()Z
    move-result p2
    if-eqz p2, :L21
    invoke-interface { p0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Lcom/google/android/material/color/utilities/Hct;
  .line 162
    invoke-virtual { p2 }, Lcom/google/android/material/color/utilities/Hct;->toInt()I
    move-result p2
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p2
    invoke-interface { p1, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L20
  :L21
    return-object p1
.end method
