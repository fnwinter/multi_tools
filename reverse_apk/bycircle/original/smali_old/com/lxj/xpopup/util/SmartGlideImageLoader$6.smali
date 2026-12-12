.class Lcom/lxj/xpopup/util/SmartGlideImageLoader$6;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "SmartGlideImageLoader.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/util/SmartGlideImageLoader;->buildPhotoView(Lcom/lxj/xpopup/core/ImageViewerPopupView;Lcom/lxj/xpopup/photoview/PhotoView;I)Lcom/lxj/xpopup/photoview/PhotoView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;

.field final synthetic val$popupView:Lcom/lxj/xpopup/core/ImageViewerPopupView;

.method constructor <init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$popupView"
    }
  .end annotation
  .registers 3
  .line 178
    iput-object p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$6;->this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;
    iput-object p2, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$6;->val$popupView:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onClick(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 2
  .line 181
    iget-object p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$6;->val$popupView:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/ImageViewerPopupView;->dismiss()V
    return-void
.end method
