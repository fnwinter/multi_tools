.class Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;
.super Lcom/lxj/xpopup/util/ImageDownloadTarget;
.source "SmartGlideImageLoader.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/lxj/xpopup/util/SmartGlideImageLoader;->loadImage(ILjava/lang/Object;Lcom/lxj/xpopup/core/ImageViewerPopupView;Lcom/lxj/xpopup/photoview/PhotoView;Landroid/widget/ProgressBar;)Landroid/view/View;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$imageView:Landroid/view/View;

.field final synthetic val$progressBar:Landroid/widget/ProgressBar;

.method constructor <init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;Landroid/widget/ProgressBar;Landroid/view/View;Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784,
      4112,
      4112,
      4112
    }
    names = {
      "this$0",
      "val$context",
      "val$imageView",
      "val$progressBar"
    }
  .end annotation
  .registers 5
  .line 67
    iput-object p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;
    iput-object p2, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$progressBar:Landroid/widget/ProgressBar;
    iput-object p3, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$imageView:Landroid/view/View;
    iput-object p4, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$context:Landroid/content/Context;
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
  .registers 3
  .line 70
    invoke-super { p0, p1 }, Lcom/lxj/xpopup/util/ImageDownloadTarget;->onLoadFailed(Landroid/graphics/drawable/Drawable;)V
  .line 71
    iget-object p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$progressBar:Landroid/widget/ProgressBar;
    const/16 v0, 8
    invoke-virtual { p1, v0 }, Landroid/widget/ProgressBar;->setVisibility(I)V
  .line 72
    iget-object p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$imageView:Landroid/view/View;
    instance-of v0, p1, Lcom/lxj/xpopup/photoview/PhotoView;
    if-eqz v0, :L0
  .line 73
    check-cast p1, Lcom/lxj/xpopup/photoview/PhotoView;
    iget-object v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;
    invoke-static { v0 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader;->access$000(Lcom/lxj/xpopup/util/SmartGlideImageLoader;)I
    move-result v0
    invoke-virtual { p1, v0 }, Lcom/lxj/xpopup/photoview/PhotoView;->setImageResource(I)V
  .line 74
    iget-object p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$imageView:Landroid/view/View;
    check-cast p1, Lcom/lxj/xpopup/photoview/PhotoView;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Lcom/lxj/xpopup/photoview/PhotoView;->setZoomable(Z)V
    goto :L1
  :L0
  .line 76
    check-cast p1, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;
    iget-object v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;
    invoke-static { v0 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader;->access$000(Lcom/lxj/xpopup/util/SmartGlideImageLoader;)I
    move-result v0
    invoke-static { v0 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->resource(I)Lcom/davemorrissey/labs/subscaleview/ImageSource;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setImage(Lcom/davemorrissey/labs/subscaleview/ImageSource;)V
  :L1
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
  .registers 16
  .line 82
    invoke-super { p0, p1, p2 }, Lcom/lxj/xpopup/util/ImageDownloadTarget;->onResourceReady(Ljava/io/File;Lcom/bumptech/glide/request/transition/Transition;)V
  .line 83
    iget-object p2, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$context:Landroid/content/Context;
    invoke-static { p2 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result p2
    mul-int/lit8 p2, p2, 2
  .line 84
    iget-object v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$context:Landroid/content/Context;
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getScreenHeight(Landroid/content/Context;)I
    move-result v0
    mul-int/lit8 v0, v0, 2
  .line 86
    invoke-static { p1 }, Lcom/lxj/xpopup/util/XPopupUtils;->getImageSize(Ljava/io/File;)[I
    move-result-object v1
  .line 87
    invoke-virtual { p1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lcom/lxj/xpopup/util/XPopupUtils;->getRotateDegree(Ljava/lang/String;)I
    move-result v2
  .line 89
    iget-object v3, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$imageView:Landroid/view/View;
    instance-of v4, v3, Lcom/lxj/xpopup/photoview/PhotoView;
    const/4 v5, 0
    const/4 v6, 1
    if-eqz v4, :L2
  .line 90
    iget-object v3, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$progressBar:Landroid/widget/ProgressBar;
    const/16 v4, 8
    invoke-virtual { v3, v4 }, Landroid/widget/ProgressBar;->setVisibility(I)V
  .line 91
    iget-object v3, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$imageView:Landroid/view/View;
    check-cast v3, Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-virtual { v3, v6 }, Lcom/lxj/xpopup/photoview/PhotoView;->setZoomable(Z)V
  .line 92
    aget v3, v1, v5
    if-gt v3, p2, :L1
    aget v3, v1, v6
    if-le v3, v0, :L0
    goto :L1
  :L0
  .line 99
    iget-object p2, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$imageView:Landroid/view/View;
    invoke-static { p2 }, Lcom/bumptech/glide/Glide;->with(Landroid/view/View;)Lcom/bumptech/glide/RequestManager;
    move-result-object p2
    invoke-virtual { p2, p1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/io/File;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    new-instance p2, Lcom/bumptech/glide/request/RequestOptions;
    invoke-direct { p2 }, Lcom/bumptech/glide/request/RequestOptions;-><init>()V
    iget-object v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;
  .line 100
    invoke-static { v0 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader;->access$000(Lcom/lxj/xpopup/util/SmartGlideImageLoader;)I
    move-result v0
    invoke-virtual { p2, v0 }, Lcom/bumptech/glide/request/RequestOptions;->error(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p2
    check-cast p2, Lcom/bumptech/glide/request/RequestOptions;
    aget v0, v1, v5
    aget v1, v1, v6
    invoke-virtual { p2, v0, v1 }, Lcom/bumptech/glide/request/RequestOptions;->override(II)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/BaseRequestOptions;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    iget-object p2, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$imageView:Landroid/view/View;
    check-cast p2, Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
    goto/16 :L8
  :L1
  .line 94
    invoke-static { p1, p2, v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getBitmap(Ljava/io/File;II)Landroid/graphics/Bitmap;
    move-result-object p1
  .line 95
    iget-object p2, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$imageView:Landroid/view/View;
    check-cast p2, Lcom/lxj/xpopup/photoview/PhotoView;
    aget v0, v1, v5
    int-to-float v0, v0
    const/high16 v3, 16384
    div-float/2addr v0, v3
    aget v1, v1, v6
    int-to-float v1, v1
    div-float/2addr v1, v3
    invoke-static { p1, v2, v0, v1 }, Lcom/lxj/xpopup/util/XPopupUtils;->rotate(Landroid/graphics/Bitmap;IFF)Landroid/graphics/Bitmap;
    move-result-object p1
    invoke-virtual { p2, p1 }, Lcom/lxj/xpopup/photoview/PhotoView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    goto/16 :L8
  :L2
  .line 104
    check-cast v3, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;
  .line 106
    aget p2, v1, v6
    int-to-float p2, p2
    const/high16 v0, 16256
    mul-float/2addr p2, v0
    aget v4, v1, v5
    int-to-float v4, v4
    div-float/2addr p2, v4
    iget-object v4, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$context:Landroid/content/Context;
    invoke-static { v4 }, Lcom/lxj/xpopup/util/XPopupUtils;->getScreenHeight(Landroid/content/Context;)I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v4, v0
    iget-object v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$context:Landroid/content/Context;
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v0
    int-to-float v0, v0
    div-float/2addr v4, v0
    cmpl-float p2, p2, v4
    if-lez p2, :L3
    const/4 p2, 4
  .line 108
    invoke-virtual { v3, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMinimumScaleType(I)V
    move v11, v6
    goto :L4
  :L3
  .line 111
    invoke-virtual { v3, v6 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMinimumScaleType(I)V
    move v11, v5
  :L4
  .line 114
    aget p2, v1, v5
    aget v0, v1, v6
    mul-int/2addr p2, v0
    if-eqz p2, :L5
  .line 117
    iget-object v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$context:Landroid/content/Context;
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getScreenWidth(Landroid/content/Context;)I
    move-result v0
    iget-object v4, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$context:Landroid/content/Context;
    invoke-static { v4 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result v4
    mul-int/2addr v0, v4
    div-int/2addr v0, p2
    if-lez v0, :L5
    const/16 p2, 320
  .line 118
    div-int/2addr p2, v0
    invoke-virtual { v3, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setDoubleTapZoomDpi(I)V
  :L5
  .line 121
    invoke-virtual { v3, v2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setOrientation(I)V
  .line 122
    new-instance p2, Lcom/lxj/xpopup/util/SSIVListener;
    iget-object v9, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$progressBar:Landroid/widget/ProgressBar;
    iget-object v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->this$0:Lcom/lxj/xpopup/util/SmartGlideImageLoader;
    invoke-static { v0 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader;->access$000(Lcom/lxj/xpopup/util/SmartGlideImageLoader;)I
    move-result v10
    move-object v7, p2
    move-object v8, v3
    move-object v12, p1
    invoke-direct/range { v7 .. v12 }, Lcom/lxj/xpopup/util/SSIVListener;-><init>(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;Landroid/widget/ProgressBar;IZLjava/io/File;)V
    invoke-virtual { v3, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setOnImageEventListener(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnImageEventListener;)V
  .line 123
    iget-object p2, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$context:Landroid/content/Context;
    invoke-static { p2 }, Lcom/lxj/xpopup/util/XPopupUtils;->getAppWidth(Landroid/content/Context;)I
    move-result p2
    iget-object v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->val$context:Landroid/content/Context;
    invoke-static { v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getScreenHeight(Landroid/content/Context;)I
    move-result v0
    invoke-static { p1, p2, v0 }, Lcom/lxj/xpopup/util/XPopupUtils;->getBitmap(Ljava/io/File;II)Landroid/graphics/Bitmap;
    move-result-object p2
  .line 124
    invoke-static { p1 }, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    move-result-object p1
    invoke-static { p1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->uri(Landroid/net/Uri;)Lcom/davemorrissey/labs/subscaleview/ImageSource;
    move-result-object p1
    aget v0, v1, v5
    aget v1, v1, v6
    invoke-virtual { p1, v0, v1 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->dimensions(II)Lcom/davemorrissey/labs/subscaleview/ImageSource;
    move-result-object p1
    if-eqz p2, :L6
  .line 125
    invoke-static { p2 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->cachedBitmap(Landroid/graphics/Bitmap;)Lcom/davemorrissey/labs/subscaleview/ImageSource;
    move-result-object p2
    goto :L7
  :L6
    const/4 p2, 0
  :L7
  .line 124
    invoke-virtual { v3, p1, p2 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setImage(Lcom/davemorrissey/labs/subscaleview/ImageSource;Lcom/davemorrissey/labs/subscaleview/ImageSource;)V
  :L8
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
  .line 67
    check-cast p1, Ljava/io/File;
    invoke-virtual { p0, p1, p2 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;->onResourceReady(Ljava/io/File;Lcom/bumptech/glide/request/transition/Transition;)V
    return-void
.end method
