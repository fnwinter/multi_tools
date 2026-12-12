.class public final synthetic Lcom/google/android/material/color/utilities/DynamicColor$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.implements Ljava/util/function/Function;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/color/utilities/Hct;

.method public synthetic constructor <init>(Lcom/google/android/material/color/utilities/Hct;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/color/utilities/DynamicColor$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/material/color/utilities/Hct;
    return-void
.end method

.method public final apply(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 0
    iget-object v0, p0, Lcom/google/android/material/color/utilities/DynamicColor$$ExternalSyntheticLambda1;->f$0:Lcom/google/android/material/color/utilities/Hct;
    check-cast p1, Lcom/google/android/material/color/utilities/DynamicScheme;
    invoke-static { v0, p1 }, Lcom/google/android/material/color/utilities/DynamicColor;->lambda$fromArgb$1(Lcom/google/android/material/color/utilities/Hct;Lcom/google/android/material/color/utilities/DynamicScheme;)Ljava/lang/Double;
    move-result-object p1
    return-object p1
.end method
