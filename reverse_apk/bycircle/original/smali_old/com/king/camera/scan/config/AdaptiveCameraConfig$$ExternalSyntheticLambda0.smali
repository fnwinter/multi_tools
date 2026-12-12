.class public final synthetic Lcom/king/camera/scan/config/AdaptiveCameraConfig$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.implements Landroidx/camera/core/resolutionselector/ResolutionFilter;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/king/camera/scan/config/AdaptiveCameraConfig;

.method public synthetic constructor <init>(Lcom/king/camera/scan/config/AdaptiveCameraConfig;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig$$ExternalSyntheticLambda0;->f$0:Lcom/king/camera/scan/config/AdaptiveCameraConfig;
    return-void
.end method

.method public final filter(Ljava/util/List;I)Ljava/util/List;
  .registers 4
  .line 0
    iget-object v0, p0, Lcom/king/camera/scan/config/AdaptiveCameraConfig$$ExternalSyntheticLambda0;->f$0:Lcom/king/camera/scan/config/AdaptiveCameraConfig;
    invoke-virtual { v0, p1, p2 }, Lcom/king/camera/scan/config/AdaptiveCameraConfig;->lambda$createAnalysisResolutionSelector$1$com\u002dking\u002dcamera\u002dscan\u002dconfig\u002dAdaptiveCameraConfig(Ljava/util/List;I)Ljava/util/List;
    move-result-object p1
    return-object p1
.end method
