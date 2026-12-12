.class Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "CropImageView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/yalantis/ucrop/view/CropImageView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ZoomImageToPosition"
.end annotation

.field private final mCropImageView:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Lcom/yalantis/ucrop/view/CropImageView;",
      ">;"
    }
  .end annotation
.end field

.field private final mDeltaScale:F

.field private final mDestX:F

.field private final mDestY:F

.field private final mDurationMs:J

.field private final mOldScale:F

.field private final mStartTime:J

.method public constructor <init>(Lcom/yalantis/ucrop/view/CropImageView;JFFFF)V
  .registers 10
  .line 600
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 602
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mCropImageView:Ljava/lang/ref/WeakReference;
  .line 604
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mStartTime:J
  .line 605
    iput-wide p2, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mDurationMs:J
  .line 606
    iput p4, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mOldScale:F
  .line 607
    iput p5, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mDeltaScale:F
  .line 608
    iput p6, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mDestX:F
  .line 609
    iput p7, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mDestY:F
    return-void
.end method

.method public run()V
  .registers 8
  .line 614
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mCropImageView:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/yalantis/ucrop/view/CropImageView;
    if-nez v0, :L0
    return-void
  :L0
  .line 619
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v1
  .line 620
    iget-wide v3, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mDurationMs:J
    iget-wide v5, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mStartTime:J
    sub-long/2addr v1, v5
    invoke-static { v3, v4, v1, v2 }, Ljava/lang/Math;->min(JJ)J
    move-result-wide v1
    long-to-float v1, v1
  .line 621
    iget v2, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mDeltaScale:F
    iget-wide v3, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mDurationMs:J
    long-to-float v3, v3
    const/4 v4, 0
    invoke-static { v1, v4, v2, v3 }, Lcom/yalantis/ucrop/util/CubicEasing;->easeInOut(FFFF)F
    move-result v2
  .line 623
    iget-wide v3, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mDurationMs:J
    long-to-float v3, v3
    cmpg-float v1, v1, v3
    if-gez v1, :L1
  .line 624
    iget v1, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mOldScale:F
    add-float/2addr v1, v2
    iget v2, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mDestX:F
    iget v3, p0, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;->mDestY:F
    invoke-virtual { v0, v1, v2, v3 }, Lcom/yalantis/ucrop/view/CropImageView;->zoomInImage(FFF)V
  .line 625
    invoke-virtual { v0, p0 }, Lcom/yalantis/ucrop/view/CropImageView;->post(Ljava/lang/Runnable;)Z
    goto :L2
  :L1
  .line 627
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/view/CropImageView;->setImageToWrapCropBounds()V
  :L2
    return-void
.end method
