.class public final synthetic Lcom/google/android/material/color/utilities/MaterialDynamicColors$$ExternalSyntheticLambda85;
.super Ljava/lang/Object;
.implements Ljava/util/function/Function;
.source "D8$$SyntheticClass"

.method public synthetic constructor <init>()V
  .registers 1
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 0
    check-cast p1, Lcom/google/android/material/color/utilities/DynamicScheme;
    invoke-static { p1 }, Lcom/google/android/material/color/utilities/MaterialDynamicColors;->lambda$textSecondaryAndTertiaryInverseDisabled$158(Lcom/google/android/material/color/utilities/DynamicScheme;)Lcom/google/android/material/color/utilities/TonalPalette;
    move-result-object p1
    return-object p1
.end method
