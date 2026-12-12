.class final Lcom/google/android/material/color/utilities/QuantizerWsmeans$Distance;
.super Ljava/lang/Object;
.implements Ljava/lang/Comparable;
.source "QuantizerWsmeans.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/color/utilities/QuantizerWsmeans;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "Distance"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/lang/Comparable<",
    "Lcom/google/android/material/color/utilities/QuantizerWsmeans$Distance;",
    ">;"
  }
.end annotation

.field distance:D

.field index:I

.method constructor <init>()V
  .registers 3
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 50
    iput v0, p0, Lcom/google/android/material/color/utilities/QuantizerWsmeans$Distance;->index:I
    const-wide/high16 v0, -16400
  .line 51
    iput-wide v0, p0, Lcom/google/android/material/color/utilities/QuantizerWsmeans$Distance;->distance:D
    return-void
.end method

.method public compareTo(Lcom/google/android/material/color/utilities/QuantizerWsmeans$Distance;)I
  .registers 5
  .line 56
    iget-wide v0, p0, Lcom/google/android/material/color/utilities/QuantizerWsmeans$Distance;->distance:D
    invoke-static { v0, v1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object v0
    iget-wide v1, p1, Lcom/google/android/material/color/utilities/QuantizerWsmeans$Distance;->distance:D
    invoke-static { v1, v2 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/Double;->compareTo(Ljava/lang/Double;)I
    move-result p1
    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 45
    check-cast p1, Lcom/google/android/material/color/utilities/QuantizerWsmeans$Distance;
    invoke-virtual { p0, p1 }, Lcom/google/android/material/color/utilities/QuantizerWsmeans$Distance;->compareTo(Lcom/google/android/material/color/utilities/QuantizerWsmeans$Distance;)I
    move-result p1
    return p1
.end method
