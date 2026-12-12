.class public Lcom/yalantis/ucrop/task/BitmapCropTask;
.super Landroid/os/AsyncTask;
.source "BitmapCropTask.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Landroid/os/AsyncTask<",
    "Ljava/lang/Void;",
    "Ljava/lang/Void;",
    "Ljava/lang/Throwable;",
    ">;"
  }
.end annotation

.field private final static CONTENT_SCHEME:Ljava/lang/String; = "content"

.field private final static MIN_CROPPED_HEIGHT:I = 1

.field private final static TAG:Ljava/lang/String; = "BitmapCropTask"

.field private cropOffsetX:I

.field private cropOffsetY:I

.field private final mCompressFormat:Landroid/graphics/Bitmap$CompressFormat;

.field private final mCompressQuality:I

.field private final mContext:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/content/Context;",
      ">;"
    }
  .end annotation
.end field

.field private final mCropCallback:Lcom/yalantis/ucrop/callback/BitmapCropCallback;

.field private final mCropRect:Landroid/graphics/RectF;

.field private mCroppedImageHeight:I

.field private mCroppedImageWidth:I

.field private mCurrentAngle:F

.field private final mCurrentImageRect:Landroid/graphics/RectF;

.field private mCurrentScale:F

.field private final mExifInfo:Lcom/yalantis/ucrop/model/ExifInfo;

.field private final mImageInputPath:Ljava/lang/String;

.field private final mImageInputUri:Landroid/net/Uri;

.field private final mImageOutputPath:Ljava/lang/String;

.field private final mImageOutputUri:Landroid/net/Uri;

.field private final mMaxResultImageSizeX:I

.field private final mMaxResultImageSizeY:I

.field private mViewBitmap:Landroid/graphics/Bitmap;

.method public constructor <init>(Landroid/content/Context;Landroid/graphics/Bitmap;Lcom/yalantis/ucrop/model/ImageState;Lcom/yalantis/ucrop/model/CropParameters;Lcom/yalantis/ucrop/callback/BitmapCropCallback;)V
  .registers 7
  .line 67
    invoke-direct { p0 }, Landroid/os/AsyncTask;-><init>()V
  .line 69
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct { v0, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mContext:Ljava/lang/ref/WeakReference;
  .line 71
    iput-object p2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
  .line 72
    invoke-virtual { p3 }, Lcom/yalantis/ucrop/model/ImageState;->getCropRect()Landroid/graphics/RectF;
    move-result-object p1
    iput-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropRect:Landroid/graphics/RectF;
  .line 73
    invoke-virtual { p3 }, Lcom/yalantis/ucrop/model/ImageState;->getCurrentImageRect()Landroid/graphics/RectF;
    move-result-object p1
    iput-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentImageRect:Landroid/graphics/RectF;
  .line 75
    invoke-virtual { p3 }, Lcom/yalantis/ucrop/model/ImageState;->getCurrentScale()F
    move-result p1
    iput p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentScale:F
  .line 76
    invoke-virtual { p3 }, Lcom/yalantis/ucrop/model/ImageState;->getCurrentAngle()F
    move-result p1
    iput p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentAngle:F
  .line 77
    invoke-virtual { p4 }, Lcom/yalantis/ucrop/model/CropParameters;->getMaxResultImageSizeX()I
    move-result p1
    iput p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mMaxResultImageSizeX:I
  .line 78
    invoke-virtual { p4 }, Lcom/yalantis/ucrop/model/CropParameters;->getMaxResultImageSizeY()I
    move-result p1
    iput p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mMaxResultImageSizeY:I
  .line 80
    invoke-virtual { p4 }, Lcom/yalantis/ucrop/model/CropParameters;->getCompressFormat()Landroid/graphics/Bitmap$CompressFormat;
    move-result-object p1
    iput-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCompressFormat:Landroid/graphics/Bitmap$CompressFormat;
  .line 81
    invoke-virtual { p4 }, Lcom/yalantis/ucrop/model/CropParameters;->getCompressQuality()I
    move-result p1
    iput p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCompressQuality:I
  .line 83
    invoke-virtual { p4 }, Lcom/yalantis/ucrop/model/CropParameters;->getImageInputPath()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageInputPath:Ljava/lang/String;
  .line 84
    invoke-virtual { p4 }, Lcom/yalantis/ucrop/model/CropParameters;->getImageOutputPath()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputPath:Ljava/lang/String;
  .line 85
    invoke-virtual { p4 }, Lcom/yalantis/ucrop/model/CropParameters;->getContentImageInputUri()Landroid/net/Uri;
    move-result-object p1
    iput-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageInputUri:Landroid/net/Uri;
  .line 86
    invoke-virtual { p4 }, Lcom/yalantis/ucrop/model/CropParameters;->getContentImageOutputUri()Landroid/net/Uri;
    move-result-object p1
    iput-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputUri:Landroid/net/Uri;
  .line 87
    invoke-virtual { p4 }, Lcom/yalantis/ucrop/model/CropParameters;->getExifInfo()Lcom/yalantis/ucrop/model/ExifInfo;
    move-result-object p1
    iput-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mExifInfo:Lcom/yalantis/ucrop/model/ExifInfo;
  .line 89
    iput-object p5, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropCallback:Lcom/yalantis/ucrop/callback/BitmapCropCallback;
    return-void
.end method

.method private checkValidityCropBounds()V
  .registers 3
  .line 188
    iget v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->cropOffsetX:I
    const/4 v1, 0
    if-gez v0, :L0
  .line 189
    iput v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->cropOffsetX:I
  .line 190
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageWidth:I
  :L0
  .line 192
    iget v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->cropOffsetY:I
    if-gez v0, :L1
  .line 193
    iput v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->cropOffsetY:I
  .line 194
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageHeight:I
  :L1
    return-void
.end method

.method private copyExifForOutputFile(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 199
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageInputUri:Landroid/net/Uri;
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->hasContentScheme(Landroid/net/Uri;)Z
    move-result v0
  .line 200
    iget-object v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputUri:Landroid/net/Uri;
    invoke-static { v1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->hasContentScheme(Landroid/net/Uri;)Z
    move-result v1
    if-eqz v0, :L0
    if-eqz v1, :L0
  .line 210
    iget v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageWidth:I
    iget v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageHeight:I
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageInputUri:Landroid/net/Uri;
    iget-object v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputUri:Landroid/net/Uri;
    invoke-static { p1, v0, v1, v2, v3 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->copyExif(Landroid/content/Context;IILandroid/net/Uri;Landroid/net/Uri;)V
    goto :L3
  :L0
    if-eqz v0, :L1
  .line 215
    iget v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageWidth:I
    iget v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageHeight:I
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageInputUri:Landroid/net/Uri;
    iget-object v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputPath:Ljava/lang/String;
    invoke-static { p1, v0, v1, v2, v3 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->copyExif(Landroid/content/Context;IILandroid/net/Uri;Ljava/lang/String;)V
    goto :L3
  :L1
    if-eqz v1, :L2
  .line 218
    new-instance v0, Landroidx/exifinterface/media/ExifInterface;
    iget-object v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageInputPath:Ljava/lang/String;
    invoke-direct { v0, v1 }, Landroidx/exifinterface/media/ExifInterface;-><init>(Ljava/lang/String;)V
  .line 219
    iget v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageWidth:I
    iget v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageHeight:I
    iget-object v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputUri:Landroid/net/Uri;
    invoke-static { p1, v0, v1, v2, v3 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->copyExif(Landroid/content/Context;Landroidx/exifinterface/media/ExifInterface;IILandroid/net/Uri;)V
    goto :L3
  :L2
  .line 224
    new-instance p1, Landroidx/exifinterface/media/ExifInterface;
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageInputPath:Ljava/lang/String;
    invoke-direct { p1, v0 }, Landroidx/exifinterface/media/ExifInterface;-><init>(Ljava/lang/String;)V
  .line 225
    iget v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageWidth:I
    iget v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageHeight:I
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputPath:Ljava/lang/String;
    invoke-static { p1, v0, v1, v2 }, Lcom/yalantis/ucrop/util/ImageHeaderParser;->copyExif(Landroidx/exifinterface/media/ExifInterface;IILjava/lang/String;)V
  :L3
    return-void
.end method

.method private crop()Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 11
  .line 118
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mContext:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/Context;
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 124
    iget v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mMaxResultImageSizeX:I
    if-lez v2, :L3
    iget v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mMaxResultImageSizeY:I
    if-lez v2, :L3
  .line 125
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->width()F
    move-result v2
    iget v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentScale:F
    div-float/2addr v2, v3
  .line 126
    iget-object v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v3 }, Landroid/graphics/RectF;->height()F
    move-result v3
    iget v4, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentScale:F
    div-float/2addr v3, v4
  .line 128
    iget v4, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mMaxResultImageSizeX:I
    int-to-float v5, v4
    cmpl-float v5, v2, v5
    if-gtz v5, :L1
    iget v5, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mMaxResultImageSizeY:I
    int-to-float v5, v5
    cmpl-float v5, v3, v5
    if-lez v5, :L3
  :L1
    int-to-float v4, v4
    div-float/2addr v4, v2
  .line 131
    iget v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mMaxResultImageSizeY:I
    int-to-float v2, v2
    div-float/2addr v2, v3
  .line 132
    invoke-static { v4, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v2
  .line 134
    iget-object v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
  .line 135
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v4
    int-to-float v4, v4
    mul-float/2addr v4, v2
    invoke-static { v4 }, Ljava/lang/Math;->round(F)I
    move-result v4
    iget-object v5, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
  .line 136
    invoke-virtual { v5 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v5
    int-to-float v5, v5
    mul-float/2addr v5, v2
    invoke-static { v5 }, Ljava/lang/Math;->round(F)I
    move-result v5
  .line 134
    invoke-static { v3, v4, v5, v1 }, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;
    move-result-object v3
  .line 137
    iget-object v4, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
    if-eq v4, v3, :L2
  .line 138
    invoke-virtual { v4 }, Landroid/graphics/Bitmap;->recycle()V
  :L2
  .line 140
    iput-object v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
  .line 142
    iget v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentScale:F
    div-float/2addr v3, v2
    iput v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentScale:F
  :L3
  .line 147
    iget v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentAngle:F
    const/4 v3, 0
    cmpl-float v2, v2, v3
    if-eqz v2, :L5
  .line 148
    new-instance v8, Landroid/graphics/Matrix;
    invoke-direct { v8 }, Landroid/graphics/Matrix;-><init>()V
  .line 149
    iget v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentAngle:F
    iget-object v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    iget-object v4, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v4 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    div-int/lit8 v4, v4, 2
    int-to-float v4, v4
    invoke-virtual { v8, v2, v3, v4 }, Landroid/graphics/Matrix;->setRotate(FFF)V
  .line 151
    iget-object v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v6
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v2 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v7
    const/4 v9, 1
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range { v3 .. v9 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;
    move-result-object v2
  .line 153
    iget-object v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
    if-eq v3, v2, :L4
  .line 154
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->recycle()V
  :L4
  .line 156
    iput-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
  :L5
  .line 159
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropRect:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->left:F
    iget-object v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentImageRect:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->left:F
    sub-float/2addr v2, v3
    iget v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentScale:F
    div-float/2addr v2, v3
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    iput v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->cropOffsetX:I
  .line 160
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropRect:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->top:F
    iget-object v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentImageRect:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->top:F
    sub-float/2addr v2, v3
    iget v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentScale:F
    div-float/2addr v2, v3
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    iput v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->cropOffsetY:I
  .line 161
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->width()F
    move-result v2
    iget v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentScale:F
    div-float/2addr v2, v3
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    iput v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageWidth:I
  .line 162
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropRect:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->height()F
    move-result v2
    iget v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentScale:F
    div-float/2addr v2, v3
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    iput v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageHeight:I
  .line 164
    iget v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageWidth:I
    invoke-direct { p0, v3, v2 }, Lcom/yalantis/ucrop/task/BitmapCropTask;->shouldCrop(II)Z
    move-result v2
  .line 165
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Should crop: "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const-string v4, "BitmapCropTask"
    invoke-static { v4, v3 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    if-eqz v2, :L7
  .line 167
    invoke-direct { p0 }, Lcom/yalantis/ucrop/task/BitmapCropTask;->checkValidityCropBounds()V
  .line 168
    iget-object v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
    iget v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->cropOffsetX:I
    iget v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->cropOffsetY:I
    iget v4, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageWidth:I
    iget v5, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageHeight:I
    invoke-static { v1, v2, v3, v4, v5 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/yalantis/ucrop/task/BitmapCropTask;->saveImage(Landroid/graphics/Bitmap;)V
  .line 169
    iget-object v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCompressFormat:Landroid/graphics/Bitmap$CompressFormat;
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;
    invoke-virtual { v1, v2 }, Landroid/graphics/Bitmap$CompressFormat;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L6
  .line 170
    invoke-direct { p0, v0 }, Lcom/yalantis/ucrop/task/BitmapCropTask;->copyExifForOutputFile(Landroid/content/Context;)V
  :L6
    const/4 v0, 1
    return v0
  :L7
  .line 174
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v3, 29
    if-lt v2, v3, :L8
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageInputPath:Ljava/lang/String;
    invoke-static { v2 }, Lcom/yalantis/ucrop/util/FileUtils;->isContent(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L8
  .line 175
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageInputPath:Ljava/lang/String;
    invoke-static { v2 }, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
    move-result-object v2
    invoke-virtual { v0, v2 }, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    move-result-object v0
  .line 176
    new-instance v2, Ljava/io/FileOutputStream;
    iget-object v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputPath:Ljava/lang/String;
    invoke-direct { v2, v3 }, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    invoke-static { v0, v2 }, Lcom/yalantis/ucrop/util/FileUtils;->writeFileFromIS(Ljava/io/InputStream;Ljava/io/OutputStream;)Z
    goto :L9
  :L8
  .line 178
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageInputPath:Ljava/lang/String;
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputPath:Ljava/lang/String;
    invoke-static { v0, v2 }, Lcom/yalantis/ucrop/util/FileUtils;->copyFile(Ljava/lang/String;Ljava/lang/String;)V
  :L9
    return v1
.end method

.method private saveImage(Landroid/graphics/Bitmap;)V
  .catch Ljava/io/IOException; { :L1 .. :L2 } :L12
  .catchall { :L1 .. :L2 } :L11
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L9
  .catchall { :L2 .. :L3 } :L7
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L6
  .catchall { :L3 .. :L4 } :L5
  .catchall { :L13 .. :L14 } :L16
  .registers 6
  .line 230
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mContext:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/content/Context;
    if-nez v0, :L0
    return-void
  :L0
    const/4 v1, 0
  :L1
  .line 238
    invoke-virtual { v0 }, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;
    move-result-object v0
    iget-object v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputUri:Landroid/net/Uri;
    invoke-virtual { v0, v2 }, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;
    move-result-object v0
  :L2
  .line 239
    new-instance v2, Ljava/io/ByteArrayOutputStream;
    invoke-direct { v2 }, Ljava/io/ByteArrayOutputStream;-><init>()V
  :L3
  .line 240
    iget-object v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCompressFormat:Landroid/graphics/Bitmap$CompressFormat;
    iget v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCompressQuality:I
    invoke-virtual { p1, v1, v3, v2 }, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
  .line 241
    invoke-virtual { v2 }, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/io/OutputStream;->write([B)V
  .line 242
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->recycle()V
  :L4
  .line 246
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
    goto :L15
  :L5
    move-exception p1
    goto :L8
  :L6
    move-exception p1
    goto :L10
  :L7
    move-exception p1
    move-object v2, v1
  :L8
    move-object v1, v0
    goto :L17
  :L9
    move-exception p1
    move-object v2, v1
  :L10
    move-object v1, v0
    goto :L13
  :L11
    move-exception p1
    move-object v2, v1
    goto :L17
  :L12
    move-exception p1
    move-object v2, v1
  :L13
  .line 244
    const-string v0, "BitmapCropTask"
    invoke-virtual { p1 }, Ljava/io/IOException;->getLocalizedMessage()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L14
  .line 246
    invoke-static { v1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  :L15
  .line 247
    invoke-static { v2 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
    return-void
  :L16
    move-exception p1
  :L17
  .line 246
    invoke-static { v1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  .line 247
    invoke-static { v2 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->close(Ljava/io/Closeable;)V
  .line 248
    throw p1
.end method

.method private shouldCrop(II)Z
  .registers 5
  .line 261
    invoke-static { p1, p2 }, Ljava/lang/Math;->max(II)I
    move-result p1
    int-to-float p1, p1
    const/high16 p2, 17530
    div-float/2addr p1, p2
    invoke-static { p1 }, Ljava/lang/Math;->round(F)I
    move-result p1
    const/4 p2, 1
    add-int/2addr p1, p2
  .line 262
    iget v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mMaxResultImageSizeX:I
    if-lez v0, :L0
    iget v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mMaxResultImageSizeY:I
    if-gtz v0, :L2
  :L0
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropRect:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->left:F
    iget-object v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentImageRect:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->left:F
    sub-float/2addr v0, v1
  .line 263
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    int-to-float p1, p1
    cmpl-float v0, v0, p1
    if-gtz v0, :L2
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropRect:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->top:F
    iget-object v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentImageRect:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->top:F
    sub-float/2addr v0, v1
  .line 264
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpl-float v0, v0, p1
    if-gtz v0, :L2
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropRect:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->bottom:F
    iget-object v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentImageRect:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->bottom:F
    sub-float/2addr v0, v1
  .line 265
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpl-float v0, v0, p1
    if-gtz v0, :L2
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropRect:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->right:F
    iget-object v1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentImageRect:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->right:F
    sub-float/2addr v0, v1
  .line 266
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    cmpl-float p1, v0, p1
    if-gtz p1, :L2
    iget p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentAngle:F
    const/4 v0, 0
    cmpl-float p1, p1, v0
    if-eqz p1, :L1
    goto :L2
  :L1
    const/4 p2, 0
  :L2
    return p2
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
  .registers 2
  .line 39
    check-cast p1, [Ljava/lang/Void;
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/task/BitmapCropTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Throwable;
    move-result-object p1
    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Throwable;
  .catchall { :L3 .. :L4 } :L5
  .registers 3
  .line 95
    iget-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
    if-nez p1, :L0
  .line 96
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v0, "ViewBitmap is null"
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    return-object p1
  :L0
  .line 97
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result p1
    if-eqz p1, :L1
  .line 98
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v0, "ViewBitmap is recycled"
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    return-object p1
  :L1
  .line 99
    iget-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCurrentImageRect:Landroid/graphics/RectF;
    invoke-virtual { p1 }, Landroid/graphics/RectF;->isEmpty()Z
    move-result p1
    if-eqz p1, :L2
  .line 100
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v0, "CurrentImageRect is empty"
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    return-object p1
  :L2
  .line 103
    iget-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputUri:Landroid/net/Uri;
    if-nez p1, :L3
  .line 104
    new-instance p1, Ljava/lang/NullPointerException;
    const-string v0, "ImageOutputUri is null"
    invoke-direct { p1, v0 }, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V
    return-object p1
  :L3
  .line 108
    invoke-direct { p0 }, Lcom/yalantis/ucrop/task/BitmapCropTask;->crop()Z
    const/4 p1, 0
  .line 109
    iput-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mViewBitmap:Landroid/graphics/Bitmap;
  :L4
    return-object p1
  :L5
    move-exception p1
    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
  .registers 2
  .line 39
    check-cast p1, Ljava/lang/Throwable;
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/task/BitmapCropTask;->onPostExecute(Ljava/lang/Throwable;)V
    return-void
.end method

.method protected onPostExecute(Ljava/lang/Throwable;)V
  .registers 8
  .line 272
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropCallback:Lcom/yalantis/ucrop/callback/BitmapCropCallback;
    if-eqz v0, :L3
    if-nez p1, :L2
  .line 276
    iget-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputUri:Landroid/net/Uri;
    invoke-static { p1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->hasContentScheme(Landroid/net/Uri;)Z
    move-result p1
    if-eqz p1, :L0
  .line 277
    iget-object p1, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputUri:Landroid/net/Uri;
    goto :L1
  :L0
  .line 279
    new-instance p1, Ljava/io/File;
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mImageOutputPath:Ljava/lang/String;
    invoke-direct { p1, v0 }, Ljava/io/File;-><init>(Ljava/lang/String;)V
    invoke-static { p1 }, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;
    move-result-object p1
  :L1
    move-object v1, p1
  .line 281
    iget-object v0, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCropCallback:Lcom/yalantis/ucrop/callback/BitmapCropCallback;
    iget v2, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->cropOffsetX:I
    iget v3, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->cropOffsetY:I
    iget v4, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageWidth:I
    iget v5, p0, Lcom/yalantis/ucrop/task/BitmapCropTask;->mCroppedImageHeight:I
    invoke-interface/range { v0 .. v5 }, Lcom/yalantis/ucrop/callback/BitmapCropCallback;->onBitmapCropped(Landroid/net/Uri;IIII)V
    goto :L3
  :L2
  .line 283
    invoke-interface { v0, p1 }, Lcom/yalantis/ucrop/callback/BitmapCropCallback;->onCropFailure(Ljava/lang/Throwable;)V
  :L3
    return-void
.end method
