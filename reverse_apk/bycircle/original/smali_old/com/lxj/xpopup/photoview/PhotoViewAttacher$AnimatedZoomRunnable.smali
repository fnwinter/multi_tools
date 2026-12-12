.class Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "PhotoViewAttacher.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "AnimatedZoomRunnable"
.end annotation

.field private final mFocalX:F

.field private final mFocalY:F

.field private final mStartTime:J

.field private final mZoomEnd:F

.field private final mZoomStart:F

.field final synthetic this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;

.method public constructor <init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;FFFF)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4112,
      16,
      16,
      16,
      16
    }
    names = {
      "this$0",
      "currentZoom",
      "targetZoom",
      "focalX",
      "focalY"
    }
  .end annotation
  .registers 6
  .line 770
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 771
    iput p4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mFocalX:F
  .line 772
    iput p5, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mFocalY:F
  .line 773
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide p4
    iput-wide p4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mStartTime:J
  .line 774
    iput p2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mZoomStart:F
  .line 775
    iput p3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mZoomEnd:F
    return-void
.end method

.method private interpolate()F
  .registers 5
  .line 791
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mStartTime:J
    sub-long/2addr v0, v2
    long-to-float v0, v0
    const/high16 v1, 16256
    mul-float/2addr v0, v1
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v2 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    move-result v2
    int-to-float v2, v2
    div-float/2addr v0, v2
  .line 792
    invoke-static { v1, v0 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 793
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v1 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/animation/Interpolator;
    move-result-object v1
    invoke-interface { v1, v0 }, Landroid/view/animation/Interpolator;->getInterpolation(F)F
    move-result v0
    return v0
.end method

.method public run()V
  .registers 6
  .line 780
    invoke-direct { p0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->interpolate()F
    move-result v0
  .line 781
    iget v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mZoomStart:F
    iget v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mZoomEnd:F
    sub-float/2addr v2, v1
    mul-float/2addr v2, v0
    add-float/2addr v1, v2
  .line 782
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-virtual { v2 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F
    move-result v2
    div-float/2addr v1, v2
  .line 783
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v2 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$2300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnGestureListener;
    move-result-object v2
    iget v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mFocalX:F
    iget v4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->mFocalY:F
    invoke-interface { v2, v1, v3, v4 }, Lcom/lxj/xpopup/photoview/OnGestureListener;->onScale(FFF)V
    const/high16 v1, 16256
    cmpg-float v0, v0, v1
    if-gez v0, :L0
  .line 786
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;->this$0:Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
    invoke-static { v0 }, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    move-result-object v0
    invoke-static { v0, p0 }, Lcom/lxj/xpopup/photoview/Compat;->postOnAnimation(Landroid/view/View;Ljava/lang/Runnable;)V
  :L0
    return-void
.end method
