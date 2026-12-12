.class public final synthetic Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.implements Landroidx/camera/core/ImageAnalysis$Analyzer;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/king/camera/scan/BaseCameraScan;

.method public synthetic constructor <init>(Lcom/king/camera/scan/BaseCameraScan;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda5;->f$0:Lcom/king/camera/scan/BaseCameraScan;
    return-void
.end method

.method public final analyze(Landroidx/camera/core/ImageProxy;)V
  .registers 3
  .line 0
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda5;->f$0:Lcom/king/camera/scan/BaseCameraScan;
    invoke-virtual { v0, p1 }, Lcom/king/camera/scan/BaseCameraScan;->lambda$startCamera$4$com\u002dking\u002dcamera\u002dscan\u002dBaseCameraScan(Landroidx/camera/core/ImageProxy;)V
    return-void
.end method
