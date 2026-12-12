.class public Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnLayoutChangeListener;
.source "PhotoViewAttacher.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;,
    Lcom/luck/picture/lib/photoview/PhotoViewAttacher$AnimatedZoomRunnable;
  }
.end annotation

.field private final static DEFAULT_MAX_SCALE:F = 3.0F

.field private final static DEFAULT_MID_SCALE:F = 1.75F

.field private final static DEFAULT_MIN_SCALE:F = 1.0F

.field private final static DEFAULT_ZOOM_DURATION:I = 200

.field private final static HORIZONTAL_EDGE_BOTH:I = 2

.field private final static HORIZONTAL_EDGE_LEFT:I = 0

.field private final static HORIZONTAL_EDGE_NONE:I = -1

.field private final static HORIZONTAL_EDGE_RIGHT:I = 1

.field private final static SINGLE_TOUCH:I = 1

.field private final static VERTICAL_EDGE_BOTH:I = 2

.field private final static VERTICAL_EDGE_BOTTOM:I = 1

.field private final static VERTICAL_EDGE_NONE:I = -1

.field private final static VERTICAL_EDGE_TOP:I

.field private mAllowParentInterceptOnEdge:Z

.field private final mBaseMatrix:Landroid/graphics/Matrix;

.field private mBaseRotation:F

.field private mBlockParentIntercept:Z

.field private mCurrentFlingRunnable:Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;

.field private final mDisplayRect:Landroid/graphics/RectF;

.field private final mDrawMatrix:Landroid/graphics/Matrix;

.field private mGestureDetector:Landroid/view/GestureDetector;

.field private mHorizontalScrollEdge:I

.field private final mImageView:Landroid/widget/ImageView;

.field private mInterpolator:Landroid/view/animation/Interpolator;

.field private mLongClickListener:Landroid/view/View$OnLongClickListener;

.field private mMatrixChangeListener:Lcom/luck/picture/lib/photoview/OnMatrixChangedListener;

.field private final mMatrixValues:[F

.field private mMaxScale:F

.field private mMidScale:F

.field private mMinScale:F

.field private mOnClickListener:Landroid/view/View$OnClickListener;

.field private mOnViewDragListener:Lcom/luck/picture/lib/photoview/OnViewDragListener;

.field private mOutsidePhotoTapListener:Lcom/luck/picture/lib/photoview/OnOutsidePhotoTapListener;

.field private mPhotoTapListener:Lcom/luck/picture/lib/photoview/OnPhotoTapListener;

.field private mScaleChangeListener:Lcom/luck/picture/lib/photoview/OnScaleChangedListener;

.field private mScaleDragDetector:Lcom/luck/picture/lib/photoview/CustomGestureDetector;

.field private mScaleType:Landroid/widget/ImageView$ScaleType;

.field private mSingleFlingListener:Lcom/luck/picture/lib/photoview/OnSingleFlingListener;

.field private final mSuppMatrix:Landroid/graphics/Matrix;

.field private mVerticalScrollEdge:I

.field private mViewTapListener:Lcom/luck/picture/lib/photoview/OnViewTapListener;

.field private mZoomDuration:I

.field private mZoomEnabled:Z

.field private final onGestureListener:Lcom/luck/picture/lib/photoview/OnGestureListener;

.method public constructor <init>(Landroid/widget/ImageView;)V
  .registers 5
  .line 149
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 43
    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V
    iput-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mInterpolator:Landroid/view/animation/Interpolator;
    const/16 v0, 200
  .line 44
    iput v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mZoomDuration:I
    const/high16 v0, 16256
  .line 45
    iput v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMinScale:F
    const/high16 v0, 16352
  .line 46
    iput v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMidScale:F
    const/high16 v0, 16448
  .line 47
    iput v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMaxScale:F
    const/4 v0, 1
  .line 49
    iput-boolean v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mAllowParentInterceptOnEdge:Z
    const/4 v1, 0
  .line 50
    iput-boolean v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBlockParentIntercept:Z
  .line 59
    new-instance v1, Landroid/graphics/Matrix;
    invoke-direct { v1 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;
  .line 60
    new-instance v1, Landroid/graphics/Matrix;
    invoke-direct { v1 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;
  .line 61
    new-instance v1, Landroid/graphics/Matrix;
    invoke-direct { v1 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;
  .line 62
    new-instance v1, Landroid/graphics/RectF;
    invoke-direct { v1 }, Landroid/graphics/RectF;-><init>()V
    iput-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mDisplayRect:Landroid/graphics/RectF;
    const/16 v1, 9
  .line 63
    new-array v1, v1, [F
    iput-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMatrixValues:[F
    const/4 v1, 2
  .line 77
    iput v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I
  .line 78
    iput v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I
  .line 81
    iput-boolean v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mZoomEnabled:Z
  .line 82
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    iput-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;
  .line 84
    new-instance v0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;
    invoke-direct { v0, p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$1;-><init>(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)V
    iput-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->onGestureListener:Lcom/luck/picture/lib/photoview/OnGestureListener;
  .line 150
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
  .line 151
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V
  .line 152
    invoke-virtual { p1, p0 }, Landroid/widget/ImageView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
  .line 153
    invoke-virtual { p1 }, Landroid/widget/ImageView;->isInEditMode()Z
    move-result v1
    if-eqz v1, :L0
    return-void
  :L0
    const/4 v1, 0
  .line 156
    iput v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseRotation:F
  .line 158
    new-instance v1, Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-direct { v1, v2, v0 }, Lcom/luck/picture/lib/photoview/CustomGestureDetector;-><init>(Landroid/content/Context;Lcom/luck/picture/lib/photoview/OnGestureListener;)V
    iput-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/luck/picture/lib/photoview/CustomGestureDetector;
  .line 159
    new-instance v0, Landroid/view/GestureDetector;
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getContext()Landroid/content/Context;
    move-result-object p1
    new-instance v1, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$2;
    invoke-direct { v1, p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$2;-><init>(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)V
    invoke-direct { v0, p1, v1 }, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V
    iput-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mGestureDetector:Landroid/view/GestureDetector;
  .line 185
    new-instance p1, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;
    invoke-direct { p1, p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$3;-><init>(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)V
    invoke-virtual { v0, p1 }, Landroid/view/GestureDetector;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V
    return-void
.end method

.method static synthetic access$000(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/CustomGestureDetector;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    return-object p0
.end method

.method static synthetic access$100(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnViewDragListener;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mOnViewDragListener:Lcom/luck/picture/lib/photoview/OnViewDragListener;
    return-object p0
.end method

.method static synthetic access$1000(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;Landroid/widget/ImageView;)I
  .registers 2
  .line 25
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getImageViewWidth(Landroid/widget/ImageView;)I
    move-result p0
    return p0
.end method

.method static synthetic access$1100(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;Landroid/widget/ImageView;)I
  .registers 2
  .line 25
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getImageViewHeight(Landroid/widget/ImageView;)I
    move-result p0
    return p0
.end method

.method static synthetic access$1200(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)F
  .registers 1
  .line 25
    iget p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMaxScale:F
    return p0
.end method

.method static synthetic access$1300(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnScaleChangedListener;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleChangeListener:Lcom/luck/picture/lib/photoview/OnScaleChangedListener;
    return-object p0
.end method

.method static synthetic access$1400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/view/View$OnLongClickListener;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mLongClickListener:Landroid/view/View$OnLongClickListener;
    return-object p0
.end method

.method static synthetic access$1500(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnSingleFlingListener;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSingleFlingListener:Lcom/luck/picture/lib/photoview/OnSingleFlingListener;
    return-object p0
.end method

.method static synthetic access$1600(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/view/View$OnClickListener;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mOnClickListener:Landroid/view/View$OnClickListener;
    return-object p0
.end method

.method static synthetic access$1700(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnViewTapListener;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mViewTapListener:Lcom/luck/picture/lib/photoview/OnViewTapListener;
    return-object p0
.end method

.method static synthetic access$1800(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnPhotoTapListener;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mPhotoTapListener:Lcom/luck/picture/lib/photoview/OnPhotoTapListener;
    return-object p0
.end method

.method static synthetic access$1900(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnOutsidePhotoTapListener;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mOutsidePhotoTapListener:Lcom/luck/picture/lib/photoview/OnOutsidePhotoTapListener;
    return-object p0
.end method

.method static synthetic access$200(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/graphics/Matrix;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;
    return-object p0
.end method

.method static synthetic access$2000(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/OnGestureListener;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->onGestureListener:Lcom/luck/picture/lib/photoview/OnGestureListener;
    return-object p0
.end method

.method static synthetic access$2100(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)I
  .registers 1
  .line 25
    iget p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mZoomDuration:I
    return p0
.end method

.method static synthetic access$2200(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/view/animation/Interpolator;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mInterpolator:Landroid/view/animation/Interpolator;
    return-object p0
.end method

.method static synthetic access$300(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)V
  .registers 1
  .line 25
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V
    return-void
.end method

.method static synthetic access$400(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
    return-object p0
.end method

.method static synthetic access$500(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Z
  .registers 1
  .line 25
    iget-boolean p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mAllowParentInterceptOnEdge:Z
    return p0
.end method

.method static synthetic access$600(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Z
  .registers 1
  .line 25
    iget-boolean p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBlockParentIntercept:Z
    return p0
.end method

.method static synthetic access$700(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)I
  .registers 1
  .line 25
    iget p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I
    return p0
.end method

.method static synthetic access$800(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)I
  .registers 1
  .line 25
    iget p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I
    return p0
.end method

.method static synthetic access$900(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;)Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;
  .registers 1
  .line 25
    iget-object p0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mCurrentFlingRunnable:Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;
    return-object p0
.end method

.method static synthetic access$902(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;)Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;
  .registers 2
  .line 25
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mCurrentFlingRunnable:Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;
    return-object p1
.end method

.method private cancelFling()V
  .registers 2
  .line 708
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mCurrentFlingRunnable:Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;
    if-eqz v0, :L0
  .line 709
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;->cancelFling()V
    const/4 v0, 0
  .line 710
    iput-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mCurrentFlingRunnable:Lcom/luck/picture/lib/photoview/PhotoViewAttacher$FlingRunnable;
  :L0
    return-void
.end method

.method private checkAndDisplayMatrix()V
  .registers 2
  .line 561
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->checkMatrixBounds()Z
    move-result v0
    if-eqz v0, :L0
  .line 562
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setImageViewMatrix(Landroid/graphics/Matrix;)V
  :L0
    return-void
.end method

.method private checkMatrixBounds()Z
  .registers 14
  .line 642
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDisplayRect(Landroid/graphics/Matrix;)Landroid/graphics/RectF;
    move-result-object v0
    const/4 v1, 0
    if-nez v0, :L0
    return v1
  :L0
  .line 646
    invoke-virtual { v0 }, Landroid/graphics/RectF;->height()F
    move-result v2
    invoke-virtual { v0 }, Landroid/graphics/RectF;->width()F
    move-result v3
  .line 648
    iget-object v4, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
    invoke-direct { p0, v4 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getImageViewHeight(Landroid/widget/ImageView;)I
    move-result v4
    int-to-float v4, v4
    cmpg-float v5, v2, v4
    const/4 v6, -1
    const/high16 v7, 16384
    const/4 v8, 3
    const/4 v9, 1
    const/4 v10, 2
    const/4 v11, 0
    if-gtz v5, :L5
  .line 650
    sget-object v5, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$4;->$SwitchMap$android$widget$ImageView$ScaleType:[I
    iget-object v12, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v12 }, Landroid/widget/ImageView$ScaleType;->ordinal()I
    move-result v12
    aget v5, v5, v12
    if-eq v5, v10, :L3
    if-eq v5, v8, :L1
    sub-float/2addr v4, v2
    div-float/2addr v4, v7
  .line 658
    iget v2, v0, Landroid/graphics/RectF;->top:F
    goto :L2
  :L1
    sub-float/2addr v4, v2
  .line 655
    iget v2, v0, Landroid/graphics/RectF;->top:F
  :L2
    sub-float/2addr v4, v2
    goto :L4
  :L3
  .line 652
    iget v2, v0, Landroid/graphics/RectF;->top:F
    neg-float v4, v2
  :L4
  .line 661
    iput v10, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I
    goto :L8
  :L5
  .line 662
    iget v2, v0, Landroid/graphics/RectF;->top:F
    cmpl-float v2, v2, v11
    if-lez v2, :L6
  .line 663
    iput v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I
  .line 664
    iget v2, v0, Landroid/graphics/RectF;->top:F
    neg-float v4, v2
    goto :L8
  :L6
  .line 665
    iget v2, v0, Landroid/graphics/RectF;->bottom:F
    cmpg-float v2, v2, v4
    if-gez v2, :L7
  .line 666
    iput v9, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I
  .line 667
    iget v2, v0, Landroid/graphics/RectF;->bottom:F
    sub-float/2addr v4, v2
    goto :L8
  :L7
  .line 669
    iput v6, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I
    move v4, v11
  :L8
  .line 671
    iget-object v2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
    invoke-direct { p0, v2 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getImageViewWidth(Landroid/widget/ImageView;)I
    move-result v2
    int-to-float v2, v2
    cmpg-float v5, v3, v2
    if-gtz v5, :L13
  .line 673
    sget-object v1, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$4;->$SwitchMap$android$widget$ImageView$ScaleType:[I
    iget-object v5, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v5 }, Landroid/widget/ImageView$ScaleType;->ordinal()I
    move-result v5
    aget v1, v1, v5
    if-eq v1, v10, :L11
    if-eq v1, v8, :L9
    sub-float/2addr v2, v3
    div-float/2addr v2, v7
  .line 681
    iget v0, v0, Landroid/graphics/RectF;->left:F
    goto :L10
  :L9
    sub-float/2addr v2, v3
  .line 678
    iget v0, v0, Landroid/graphics/RectF;->left:F
  :L10
    sub-float/2addr v2, v0
    move v11, v2
    goto :L12
  :L11
  .line 675
    iget v0, v0, Landroid/graphics/RectF;->left:F
    neg-float v0, v0
    move v11, v0
  :L12
  .line 684
    iput v10, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I
    goto :L16
  :L13
  .line 685
    iget v3, v0, Landroid/graphics/RectF;->left:F
    cmpl-float v3, v3, v11
    if-lez v3, :L14
  .line 686
    iput v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I
  .line 687
    iget v0, v0, Landroid/graphics/RectF;->left:F
    neg-float v11, v0
    goto :L16
  :L14
  .line 688
    iget v1, v0, Landroid/graphics/RectF;->right:F
    cmpg-float v1, v1, v2
    if-gez v1, :L15
  .line 689
    iget v0, v0, Landroid/graphics/RectF;->right:F
    sub-float v11, v2, v0
  .line 690
    iput v9, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I
    goto :L16
  :L15
  .line 692
    iput v6, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I
  :L16
  .line 695
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, v11, v4 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
    return v9
.end method

.method private getDisplayRect(Landroid/graphics/Matrix;)Landroid/graphics/RectF;
  .registers 6
  .line 573
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 575
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mDisplayRect:Landroid/graphics/RectF;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v2
    int-to-float v2, v2
  .line 576
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    int-to-float v0, v0
    const/4 v3, 0
  .line 575
    invoke-virtual { v1, v3, v3, v2, v0 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 577
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mDisplayRect:Landroid/graphics/RectF;
    invoke-virtual { p1, v0 }, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z
  .line 578
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mDisplayRect:Landroid/graphics/RectF;
    return-object p1
  :L0
    const/4 p1, 0
    return-object p1
.end method

.method private getDrawMatrix()Landroid/graphics/Matrix;
  .registers 3
  .line 511
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, v1 }, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V
  .line 512
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, v1 }, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z
  .line 513
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;
    return-object v0
.end method

.method private getImageViewHeight(Landroid/widget/ImageView;)I
  .registers 4
  .line 704
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getHeight()I
    move-result v0
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getPaddingTop()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getPaddingBottom()I
    move-result p1
    sub-int/2addr v0, p1
    return v0
.end method

.method private getImageViewWidth(Landroid/widget/ImageView;)I
  .registers 4
  .line 700
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getWidth()I
    move-result v0
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getPaddingLeft()I
    move-result v1
    sub-int/2addr v0, v1
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getPaddingRight()I
    move-result p1
    sub-int/2addr v0, p1
    return v0
.end method

.method private getValue(Landroid/graphics/Matrix;I)F
  .registers 4
  .line 532
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMatrixValues:[F
    invoke-virtual { p1, v0 }, Landroid/graphics/Matrix;->getValues([F)V
  .line 533
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMatrixValues:[F
    aget p1, p1, p2
    return p1
.end method

.method private resetMatrix()V
  .registers 2
  .line 540
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0 }, Landroid/graphics/Matrix;->reset()V
  .line 541
    iget v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseRotation:F
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setRotationBy(F)V
  .line 542
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setImageViewMatrix(Landroid/graphics/Matrix;)V
  .line 543
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->checkMatrixBounds()Z
    return-void
.end method

.method private setImageViewMatrix(Landroid/graphics/Matrix;)V
  .registers 3
  .line 547
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
    invoke-virtual { v0, p1 }, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V
  .line 549
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMatrixChangeListener:Lcom/luck/picture/lib/photoview/OnMatrixChangedListener;
    if-eqz v0, :L0
  .line 550
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDisplayRect(Landroid/graphics/Matrix;)Landroid/graphics/RectF;
    move-result-object p1
    if-eqz p1, :L0
  .line 552
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMatrixChangeListener:Lcom/luck/picture/lib/photoview/OnMatrixChangedListener;
    invoke-interface { v0, p1 }, Lcom/luck/picture/lib/photoview/OnMatrixChangedListener;->onMatrixChanged(Landroid/graphics/RectF;)V
  :L0
    return-void
.end method

.method private updateBaseMatrix(Landroid/graphics/drawable/Drawable;)V
  .registers 10
    if-nez p1, :L0
    return-void
  :L0
  .line 592
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getImageViewWidth(Landroid/widget/ImageView;)I
    move-result v0
    int-to-float v0, v0
  .line 593
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
    invoke-direct { p0, v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getImageViewHeight(Landroid/widget/ImageView;)I
    move-result v1
    int-to-float v1, v1
  .line 594
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v2
  .line 595
    invoke-virtual { p1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result p1
  .line 596
    iget-object v3, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v3 }, Landroid/graphics/Matrix;->reset()V
    int-to-float v2, v2
    div-float v3, v0, v2
    int-to-float p1, p1
    div-float v4, v1, p1
  .line 599
    iget-object v5, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;
    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;
    const/high16 v7, 16384
    if-ne v5, v6, :L1
  .line 600
    iget-object v3, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;
    sub-float/2addr v0, v2
    div-float/2addr v0, v7
    sub-float/2addr v1, p1
    div-float/2addr v1, v7
    invoke-virtual { v3, v0, v1 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
    goto/16 :L9
  :L1
  .line 603
    iget-object v5, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;
    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;
    if-ne v5, v6, :L2
  .line 604
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(FF)F
    move-result v3
  .line 605
    iget-object v4, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v4, v3, v3 }, Landroid/graphics/Matrix;->postScale(FF)Z
  .line 606
    iget-object v4, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;
    mul-float/2addr v2, v3
    sub-float/2addr v0, v2
    div-float/2addr v0, v7
    mul-float/2addr p1, v3
    sub-float/2addr v1, p1
    div-float/2addr v1, v7
    invoke-virtual { v4, v0, v1 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
    goto/16 :L9
  :L2
  .line 609
    iget-object v5, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;
    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;
    if-ne v5, v6, :L3
    const/high16 v5, 16256
  .line 610
    invoke-static { v3, v4 }, Ljava/lang/Math;->min(FF)F
    move-result v3
    invoke-static { v5, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v3
  .line 611
    iget-object v4, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v4, v3, v3 }, Landroid/graphics/Matrix;->postScale(FF)Z
  .line 612
    iget-object v4, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;
    mul-float/2addr v2, v3
    sub-float/2addr v0, v2
    div-float/2addr v0, v7
    mul-float/2addr p1, v3
    sub-float/2addr v1, p1
    div-float/2addr v1, v7
    invoke-virtual { v4, v0, v1 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
    goto :L9
  :L3
  .line 616
    new-instance v3, Landroid/graphics/RectF;
    const/4 v4, 0
    invoke-direct { v3, v4, v4, v2, p1 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 617
    new-instance v5, Landroid/graphics/RectF;
    invoke-direct { v5, v4, v4, v0, v1 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 618
    iget v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseRotation:F
    float-to-int v0, v0
    rem-int/lit16 v0, v0, 180
    if-eqz v0, :L4
  .line 619
    new-instance v3, Landroid/graphics/RectF;
    invoke-direct { v3, v4, v4, p1, v2 }, Landroid/graphics/RectF;-><init>(FFFF)V
  :L4
  .line 621
    sget-object p1, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$4;->$SwitchMap$android$widget$ImageView$ScaleType:[I
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { v0 }, Landroid/widget/ImageView$ScaleType;->ordinal()I
    move-result v0
    aget p1, p1, v0
    const/4 v0, 1
    if-eq p1, v0, :L8
    const/4 v0, 2
    if-eq p1, v0, :L7
    const/4 v0, 3
    if-eq p1, v0, :L6
    const/4 v0, 4
    if-eq p1, v0, :L5
    goto :L9
  :L5
  .line 632
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;
    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;
    invoke-virtual { p1, v3, v5, v0 }, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z
    goto :L9
  :L6
  .line 629
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;
    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->END:Landroid/graphics/Matrix$ScaleToFit;
    invoke-virtual { p1, v3, v5, v0 }, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z
    goto :L9
  :L7
  .line 626
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;
    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->START:Landroid/graphics/Matrix$ScaleToFit;
    invoke-virtual { p1, v3, v5, v0 }, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z
    goto :L9
  :L8
  .line 623
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;
    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->CENTER:Landroid/graphics/Matrix$ScaleToFit;
    invoke-virtual { p1, v3, v5, v0 }, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z
  :L9
  .line 638
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->resetMatrix()V
    return-void
.end method

.method public getDisplayMatrix(Landroid/graphics/Matrix;)V
  .registers 3
  .line 500
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;
    move-result-object v0
    invoke-virtual { p1, v0 }, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V
    return-void
.end method

.method public getDisplayRect()Landroid/graphics/RectF;
  .registers 2
  .line 261
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->checkMatrixBounds()Z
  .line 262
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDisplayRect(Landroid/graphics/Matrix;)Landroid/graphics/RectF;
    move-result-object v0
    return-object v0
.end method

.method public getImageMatrix()Landroid/graphics/Matrix;
  .registers 2
  .line 517
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;
    return-object v0
.end method

.method public getMaximumScale()F
  .registers 2
  .line 303
    iget v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMaxScale:F
    return v0
.end method

.method public getMediumScale()F
  .registers 2
  .line 299
    iget v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMidScale:F
    return v0
.end method

.method public getMinimumScale()F
  .registers 2
  .line 295
    iget v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMinScale:F
    return v0
.end method

.method public getScale()F
  .registers 7
  .line 307
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;
    const/4 v1, 0
    invoke-direct { p0, v0, v1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getValue(Landroid/graphics/Matrix;I)F
    move-result v0
    float-to-double v0, v0
    const-wide/high16 v2, 16384
    invoke-static { v0, v1, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v0
    double-to-float v0, v0
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;
    const/4 v4, 3
  .line 308
    invoke-direct { p0, v1, v4 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getValue(Landroid/graphics/Matrix;I)F
    move-result v1
    float-to-double v4, v1
    invoke-static { v4, v5, v2, v3 }, Ljava/lang/Math;->pow(DD)D
    move-result-wide v1
    double-to-float v1, v1
    add-float/2addr v0, v1
    float-to-double v0, v0
  .line 307
    invoke-static { v0, v1 }, Ljava/lang/Math;->sqrt(D)D
    move-result-wide v0
    double-to-float v0, v0
    return v0
.end method

.method public getScaleType()Landroid/widget/ImageView$ScaleType;
  .registers 2
  .line 312
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;
    return-object v0
.end method

.method public getSuppMatrix(Landroid/graphics/Matrix;)V
  .registers 3
  .line 507
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p1, v0 }, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V
    return-void
.end method

.method public isZoomEnabled()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 257
    iget-boolean v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mZoomEnabled:Z
    return v0
.end method

.method public isZoomable()Z
  .registers 2
  .line 476
    iget-boolean v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mZoomEnabled:Z
    return v0
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
  .registers 10
    if-ne p2, p6, :L1
    if-ne p3, p7, :L1
    if-ne p4, p8, :L1
    if-eq p5, p9, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 320
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->updateBaseMatrix(Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 11
  .line 327
    iget-boolean v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mZoomEnabled:Z
    const/4 v6, 0
    if-eqz v0, :L14
    move-object v0, p1
    check-cast v0, Landroid/widget/ImageView;
    invoke-static { v0 }, Lcom/luck/picture/lib/photoview/Util;->hasDrawable(Landroid/widget/ImageView;)Z
    move-result v0
    if-eqz v0, :L14
  .line 328
    invoke-virtual { p2 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
    const/4 v7, 1
    if-eqz v0, :L3
    if-eq v0, v7, :L0
    const/4 v2, 3
    if-eq v0, v2, :L0
    goto/16 :L5
  :L0
  .line 344
    invoke-virtual { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getScale()F
    move-result v0
    iget v2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMinScale:F
    cmpg-float v0, v0, v2
    if-gez v0, :L1
  .line 345
    invoke-virtual { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;
    move-result-object v0
    if-eqz v0, :L5
    move-object v2, v0
  .line 347
    new-instance v0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$AnimatedZoomRunnable;
    move-object v3, v2
    invoke-virtual { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getScale()F
    move-result v2
    move-object v4, v3
    iget v3, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMinScale:F
    move-object v5, v4
  .line 348
    invoke-virtual { v5 }, Landroid/graphics/RectF;->centerX()F
    move-result v4
    invoke-virtual { v5 }, Landroid/graphics/RectF;->centerY()F
    move-result v5
    move-object v1, p0
    invoke-direct/range { v0 .. v5 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$AnimatedZoomRunnable;-><init>(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;FFFF)V
  .line 347
    invoke-virtual { p1, v0 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    goto :L2
  :L1
  .line 351
    invoke-virtual { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getScale()F
    move-result v0
    iget v2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMaxScale:F
    cmpl-float v0, v0, v2
    if-lez v0, :L5
  .line 352
    invoke-virtual { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;
    move-result-object v0
    if-eqz v0, :L5
    move-object v2, v0
  .line 354
    new-instance v0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$AnimatedZoomRunnable;
    move-object v3, v2
    invoke-virtual { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getScale()F
    move-result v2
    move-object v4, v3
    iget v3, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMaxScale:F
    move-object v5, v4
  .line 355
    invoke-virtual { v5 }, Landroid/graphics/RectF;->centerX()F
    move-result v4
    invoke-virtual { v5 }, Landroid/graphics/RectF;->centerY()F
    move-result v5
    move-object v1, p0
    invoke-direct/range { v0 .. v5 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$AnimatedZoomRunnable;-><init>(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;FFFF)V
  .line 354
    invoke-virtual { p1, v0 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
  :L2
    move v0, v7
    goto :L6
  :L3
  .line 330
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L4
  .line 334
    invoke-interface { v0, v7 }, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V
  :L4
  .line 338
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->cancelFling()V
  :L5
    move v0, v6
  :L6
  .line 362
    iget-object v2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    if-eqz v2, :L12
  .line 363
    invoke-virtual { v2 }, Lcom/luck/picture/lib/photoview/CustomGestureDetector;->isScaling()Z
    move-result v0
  .line 364
    iget-object v2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    invoke-virtual { v2 }, Lcom/luck/picture/lib/photoview/CustomGestureDetector;->isDragging()Z
    move-result v2
  .line 365
    iget-object v3, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    invoke-virtual { v3, p2 }, Lcom/luck/picture/lib/photoview/CustomGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v3
    if-nez v0, :L7
  .line 366
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/CustomGestureDetector;->isScaling()Z
    move-result v0
    if-nez v0, :L7
    move v0, v7
    goto :L8
  :L7
    move v0, v6
  :L8
    if-nez v2, :L9
  .line 367
    iget-object v2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/luck/picture/lib/photoview/CustomGestureDetector;
    invoke-virtual { v2 }, Lcom/luck/picture/lib/photoview/CustomGestureDetector;->isDragging()Z
    move-result v2
    if-nez v2, :L9
    move v2, v7
    goto :L10
  :L9
    move v2, v6
  :L10
    if-eqz v0, :L11
    if-eqz v2, :L11
    move v6, v7
  :L11
  .line 368
    iput-boolean v6, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBlockParentIntercept:Z
    move v0, v3
  :L12
  .line 371
    iget-object v2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mGestureDetector:Landroid/view/GestureDetector;
    if-eqz v2, :L13
    invoke-virtual { v2, p2 }, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v2
    if-eqz v2, :L13
    return v7
  :L13
    return v0
  :L14
    return v6
.end method

.method public setAllowParentInterceptOnEdge(Z)V
  .registers 2
  .line 380
    iput-boolean p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mAllowParentInterceptOnEdge:Z
    return-void
.end method

.method public setBaseRotation(F)V
  .registers 3
    const/high16 v0, 17332
    rem-float/2addr p1, v0
  .line 278
    iput p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseRotation:F
  .line 279
    invoke-virtual { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->update()V
  .line 280
    iget p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mBaseRotation:F
    invoke-virtual { p0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setRotationBy(F)V
  .line 281
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V
    return-void
.end method

.method public setDisplayMatrix(Landroid/graphics/Matrix;)Z
  .registers 3
    if-eqz p1, :L1
  .line 269
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-nez v0, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 272
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;
    invoke-virtual { v0, p1 }, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V
  .line 273
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V
    const/4 p1, 1
    return p1
  :L1
  .line 267
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Matrix cannot be null"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setMaximumScale(F)V
  .registers 4
  .line 394
    iget v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMinScale:F
    iget v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMidScale:F
    invoke-static { v0, v1, p1 }, Lcom/luck/picture/lib/photoview/Util;->checkZoomLevels(FFF)V
  .line 395
    iput p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMaxScale:F
    return-void
.end method

.method public setMediumScale(F)V
  .registers 4
  .line 389
    iget v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMinScale:F
    iget v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMaxScale:F
    invoke-static { v0, p1, v1 }, Lcom/luck/picture/lib/photoview/Util;->checkZoomLevels(FFF)V
  .line 390
    iput p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMidScale:F
    return-void
.end method

.method public setMinimumScale(F)V
  .registers 4
  .line 384
    iget v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMidScale:F
    iget v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMaxScale:F
    invoke-static { p1, v0, v1 }, Lcom/luck/picture/lib/photoview/Util;->checkZoomLevels(FFF)V
  .line 385
    iput p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMinScale:F
    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
  .registers 2
  .line 410
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mOnClickListener:Landroid/view/View$OnClickListener;
    return-void
.end method

.method public setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V
  .registers 3
  .line 244
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mGestureDetector:Landroid/view/GestureDetector;
    invoke-virtual { v0, p1 }, Landroid/view/GestureDetector;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V
    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .registers 2
  .line 406
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mLongClickListener:Landroid/view/View$OnLongClickListener;
    return-void
.end method

.method public setOnMatrixChangeListener(Lcom/luck/picture/lib/photoview/OnMatrixChangedListener;)V
  .registers 2
  .line 414
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMatrixChangeListener:Lcom/luck/picture/lib/photoview/OnMatrixChangedListener;
    return-void
.end method

.method public setOnOutsidePhotoTapListener(Lcom/luck/picture/lib/photoview/OnOutsidePhotoTapListener;)V
  .registers 2
  .line 422
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mOutsidePhotoTapListener:Lcom/luck/picture/lib/photoview/OnOutsidePhotoTapListener;
    return-void
.end method

.method public setOnPhotoTapListener(Lcom/luck/picture/lib/photoview/OnPhotoTapListener;)V
  .registers 2
  .line 418
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mPhotoTapListener:Lcom/luck/picture/lib/photoview/OnPhotoTapListener;
    return-void
.end method

.method public setOnScaleChangeListener(Lcom/luck/picture/lib/photoview/OnScaleChangedListener;)V
  .registers 2
  .line 248
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleChangeListener:Lcom/luck/picture/lib/photoview/OnScaleChangedListener;
    return-void
.end method

.method public setOnSingleFlingListener(Lcom/luck/picture/lib/photoview/OnSingleFlingListener;)V
  .registers 2
  .line 252
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSingleFlingListener:Lcom/luck/picture/lib/photoview/OnSingleFlingListener;
    return-void
.end method

.method public setOnViewDragListener(Lcom/luck/picture/lib/photoview/OnViewDragListener;)V
  .registers 2
  .line 430
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mOnViewDragListener:Lcom/luck/picture/lib/photoview/OnViewDragListener;
    return-void
.end method

.method public setOnViewTapListener(Lcom/luck/picture/lib/photoview/OnViewTapListener;)V
  .registers 2
  .line 426
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mViewTapListener:Lcom/luck/picture/lib/photoview/OnViewTapListener;
    return-void
.end method

.method public setRotationBy(F)V
  .registers 4
  .line 290
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;
    const/high16 v1, 17332
    rem-float/2addr p1, v1
    invoke-virtual { v0, p1 }, Landroid/graphics/Matrix;->postRotate(F)Z
  .line 291
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V
    return-void
.end method

.method public setRotationTo(F)V
  .registers 4
  .line 285
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;
    const/high16 v1, 17332
    rem-float/2addr p1, v1
    invoke-virtual { v0, p1 }, Landroid/graphics/Matrix;->setRotate(F)V
  .line 286
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V
    return-void
.end method

.method public setScale(F)V
  .registers 3
    const/4 v0, 0
  .line 434
    invoke-virtual { p0, p1, v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setScale(FZ)V
    return-void
.end method

.method public setScale(FFFZ)V
  .registers 11
  .line 447
    iget v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMinScale:F
    cmpg-float v0, p1, v0
    if-ltz v0, :L1
    iget v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMaxScale:F
    cmpl-float v0, p1, v0
    if-gtz v0, :L1
    if-eqz p4, :L0
  .line 451
    iget-object p4, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
    new-instance v0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$AnimatedZoomRunnable;
    invoke-virtual { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getScale()F
    move-result v2
    move-object v1, p0
    move v3, p1
    move v4, p2
    move v5, p3
    invoke-direct/range { v0 .. v5 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher$AnimatedZoomRunnable;-><init>(Lcom/luck/picture/lib/photoview/PhotoViewAttacher;FFFF)V
    invoke-virtual { p4, v0 }, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z
    return-void
  :L0
    move-object v1, p0
    move v3, p1
    move v4, p2
    move v5, p3
  .line 454
    iget-object p1, v1, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;
    invoke-virtual { p1, v3, v3, v4, v5 }, Landroid/graphics/Matrix;->setScale(FFFF)V
  .line 455
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V
    return-void
  :L1
    move-object v1, p0
  .line 448
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "Scale must be within the range of minScale and maxScale"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setScale(FZ)V
  .registers 5
  .line 438
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
  .line 439
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getRight()I
    move-result v0
    div-int/lit8 v0, v0, 2
    int-to-float v0, v0
    iget-object v1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
  .line 440
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getBottom()I
    move-result v1
    div-int/lit8 v1, v1, 2
    int-to-float v1, v1
  .line 438
    invoke-virtual { p0, p1, v0, v1, p2 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setScale(FFFZ)V
    return-void
.end method

.method public setScaleLevels(FFF)V
  .registers 4
  .line 399
    invoke-static { p1, p2, p3 }, Lcom/luck/picture/lib/photoview/Util;->checkZoomLevels(FFF)V
  .line 400
    iput p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMinScale:F
  .line 401
    iput p2, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMidScale:F
  .line 402
    iput p3, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mMaxScale:F
    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .registers 3
  .line 469
    invoke-static { p1 }, Lcom/luck/picture/lib/photoview/Util;->isSupportedScaleType(Landroid/widget/ImageView$ScaleType;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;
    if-eq p1, v0, :L0
  .line 470
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;
  .line 471
    invoke-virtual { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->update()V
  :L0
    return-void
.end method

.method public setZoomInterpolator(Landroid/view/animation/Interpolator;)V
  .registers 2
  .line 465
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mInterpolator:Landroid/view/animation/Interpolator;
    return-void
.end method

.method public setZoomTransitionDuration(I)V
  .registers 2
  .line 521
    iput p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mZoomDuration:I
    return-void
.end method

.method public setZoomable(Z)V
  .registers 2
  .line 480
    iput-boolean p1, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mZoomEnabled:Z
  .line 481
    invoke-virtual { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->update()V
    return-void
.end method

.method public update()V
  .registers 2
  .line 485
    iget-boolean v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mZoomEnabled:Z
    if-eqz v0, :L0
  .line 487
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->updateBaseMatrix(Landroid/graphics/drawable/Drawable;)V
    return-void
  :L0
  .line 490
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->resetMatrix()V
    return-void
.end method
