.class public final synthetic Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.implements Lcom/king/camera/scan/internal/ZoomGestureDetector$OnZoomGestureListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/king/camera/scan/BaseCameraScan;

.method public synthetic constructor <init>(Lcom/king/camera/scan/BaseCameraScan;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda2;->f$0:Lcom/king/camera/scan/BaseCameraScan;
    return-void
.end method

.method public final onZoomEvent(Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;)Z
  .registers 3
  .line 0
    iget-object v0, p0, Lcom/king/camera/scan/BaseCameraScan$$ExternalSyntheticLambda2;->f$0:Lcom/king/camera/scan/BaseCameraScan;
    invoke-virtual { v0, p1 }, Lcom/king/camera/scan/BaseCameraScan;->lambda$initData$1$com\u002dking\u002dcamera\u002dscan\u002dBaseCameraScan(Lcom/king/camera/scan/internal/ZoomGestureDetector$ZoomEvent;)Z
    move-result p1
    return p1
.end method
