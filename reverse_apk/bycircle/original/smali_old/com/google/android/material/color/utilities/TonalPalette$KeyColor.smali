.class final Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;
.super Ljava/lang/Object;
.source "TonalPalette.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/color/utilities/TonalPalette;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "KeyColor"
.end annotation

.field private final static MAX_CHROMA_VALUE:D = 200.0D

.field private final chromaCache:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Double;",
      ">;"
    }
  .end annotation
.end field

.field private final hue:D

.field private final requestedChroma:D

.method public constructor <init>(DD)V
  .registers 6
  .line 122
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 118
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->chromaCache:Ljava/util/Map;
  .line 123
    iput-wide p1, p0, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->hue:D
  .line 124
    iput-wide p3, p0, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->requestedChroma:D
    return-void
.end method

.method private maxChroma(I)D
  .registers 9
  .line 178
    iget-object v0, p0, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->chromaCache:Ljava/util/Map;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L0
  .line 179
    iget-wide v1, p0, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->hue:D
    const-wide/high16 v3, 16489
    int-to-double v5, p1
    invoke-static/range { v1 .. v6 }, Lcom/google/android/material/color/utilities/Hct;->from(DDD)Lcom/google/android/material/color/utilities/Hct;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/google/android/material/color/utilities/Hct;->getChroma()D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v0
    if-eqz v0, :L0
  .line 181
    iget-object v1, p0, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->chromaCache:Ljava/util/Map;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { v1, v2, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
  .line 184
    iget-object v0, p0, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->chromaCache:Ljava/util/Map;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Double;
    invoke-virtual { p1 }, Ljava/lang/Double;->doubleValue()D
    move-result-wide v0
    return-wide v0
.end method

.method public create()Lcom/google/android/material/color/utilities/Hct;
  .registers 14
    const/4 v0, 0
    const/16 v1, 100
    move v2, v0
  :L0
    if-ge v2, v1, :L7
    add-int v3, v2, v1
  .line 146
    div-int/lit8 v3, v3, 2
  .line 147
    invoke-direct { p0, v3 }, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->maxChroma(I)D
    move-result-wide v4
    add-int/lit8 v6, v3, 1
    invoke-direct { p0, v6 }, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->maxChroma(I)D
    move-result-wide v7
    cmpg-double v4, v4, v7
    if-gez v4, :L1
    const/4 v4, 1
    goto :L2
  :L1
    move v4, v0
  :L2
  .line 148
    invoke-direct { p0, v3 }, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->maxChroma(I)D
    move-result-wide v7
    iget-wide v9, p0, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->requestedChroma:D
    const-wide v11, 4576918229304087675L
    sub-double/2addr v9, v11
    cmpl-double v5, v7, v9
    if-ltz v5, :L5
    add-int/lit8 v4, v2, -50
  .line 153
    invoke-static { v4 }, Ljava/lang/Math;->abs(I)I
    move-result v4
    add-int/lit8 v5, v1, -50
    invoke-static { v5 }, Ljava/lang/Math;->abs(I)I
    move-result v5
    if-ge v4, v5, :L3
    goto :L6
  :L3
    if-ne v2, v3, :L4
  .line 157
    iget-wide v6, p0, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->hue:D
    iget-wide v8, p0, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->requestedChroma:D
    int-to-double v10, v2
    invoke-static/range { v6 .. v11 }, Lcom/google/android/material/color/utilities/Hct;->from(DDD)Lcom/google/android/material/color/utilities/Hct;
    move-result-object v0
    return-object v0
  :L4
    move v2, v3
    goto :L0
  :L5
    if-eqz v4, :L6
    move v2, v6
    goto :L0
  :L6
    move v1, v3
    goto :L0
  :L7
  .line 173
    iget-wide v3, p0, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->hue:D
    iget-wide v5, p0, Lcom/google/android/material/color/utilities/TonalPalette$KeyColor;->requestedChroma:D
    int-to-double v7, v2
    invoke-static/range { v3 .. v8 }, Lcom/google/android/material/color/utilities/Hct;->from(DDD)Lcom/google/android/material/color/utilities/Hct;
    move-result-object v0
    return-object v0
.end method
