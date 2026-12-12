.class public Lcom/previewlibrary/wight/SmoothImageView;
.super Luk/co/senab2/photoview2/PhotoView;
.source "SmoothImageView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/previewlibrary/wight/SmoothImageView$Transform;,
    Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;,
    Lcom/previewlibrary/wight/SmoothImageView$OnAlphaChangeListener;,
    Lcom/previewlibrary/wight/SmoothImageView$OnTransformOutListener;,
    Lcom/previewlibrary/wight/SmoothImageView$Status;
  }
.end annotation

.field private static ISFUll:Z = false

.field private static ISSCALE:Z = false

.field private final static MIN_TRANS_DEST:I = 5

.field private static TRANSFORM_DURATION:I = 400

.field private MAX_TRANS_SCALE:F

.field private alpha:I

.field private alphaChangeListener:Lcom/previewlibrary/wight/SmoothImageView$OnAlphaChangeListener;

.field private animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;

.field animator:Landroid/animation/ValueAnimator;

.field private bitmapHeight:I

.field private bitmapWidth:I

.field private downX:I

.field private downY:I

.field private endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;

.field private isDownPhoto:Z

.field private isDrag:Z

.field private isMoved:Z

.field private mPaint:Landroid/graphics/Paint;

.field private mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;

.field private markTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;

.field private matrix:Landroid/graphics/Matrix;

.field private onTransformListener:Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;

.field private startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;

.field private thumbRect:Landroid/graphics/Rect;

.field private transformOutListener:Lcom/previewlibrary/wight/SmoothImageView$OnTransformOutListener;

.field private transformStart:Z

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 2
  .line 562
    invoke-direct { p0, p1 }, Luk/co/senab2/photoview2/PhotoView;-><init>(Landroid/content/Context;)V
  .line 43
    sget-object p1, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_NORMAL:Lcom/previewlibrary/wight/SmoothImageView$Status;
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
    const/high16 p1, 16128
  .line 58
    iput p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->MAX_TRANS_SCALE:F
    const/4 p1, 0
  .line 135
    iput-boolean p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->isMoved:Z
  .line 136
    iput-boolean p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->isDownPhoto:Z
  .line 137
    iput p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->alpha:I
  .line 563
    invoke-direct { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->initSmoothImageView()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 557
    invoke-direct { p0, p1, p2 }, Luk/co/senab2/photoview2/PhotoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 43
    sget-object p1, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_NORMAL:Lcom/previewlibrary/wight/SmoothImageView$Status;
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
    const/high16 p1, 16128
  .line 58
    iput p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->MAX_TRANS_SCALE:F
    const/4 p1, 0
  .line 135
    iput-boolean p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->isMoved:Z
  .line 136
    iput-boolean p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->isDownPhoto:Z
  .line 137
    iput p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->alpha:I
  .line 558
    invoke-direct { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->initSmoothImageView()V
    return-void
.end method

.method static synthetic access$000(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$OnAlphaChangeListener;
  .registers 1
  .line 33
    iget-object p0, p0, Lcom/previewlibrary/wight/SmoothImageView;->alphaChangeListener:Lcom/previewlibrary/wight/SmoothImageView$OnAlphaChangeListener;
    return-object p0
.end method

.method static synthetic access$100(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$Transform;
  .registers 1
  .line 33
    iget-object p0, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    return-object p0
.end method

.method static synthetic access$200(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;
  .registers 1
  .line 33
    iget-object p0, p0, Lcom/previewlibrary/wight/SmoothImageView;->onTransformListener:Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;
    return-object p0
.end method

.method static synthetic access$300(Lcom/previewlibrary/wight/SmoothImageView;)Lcom/previewlibrary/wight/SmoothImageView$Status;
  .registers 1
  .line 33
    iget-object p0, p0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
    return-object p0
.end method

.method static synthetic access$302(Lcom/previewlibrary/wight/SmoothImageView;Lcom/previewlibrary/wight/SmoothImageView$Status;)Lcom/previewlibrary/wight/SmoothImageView$Status;
  .registers 2
  .line 33
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
    return-object p1
.end method

.method private actionCancel()Z
  .registers 4
  .line 199
    invoke-direct { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->moveScale()F
    move-result v0
    iget v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->MAX_TRANS_SCALE:F
    cmpg-float v0, v0, v1
    const/4 v1, 1
    if-gtz v0, :L0
  .line 200
    invoke-direct { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->moveToOldPosition()V
    goto :L1
  :L0
  .line 202
    invoke-direct { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->changeTransform()V
  .line 203
    sget v0, Lcom/previewlibrary/R$id;->item_image_key:I
    invoke-static { v1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v2
    invoke-virtual { p0, v0, v2 }, Lcom/previewlibrary/wight/SmoothImageView;->setTag(ILjava/lang/Object;)V
  .line 204
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->transformOutListener:Lcom/previewlibrary/wight/SmoothImageView$OnTransformOutListener;
    if-eqz v0, :L1
  .line 205
    invoke-interface { v0 }, Lcom/previewlibrary/wight/SmoothImageView$OnTransformOutListener;->onTransformOut()V
  :L1
    return v1
.end method

.method private actionDown(Landroid/view/MotionEvent;)V
  .registers 5
  .line 141
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
    iput v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->downX:I
  .line 142
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result p1
    float-to-int p1, p1
    iput p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->downY:I
  .line 143
    iget-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->markTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    if-nez p1, :L0
  .line 144
    invoke-direct { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->initTransform()V
  :L0
    const/4 p1, 0
  .line 146
    iput-boolean p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->isDownPhoto:Z
  .line 147
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->markTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    if-eqz v0, :L1
  .line 148
    iget v0, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->top:F
    float-to-int v0, v0
  .line 149
    iget-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->markTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v1, v1, Lcom/previewlibrary/wight/SmoothImageView$Transform;->height:F
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->markTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v2, v2, Lcom/previewlibrary/wight/SmoothImageView$Transform;->top:F
    add-float/2addr v1, v2
    float-to-int v1, v1
  .line 150
    iget v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->downY:I
    if-lt v2, v0, :L1
    if-lt v1, v2, :L1
    const/4 v0, 1
  .line 151
    iput-boolean v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->isDownPhoto:Z
  :L1
  .line 154
    iput-boolean p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->isMoved:Z
    return-void
.end method

.method private actionMove(Landroid/view/MotionEvent;)Z
  .registers 7
  .line 157
    iget-boolean v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->isDownPhoto:Z
    const/4 v1, 1
    if-nez v0, :L0
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v0
    if-ne v0, v1, :L0
  .line 158
    invoke-super { p0, p1 }, Luk/co/senab2/photoview2/PhotoView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L0
  .line 160
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getX()F
    move-result v0
    float-to-int v0, v0
  .line 161
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getY()F
    move-result v2
    float-to-int v2, v2
  .line 163
    iget v3, p0, Lcom/previewlibrary/wight/SmoothImageView;->downX:I
    sub-int/2addr v0, v3
  .line 164
    iget v3, p0, Lcom/previewlibrary/wight/SmoothImageView;->downY:I
    sub-int/2addr v2, v3
  .line 167
    iget-boolean v3, p0, Lcom/previewlibrary/wight/SmoothImageView;->isMoved:Z
    if-nez v3, :L2
    invoke-static { v0 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    invoke-static { v2 }, Ljava/lang/Math;->abs(I)I
    move-result v4
    if-gt v3, v4, :L1
    invoke-static { v2 }, Ljava/lang/Math;->abs(I)I
    move-result v3
    const/4 v4, 5
    if-ge v3, v4, :L2
  :L1
  .line 169
    invoke-super { p0, p1 }, Luk/co/senab2/photoview2/PhotoView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L2
  .line 171
    iget-boolean v3, p0, Lcom/previewlibrary/wight/SmoothImageView;->isDrag:Z
    if-eqz v3, :L3
  .line 172
    invoke-super { p0, p1 }, Luk/co/senab2/photoview2/PhotoView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L3
  .line 175
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getPointerCount()I
    move-result v3
    if-ne v3, v1, :L6
  .line 176
    sget-object p1, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_MOVE:Lcom/previewlibrary/wight/SmoothImageView$Status;
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
  .line 177
    invoke-virtual { p0, v0 }, Lcom/previewlibrary/wight/SmoothImageView;->offsetLeftAndRight(I)V
  .line 178
    invoke-virtual { p0, v2 }, Lcom/previewlibrary/wight/SmoothImageView;->offsetTopAndBottom(I)V
  .line 179
    invoke-direct { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->moveScale()F
    move-result p1
    const v0, 1036831949
    mul-float/2addr v0, p1
    const/high16 v2, 16256
    sub-float v0, v2, v0
  .line 181
    invoke-virtual { p0, v0 }, Lcom/previewlibrary/wight/SmoothImageView;->setScaleY(F)V
  .line 182
    invoke-virtual { p0, v0 }, Lcom/previewlibrary/wight/SmoothImageView;->setScaleX(F)V
  .line 183
    iput-boolean v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->isMoved:Z
    const/high16 v0, 16128
    mul-float/2addr p1, v0
    sub-float/2addr v2, p1
    const/high16 p1, 17279
    mul-float/2addr v2, p1
    float-to-int p1, v2
  .line 184
    iput p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->alpha:I
  .line 185
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->invalidate()V
  .line 186
    iget p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->alpha:I
    if-gez p1, :L4
    const/4 p1, 0
  .line 187
    iput p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->alpha:I
  :L4
  .line 189
    iget-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->alphaChangeListener:Lcom/previewlibrary/wight/SmoothImageView$OnAlphaChangeListener;
    if-eqz p1, :L5
  .line 190
    iget v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->alpha:I
    invoke-interface { p1, v0 }, Lcom/previewlibrary/wight/SmoothImageView$OnAlphaChangeListener;->onAlphaChange(I)V
  :L5
    return v1
  :L6
  .line 194
    invoke-super { p0, p1 }, Luk/co/senab2/photoview2/PhotoView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method private changeTransform()V
  .registers 5
  .line 354
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->markTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    if-eqz v0, :L0
  .line 355
    invoke-virtual { v0 }, Lcom/previewlibrary/wight/SmoothImageView$Transform;->clone()Lcom/previewlibrary/wight/SmoothImageView$Transform;
    move-result-object v0
  .line 356
    iget-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->markTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v1, v1, Lcom/previewlibrary/wight/SmoothImageView$Transform;->top:F
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getTop()I
    move-result v2
    int-to-float v2, v2
    add-float/2addr v1, v2
    iput v1, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->top:F
  .line 357
    iget-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->markTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v1, v1, Lcom/previewlibrary/wight/SmoothImageView$Transform;->left:F
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getLeft()I
    move-result v2
    int-to-float v2, v2
    add-float/2addr v1, v2
    iput v1, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->left:F
  .line 358
    iget v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->alpha:I
    iput v1, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->alpha:I
  .line 359
    iget-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->markTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v1, v1, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
    const/high16 v2, 16256
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getScaleX()F
    move-result v3
    sub-float/2addr v2, v3
    iget-object v3, p0, Lcom/previewlibrary/wight/SmoothImageView;->markTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v3, v3, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
    mul-float/2addr v2, v3
    sub-float/2addr v1, v2
    iput v1, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
  .line 360
    invoke-virtual { v0 }, Lcom/previewlibrary/wight/SmoothImageView$Transform;->clone()Lcom/previewlibrary/wight/SmoothImageView$Transform;
    move-result-object v1
    iput-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
  .line 361
    invoke-virtual { v0 }, Lcom/previewlibrary/wight/SmoothImageView$Transform;->clone()Lcom/previewlibrary/wight/SmoothImageView$Transform;
    move-result-object v0
    iput-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
  :L0
    return-void
.end method

.method public static getDuration()I
  .registers 1
  .line 587
    sget v0, Lcom/previewlibrary/wight/SmoothImageView;->TRANSFORM_DURATION:I
    return v0
.end method

.method private initSmoothImageView()V
  .registers 3
  .line 76
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->mPaint:Landroid/graphics/Paint;
  .line 77
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 78
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->mPaint:Landroid/graphics/Paint;
    const/high16 v1, -256
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 79
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
    iput-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->matrix:Landroid/graphics/Matrix;
  .line 80
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;
    invoke-virtual { p0, v0 }, Lcom/previewlibrary/wight/SmoothImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    return-void
.end method

.method private initTransform()V
  .registers 6
  .line 465
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 468
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    if-eqz v0, :L1
    return-void
  :L1
  .line 471
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getWidth()I
    move-result v0
    if-eqz v0, :L15
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getHeight()I
    move-result v0
    if-nez v0, :L2
    goto/16 :L15
  :L2
  .line 474
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    instance-of v0, v0, Landroid/graphics/drawable/BitmapDrawable;
    if-eqz v0, :L3
  .line 475
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;
    move-result-object v0
  .line 476
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
    iput v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapWidth:I
  .line 477
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v0
    iput v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapHeight:I
    goto :L5
  :L3
  .line 478
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    instance-of v0, v0, Landroid/graphics/drawable/ColorDrawable;
    if-eqz v0, :L4
  .line 479
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/ColorDrawable;
  .line 480
    invoke-virtual { v0 }, Landroid/graphics/drawable/ColorDrawable;->getIntrinsicWidth()I
    move-result v1
    iput v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapWidth:I
  .line 481
    invoke-virtual { v0 }, Landroid/graphics/drawable/ColorDrawable;->getIntrinsicHeight()I
    move-result v0
    iput v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapHeight:I
    goto :L5
  :L4
  .line 483
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
  .line 484
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v1
    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;
  .line 483
    invoke-static { v0, v1, v2 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 485
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v1
    iput v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapWidth:I
  .line 486
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v0
    iput v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapHeight:I
  :L5
  .line 488
    new-instance v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lcom/previewlibrary/wight/SmoothImageView$Transform;-><init>(Lcom/previewlibrary/wight/SmoothImageView;Lcom/previewlibrary/wight/SmoothImageView$1;)V
    iput-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    const/4 v2, 0
  .line 489
    iput v2, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->alpha:I
  .line 490
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->thumbRect:Landroid/graphics/Rect;
    if-nez v0, :L6
  .line 491
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->thumbRect:Landroid/graphics/Rect;
  :L6
  .line 494
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->thumbRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->left:I
    int-to-float v2, v2
    iput v2, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->left:F
  .line 495
    sget-boolean v0, Lcom/previewlibrary/wight/SmoothImageView;->ISFUll:Z
    if-eqz v0, :L7
  .line 496
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->thumbRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->top:I
    int-to-float v2, v2
    iput v2, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->top:F
    goto :L8
  :L7
  .line 498
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->thumbRect:Landroid/graphics/Rect;
    iget v2, v2, Landroid/graphics/Rect;->top:I
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getContext()Landroid/content/Context;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v3
    invoke-static { v3 }, Lcom/previewlibrary/view/ImageUtils;->getStatusBarHeight(Landroid/content/Context;)I
    move-result v3
    sub-int/2addr v2, v3
    int-to-float v2, v2
    iput v2, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->top:F
  :L8
  .line 500
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->thumbRect:Landroid/graphics/Rect;
    invoke-virtual { v2 }, Landroid/graphics/Rect;->width()I
    move-result v2
    int-to-float v2, v2
    iput v2, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->width:F
  .line 501
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->thumbRect:Landroid/graphics/Rect;
    invoke-virtual { v2 }, Landroid/graphics/Rect;->height()I
    move-result v2
    int-to-float v2, v2
    iput v2, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->height:F
  .line 503
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->thumbRect:Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v0
    int-to-float v0, v0
    iget v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapWidth:I
    int-to-float v2, v2
    div-float/2addr v0, v2
  .line 504
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->thumbRect:Landroid/graphics/Rect;
    invoke-virtual { v2 }, Landroid/graphics/Rect;->height()I
    move-result v2
    int-to-float v2, v2
    iget v3, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapHeight:I
    int-to-float v3, v3
    div-float/2addr v2, v3
  .line 505
    iget-object v3, p0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    cmpl-float v4, v0, v2
    if-lez v4, :L9
    goto :L10
  :L9
    move v0, v2
  :L10
    iput v0, v3, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
  .line 508
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getWidth()I
    move-result v0
    int-to-float v0, v0
    iget v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapWidth:I
    int-to-float v2, v2
    div-float/2addr v0, v2
  .line 509
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getHeight()I
    move-result v2
    int-to-float v2, v2
    iget v3, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapHeight:I
    int-to-float v3, v3
    div-float/2addr v2, v3
  .line 510
    new-instance v3, Lcom/previewlibrary/wight/SmoothImageView$Transform;
    invoke-direct { v3, p0, v1 }, Lcom/previewlibrary/wight/SmoothImageView$Transform;-><init>(Lcom/previewlibrary/wight/SmoothImageView;Lcom/previewlibrary/wight/SmoothImageView$1;)V
    iput-object v3, p0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    cmpg-float v1, v0, v2
    if-gez v1, :L11
    goto :L12
  :L11
    move v0, v2
  :L12
  .line 511
    iput v0, v3, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
  .line 512
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    const/16 v1, 255
    iput v1, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->alpha:I
  .line 513
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v0, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
    iget v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapWidth:I
    int-to-float v1, v1
    mul-float/2addr v0, v1
    float-to-int v0, v0
  .line 514
    iget-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v1, v1, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
    iget v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapHeight:I
    int-to-float v2, v2
    mul-float/2addr v1, v2
    float-to-int v1, v1
  .line 515
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getWidth()I
    move-result v3
    sub-int/2addr v3, v0
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    iput v3, v2, Lcom/previewlibrary/wight/SmoothImageView$Transform;->left:F
  .line 516
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getHeight()I
    move-result v3
    sub-int/2addr v3, v1
    div-int/lit8 v3, v3, 2
    int-to-float v3, v3
    iput v3, v2, Lcom/previewlibrary/wight/SmoothImageView$Transform;->top:F
  .line 517
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    int-to-float v0, v0
    iput v0, v2, Lcom/previewlibrary/wight/SmoothImageView$Transform;->width:F
  .line 518
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    int-to-float v1, v1
    iput v1, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->height:F
  .line 520
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
    sget-object v1, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_IN:Lcom/previewlibrary/wight/SmoothImageView$Status;
    if-ne v0, v1, :L13
  .line 521
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    invoke-virtual { v0 }, Lcom/previewlibrary/wight/SmoothImageView$Transform;->clone()Lcom/previewlibrary/wight/SmoothImageView$Transform;
    move-result-object v0
    iput-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    goto :L14
  :L13
  .line 522
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
    sget-object v1, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_OUT:Lcom/previewlibrary/wight/SmoothImageView$Status;
    if-ne v0, v1, :L14
  .line 523
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    invoke-virtual { v0 }, Lcom/previewlibrary/wight/SmoothImageView$Transform;->clone()Lcom/previewlibrary/wight/SmoothImageView$Transform;
    move-result-object v0
    iput-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
  :L14
  .line 525
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iput-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->markTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
  :L15
    return-void
.end method

.method private moveScale()F
  .registers 3
  .line 326
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->markTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    if-nez v0, :L0
  .line 327
    invoke-direct { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->initTransform()V
  :L0
  .line 329
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getTop()I
    move-result v0
    int-to-float v0, v0
    iget-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->markTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v1, v1, Lcom/previewlibrary/wight/SmoothImageView$Transform;->height:F
    div-float/2addr v0, v1
    invoke-static { v0 }, Ljava/lang/Math;->abs(F)F
    move-result v0
    return v0
.end method

.method private moveToOldPosition()V
  .registers 11
  .line 270
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getTop()I
    move-result v0
    const/4 v1, 0
    filled-new-array { v0, v1 }, [I
    move-result-object v0
    invoke-static { v0 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v0
  .line 271
    new-instance v2, Lcom/previewlibrary/wight/SmoothImageView$1;
    invoke-direct { v2, p0 }, Lcom/previewlibrary/wight/SmoothImageView$1;-><init>(Lcom/previewlibrary/wight/SmoothImageView;)V
    invoke-virtual { v0, v2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 284
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getLeft()I
    move-result v2
    filled-new-array { v2, v1 }, [I
    move-result-object v2
    invoke-static { v2 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v2
  .line 285
    new-instance v3, Lcom/previewlibrary/wight/SmoothImageView$2;
    invoke-direct { v3, p0 }, Lcom/previewlibrary/wight/SmoothImageView$2;-><init>(Lcom/previewlibrary/wight/SmoothImageView;)V
    invoke-virtual { v2, v3 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 298
    iget v3, p0, Lcom/previewlibrary/wight/SmoothImageView;->alpha:I
    const/16 v4, 255
    filled-new-array { v3, v4 }, [I
    move-result-object v3
    invoke-static { v3 }, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;
    move-result-object v3
  .line 299
    new-instance v4, Lcom/previewlibrary/wight/SmoothImageView$3;
    invoke-direct { v4, p0 }, Lcom/previewlibrary/wight/SmoothImageView$3;-><init>(Lcom/previewlibrary/wight/SmoothImageView;)V
    invoke-virtual { v3, v4 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 308
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getScaleX()F
    move-result v4
    const/4 v5, 2
    new-array v6, v5, [F
    aput v4, v6, v1
    const/4 v4, 1
    const/high16 v7, 16256
    aput v7, v6, v4
    invoke-static { v6 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v6
  .line 309
    new-instance v7, Lcom/previewlibrary/wight/SmoothImageView$4;
    invoke-direct { v7, p0 }, Lcom/previewlibrary/wight/SmoothImageView$4;-><init>(Lcom/previewlibrary/wight/SmoothImageView;)V
    invoke-virtual { v6, v7 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 318
    new-instance v7, Landroid/animation/AnimatorSet;
    invoke-direct { v7 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 319
    sget v8, Lcom/previewlibrary/wight/SmoothImageView;->TRANSFORM_DURATION:I
    int-to-long v8, v8
    invoke-virtual { v7, v8, v9 }, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;
  .line 320
    new-instance v8, Landroid/view/animation/AccelerateDecelerateInterpolator;
    invoke-direct { v8 }, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V
    invoke-virtual { v7, v8 }, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V
    const/4 v8, 4
  .line 321
    new-array v8, v8, [Landroid/animation/Animator;
    aput-object v0, v8, v1
    aput-object v2, v8, v4
    aput-object v6, v8, v5
    const/4 v0, 3
    aput-object v3, v8, v0
    invoke-virtual { v7, v8 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 322
    invoke-virtual { v7 }, Landroid/animation/AnimatorSet;->start()V
    return-void
.end method

.method public static setDuration(I)V
  .registers 1
  .line 580
    sput p0, Lcom/previewlibrary/wight/SmoothImageView;->TRANSFORM_DURATION:I
    return-void
.end method

.method public static setFullscreen(Z)V
  .registers 1
  .line 595
    sput-boolean p0, Lcom/previewlibrary/wight/SmoothImageView;->ISFUll:Z
    return-void
.end method

.method public static setIsScale(Z)V
  .registers 1
  .line 602
    sput-boolean p0, Lcom/previewlibrary/wight/SmoothImageView;->ISSCALE:Z
    return-void
.end method

.method private startTransform()V
  .registers 17
    move-object/from16 v0, p0
    const/4 v1, 0
  .line 366
    iput-boolean v1, v0, Lcom/previewlibrary/wight/SmoothImageView;->transformStart:Z
  .line 367
    iget-object v2, v0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    if-nez v2, :L0
    return-void
  :L0
  .line 371
    new-instance v2, Landroid/animation/ValueAnimator;
    invoke-direct { v2 }, Landroid/animation/ValueAnimator;-><init>()V
    iput-object v2, v0, Lcom/previewlibrary/wight/SmoothImageView;->animator:Landroid/animation/ValueAnimator;
  .line 372
    sget v3, Lcom/previewlibrary/wight/SmoothImageView;->TRANSFORM_DURATION:I
    int-to-long v3, v3
    invoke-virtual { v2, v3, v4 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 373
    iget-object v2, v0, Lcom/previewlibrary/wight/SmoothImageView;->animator:Landroid/animation/ValueAnimator;
    new-instance v3, Landroid/view/animation/AccelerateDecelerateInterpolator;
    invoke-direct { v3 }, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V
    invoke-virtual { v2, v3 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  .line 374
    iget-object v2, v0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
    sget-object v3, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_IN:Lcom/previewlibrary/wight/SmoothImageView$Status;
    const/4 v5, 4
    const/4 v6, 3
    const/4 v7, 6
    const-string v8, "animHeight"
    const-string v9, "animWidth"
    const-string v10, "animTop"
    const-string v11, "animLeft"
    const-string v12, "animAlpha"
    const-string v13, "animScale"
    const/4 v14, 1
    const/4 v15, 2
    if-ne v2, v3, :L1
  .line 375
    iget-object v2, v0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v2, v2, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
    iget-object v3, v0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v3, v3, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
    new-array v4, v15, [F
    aput v2, v4, v1
    aput v3, v4, v14
    invoke-static { v13, v4 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v2
  .line 376
    iget-object v3, v0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v3, v3, Lcom/previewlibrary/wight/SmoothImageView$Transform;->alpha:I
    iget-object v4, v0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v4, v4, Lcom/previewlibrary/wight/SmoothImageView$Transform;->alpha:I
    filled-new-array { v3, v4 }, [I
    move-result-object v3
    invoke-static { v12, v3 }, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;
    move-result-object v3
  .line 377
    iget-object v4, v0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v4, v4, Lcom/previewlibrary/wight/SmoothImageView$Transform;->left:F
    iget-object v12, v0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v12, v12, Lcom/previewlibrary/wight/SmoothImageView$Transform;->left:F
    new-array v13, v15, [F
    aput v4, v13, v1
    aput v12, v13, v14
    invoke-static { v11, v13 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v4
  .line 378
    iget-object v11, v0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v11, v11, Lcom/previewlibrary/wight/SmoothImageView$Transform;->top:F
    iget-object v12, v0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v12, v12, Lcom/previewlibrary/wight/SmoothImageView$Transform;->top:F
    new-array v13, v15, [F
    aput v11, v13, v1
    aput v12, v13, v14
    invoke-static { v10, v13 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v10
  .line 379
    iget-object v11, v0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v11, v11, Lcom/previewlibrary/wight/SmoothImageView$Transform;->width:F
    iget-object v12, v0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v12, v12, Lcom/previewlibrary/wight/SmoothImageView$Transform;->width:F
    new-array v13, v15, [F
    aput v11, v13, v1
    aput v12, v13, v14
    invoke-static { v9, v13 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v9
  .line 380
    iget-object v11, v0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v11, v11, Lcom/previewlibrary/wight/SmoothImageView$Transform;->height:F
    iget-object v12, v0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v12, v12, Lcom/previewlibrary/wight/SmoothImageView$Transform;->height:F
    new-array v13, v15, [F
    aput v11, v13, v1
    aput v12, v13, v14
    invoke-static { v8, v13 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v8
  .line 381
    iget-object v11, v0, Lcom/previewlibrary/wight/SmoothImageView;->animator:Landroid/animation/ValueAnimator;
    new-array v7, v7, [Landroid/animation/PropertyValuesHolder;
    aput-object v2, v7, v1
    aput-object v3, v7, v14
    aput-object v4, v7, v15
    aput-object v10, v7, v6
    aput-object v9, v7, v5
    const/4 v1, 5
    aput-object v8, v7, v1
    invoke-virtual { v11, v7 }, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V
    goto/16 :L2
  :L1
  .line 382
    iget-object v2, v0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
    sget-object v3, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_OUT:Lcom/previewlibrary/wight/SmoothImageView$Status;
    if-ne v2, v3, :L2
  .line 383
    iget-object v2, v0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v2, v2, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
    iget-object v3, v0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v3, v3, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
    new-array v4, v15, [F
    aput v2, v4, v1
    aput v3, v4, v14
    invoke-static { v13, v4 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v2
  .line 384
    iget-object v3, v0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v3, v3, Lcom/previewlibrary/wight/SmoothImageView$Transform;->alpha:I
    iget-object v4, v0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v4, v4, Lcom/previewlibrary/wight/SmoothImageView$Transform;->alpha:I
    filled-new-array { v3, v4 }, [I
    move-result-object v3
    invoke-static { v12, v3 }, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;
    move-result-object v3
  .line 385
    iget-object v4, v0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v4, v4, Lcom/previewlibrary/wight/SmoothImageView$Transform;->left:F
    iget-object v12, v0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v12, v12, Lcom/previewlibrary/wight/SmoothImageView$Transform;->left:F
    new-array v13, v15, [F
    aput v4, v13, v1
    aput v12, v13, v14
    invoke-static { v11, v13 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v4
  .line 386
    iget-object v11, v0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v11, v11, Lcom/previewlibrary/wight/SmoothImageView$Transform;->top:F
    iget-object v12, v0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v12, v12, Lcom/previewlibrary/wight/SmoothImageView$Transform;->top:F
    new-array v13, v15, [F
    aput v11, v13, v1
    aput v12, v13, v14
    invoke-static { v10, v13 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v10
  .line 387
    iget-object v11, v0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v11, v11, Lcom/previewlibrary/wight/SmoothImageView$Transform;->width:F
    iget-object v12, v0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v12, v12, Lcom/previewlibrary/wight/SmoothImageView$Transform;->width:F
    new-array v13, v15, [F
    aput v11, v13, v1
    aput v12, v13, v14
    invoke-static { v9, v13 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v9
  .line 388
    iget-object v11, v0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v11, v11, Lcom/previewlibrary/wight/SmoothImageView$Transform;->height:F
    iget-object v12, v0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v12, v12, Lcom/previewlibrary/wight/SmoothImageView$Transform;->height:F
    new-array v13, v15, [F
    aput v11, v13, v1
    aput v12, v13, v14
    invoke-static { v8, v13 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v8
  .line 389
    iget-object v11, v0, Lcom/previewlibrary/wight/SmoothImageView;->animator:Landroid/animation/ValueAnimator;
    new-array v7, v7, [Landroid/animation/PropertyValuesHolder;
    aput-object v2, v7, v1
    aput-object v3, v7, v14
    aput-object v4, v7, v15
    aput-object v10, v7, v6
    aput-object v9, v7, v5
    const/4 v1, 5
    aput-object v8, v7, v1
    invoke-virtual { v11, v7 }, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V
  :L2
  .line 391
    iget-object v1, v0, Lcom/previewlibrary/wight/SmoothImageView;->animator:Landroid/animation/ValueAnimator;
    new-instance v2, Lcom/previewlibrary/wight/SmoothImageView$5;
    invoke-direct { v2, v0 }, Lcom/previewlibrary/wight/SmoothImageView$5;-><init>(Lcom/previewlibrary/wight/SmoothImageView;)V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 403
    iget-object v1, v0, Lcom/previewlibrary/wight/SmoothImageView;->animator:Landroid/animation/ValueAnimator;
    new-instance v2, Lcom/previewlibrary/wight/SmoothImageView$6;
    invoke-direct { v2, v0 }, Lcom/previewlibrary/wight/SmoothImageView$6;-><init>(Lcom/previewlibrary/wight/SmoothImageView;)V
    invoke-virtual { v1, v2 }, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 426
    iget-object v1, v0, Lcom/previewlibrary/wight/SmoothImageView;->animator:Landroid/animation/ValueAnimator;
    invoke-virtual { v1 }, Landroid/animation/ValueAnimator;->start()V
    return-void
.end method

.method public checkMinScale()Z
  .registers 4
  .line 84
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getScale()F
    move-result v0
    const/high16 v1, 16256
    cmpl-float v0, v0, v1
    const/4 v2, 1
    if-eqz v0, :L0
  .line 85
    invoke-virtual { p0, v1, v2 }, Lcom/previewlibrary/wight/SmoothImageView;->setScale(FZ)V
    const/4 v0, 0
    return v0
  :L0
    return v2
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
  .registers 8
  .line 212
    invoke-virtual { p1 }, Landroid/view/MotionEvent;->getAction()I
    move-result v0
  .line 213
    sget-boolean v1, Lcom/previewlibrary/wight/SmoothImageView;->ISSCALE:Z
    const/4 v2, 2
    const/4 v3, 3
    const/4 v4, 1
    if-eqz v1, :L7
  .line 214
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getScale()F
    move-result v1
    const/high16 v5, 16256
    cmpl-float v1, v1, v5
    if-nez v1, :L4
    if-eqz v0, :L2
    if-eq v0, v4, :L1
    if-eq v0, v2, :L0
    if-eq v0, v3, :L1
    goto :L3
  :L0
  .line 220
    invoke-direct { p0, p1 }, Lcom/previewlibrary/wight/SmoothImageView;->actionMove(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L1
  .line 223
    iget-boolean v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->isMoved:Z
    if-eqz v0, :L3
  .line 224
    invoke-direct { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->actionCancel()Z
    move-result p1
    return p1
  :L2
  .line 217
    invoke-direct { p0, p1 }, Lcom/previewlibrary/wight/SmoothImageView;->actionDown(Landroid/view/MotionEvent;)V
  :L3
  .line 231
    invoke-super { p0, p1 }, Luk/co/senab2/photoview2/PhotoView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L4
    if-eq v0, v4, :L5
    if-eq v0, v3, :L5
    goto :L6
  :L5
  .line 236
    iget-boolean v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->isMoved:Z
    if-eqz v0, :L6
  .line 237
    invoke-direct { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->actionCancel()Z
    move-result p1
    return p1
  :L6
  .line 243
    invoke-super { p0, p1 }, Luk/co/senab2/photoview2/PhotoView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L7
    if-eqz v0, :L10
    if-eq v0, v4, :L9
    if-eq v0, v2, :L8
    if-eq v0, v3, :L9
    goto :L11
  :L8
  .line 251
    invoke-direct { p0, p1 }, Lcom/previewlibrary/wight/SmoothImageView;->actionMove(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
  :L9
  .line 254
    iget-boolean v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->isMoved:Z
    if-eqz v0, :L11
  .line 255
    invoke-direct { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->actionCancel()Z
    move-result p1
    return p1
  :L10
  .line 248
    invoke-direct { p0, p1 }, Lcom/previewlibrary/wight/SmoothImageView;->actionDown(Landroid/view/MotionEvent;)V
  :L11
  .line 262
    invoke-super { p0, p1 }, Luk/co/senab2/photoview2/PhotoView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .line 62
    invoke-super { p0 }, Luk/co/senab2/photoview2/PhotoView;->onDetachedFromWindow()V
    const/4 v0, 0
  .line 63
    iput v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapWidth:I
  .line 64
    iput v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapHeight:I
    const/4 v1, 0
  .line 65
    iput-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->thumbRect:Landroid/graphics/Rect;
  .line 66
    sput-boolean v0, Lcom/previewlibrary/wight/SmoothImageView;->ISFUll:Z
  .line 67
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->animator:Landroid/animation/ValueAnimator;
    if-eqz v0, :L0
  .line 68
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->cancel()V
  .line 69
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->animator:Landroid/animation/ValueAnimator;
    invoke-virtual { v0 }, Landroid/animation/ValueAnimator;->clone()Landroid/animation/ValueAnimator;
  .line 70
    iput-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->animator:Landroid/animation/ValueAnimator;
  :L0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 7
  .line 93
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 97
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
    sget-object v1, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_OUT:Lcom/previewlibrary/wight/SmoothImageView$Status;
    if-eq v0, v1, :L3
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
    sget-object v1, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_IN:Lcom/previewlibrary/wight/SmoothImageView$Status;
    if-ne v0, v1, :L1
    goto :L3
  :L1
  .line 123
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
    sget-object v1, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_MOVE:Lcom/previewlibrary/wight/SmoothImageView$Status;
    if-ne v0, v1, :L2
  .line 124
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->mPaint:Landroid/graphics/Paint;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 125
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V
  .line 126
    invoke-super { p0, p1 }, Luk/co/senab2/photoview2/PhotoView;->onDraw(Landroid/graphics/Canvas;)V
    goto/16 :L7
  :L2
  .line 128
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->mPaint:Landroid/graphics/Paint;
    const/16 v1, 255
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 129
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V
  .line 130
    invoke-super { p0, p1 }, Luk/co/senab2/photoview2/PhotoView;->onDraw(Landroid/graphics/Canvas;)V
    goto/16 :L7
  :L3
  .line 98
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->startTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->endTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    if-eqz v0, :L4
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    if-nez v0, :L5
  :L4
  .line 99
    invoke-direct { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->initTransform()V
  :L5
  .line 102
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    if-nez v0, :L6
  .line 103
    invoke-super { p0, p1 }, Luk/co/senab2/photoview2/PhotoView;->onDraw(Landroid/graphics/Canvas;)V
    return-void
  :L6
  .line 107
    iget-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->mPaint:Landroid/graphics/Paint;
    iget v0, v0, Lcom/previewlibrary/wight/SmoothImageView$Transform;->alpha:I
    invoke-virtual { v1, v0 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 108
    iget-object v0, p0, Lcom/previewlibrary/wight/SmoothImageView;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V
  .line 109
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->getSaveCount()I
    move-result v0
  .line 110
    iget-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->matrix:Landroid/graphics/Matrix;
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v2, v2, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
    iget-object v3, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v3, v3, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
    invoke-virtual { v1, v2, v3 }, Landroid/graphics/Matrix;->setScale(FF)V
  .line 111
    iget v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapWidth:I
    int-to-float v1, v1
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v2, v2, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
    mul-float/2addr v1, v2
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v2, v2, Lcom/previewlibrary/wight/SmoothImageView$Transform;->width:F
    sub-float/2addr v1, v2
    neg-float v1, v1
    const/high16 v2, 16384
    div-float/2addr v1, v2
  .line 112
    iget v3, p0, Lcom/previewlibrary/wight/SmoothImageView;->bitmapHeight:I
    int-to-float v3, v3
    iget-object v4, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v4, v4, Lcom/previewlibrary/wight/SmoothImageView$Transform;->scale:F
    mul-float/2addr v3, v4
    iget-object v4, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v4, v4, Lcom/previewlibrary/wight/SmoothImageView$Transform;->height:F
    sub-float/2addr v3, v4
    neg-float v3, v3
    div-float/2addr v3, v2
  .line 113
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->matrix:Landroid/graphics/Matrix;
    invoke-virtual { v2, v1, v3 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
  .line 114
    iget-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v1, v1, Lcom/previewlibrary/wight/SmoothImageView$Transform;->left:F
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v2, v2, Lcom/previewlibrary/wight/SmoothImageView$Transform;->top:F
    invoke-virtual { p1, v1, v2 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 115
    iget-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v1, v1, Lcom/previewlibrary/wight/SmoothImageView$Transform;->width:F
    iget-object v2, p0, Lcom/previewlibrary/wight/SmoothImageView;->animTransform:Lcom/previewlibrary/wight/SmoothImageView$Transform;
    iget v2, v2, Lcom/previewlibrary/wight/SmoothImageView$Transform;->height:F
    const/4 v3, 0
    invoke-virtual { p1, v3, v3, v1, v2 }, Landroid/graphics/Canvas;->clipRect(FFFF)Z
  .line 116
    iget-object v1, p0, Lcom/previewlibrary/wight/SmoothImageView;->matrix:Landroid/graphics/Matrix;
    invoke-virtual { p1, v1 }, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V
  .line 117
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v1, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
  .line 118
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  .line 120
    iget-boolean p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->transformStart:Z
    if-eqz p1, :L7
  .line 121
    invoke-direct { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->startTransform()V
  :L7
    return-void
.end method

.method public setAlphaChangeListener(Lcom/previewlibrary/wight/SmoothImageView$OnAlphaChangeListener;)V
  .registers 2
  .line 340
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->alphaChangeListener:Lcom/previewlibrary/wight/SmoothImageView$OnAlphaChangeListener;
    return-void
.end method

.method public setDrag(ZF)V
  .registers 3
  .line 571
    iput-boolean p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->isDrag:Z
  .line 572
    iput p2, p0, Lcom/previewlibrary/wight/SmoothImageView;->MAX_TRANS_SCALE:F
    return-void
.end method

.method public setOnTransformListener(Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;)V
  .registers 2
  .line 531
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->onTransformListener:Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;
    return-void
.end method

.method public setThumbRect(Landroid/graphics/Rect;)V
  .registers 2
  .line 461
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->thumbRect:Landroid/graphics/Rect;
    return-void
.end method

.method public setTransformOutListener(Lcom/previewlibrary/wight/SmoothImageView$OnTransformOutListener;)V
  .registers 2
  .line 336
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->transformOutListener:Lcom/previewlibrary/wight/SmoothImageView$OnTransformOutListener;
    return-void
.end method

.method public transformIn(Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;)V
  .registers 2
  .line 431
    invoke-virtual { p0, p1 }, Lcom/previewlibrary/wight/SmoothImageView;->setOnTransformListener(Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;)V
    const/4 p1, 1
  .line 432
    iput-boolean p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->transformStart:Z
  .line 433
    sget-object p1, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_IN:Lcom/previewlibrary/wight/SmoothImageView$Status;
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
  .line 434
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->invalidate()V
    return-void
.end method

.method public transformOut(Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;)V
  .registers 4
  .line 438
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getTop()I
    move-result v0
    if-eqz v0, :L0
  .line 439
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getTop()I
    move-result v0
    neg-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/previewlibrary/wight/SmoothImageView;->offsetTopAndBottom(I)V
  :L0
  .line 441
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getLeft()I
    move-result v0
    if-eqz v0, :L1
  .line 442
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getLeft()I
    move-result v0
    neg-int v0, v0
    invoke-virtual { p0, v0 }, Lcom/previewlibrary/wight/SmoothImageView;->offsetLeftAndRight(I)V
  :L1
  .line 444
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->getScaleX()F
    move-result v0
    const/high16 v1, 16256
    cmpl-float v0, v0, v1
    if-eqz v0, :L2
  .line 445
    invoke-virtual { p0, v1 }, Lcom/previewlibrary/wight/SmoothImageView;->setScaleX(F)V
  .line 446
    invoke-virtual { p0, v1 }, Lcom/previewlibrary/wight/SmoothImageView;->setScaleY(F)V
  :L2
  .line 448
    invoke-virtual { p0, p1 }, Lcom/previewlibrary/wight/SmoothImageView;->setOnTransformListener(Lcom/previewlibrary/wight/SmoothImageView$onTransformListener;)V
    const/4 p1, 1
  .line 449
    iput-boolean p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->transformStart:Z
  .line 450
    sget-object p1, Lcom/previewlibrary/wight/SmoothImageView$Status;->STATE_OUT:Lcom/previewlibrary/wight/SmoothImageView$Status;
    iput-object p1, p0, Lcom/previewlibrary/wight/SmoothImageView;->mStatus:Lcom/previewlibrary/wight/SmoothImageView$Status;
  .line 451
    invoke-virtual { p0 }, Lcom/previewlibrary/wight/SmoothImageView;->invalidate()V
    return-void
.end method
