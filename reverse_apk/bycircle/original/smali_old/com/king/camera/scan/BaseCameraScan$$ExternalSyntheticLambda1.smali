.class public final synthetic Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.implements Landroidx/lifecycle/Observer;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/king/camera/scan/BaseCameraScan;

.method public synthetic constructor <init>(Lcom/king/camera/scan/BaseCameraScan;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda1;->f$0:Lcom/king/camera/scan/BaseCameraScan;
    return-void
.end method

.method public final onChanged(Ljava/lang/Object;)V
  .registers 3
  .line 0
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda1;->f$0:Lcom/king/camera/scan/BaseCameraScan;
    check-cast p1, Lcom/king/camera/scan/AnalyzeResult;
    invoke-virtual { v0, p1 }, Lcom/king/camera/scan/BaseCameraScan;->lambda$initData$0$com\u002dking\u002dcamera\u002dscan\u002dBaseCameraScan(Lcom/king/camera/scan/AnalyzeResult;)V
    return-void
.end method
