.class public final synthetic Lcom/google/android/material/color/utilities/TemperatureCache$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Ljava/util/function/Function;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/color/utilities/TemperatureCache;

.method public synthetic constructor <init>(Lcom/google/android/material/color/utilities/TemperatureCache;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/color/utilities/TemperatureCache$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/color/utilities/TemperatureCache;
    return-void
.end method

.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 0
    iget-object v0, p0, Lcom/google/android/material/color/utilities/TemperatureCache$$ExternalSyntheticLambda0;->f$0:Lcom/google/android/material/color/utilities/TemperatureCache;
    check-cast p1, Lcom/google/android/material/color/utilities/Hct;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/utilities/TemperatureCache;->lambda$getHctsByTemp$0$com\u002dgoogle\u002dandroid\u002dmaterial\u002dcolor\u002dutilities\u002dTemperatureCache(Lcom/google/android/material/color/utilities/Hct;)Ljava/lang/Double;
    move-result-object p1
    return-object p1
.end method
