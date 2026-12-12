.class Lcom/lxj/xpopup/util/SmartGlideImageLoader$5;
.super Ljava/lang/Object;
.implements Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;
.source "SmartGlideImageLoader.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/util/SmartGlideImageLoader;->buildPhotoView(Lcom/lxj/xpopup/core/ImageViewerPopupView;Lcom/lxj/xpopup/photoview/PhotoView;I)Lcom/lxj/xpopup/photoview/PhotoView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;

.field final synthetic val$photoView:Lcom/lxj/xpopup/photoview/PhotoView;

.field final synthetic val$snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;

.method constructor <init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;Lcom/lxj/xpopup/photoview/PhotoView;Lcom/lxj/xpopup/photoview/PhotoView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112,
      4112
    }
    names = {
      "this$0",
      "val$photoView",
      "val$snapshotView"
    }
  .end annotation
  .registers 4
  .line 168
    iput-object p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$5;->this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;
    iput-object p2, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$5;->val$snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;
    iput-object p3, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$5;->val$photoView:Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onMatrixChanged(Landroid/graphics/RectF;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "rect"
    }
  .end annotation
  .registers 3
  .line 171
    iget-object p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$5;->val$snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;
    if-eqz p1, :L0
  .line 172
    new-instance p1, Landroid/graphics/Matrix;
    invoke-direct { p1 }, Landroid/graphics/Matrix;-><init>()V
  .line 173
    iget-object v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$5;->val$photoView:Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-virtual { v0, p1 }, Lcom/lxj/xpopup/photoview/PhotoView;->getSuppMatrix(Landroid/graphics/Matrix;)V
  .line 174
    iget-object v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$5;->val$snapshotView:Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-virtual { v0, p1 }, Lcom/lxj/xpopup/photoview/PhotoView;->setSuppMatrix(Landroid/graphics/Matrix;)Z
  :L0
    return-void
.end method
