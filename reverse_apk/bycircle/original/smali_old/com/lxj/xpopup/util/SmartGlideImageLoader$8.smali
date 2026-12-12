.class Lcom/lxj/xpopup/util/SmartGlideImageLoader$8;
.super Lcom/lxj/xpopup/util/ImageDownloadTarget;
.source "SmartGlideImageLoader.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/util/SmartGlideImageLoader;->loadSnapshot(Ljava/lang/Object;Lcom/lxj/xpopup/photoview/PhotoView;Landroid/widget/ImageView;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;

.field final synthetic val$snapshot:Lcom/lxj/xpopup/photoview/PhotoView;

.method constructor <init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;Lcom/lxj/xpopup/photoview/PhotoView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112
    }
    names = {
      "this$0",
      "val$snapshot"
    }
  .end annotation
  .registers 3
  .line 205
    iput-object p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$8;->this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;
    iput-object p2, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$8;->val$snapshot:Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-direct { p0 }, Lcom/lxj/xpopup/util/ImageDownloadTarget;-><init>()V
    return-void
.end method

.method public onLoadFailed(Landroid/graphics/drawable/Drawable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "errorDrawable"
    }
  .end annotation
  .registers 2
  .line 208
    invoke-super { p0, p1 }, Lcom/lxj/xpopup/util/ImageDownloadTarget;->onLoadFailed(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public onResourceReady(Ljava/io/File;Lcom/bumptech/glide/request/transition/Transition;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "resource",
      "transition"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/File;",
      "Lcom/bumptech/glide/request/transition/Transition<",
      "-",
      "Ljava/io/File;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 213
    invoke-super { p0, p1, p2 }, Lcom/lxj/xpopup/util/ImageDownloadTarget;->onResourceReady(Ljava/io/File;Lcom/bumptech/glide/request/transition/Transition;)V
  .line 214
    invoke-virtual { p1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object p2
    invoke-static { p2 }, Lcom/lxj/xpopup/util/XPopupUtils;->getRotateDegree(Ljava/lang/String;)I
    move-result p2
  .line 215
    iget-object v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$8;->val$snapshot:Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-virtual { v0 }, Lcom/lxj/xpopup/photoview/PhotoView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v0
  .line 216
    iget-object v1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$8;->val$snapshot:Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-virtual { v1 }, Lcom/lxj/xpopup/photoview/PhotoView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-static { v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getScreenHeight(Landroid/content/Context;)I
    move-result v1
  .line 217
    invoke-static { p1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getImageSize(Ljava/io/File;)[I
    move-result-object v2
    const/4 v3, 0
  .line 218
    aget v4, v2, v3
    const/4 v5, 1
    if-gt v4, v0, :L1
    aget v4, v2, v5
    if-le v4, v1, :L0
    goto :L1
  :L0
  .line 223
    iget-object p2, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$8;->val$snapshot:Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-static { p2 }, Lcom/bumptech/glide/Glide;->with(Landroid/view/View;)Lcom/bumptech/glide/RequestManager;
    move-result-object p2
    invoke-virtual { p2, p1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/io/File;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    new-instance p2, Lcom/bumptech/glide/request/RequestOptions;
    invoke-direct { p2 }, Lcom/bumptech/glide/request/RequestOptions;-><init>()V
    aget v0, v2, v3
    aget v1, v2, v5
    invoke-virtual { p2, v0, v1 }, Lcom/bumptech/glide/request/RequestOptions;->override(II)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    iget-object p2, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$8;->val$snapshot:Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto :L2
  :L1
  .line 220
    invoke-static { p1, v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getBitmap(Ljava/io/File;II)Landroid/graphics/Bitmap;
    move-result-object p1
  .line 221
    iget-object v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$8;->val$snapshot:Lcom/lxj/xpopup/photoview/PhotoView;
    aget v1, v2, v3
    int-to-float v1, v1
    const/high16 v3, 16384
    div-float/2addr v1, v3
    aget v2, v2, v5
    int-to-float v2, v2
    div-float/2addr v2, v3
    invoke-static { p1, p2, v1, v2 }, Lcom/lxj/xpopup/util/XPopupUtils;->rotate(Landroid/graphics/Bitmap;IFF)Landroid/graphics/Bitmap;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/lxj/xpopup/photoview/PhotoView;->setImageBitmap(Landroid/graphics/Bitmap;)V
  :L2
    return-void
.end method

.method public bridge synthetic onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "resource",
      "transition"
    }
  .end annotation
  .registers 3
  .line 205
    check-cast p1, Ljava/io/File;
    invoke-virtual { p0, p1, p2 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader$8;->onResourceReady(Ljava/io/File;Lcom/bumptech/glide/request/transition/Transition;)V
    return-void
.end method
