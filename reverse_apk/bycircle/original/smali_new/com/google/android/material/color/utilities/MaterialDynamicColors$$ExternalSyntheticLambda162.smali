.class public final synthetic Lcom/google/android/material/color/utilities/MaterialDynamicColors$$ExternalSyntheticLambda162;
.super Ljava/lang/Object;
.implements Ljava/util/function/Function;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/color/utilities/MaterialDynamicColors;

.method public synthetic constructor <init>(Lcom/google/android/material/color/utilities/MaterialDynamicColors;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/color/utilities/MaterialDynamicColors$$ExternalSyntheticLambda162;->f$0:Lcom/google/android/material/color/utilities/MaterialDynamicColors;
    return-void
.end method

.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 0
    iget-object v0, p0, Lcom/google/android/material/color/utilities/MaterialDynamicColors$$ExternalSyntheticLambda162;->f$0:Lcom/google/android/material/color/utilities/MaterialDynamicColors;
    check-cast p1, Lcom/google/android/material/color/utilities/DynamicScheme;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/color/utilities/MaterialDynamicColors;->highestSurface(Lcom/google/android/material/color/utilities/DynamicScheme;)Lcom/google/android/material/color/utilities/DynamicColor;
    move-result-object p1
    return-object p1
.end method
