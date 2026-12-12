.class public final Lcom/google/android/material/color/utilities/QuantizerResult;
.super Ljava/lang/Object;
.source "QuantizerResult.java"

.field public final colorToCount:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>(Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/Integer;",
      "Ljava/lang/Integer;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    iput-object p1, p0, Lcom/google/android/material/color/utilities/QuantizerResult;->colorToCount:Ljava/util/Map;
    return-void
.end method
