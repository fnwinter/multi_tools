.class public Lcom/yalantis/ucrop/view/CropImageView;
.super Lcom/yalantis/ucrop/view/TransformImageView;
.source "CropImageView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/yalantis/ucrop/view/CropImageView$WrapCropBoundsRunnable;,
    Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;
  }
.end annotation

.field public final static DEFAULT_ASPECT_RATIO:F = 0.0F

.field public final static DEFAULT_IMAGE_TO_CROP_BOUNDS_ANIM_DURATION:I = 500

.field public final static DEFAULT_MAX_BITMAP_SIZE:I = 0

.field public final static DEFAULT_MAX_SCALE_MULTIPLIER:F = 10.0F

.field public final static SOURCE_IMAGE_ASPECT_RATIO:F

.field private mCropBoundsChangeListener:Lcom/yalantis/ucrop/callback/CropBoundsChangeListener;

.field private final mCropRect:Landroid/graphics/RectF;

.field private mImageToWrapCropBoundsAnimDuration:J

.field private mMaxResultImageSizeX:I

.field private mMaxResultImageSizeY:I

.field private mMaxScale:F

.field private mMaxScaleMultiplier:F

.field private mMinScale:F

.field private mTargetAspectRatio:F

.field private final mTempMatrix:Landroid/graphics/Matrix;

.field private mWrapCropBoundsRunnable:Ljava/lang/Runnable;

.field private mZoomImageToPositionRunnable:Ljava/lang/Runnable;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 58
    invoke-direct { p0, p1, v0 }, Lcom/yalantis/ucrop/view/CropImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 62
    invoke-direct { p0, p1, p2, v0 }, Lcom/yalantis/ucrop/view/CropImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 66
    invoke-direct { p0, p1, p2, p3 }, Lcom/yalantis/ucrop/view/TransformImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 42
    new-instance p1, Landroid/graphics/RectF;
    invoke-direct { p1 }, Landroid/graphics/RectF;-><init>()V
    iput-object p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
  .line 44
    new-instance p1, Landroid/graphics/Matrix;
    invoke-direct { p1 }, Landroid/graphics/Matrix;-><init>()V
    iput-object p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    const/high16 p1, 16672
  .line 47
    iput p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mMaxScaleMultiplier:F
    const/4 p1, 0
  .line 51
    iput-object p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mZoomImageToPositionRunnable:Ljava/lang/Runnable;
    const/4 p1, 0
  .line 54
    iput p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mMaxResultImageSizeX:I
    iput p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mMaxResultImageSizeY:I
    const-wide/16 p1, 500
  .line 55
    iput-wide p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mImageToWrapCropBoundsAnimDuration:J
    return-void
.end method

.method static synthetic access$000(Lcom/yalantis/ucrop/view/CropImageView;)Landroid/graphics/RectF;
  .registers 1
  .line 34
    iget-object p0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    return-object p0
.end method

.method private calculateImageIndents()[F
  .registers 7
  .line 338
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0 }, Landroid/graphics/Matrix;->reset()V
  .line 339
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentAngle()F
    move-result v1
    neg-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Matrix;->setRotate(F)V
  .line 341
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCurrentImageCorners:[F
    iget-object v1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCurrentImageCorners:[F
    array-length v1, v1
    invoke-static { v0, v1 }, Ljava/util/Arrays;->copyOf([FI)[F
    move-result-object v0
  .line 342
    iget-object v1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-static { v1 }, Lcom/yalantis/ucrop/util/RectUtils;->getCornersFromRect(Landroid/graphics/RectF;)[F
    move-result-object v1
  .line 344
    iget-object v2, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v2, v0 }, Landroid/graphics/Matrix;->mapPoints([F)V
  .line 345
    iget-object v2, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v2, v1 }, Landroid/graphics/Matrix;->mapPoints([F)V
  .line 347
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/RectUtils;->trapToRect([F)Landroid/graphics/RectF;
    move-result-object v0
  .line 348
    invoke-static { v1 }, Lcom/yalantis/ucrop/util/RectUtils;->trapToRect([F)Landroid/graphics/RectF;
    move-result-object v1
  .line 350
    iget v2, v0, Landroid/graphics/RectF;->left:F
    iget v3, v1, Landroid/graphics/RectF;->left:F
    sub-float/2addr v2, v3
  .line 351
    iget v3, v0, Landroid/graphics/RectF;->top:F
    iget v4, v1, Landroid/graphics/RectF;->top:F
    sub-float/2addr v3, v4
  .line 352
    iget v4, v0, Landroid/graphics/RectF;->right:F
    iget v5, v1, Landroid/graphics/RectF;->right:F
    sub-float/2addr v4, v5
  .line 353
    iget v0, v0, Landroid/graphics/RectF;->bottom:F
    iget v1, v1, Landroid/graphics/RectF;->bottom:F
    sub-float/2addr v0, v1
    const/4 v1, 0
    cmpl-float v5, v2, v1
    if-lez v5, :L0
    goto :L1
  :L0
    move v2, v1
  :L1
    cmpl-float v5, v3, v1
    if-lez v5, :L2
    goto :L3
  :L2
    move v3, v1
  :L3
    cmpg-float v5, v4, v1
    if-gez v5, :L4
    goto :L5
  :L4
    move v4, v1
  :L5
    cmpg-float v5, v0, v1
    if-gez v5, :L6
    goto :L7
  :L6
    move v0, v1
  :L7
    const/4 v1, 4
  .line 359
    new-array v1, v1, [F
    const/4 v5, 0
    aput v2, v1, v5
    const/4 v2, 1
    aput v3, v1, v2
    const/4 v2, 2
    aput v4, v1, v2
    const/4 v2, 3
    aput v0, v1, v2
  .line 361
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0 }, Landroid/graphics/Matrix;->reset()V
  .line 362
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentAngle()F
    move-result v2
    invoke-virtual { v0, v2 }, Landroid/graphics/Matrix;->setRotate(F)V
  .line 363
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, v1 }, Landroid/graphics/Matrix;->mapPoints([F)V
    return-object v1
.end method

.method private calculateImageScaleBounds()V
  .registers 3
  .line 456
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 460
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    int-to-float v1, v1
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    int-to-float v0, v0
    invoke-direct { p0, v1, v0 }, Lcom/yalantis/ucrop/view/CropImageView;->calculateImageScaleBounds(FF)V
    return-void
.end method

.method private calculateImageScaleBounds(FF)V
  .registers 5
  .line 470
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->width()F
    move-result v0
    div-float/2addr v0, p1
    iget-object v1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->width()F
    move-result v1
    div-float/2addr v1, p2
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(FF)F
    move-result v0
  .line 471
    iget-object v1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->height()F
    move-result v1
    div-float/2addr v1, p2
    iget-object p2, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { p2 }, Landroid/graphics/RectF;->height()F
    move-result p2
    div-float/2addr p2, p1
    invoke-static { v1, p2 }, Ljava/lang/Math;->min(FF)F
    move-result p1
  .line 473
    invoke-static { v0, p1 }, Ljava/lang/Math;->min(FF)F
    move-result p1
    iput p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mMinScale:F
  .line 474
    iget p2, p0, Lcom/yalantis/ucrop/view/CropImageView;->mMaxScaleMultiplier:F
    mul-float/2addr p1, p2
    iput p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mMaxScale:F
    return-void
.end method

.method private setupInitialImagePosition(FF)V
  .registers 7
  .line 485
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->width()F
    move-result v0
  .line 486
    iget-object v1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->height()F
    move-result v1
  .line 488
    iget-object v2, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->width()F
    move-result v2
    div-float/2addr v2, p1
  .line 489
    iget-object v3, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v3 }, Landroid/graphics/RectF;->height()F
    move-result v3
    div-float/2addr v3, p2
  .line 491
    invoke-static { v2, v3 }, Ljava/lang/Math;->max(FF)F
    move-result v2
    mul-float/2addr p1, v2
    sub-float/2addr v0, p1
    const/high16 p1, 16384
    div-float/2addr v0, p1
  .line 493
    iget-object v3, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->left:F
    add-float/2addr v0, v3
    mul-float/2addr p2, v2
    sub-float/2addr v1, p2
    div-float/2addr v1, p1
  .line 494
    iget-object p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    iget p1, p1, Landroid/graphics/RectF;->top:F
    add-float/2addr v1, p1
  .line 496
    iget-object p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p1 }, Landroid/graphics/Matrix;->reset()V
  .line 497
    iget-object p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p1, v2, v2 }, Landroid/graphics/Matrix;->postScale(FF)Z
  .line 498
    iget-object p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 499
    iget-object p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/view/CropImageView;->setImageMatrix(Landroid/graphics/Matrix;)V
    return-void
.end method

.method public cancelAllAnimations()V
  .registers 2
  .line 264
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mWrapCropBoundsRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/view/CropImageView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 265
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mZoomImageToPositionRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/view/CropImageView;->removeCallbacks(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public cropAndSaveImage(Landroid/graphics/Bitmap$CompressFormat;ILcom/yalantis/ucrop/callback/BitmapCropCallback;)V
  .registers 19
    move-object v0, p0
  .line 75
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->cancelAllAnimations()V
    const/4 v1, 0
  .line 76
    invoke-virtual { p0, v1 }, Lcom/yalantis/ucrop/view/CropImageView;->setImageToWrapCropBounds(Z)V
  .line 78
    new-instance v5, Lcom/yalantis/ucrop/model/ImageState;
    iget-object v2, v0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    iget-object v3, v0, Lcom/yalantis/ucrop/view/CropImageView;->mCurrentImageCorners:[F
  .line 79
    invoke-static { v3 }, Lcom/yalantis/ucrop/util/RectUtils;->trapToRect([F)Landroid/graphics/RectF;
    move-result-object v3
  .line 80
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentScale()F
    move-result v4
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentAngle()F
    move-result v6
    invoke-direct { v5, v2, v3, v4, v6 }, Lcom/yalantis/ucrop/model/ImageState;-><init>(Landroid/graphics/RectF;Landroid/graphics/RectF;FF)V
  .line 82
    new-instance v6, Lcom/yalantis/ucrop/model/CropParameters;
    iget v8, v0, Lcom/yalantis/ucrop/view/CropImageView;->mMaxResultImageSizeX:I
    iget v9, v0, Lcom/yalantis/ucrop/view/CropImageView;->mMaxResultImageSizeY:I
  .line 85
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getImageInputPath()Ljava/lang/String;
    move-result-object v12
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getImageOutputPath()Ljava/lang/String;
    move-result-object v13
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getExifInfo()Lcom/yalantis/ucrop/model/ExifInfo;
    move-result-object v14
    move-object v7, v6
    move-object/from16 v10, p1
    move/from16 v11, p2
    invoke-direct/range { v7 .. v14 }, Lcom/yalantis/ucrop/model/CropParameters;-><init>(IILandroid/graphics/Bitmap$CompressFormat;ILjava/lang/String;Ljava/lang/String;Lcom/yalantis/ucrop/model/ExifInfo;)V
  .line 87
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getImageInputUri()Landroid/net/Uri;
    move-result-object v2
    invoke-virtual { v6, v2 }, Lcom/yalantis/ucrop/model/CropParameters;->setContentImageInputUri(Landroid/net/Uri;)V
  .line 88
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getImageOutputUri()Landroid/net/Uri;
    move-result-object v2
    invoke-virtual { v6, v2 }, Lcom/yalantis/ucrop/model/CropParameters;->setContentImageOutputUri(Landroid/net/Uri;)V
  .line 90
    new-instance v8, Lcom/yalantis/ucrop/task/BitmapCropTask;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getViewBitmap()Landroid/graphics/Bitmap;
    move-result-object v4
    move-object v2, v8
    move-object/from16 v7, p3
    invoke-direct/range { v2 .. v7 }, Lcom/yalantis/ucrop/task/BitmapCropTask;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;Lcom/yalantis/ucrop/model/ImageState;Lcom/yalantis/ucrop/model/CropParameters;Lcom/yalantis/ucrop/callback/BitmapCropCallback;)V
    sget-object v2, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;
    new-array v1, v1, [Ljava/lang/Void;
  .line 91
    invoke-virtual { v8, v2, v1 }, Lcom/yalantis/ucrop/task/BitmapCropTask;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;
    return-void
.end method

.method public getCropBoundsChangeListener()Lcom/yalantis/ucrop/callback/CropBoundsChangeListener;
  .registers 2
  .line 156
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropBoundsChangeListener:Lcom/yalantis/ucrop/callback/CropBoundsChangeListener;
    return-object v0
.end method

.method public getMaxScale()F
  .registers 2
  .line 98
    iget v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mMaxScale:F
    return v0
.end method

.method public getMinScale()F
  .registers 2
  .line 105
    iget v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mMinScale:F
    return v0
.end method

.method public getTargetAspectRatio()F
  .registers 2
  .line 112
    iget v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTargetAspectRatio:F
    return v0
.end method

.method protected isImageWrapCropBounds()Z
  .registers 2
  .line 412
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCurrentImageCorners:[F
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/view/CropImageView;->isImageWrapCropBounds([F)Z
    move-result v0
    return v0
.end method

.method protected isImageWrapCropBounds([F)Z
  .registers 4
  .line 423
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0 }, Landroid/graphics/Matrix;->reset()V
  .line 424
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentAngle()F
    move-result v1
    neg-float v1, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Matrix;->setRotate(F)V
  .line 426
    array-length v0, p1
    invoke-static { p1, v0 }, Ljava/util/Arrays;->copyOf([FI)[F
    move-result-object p1
  .line 427
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, p1 }, Landroid/graphics/Matrix;->mapPoints([F)V
  .line 429
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/RectUtils;->getCornersFromRect(Landroid/graphics/RectF;)[F
    move-result-object v0
  .line 430
    iget-object v1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v1, v0 }, Landroid/graphics/Matrix;->mapPoints([F)V
  .line 432
    invoke-static { p1 }, Lcom/yalantis/ucrop/util/RectUtils;->trapToRect([F)Landroid/graphics/RectF;
    move-result-object p1
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/RectUtils;->trapToRect([F)Landroid/graphics/RectF;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/graphics/RectF;->contains(Landroid/graphics/RectF;)Z
    move-result p1
    return p1
.end method

.method protected onImageLaidOut()V
  .registers 9
  .line 373
    invoke-super { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->onImageLaidOut()V
  .line 374
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 379
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    int-to-float v1, v1
  .line 380
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    int-to-float v0, v0
  .line 382
    iget v2, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTargetAspectRatio:F
    const/4 v3, 0
    cmpl-float v2, v2, v3
    if-nez v2, :L1
    div-float v2, v1, v0
  .line 383
    iput v2, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTargetAspectRatio:F
  :L1
  .line 386
    iget v2, p0, Lcom/yalantis/ucrop/view/CropImageView;->mThisWidth:I
    int-to-float v2, v2
    iget v4, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTargetAspectRatio:F
    div-float/2addr v2, v4
    float-to-int v2, v2
  .line 387
    iget v4, p0, Lcom/yalantis/ucrop/view/CropImageView;->mThisHeight:I
    if-le v2, v4, :L2
  .line 388
    iget v2, p0, Lcom/yalantis/ucrop/view/CropImageView;->mThisHeight:I
    int-to-float v2, v2
    iget v4, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTargetAspectRatio:F
    mul-float/2addr v2, v4
    float-to-int v2, v2
  .line 389
    iget v4, p0, Lcom/yalantis/ucrop/view/CropImageView;->mThisWidth:I
    sub-int/2addr v4, v2
    div-int/lit8 v4, v4, 2
  .line 390
    iget-object v5, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    int-to-float v6, v4
    add-int/2addr v2, v4
    int-to-float v2, v2
    iget v4, p0, Lcom/yalantis/ucrop/view/CropImageView;->mThisHeight:I
    int-to-float v4, v4
    invoke-virtual { v5, v6, v3, v2, v4 }, Landroid/graphics/RectF;->set(FFFF)V
    goto :L3
  :L2
  .line 392
    iget v4, p0, Lcom/yalantis/ucrop/view/CropImageView;->mThisHeight:I
    sub-int/2addr v4, v2
    div-int/lit8 v4, v4, 2
  .line 393
    iget-object v5, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    int-to-float v6, v4
    iget v7, p0, Lcom/yalantis/ucrop/view/CropImageView;->mThisWidth:I
    int-to-float v7, v7
    add-int/2addr v2, v4
    int-to-float v2, v2
    invoke-virtual { v5, v3, v6, v7, v2 }, Landroid/graphics/RectF;->set(FFFF)V
  :L3
  .line 396
    invoke-direct { p0, v1, v0 }, Lcom/yalantis/ucrop/view/CropImageView;->calculateImageScaleBounds(FF)V
  .line 397
    invoke-direct { p0, v1, v0 }, Lcom/yalantis/ucrop/view/CropImageView;->setupInitialImagePosition(FF)V
  .line 399
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropBoundsChangeListener:Lcom/yalantis/ucrop/callback/CropBoundsChangeListener;
    if-eqz v0, :L4
  .line 400
    iget v1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTargetAspectRatio:F
    invoke-interface { v0, v1 }, Lcom/yalantis/ucrop/callback/CropBoundsChangeListener;->onCropAspectRatioChanged(F)V
  :L4
  .line 402
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTransformImageListener:Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
    if-eqz v0, :L5
  .line 403
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTransformImageListener:Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentScale()F
    move-result v1
    invoke-interface { v0, v1 }, Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;->onScale(F)V
  .line 404
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTransformImageListener:Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentAngle()F
    move-result v1
    invoke-interface { v0, v1 }, Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;->onRotate(F)V
  :L5
    return-void
.end method

.method public postRotate(F)V
  .registers 4
  .line 257
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->centerX()F
    move-result v0
    iget-object v1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->centerY()F
    move-result v1
    invoke-virtual { p0, p1, v0, v1 }, Lcom/yalantis/ucrop/view/CropImageView;->postRotate(FFF)V
    return-void
.end method

.method public postScale(FFF)V
  .registers 7
    const/high16 v0, 16256
    cmpl-float v1, p1, v0
    if-lez v1, :L0
  .line 244
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentScale()F
    move-result v1
    mul-float/2addr v1, p1
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getMaxScale()F
    move-result v2
    cmpg-float v1, v1, v2
    if-gtz v1, :L0
  .line 245
    invoke-super { p0, p1, p2, p3 }, Lcom/yalantis/ucrop/view/TransformImageView;->postScale(FFF)V
    goto :L1
  :L0
    cmpg-float v0, p1, v0
    if-gez v0, :L1
  .line 246
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentScale()F
    move-result v0
    mul-float/2addr v0, p1
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getMinScale()F
    move-result v1
    cmpl-float v0, v0, v1
    if-ltz v0, :L1
  .line 247
    invoke-super { p0, p1, p2, p3 }, Lcom/yalantis/ucrop/view/TransformImageView;->postScale(FFF)V
  :L1
    return-void
.end method

.method protected processStyledAttributes(Landroid/content/res/TypedArray;)V
  .registers 5
  .line 508
    sget v0, Lcom/yalantis/ucrop/R$styleable;->ucrop_UCropView_ucrop_aspect_ratio_x:I
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result v0
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
  .line 509
    sget v2, Lcom/yalantis/ucrop/R$styleable;->ucrop_UCropView_ucrop_aspect_ratio_y:I
    invoke-virtual { p1, v2, v1 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p1
    invoke-static { p1 }, Ljava/lang/Math;->abs(F)F
    move-result p1
    cmpl-float v2, v0, v1
    if-eqz v2, :L1
    cmpl-float v2, p1, v1
    if-nez v2, :L0
    goto :L1
  :L0
    div-float/2addr v0, p1
  .line 514
    iput v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTargetAspectRatio:F
    goto :L2
  :L1
  .line 512
    iput v1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTargetAspectRatio:F
  :L2
    return-void
.end method

.method public setCropBoundsChangeListener(Lcom/yalantis/ucrop/callback/CropBoundsChangeListener;)V
  .registers 2
  .line 160
    iput-object p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropBoundsChangeListener:Lcom/yalantis/ucrop/callback/CropBoundsChangeListener;
    return-void
.end method

.method public setCropRect(Landroid/graphics/RectF;)V
  .registers 7
  .line 122
    invoke-virtual { p1 }, Landroid/graphics/RectF;->width()F
    move-result v0
    invoke-virtual { p1 }, Landroid/graphics/RectF;->height()F
    move-result v1
    div-float/2addr v0, v1
    iput v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTargetAspectRatio:F
  .line 123
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    iget v1, p1, Landroid/graphics/RectF;->left:F
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getPaddingLeft()I
    move-result v2
    int-to-float v2, v2
    sub-float/2addr v1, v2
    iget v2, p1, Landroid/graphics/RectF;->top:F
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getPaddingTop()I
    move-result v3
    int-to-float v3, v3
    sub-float/2addr v2, v3
    iget v3, p1, Landroid/graphics/RectF;->right:F
  .line 124
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getPaddingRight()I
    move-result v4
    int-to-float v4, v4
    sub-float/2addr v3, v4
    iget p1, p1, Landroid/graphics/RectF;->bottom:F
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getPaddingBottom()I
    move-result v4
    int-to-float v4, v4
    sub-float/2addr p1, v4
  .line 123
    invoke-virtual { v0, v1, v2, v3, p1 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 125
    invoke-direct { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->calculateImageScaleBounds()V
  .line 126
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->setImageToWrapCropBounds()V
    return-void
.end method

.method public setImageToWrapCropBounds()V
  .registers 2
    const/4 v0, 1
  .line 269
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/view/CropImageView;->setImageToWrapCropBounds(Z)V
    return-void
.end method

.method public setImageToWrapCropBounds(Z)V
  .registers 15
  .line 281
    iget-boolean v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mBitmapLaidOut:Z
    if-eqz v0, :L3
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->isImageWrapCropBounds()Z
    move-result v0
    if-nez v0, :L3
  .line 283
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCurrentImageCenter:[F
    const/4 v1, 0
    aget v6, v0, v1
  .line 284
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCurrentImageCenter:[F
    const/4 v2, 1
    aget v7, v0, v2
  .line 285
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentScale()F
    move-result v10
  .line 287
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->centerX()F
    move-result v0
    sub-float/2addr v0, v6
  .line 288
    iget-object v3, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v3 }, Landroid/graphics/RectF;->centerY()F
    move-result v3
    sub-float/2addr v3, v7
  .line 291
    iget-object v4, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v4 }, Landroid/graphics/Matrix;->reset()V
  .line 292
    iget-object v4, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v4, v0, v3 }, Landroid/graphics/Matrix;->setTranslate(FF)V
  .line 294
    iget-object v4, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCurrentImageCorners:[F
    iget-object v5, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCurrentImageCorners:[F
    array-length v5, v5
    invoke-static { v4, v5 }, Ljava/util/Arrays;->copyOf([FI)[F
    move-result-object v4
  .line 295
    iget-object v5, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v5, v4 }, Landroid/graphics/Matrix;->mapPoints([F)V
  .line 297
    invoke-virtual { p0, v4 }, Lcom/yalantis/ucrop/view/CropImageView;->isImageWrapCropBounds([F)Z
    move-result v12
    if-eqz v12, :L0
  .line 300
    invoke-direct { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->calculateImageIndents()[F
    move-result-object v0
  .line 301
    aget v1, v0, v1
    const/4 v3, 2
    aget v3, v0, v3
    add-float/2addr v1, v3
    neg-float v1, v1
  .line 302
    aget v2, v0, v2
    const/4 v3, 3
    aget v0, v0, v3
    add-float/2addr v2, v0
    neg-float v0, v2
    const/4 v2, 0
    move v9, v0
    move v8, v1
    move v11, v2
    goto :L1
  :L0
  .line 304
    new-instance v4, Landroid/graphics/RectF;
    iget-object v5, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-direct { v4, v5 }, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V
  .line 305
    iget-object v5, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v5 }, Landroid/graphics/Matrix;->reset()V
  .line 306
    iget-object v5, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentAngle()F
    move-result v8
    invoke-virtual { v5, v8 }, Landroid/graphics/Matrix;->setRotate(F)V
  .line 307
    iget-object v5, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTempMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v5, v4 }, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z
  .line 309
    iget-object v5, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCurrentImageCorners:[F
    invoke-static { v5 }, Lcom/yalantis/ucrop/util/RectUtils;->getRectSidesFromCorners([F)[F
    move-result-object v5
  .line 311
    invoke-virtual { v4 }, Landroid/graphics/RectF;->width()F
    move-result v8
    aget v1, v5, v1
    div-float/2addr v8, v1
  .line 312
    invoke-virtual { v4 }, Landroid/graphics/RectF;->height()F
    move-result v1
    aget v2, v5, v2
    div-float/2addr v1, v2
  .line 311
    invoke-static { v8, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v1
    mul-float/2addr v1, v10
    sub-float/2addr v1, v10
    move v8, v0
    move v11, v1
    move v9, v3
  :L1
    if-eqz p1, :L2
  .line 317
    new-instance p1, Lcom/yalantis/ucrop/view/CropImageView$WrapCropBoundsRunnable;
    iget-wide v4, p0, Lcom/yalantis/ucrop/view/CropImageView;->mImageToWrapCropBoundsAnimDuration:J
    move-object v2, p1
    move-object v3, p0
    invoke-direct/range { v2 .. v12 }, Lcom/yalantis/ucrop/view/CropImageView$WrapCropBoundsRunnable;-><init>(Lcom/yalantis/ucrop/view/CropImageView;JFFFFFFZ)V
    iput-object p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mWrapCropBoundsRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/view/CropImageView;->post(Ljava/lang/Runnable;)Z
    goto :L3
  :L2
  .line 321
    invoke-virtual { p0, v8, v9 }, Lcom/yalantis/ucrop/view/CropImageView;->postTranslate(FF)V
    if-nez v12, :L3
    add-float/2addr v10, v11
  .line 323
    iget-object p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { p1 }, Landroid/graphics/RectF;->centerX()F
    move-result p1
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->centerY()F
    move-result v0
    invoke-virtual { p0, v10, p1, v0 }, Lcom/yalantis/ucrop/view/CropImageView;->zoomInImage(FFF)V
  :L3
    return-void
.end method

.method public setImageToWrapCropBoundsAnimDuration(J)V
  .registers 5
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-lez v0, :L0
  .line 188
    iput-wide p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mImageToWrapCropBoundsAnimDuration:J
    return-void
  :L0
  .line 190
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Animation duration cannot be negative value."
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setMaxResultImageSizeX(I)V
  .registers 2
  .line 169
    iput p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mMaxResultImageSizeX:I
    return-void
.end method

.method public setMaxResultImageSizeY(I)V
  .registers 2
  .line 178
    iput p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mMaxResultImageSizeY:I
    return-void
.end method

.method public setMaxScaleMultiplier(F)V
  .registers 2
  .line 200
    iput p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mMaxScaleMultiplier:F
    return-void
.end method

.method public setTargetAspectRatio(F)V
  .registers 4
  .line 137
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-nez v0, :L0
  .line 139
    iput p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTargetAspectRatio:F
    return-void
  :L0
    const/4 v1, 0
    cmpl-float v1, p1, v1
    if-nez v1, :L1
  .line 144
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result p1
    int-to-float p1, p1
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    int-to-float v0, v0
    div-float/2addr p1, v0
    iput p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTargetAspectRatio:F
    goto :L2
  :L1
  .line 146
    iput p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTargetAspectRatio:F
  :L2
  .line 149
    iget-object p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropBoundsChangeListener:Lcom/yalantis/ucrop/callback/CropBoundsChangeListener;
    if-eqz p1, :L3
  .line 150
    iget v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mTargetAspectRatio:F
    invoke-interface { p1, v0 }, Lcom/yalantis/ucrop/callback/CropBoundsChangeListener;->onCropAspectRatioChanged(F)V
  :L3
    return-void
.end method

.method protected zoomImageToPosition(FFFJ)V
  .registers 14
  .line 444
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getMaxScale()F
    move-result v0
    cmpl-float v0, p1, v0
    if-lez v0, :L0
  .line 445
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getMaxScale()F
    move-result p1
  :L0
  .line 448
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentScale()F
    move-result v4
    sub-float v5, p1, v4
  .line 451
    new-instance p1, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;
    move-object v0, p1
    move-object v1, p0
    move-wide v2, p4
    move v6, p2
    move v7, p3
    invoke-direct/range { v0 .. v7 }, Lcom/yalantis/ucrop/view/CropImageView$ZoomImageToPosition;-><init>(Lcom/yalantis/ucrop/view/CropImageView;JFFFF)V
    iput-object p1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mZoomImageToPositionRunnable:Ljava/lang/Runnable;
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/view/CropImageView;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public zoomInImage(F)V
  .registers 4
  .line 223
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->centerX()F
    move-result v0
    iget-object v1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->centerY()F
    move-result v1
    invoke-virtual { p0, p1, v0, v1 }, Lcom/yalantis/ucrop/view/CropImageView;->zoomInImage(FFF)V
    return-void
.end method

.method public zoomInImage(FFF)V
  .registers 5
  .line 230
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getMaxScale()F
    move-result v0
    cmpg-float v0, p1, v0
    if-gtz v0, :L0
  .line 231
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentScale()F
    move-result v0
    div-float/2addr p1, v0
    invoke-virtual { p0, p1, p2, p3 }, Lcom/yalantis/ucrop/view/CropImageView;->postScale(FFF)V
  :L0
    return-void
.end method

.method public zoomOutImage(F)V
  .registers 4
  .line 207
    iget-object v0, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/RectF;->centerX()F
    move-result v0
    iget-object v1, p0, Lcom/yalantis/ucrop/view/CropImageView;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v1 }, Landroid/graphics/RectF;->centerY()F
    move-result v1
    invoke-virtual { p0, p1, v0, v1 }, Lcom/yalantis/ucrop/view/CropImageView;->zoomOutImage(FFF)V
    return-void
.end method

.method public zoomOutImage(FFF)V
  .registers 5
  .line 214
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getMinScale()F
    move-result v0
    cmpl-float v0, p1, v0
    if-ltz v0, :L0
  .line 215
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/CropImageView;->getCurrentScale()F
    move-result v0
    div-float/2addr p1, v0
    invoke-virtual { p0, p1, p2, p3 }, Lcom/yalantis/ucrop/view/CropImageView;->postScale(FFF)V
  :L0
    return-void
.end method
