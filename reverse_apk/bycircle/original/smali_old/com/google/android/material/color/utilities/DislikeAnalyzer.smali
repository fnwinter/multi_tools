.class public final Lcom/google/android/material/color/utilities/DislikeAnalyzer;
.super Ljava/lang/Object;
.source "DislikeAnalyzer.java"

.method private constructor <init>()V
  .registers 2
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 38
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-direct { v0 }, Ljava/lang/UnsupportedOperationException;-><init>()V
    throw v0
.end method

.method public static fixIfDisliked(Lcom/google/android/material/color/utilities/Hct;)Lcom/google/android/material/color/utilities/Hct;
  .registers 8
  .line 56
    invoke-static { p0 }, Lcom/google/android/material/color/utilities/DislikeAnalyzer;->isDisliked(Lcom/google/android/material/color/utilities/Hct;)Z
    move-result v0
    if-eqz v0, :L0
  .line 57
    invoke-virtual { p0 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v1
    invoke-virtual { p0 }, Lcom/google/android/material/color/utilities/Hct;->getChroma()D
    move-result-wide v3
    const-wide v5, 4634626229029306368L
    invoke-static/range { v1 .. v6 }, Lcom/google/android/material/color/utilities/Hct;->from(DDD)Lcom/google/android/material/color/utilities/Hct;
    move-result-object p0
  :L0
    return-object p0
.end method

.method public static isDisliked(Lcom/google/android/material/color/utilities/Hct;)Z
  .registers 9
  .line 47
    invoke-virtual { p0 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->round(D)J
    move-result-wide v0
    long-to-double v0, v0
    const-wide v2, 4636033603912859648L
    cmpl-double v0, v0, v2
    const/4 v1, 1
    const/4 v2, 0
    if-ltz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/color/utilities/Hct;->getHue()D
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Math;->round(D)J
    move-result-wide v3
    long-to-double v3, v3
    const-wide v5, 4637511347540590592L
    cmpg-double v0, v3, v5
    if-gtz v0, :L0
    move v0, v1
    goto :L1
  :L0
    move v0, v2
  :L1
  .line 48
    invoke-virtual { p0 }, Lcom/google/android/material/color/utilities/Hct;->getChroma()D
    move-result-wide v3
    invoke-static { v3, v4 }, Ljava/lang/Math;->round(D)J
    move-result-wide v3
    long-to-double v3, v3
    const-wide/high16 v5, 16432
    cmpl-double v3, v3, v5
    if-lez v3, :L2
    move v3, v1
    goto :L3
  :L2
    move v3, v2
  :L3
  .line 49
    invoke-virtual { p0 }, Lcom/google/android/material/color/utilities/Hct;->getTone()D
    move-result-wide v4
    invoke-static { v4, v5 }, Ljava/lang/Math;->round(D)J
    move-result-wide v4
    long-to-double v4, v4
    const-wide v6, 4634274385308418048L
    cmpg-double p0, v4, v6
    if-gez p0, :L4
    move p0, v1
    goto :L5
  :L4
    move p0, v2
  :L5
    if-eqz v0, :L6
    if-eqz v3, :L6
    if-eqz p0, :L6
    goto :L7
  :L6
    move v1, v2
  :L7
    return v1
.end method
