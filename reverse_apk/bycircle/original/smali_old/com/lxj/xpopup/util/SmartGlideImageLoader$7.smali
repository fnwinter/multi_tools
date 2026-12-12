.class Lcom/lxj/xpopup/util/SmartGlideImageLoader$7;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLongClickListener;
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

.field final synthetic val$realPosition:I

.method constructor <init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;Lcom/lxj/xpopup/core/ImageViewerPopupView;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112,
      4112
    }
    names = {
      "this$0",
      "val$realPosition",
      "val$popupView"
    }
  .end annotation
  .registers 4
  .line 185
    iput-object p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$7;->this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;
    iput-object p2, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$7;->val$popupView:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iput p3, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$7;->val$realPosition:I
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public onLongClick(Landroid/view/View;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "v"
    }
  .end annotation
  .registers 4
  .line 188
    iget-object p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$7;->val$popupView:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget-object p1, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->longPressListener:Lcom/lxj/xpopup/interfaces/OnImageViewerLongPressListener;
    iget-object v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$7;->val$popupView:Lcom/lxj/xpopup/core/ImageViewerPopupView;
    iget v1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$7;->val$realPosition:I
    invoke-interface { p1, v0, v1 }, Lcom/lxj/xpopup/interfaces/OnImageViewerLongPressListener;->onLongPressed(Lcom/lxj/xpopup/core/BasePopupView;I)V
    const/4 p1, 0
    return p1
.end method
