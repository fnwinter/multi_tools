.class public Lcom/lxj/xpopup/util/SmartGlideImageLoader;
.super Ljava/lang/Object;
.implements Lcom/lxj/xpopup/interfaces/XPopupImageLoader;
.source "SmartGlideImageLoader.java"

.field private errImg:I

.field private mBigImage:Z

.method public constructor <init>()V
  .registers 1
  .line 39
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "errImgRes"
    }
  .end annotation
  .registers 2
  .line 41
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 42
    iput p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader;->errImg:I
    return-void
.end method

.method public constructor <init>(ZI)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "bigImage",
      "errImgRes"
    }
  .end annotation
  .registers 3
  .line 46
    invoke-direct { p0, p2 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader;-><init>(I)V
  .line 47
    iput-boolean p1, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader;->mBigImage:Z
    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/util/SmartGlideImageLoader;)I
  .registers 1
  .line 35
    iget p0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader;->errImg:I
    return p0
.end method

.method private buildBigImageView(Lcom/lxj/xpopup/core/ImageViewerPopupView;Landroid/widget/ProgressBar;I)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      0,
      16
    }
    names = {
      "popupView",
      "progressBar",
      "realPosition"
    }
  .end annotation
  .registers 5
  .line 133
    new-instance p2, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { p2, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;-><init>(Landroid/content/Context;)V
    const/4 v0, 1
  .line 134
    invoke-virtual { p2, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMinimumDpi(I)V
    const/16 v0, 320
  .line 135
    invoke-virtual { p2, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setMaximumDpi(I)V
    const/16 v0, 250
  .line 136
    invoke-virtual { p2, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setDoubleTapZoomDuration(I)V
    const/4 v0, 2
  .line 137
    invoke-virtual { p2, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setDoubleTapZoomStyle(I)V
  .line 138
    new-instance v0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$2;
    invoke-direct { v0, p0 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader$2;-><init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;)V
    invoke-virtual { p2, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setOnStateChangedListener(Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView$OnStateChangedListener;)V
  .line 147
    new-instance v0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$3;
    invoke-direct { v0, p0, p1 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader$3;-><init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
    invoke-virtual { p2, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 153
    iget-object v0, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->longPressListener:Lcom/lxj/xpopup/interfaces/OnImageViewerLongPressListener;
    if-eqz v0, :L0
  .line 154
    new-instance v0, Lcom/lxj/xpopup/util/SmartGlideImageLoader$4;
    invoke-direct { v0, p0, p1, p3 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader$4;-><init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;Lcom/lxj/xpopup/core/ImageViewerPopupView;I)V
    invoke-virtual { p2, v0 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  :L0
    return-object p2
.end method

.method private buildPhotoView(Lcom/lxj/xpopup/core/ImageViewerPopupView;Lcom/lxj/xpopup/photoview/PhotoView;I)Lcom/lxj/xpopup/photoview/PhotoView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16,
      16
    }
    names = {
      "popupView",
      "snapshotView",
      "realPosition"
    }
  .end annotation
  .registers 6
  .line 166
    new-instance v0, Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-virtual { p1 }, Lcom/lxj/xpopup/core/ImageViewerPopupView;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1 }, Lcom/lxj/xpopup/photoview/PhotoView;-><init>(Landroid/content/Context;)V
    const/4 v1, 0
  .line 167
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/photoview/PhotoView;->setZoomable(Z)V
  .line 168
    new-instance v1, Lcom/lxj/xpopup/util/SmartGlideImageLoader$5;
    invoke-direct { v1, p0, p2, v0 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader$5;-><init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;Lcom/lxj/xpopup/photoview/PhotoView;Lcom/lxj/xpopup/photoview/PhotoView;)V
    invoke-virtual { v0, v1 }, Lcom/lxj/xpopup/photoview/PhotoView;->setOnMatrixChangeListener(Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;)V
  .line 178
    new-instance p2, Lcom/lxj/xpopup/util/SmartGlideImageLoader$6;
    invoke-direct { p2, p0, p1 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader$6;-><init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;Lcom/lxj/xpopup/core/ImageViewerPopupView;)V
    invoke-virtual { v0, p2 }, Lcom/lxj/xpopup/photoview/PhotoView;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 184
    iget-object p2, p1, Lcom/lxj/xpopup/core/ImageViewerPopupView;->longPressListener:Lcom/lxj/xpopup/interfaces/OnImageViewerLongPressListener;
    if-eqz p2, :L0
  .line 185
    new-instance p2, Lcom/lxj/xpopup/util/SmartGlideImageLoader$7;
    invoke-direct { p2, p0, p1, p3 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader$7;-><init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;Lcom/lxj/xpopup/core/ImageViewerPopupView;I)V
    invoke-virtual { v0, p2 }, Lcom/lxj/xpopup/photoview/PhotoView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  :L0
    return-object v0
.end method

.method public getImageFile(Landroid/content/Context;Ljava/lang/Object;)Ljava/io/File;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "uri"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 236
    invoke-static { p1 }, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/bumptech/glide/RequestManager;->downloadOnly()Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/Object;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/bumptech/glide/RequestBuilder;->submit()Lcom/bumptech/glide/request/FutureTarget;
    move-result-object p1
    invoke-interface { p1 }, Lcom/bumptech/glide/request/FutureTarget;->get()Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/io/File;
  :L1
    return-object p1
  :L2
    move-exception p1
  .line 238
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
    const/4 p1, 0
    return-object p1
.end method

.method public loadImage(ILjava/lang/Object;Lcom/lxj/xpopup/core/ImageViewerPopupView;Lcom/lxj/xpopup/photoview/PhotoView;Landroid/widget/ProgressBar;)Landroid/view/View;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16,
      16,
      0,
      16,
      16
    }
    names = {
      "position",
      "url",
      "popupView",
      "snapshot",
      "progressBar"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L5
  .registers 8
    const/4 v0, 0
  .line 53
    invoke-virtual { p5, v0 }, Landroid/widget/ProgressBar;->setVisibility(I)V
  .line 54
    iget-boolean v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader;->mBigImage:Z
    if-eqz v0, :L0
    invoke-direct { p0, p3, p5, p1 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader;->buildBigImageView(Lcom/lxj/xpopup/core/ImageViewerPopupView;Landroid/widget/ProgressBar;I)Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;
    move-result-object p3
    goto :L1
  :L0
  .line 55
    invoke-direct { p0, p3, p4, p1 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader;->buildPhotoView(Lcom/lxj/xpopup/core/ImageViewerPopupView;Lcom/lxj/xpopup/photoview/PhotoView;I)Lcom/lxj/xpopup/photoview/PhotoView;
    move-result-object p3
  :L1
  .line 56
    invoke-virtual { p3 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    if-eqz p4, :L5
  .line 57
    invoke-virtual { p4 }, Lcom/lxj/xpopup/photoview/PhotoView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    if-eqz v1, :L5
    invoke-virtual { p4 }, Lcom/lxj/xpopup/photoview/PhotoView;->getTag()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    if-ne v1, p1, :L5
  .line 58
    instance-of p1, p3, Lcom/lxj/xpopup/photoview/PhotoView;
    if-eqz p1, :L4
  :L2
  .line 60
    move-object p1, p3
    check-cast p1, Lcom/lxj/xpopup/photoview/PhotoView;
    invoke-virtual { p4 }, Lcom/lxj/xpopup/photoview/PhotoView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p4
    invoke-virtual { p4 }, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object p4
    invoke-virtual { p4 }, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p4
    invoke-virtual { p1, p4 }, Lcom/lxj/xpopup/photoview/PhotoView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L3
    goto :L5
  :L4
  .line 63
    move-object p1, p3
    check-cast p1, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;
    invoke-static { p4 }, Lcom/lxj/xpopup/util/XPopupUtils;->view2Bitmap(Landroid/view/View;)Landroid/graphics/Bitmap;
    move-result-object p4
    invoke-static { p4 }, Lcom/davemorrissey/labs/subscaleview/ImageSource;->bitmap(Landroid/graphics/Bitmap;)Lcom/davemorrissey/labs/subscaleview/ImageSource;
    move-result-object p4
    invoke-virtual { p1, p4 }, Lcom/davemorrissey/labs/subscaleview/SubsamplingScaleImageView;->setImage(Lcom/davemorrissey/labs/subscaleview/ImageSource;)V
  :L5
  .line 66
    invoke-static { p3 }, Lcom/bumptech/glide/Glide;->with(Landroid/view/View;)Lcom/bumptech/glide/RequestManager;
    move-result-object p1
    invoke-virtual { p1 }, Lcom/bumptech/glide/RequestManager;->downloadOnly()Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/Object;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    new-instance p2, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;
    invoke-direct { p2, p0, p5, p3, v0 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader$1;-><init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;Landroid/widget/ProgressBar;Landroid/view/View;Landroid/content/Context;)V
  .line 67
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;
    return-object p3
.end method

.method public loadSnapshot(Ljava/lang/Object;Lcom/lxj/xpopup/photoview/PhotoView;Landroid/widget/ImageView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      16,
      16
    }
    names = {
      "uri",
      "snapshot",
      "srcView"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .registers 5
  .line 198
    iget-boolean v0, p0, Lcom/lxj/xpopup/util/SmartGlideImageLoader;->mBigImage:Z
    if-eqz v0, :L2
    if-eqz p3, :L1
  .line 199
    invoke-virtual { p3 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L1
  :L0
  .line 201
    invoke-virtual { p3 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p3
    invoke-virtual { p3 }, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;
    move-result-object p3
    invoke-virtual { p3 }, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p3
    invoke-virtual { p2, p3 }, Lcom/lxj/xpopup/photoview/PhotoView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  :L1
  .line 204
    invoke-static { p2 }, Lcom/bumptech/glide/Glide;->with(Landroid/view/View;)Lcom/bumptech/glide/RequestManager;
    move-result-object p3
    invoke-virtual { p3 }, Lcom/bumptech/glide/RequestManager;->downloadOnly()Lcom/bumptech/glide/RequestBuilder;
    move-result-object p3
    invoke-virtual { p3, p1 }, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/Object;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    new-instance p3, Lcom/lxj/xpopup/util/SmartGlideImageLoader$8;
    invoke-direct { p3, p0, p2 }, Lcom/lxj/xpopup/util/SmartGlideImageLoader$8;-><init>(Lcom/lxj/xpopup/util/SmartGlideImageLoader;Lcom/lxj/xpopup/photoview/PhotoView;)V
  .line 205
    invoke-virtual { p1, p3 }, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;
    goto :L3
  :L2
  .line 228
    invoke-static { p2 }, Lcom/bumptech/glide/Glide;->with(Landroid/view/View;)Lcom/bumptech/glide/RequestManager;
    move-result-object p3
    invoke-virtual { p3, p1 }, Lcom/bumptech/glide/RequestManager;->load(Ljava/lang/Object;)Lcom/bumptech/glide/RequestBuilder;
    move-result-object p1
    const/high16 p3, -32768
    invoke-virtual { p1, p3 }, Lcom/bumptech/glide/RequestBuilder;->override(I)Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/RequestBuilder;
    invoke-virtual { p1, p2 }, Lcom/bumptech/glide/RequestBuilder;->into(Landroid/widget/ImageView;)Lcom/bumptech/glide/request/target/ViewTarget;
  :L3
    return-void
.end method
