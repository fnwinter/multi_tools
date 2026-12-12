.class Lcom/lxj/xpopup/util/SmartGlideImageLoader$2;
.super Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$DefaultOnStateChangedListener;
.source "SmartGlideImageLoader.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/util/SmartGlideImageLoader;->buildBigImageView(Lcom/lxj/xpopup/core/ImageViewerPopupView;Landroid/widget/ProgressBar;I)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;

.method constructor <init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 138
    iput-object p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$2;->this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;
    invoke-direct { p0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$DefaultOnStateChangedListener;-><init>()V
    return-void
.end method

.method public onCenterChanged(Landroid/graphics/PointF;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "newCenter",
      "origin"
    }
  .end annotation
  .registers 3
  .line 141
    invoke-super { p0, p1, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$DefaultOnStateChangedListener;->onCenterChanged(Landroid/graphics/PointF;I)V
    return-void
.end method
