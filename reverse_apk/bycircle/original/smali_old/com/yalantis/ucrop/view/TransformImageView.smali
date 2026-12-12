.class public Lcom/yalantis/ucrop/view/TransformImageView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "TransformImageView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
  }
.end annotation

.field private final static MATRIX_VALUES_COUNT:I = 9

.field private final static RECT_CENTER_POINT_COORDS:I = 2

.field private final static RECT_CORNER_POINTS_COORDS:I = 8

.field private final static TAG:Ljava/lang/String; = "TransformImageView"

.field protected mBitmapDecoded:Z

.field protected mBitmapLaidOut:Z

.field protected final mCurrentImageCenter:[F

.field protected final mCurrentImageCorners:[F

.field protected mCurrentImageMatrix:Landroid/graphics/Matrix;

.field private mExifInfo:Lcom/yalantis/ucrop/model/ExifInfo;

.field private mImageInputPath:Ljava/lang/String;

.field private mImageInputUri:Landroid/net/Uri;

.field private mImageOutputPath:Ljava/lang/String;

.field private mImageOutputUri:Landroid/net/Uri;

.field private mInitialImageCenter:[F

.field private mInitialImageCorners:[F

.field private final mMatrixValues:[F

.field private mMaxBitmapSize:I

.field protected mThisHeight:I

.field protected mThisWidth:I

.field protected mTransformImageListener:Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 78
    invoke-direct { p0, p1, v0 }, Lcom/yalantis/ucrop/view/TransformImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 82
    invoke-direct { p0, p1, p2, v0 }, Lcom/yalantis/ucrop/view/TransformImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 86
    invoke-direct { p0, p1, p2, p3 }, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/16 p1, 8
  .line 40
    new-array p1, p1, [F
    iput-object p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageCorners:[F
    const/4 p1, 2
  .line 41
    new-array p1, p1, [F
    iput-object p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageCenter:[F
    const/16 p1, 9
  .line 43
    new-array p1, p1, [F
    iput-object p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mMatrixValues:[F
  .line 45
    new-instance p1, Landroid/graphics/Matrix;
    invoke-direct { p1 }, Landroid/graphics/Matrix;-><init>()V
    iput-object p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    const/4 p1, 0
  .line 53
    iput-boolean p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mBitmapDecoded:Z
  .line 54
    iput-boolean p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mBitmapLaidOut:Z
  .line 56
    iput p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mMaxBitmapSize:I
  .line 87
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->init()V
    return-void
.end method

.method static synthetic access$000(Lcom/yalantis/ucrop/view/TransformImageView;Landroid/net/Uri;Landroid/net/Uri;)V
  .registers 3
  .line 32
    invoke-direct { p0, p1, p2 }, Lcom/yalantis/ucrop/view/TransformImageView;->useDefaultLoaderCrop(Landroid/net/Uri;Landroid/net/Uri;)V
    return-void
.end method

.method private updateCurrentImagePoints()V
  .registers 4
  .line 400
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    iget-object v1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageCorners:[F
    iget-object v2, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mInitialImageCorners:[F
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Matrix;->mapPoints([F[F)V
  .line 401
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    iget-object v1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageCenter:[F
    iget-object v2, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mInitialImageCenter:[F
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Matrix;->mapPoints([F[F)V
    return-void
.end method

.method private useCustomLoaderCrop(Landroid/net/Uri;Landroid/net/Uri;)V
  .registers 13
  .line 165
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->getMaxImageSize(Landroid/content/Context;Landroid/net/Uri;)[I
    move-result-object v0
    const/4 v1, 0
  .line 166
    aget v2, v0, v1
    if-lez v2, :L0
    const/4 v2, 1
    aget v3, v0, v2
    if-lez v3, :L0
  .line 167
    sget-object v4, Lcom/yalantis/ucrop/UCropDevelopConfig;->imageEngine:Lcom/yalantis/ucrop/UCropImageEngine;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getContext()Landroid/content/Context;
    move-result-object v5
    aget v7, v0, v1
    aget v8, v0, v2
    new-instance v9, Lcom/yalantis/ucrop/view/TransformImageView$1;
    invoke-direct { v9, p0, p1, p2 }, Lcom/yalantis/ucrop/view/TransformImageView$1;-><init>(Lcom/yalantis/ucrop/view/TransformImageView;Landroid/net/Uri;Landroid/net/Uri;)V
    move-object v6, p1
    invoke-interface/range { v4 .. v9 }, Lcom/yalantis/ucrop/UCropImageEngine;->loadImage(Landroid/content/Context;Landroid/net/Uri;IILcom/yalantis/ucrop/UCropImageEngine$OnCallbackListener;)V
    goto :L1
  :L0
  .line 179
    invoke-direct { p0, p1, p2 }, Lcom/yalantis/ucrop/view/TransformImageView;->useDefaultLoaderCrop(Landroid/net/Uri;Landroid/net/Uri;)V
  :L1
    return-void
.end method

.method private useDefaultLoaderCrop(Landroid/net/Uri;Landroid/net/Uri;)V
  .registers 9
  .line 190
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getMaxBitmapSize()I
    move-result v4
  .line 191
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getContext()Landroid/content/Context;
    move-result-object v0
    new-instance v5, Lcom/yalantis/ucrop/view/TransformImageView$2;
    invoke-direct { v5, p0 }, Lcom/yalantis/ucrop/view/TransformImageView$2;-><init>(Lcom/yalantis/ucrop/view/TransformImageView;)V
    move-object v1, p1
    move-object v2, p2
    move v3, v4
    invoke-static/range { v0 .. v5 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->decodeBitmapInBackground(Landroid/content/Context;Landroid/net/Uri;Landroid/net/Uri;IILcom/yalantis/ucrop/callback/BitmapLoadCallback;)V
    return-void
.end method

.method public getCurrentAngle()F
  .registers 2
  .line 249
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getMatrixAngle(Landroid/graphics/Matrix;)F
    move-result v0
    return v0
.end method

.method public getCurrentScale()F
  .registers 2
  .line 234
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getMatrixScale(Landroid/graphics/Matrix;)F
    move-result v0
    return v0
.end method

.method public getExifInfo()Lcom/yalantis/ucrop/model/ExifInfo;
  .registers 2
  .line 142
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mExifInfo:Lcom/yalantis/ucrop/model/ExifInfo;
    return-object v0
.end method

.method public getImageInputPath()Ljava/lang/String;
  .registers 2
  .line 126
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mImageInputPath:Ljava/lang/String;
    return-object v0
.end method

.method public getImageInputUri()Landroid/net/Uri;
  .registers 2
  .line 134
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mImageInputUri:Landroid/net/Uri;
    return-object v0
.end method

.method public getImageOutputPath()Ljava/lang/String;
  .registers 2
  .line 130
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mImageOutputPath:Ljava/lang/String;
    return-object v0
.end method

.method public getImageOutputUri()Landroid/net/Uri;
  .registers 2
  .line 138
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mImageOutputUri:Landroid/net/Uri;
    return-object v0
.end method

.method public getMatrixAngle(Landroid/graphics/Matrix;)F
  .registers 6
    const/4 v0, 1
  .line 256
    invoke-virtual { p0, p1, v0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getMatrixValue(Landroid/graphics/Matrix;I)F
    move-result v0
    float-to-double v0, v0
    const/4 v2, 0
  .line 257
    invoke-virtual { p0, p1, v2 }, Lcom/yalantis/ucrop/view/TransformImageView;->getMatrixValue(Landroid/graphics/Matrix;I)F
    move-result p1
    float-to-double v2, p1
  .line 256
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->atan2(DD)D
    move-result-wide v0
    const-wide v2, 4633260481411531256L
    mul-double/2addr v0, v2
    neg-double v0, v0
    double-to-float p1, v0
    return p1
.end method

.method public getMatrixScale(Landroid/graphics/Matrix;)F
  .registers 8
    const/4 v0, 0
  .line 241
    invoke-virtual { p0, p1, v0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getMatrixValue(Landroid/graphics/Matrix;I)F
    move-result v0
    float-to-double v0, v0
    const-wide/high16 v2, 16384
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    const/4 v4, 3
  .line 242
    invoke-virtual { p0, p1, v4 }, Lcom/yalantis/ucrop/view/TransformImageView;->getMatrixValue(Landroid/graphics/Matrix;I)F
    move-result p1
    float-to-double v4, p1
    invoke-static { v4, v5, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v2
    add-double/2addr v0, v2
  .line 241
    invoke-static { v0, v1 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    double-to-float p1, v0
    return p1
.end method

.method protected getMatrixValue(Landroid/graphics/Matrix;I)F
  .registers 4
  .line 377
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mMatrixValues:[F
    invoke-virtual { p1, v0 }, Landroid/graphics/Matrix;->getValues([F)V
  .line 378
    iget-object p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mMatrixValues:[F
    aget p1, p1, p2
    return p1
.end method

.method public getMaxBitmapSize()I
  .registers 2
  .line 114
    iget v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mMaxBitmapSize:I
    if-gtz v0, :L0
  .line 115
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/BitmapLoadUtils;->calculateMaxBitmapSize(Landroid/content/Context;)I
    move-result v0
    iput v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mMaxBitmapSize:I
  :L0
  .line 117
    iget v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mMaxBitmapSize:I
    return v0
.end method

.method public getViewBitmap()Landroid/graphics/Bitmap;
  .registers 2
  .line 269
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L1
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    instance-of v0, v0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;
    if-nez v0, :L0
    goto :L1
  :L0
  .line 272
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;
    invoke-virtual { v0 }, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v0
    return-object v0
  :L1
    const/4 v0, 0
    return-object v0
.end method

.method protected init()V
  .registers 2
  .line 324
    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/view/TransformImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    return-void
.end method

.method protected onImageLaidOut()V
  .registers 5
  .line 348
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 353
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    int-to-float v1, v1
  .line 354
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    int-to-float v0, v0
    float-to-int v2, v1
  .line 356
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    float-to-int v3, v0
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    filled-new-array { v2, v3 }, [Ljava/lang/Object;
    move-result-object v2
    const-string v3, "Image size: [%d:%d]"
    invoke-static { v3, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "TransformImageView"
    invoke-static { v3, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 358
    new-instance v2, Landroid/graphics/RectF;
    const/4 v3, 0
    invoke-direct { v2, v3, v3, v1, v0 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 359
    invoke-static { v2 }, Lcom/yalantis/ucrop/util/RectUtils;->getCornersFromRect(Landroid/graphics/RectF;)[F
    move-result-object v0
    iput-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mInitialImageCorners:[F
  .line 360
    invoke-static { v2 }, Lcom/yalantis/ucrop/util/RectUtils;->getCenterFromRect(Landroid/graphics/RectF;)[F
    move-result-object v0
    iput-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mInitialImageCenter:[F
    const/4 v0, 1
  .line 362
    iput-boolean v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mBitmapLaidOut:Z
  .line 364
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mTransformImageListener:Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
    if-eqz v0, :L1
  .line 365
    invoke-interface { v0 }, Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;->onLoadComplete()V
  :L1
    return-void
.end method

.method protected onLayout(ZIIII)V
  .registers 6
  .line 329
    invoke-super/range { p0 .. p5 }, Landroidx/appcompat/widget/AppCompatImageView;->onLayout(ZIIII)V
    if-nez p1, :L0
  .line 330
    iget-boolean p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mBitmapDecoded:Z
    if-eqz p1, :L1
    iget-boolean p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mBitmapLaidOut:Z
    if-nez p1, :L1
  :L0
  .line 332
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getPaddingLeft()I
    move-result p1
  .line 333
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getPaddingTop()I
    move-result p2
  .line 334
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getWidth()I
    move-result p3
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getPaddingRight()I
    move-result p4
    sub-int/2addr p3, p4
  .line 335
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getHeight()I
    move-result p4
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getPaddingBottom()I
    move-result p5
    sub-int/2addr p4, p5
    sub-int/2addr p3, p1
  .line 336
    iput p3, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mThisWidth:I
    sub-int/2addr p4, p2
  .line 337
    iput p4, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mThisHeight:I
  .line 339
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->onImageLaidOut()V
  :L1
    return-void
.end method

.method public postRotate(FFF)V
  .registers 5
    const/4 v0, 0
    cmpl-float v0, p1, v0
    if-eqz v0, :L0
  .line 315
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, p1, p2, p3 }, Landroid/graphics/Matrix;->postRotate(FFF)Z
  .line 316
    iget-object p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/view/TransformImageView;->setImageMatrix(Landroid/graphics/Matrix;)V
  .line 317
    iget-object p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mTransformImageListener:Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
    if-eqz p1, :L0
  .line 318
    iget-object p2, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p0, p2 }, Lcom/yalantis/ucrop/view/TransformImageView;->getMatrixAngle(Landroid/graphics/Matrix;)F
    move-result p2
    invoke-interface { p1, p2 }, Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;->onRotate(F)V
  :L0
    return-void
.end method

.method public postScale(FFF)V
  .registers 5
    const/4 v0, 0
    cmpl-float v0, p1, v0
    if-eqz v0, :L0
  .line 298
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, p1, p1, p2, p3 }, Landroid/graphics/Matrix;->postScale(FFFF)Z
  .line 299
    iget-object p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/view/TransformImageView;->setImageMatrix(Landroid/graphics/Matrix;)V
  .line 300
    iget-object p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mTransformImageListener:Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
    if-eqz p1, :L0
  .line 301
    iget-object p2, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p0, p2 }, Lcom/yalantis/ucrop/view/TransformImageView;->getMatrixScale(Landroid/graphics/Matrix;)F
    move-result p2
    invoke-interface { p1, p2 }, Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;->onScale(F)V
  :L0
    return-void
.end method

.method public postTranslate(FF)V
  .registers 5
    const/4 v0, 0
    cmpl-float v1, p1, v0
    if-nez v1, :L0
    cmpl-float v0, p2, v0
    if-eqz v0, :L1
  :L0
  .line 284
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, p1, p2 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 285
    iget-object p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/view/TransformImageView;->setImageMatrix(Landroid/graphics/Matrix;)V
  :L1
    return-void
.end method

.method protected printMatrix(Ljava/lang/String;Landroid/graphics/Matrix;)V
  .registers 7
    const/4 v0, 2
  .line 387
    invoke-virtual { p0, p2, v0 }, Lcom/yalantis/ucrop/view/TransformImageView;->getMatrixValue(Landroid/graphics/Matrix;I)F
    move-result v0
    const/4 v1, 5
  .line 388
    invoke-virtual { p0, p2, v1 }, Lcom/yalantis/ucrop/view/TransformImageView;->getMatrixValue(Landroid/graphics/Matrix;I)F
    move-result v1
  .line 389
    invoke-virtual { p0, p2 }, Lcom/yalantis/ucrop/view/TransformImageView;->getMatrixScale(Landroid/graphics/Matrix;)F
    move-result v2
  .line 390
    invoke-virtual { p0, p2 }, Lcom/yalantis/ucrop/view/TransformImageView;->getMatrixAngle(Landroid/graphics/Matrix;)F
    move-result p2
  .line 391
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v3, ": matrix: { x: "
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ", y: "
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ", scale: "
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, ", angle: "
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, " }"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string p2, "TransformImageView"
    invoke-static { p2, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public setBitmapLoadedResult(Landroid/graphics/Bitmap;Lcom/yalantis/ucrop/model/ExifInfo;Landroid/net/Uri;Landroid/net/Uri;)V
  .registers 6
  .line 218
    iput-object p3, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mImageInputUri:Landroid/net/Uri;
  .line 219
    iput-object p4, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mImageOutputUri:Landroid/net/Uri;
  .line 220
    invoke-virtual { p3 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/yalantis/ucrop/util/FileUtils;->isContent(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p3 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object p3
    goto :L1
  :L0
    invoke-virtual { p3 }, Landroid/net/Uri;->getPath()Ljava/lang/String;
    move-result-object p3
  :L1
    iput-object p3, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mImageInputPath:Ljava/lang/String;
    if-eqz p4, :L3
  .line 221
    invoke-virtual { p4 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object p3
    invoke-static { p3 }, Lcom/yalantis/ucrop/util/FileUtils;->isContent(Ljava/lang/String;)Z
    move-result p3
    if-eqz p3, :L2
    invoke-virtual { p4 }, Landroid/net/Uri;->toString()Ljava/lang/String;
    move-result-object p3
    goto :L4
  :L2
  .line 222
    invoke-virtual { p4 }, Landroid/net/Uri;->getPath()Ljava/lang/String;
    move-result-object p3
    goto :L4
  :L3
    const/4 p3, 0
  :L4
    iput-object p3, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mImageOutputPath:Ljava/lang/String;
  .line 223
    iput-object p2, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mExifInfo:Lcom/yalantis/ucrop/model/ExifInfo;
    const/4 p2, 1
  .line 225
    iput-boolean p2, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mBitmapDecoded:Z
  .line 226
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/view/TransformImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    return-void
.end method

.method public setImageBitmap(Landroid/graphics/Bitmap;)V
  .registers 3
  .line 122
    new-instance v0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;
    invoke-direct { v0, p1 }, Lcom/yalantis/ucrop/util/FastBitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V
    invoke-virtual { p0, v0 }, Lcom/yalantis/ucrop/view/TransformImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public setImageMatrix(Landroid/graphics/Matrix;)V
  .registers 3
  .line 262
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatImageView;->setImageMatrix(Landroid/graphics/Matrix;)V
  .line 263
    iget-object v0, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mCurrentImageMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, p1 }, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V
  .line 264
    invoke-direct { p0 }, Lcom/yalantis/ucrop/view/TransformImageView;->updateCurrentImagePoints()V
    return-void
.end method

.method public setImageUri(Landroid/net/Uri;Landroid/net/Uri;Z)V
  .registers 5
  .line 151
    sget-object v0, Lcom/yalantis/ucrop/UCropDevelopConfig;->imageEngine:Lcom/yalantis/ucrop/UCropImageEngine;
    if-eqz v0, :L0
    if-eqz p3, :L0
  .line 152
    invoke-direct { p0, p1, p2 }, Lcom/yalantis/ucrop/view/TransformImageView;->useCustomLoaderCrop(Landroid/net/Uri;Landroid/net/Uri;)V
    goto :L1
  :L0
  .line 154
    invoke-direct { p0, p1, p2 }, Lcom/yalantis/ucrop/view/TransformImageView;->useDefaultLoaderCrop(Landroid/net/Uri;Landroid/net/Uri;)V
  :L1
    return-void
.end method

.method public setMaxBitmapSize(I)V
  .registers 2
  .line 110
    iput p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mMaxBitmapSize:I
    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .registers 3
  .line 96
    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;
    if-ne p1, v0, :L0
  .line 97
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    goto :L1
  :L0
  .line 99
    const-string p1, "TransformImageView"
    const-string v0, "Invalid ScaleType. Only ScaleType.MATRIX can be used"
    invoke-static { p1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L1
    return-void
.end method

.method public setTransformImageListener(Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;)V
  .registers 2
  .line 91
    iput-object p1, p0, Lcom/yalantis/ucrop/view/TransformImageView;->mTransformImageListener:Lcom/yalantis/ucrop/view/TransformImageView$TransformImageListener;
    return-void
.end method
