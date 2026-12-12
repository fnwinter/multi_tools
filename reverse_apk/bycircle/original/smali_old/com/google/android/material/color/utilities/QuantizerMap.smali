.class public final Lcom/google/android/material/color/utilities/QuantizerMap;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/color/utilities/Quantizer;
.source "QuantizerMap.java"

.field colorToCount:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getColorToCount()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 48
    iget-object v0, p0, Lcom/google/android/material/color/utilities/QuantizerMap;->colorToCount:Ljava/util/Map;
    return-object v0
.end method

.method public quantize([II)Lcom/google/android/material/color/utilities/QuantizerResult;
  .registers 8
  .line 37
    new-instance p2, Ljava/util/LinkedHashMap;
    invoke-direct { p2 }, Ljava/util/LinkedHashMap;-><init>()V
  .line 38
    array-length v0, p1
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L3
    aget v2, p1, v1
  .line 39
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { p2, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    const/4 v4, 1
    if-nez v3, :L1
    goto :L2
  :L1
  .line 40
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    add-int/2addr v4, v3
  :L2
  .line 41
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    invoke-interface { p2, v2, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
  .line 43
    iput-object p2, p0, Lcom/google/android/material/color/utilities/QuantizerMap;->colorToCount:Ljava/util/Map;
  .line 44
    new-instance p1, Lcom/google/android/material/color/utilities/QuantizerResult;
    invoke-direct { p1, p2 }, Lcom/google/android/material/color/utilities/QuantizerResult;-><init>(Ljava/util/Map;)V
    return-object p1
.end method
