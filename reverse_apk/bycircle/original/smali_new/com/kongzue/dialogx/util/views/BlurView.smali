.class public Lcom/kongzue/dialogx/util/views/BlurView;
.super Landroid/view/View;
.source "BlurView.java"

.field public static DEBUGMODE:Z = false

.field private static RENDERING_COUNT:I = 0

.field private static supportRenderScript:Z = false

.field cutPaint:Landroid/graphics/Paint;

.field private isInit:Z

.field private mBitmapToBlur:Landroid/graphics/Bitmap;

.field private mBlurInput:Landroidx/renderscript/Allocation;

.field private mBlurOutput:Landroidx/renderscript/Allocation;

.field private mBlurRadius:F

.field private mBlurScript:Landroidx/renderscript/ScriptIntrinsicBlur;

.field private mBlurredBitmap:Landroid/graphics/Bitmap;

.field private mBlurringCanvas:Landroid/graphics/Canvas;

.field private mBoundPath:Landroid/graphics/Path;

.field private mDecorView:Landroid/view/View;

.field private mDifferentRoot:Z

.field private mDirty:Z

.field private mDownsampleFactor:F

.field private mIsRendering:Z

.field private mOverlayColor:I

.field private mPaint:Landroid/graphics/Paint;

.field private mRadius:F

.field private final mRectDst:Landroid/graphics/Rect;

.field private mRectF:Landroid/graphics/RectF;

.field private final mRectSrc:Landroid/graphics/Rect;

.field private mRenderScript:Landroidx/renderscript/RenderScript;

.field private mRoundBitmap:Landroid/graphics/Bitmap;

.field private mTmpCanvas:Landroid/graphics/Canvas;

.field overlayPaint:Landroid/graphics/Paint;

.field private final preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private useBlur:Z

.method static constructor <clinit>()V
  .registers 1
  .line 494
    new-instance v0, Lcom/kongzue/dialogx/util/views/BlurView$3;
    invoke-direct { v0 }, Lcom/kongzue/dialogx/util/views/BlurView$3;-><init>()V
  .line 507
    invoke-virtual { v0 }, Lcom/kongzue/dialogx/util/views/BlurView$3;->start()V
    const/4 v0, 0
  .line 510
    sput-boolean v0, Lcom/kongzue/dialogx/util/views/BlurView;->DEBUGMODE:Z
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 4
  .line 72
    invoke-direct { p0, p1 }, Landroid/view/View;-><init>(Landroid/content/Context;)V
    const/high16 v0, 16512
  .line 37
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDownsampleFactor:F
    const/4 v0, -1
  .line 38
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
    const/high16 v0, 16908
  .line 39
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurRadius:F
    const/4 v0, 0
  .line 41
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRadius:F
    const/4 v0, 0
  .line 42
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBoundPath:Landroid/graphics/Path;
  .line 51
    new-instance v1, Landroid/graphics/Rect;
    invoke-direct { v1 }, Landroid/graphics/Rect;-><init>()V
    iput-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectSrc:Landroid/graphics/Rect;
    new-instance v1, Landroid/graphics/Rect;
    invoke-direct { v1 }, Landroid/graphics/Rect;-><init>()V
    iput-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectDst:Landroid/graphics/Rect;
    const/4 v1, 0
  .line 83
    iput-boolean v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->isInit:Z
  .line 286
    new-instance v1, Lcom/kongzue/dialogx/util/views/BlurView$2;
    invoke-direct { v1, p0 }, Lcom/kongzue/dialogx/util/views/BlurView$2;-><init>(Lcom/kongzue/dialogx/util/views/BlurView;)V
    iput-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;
    const/4 v1, 1
  .line 461
    iput-boolean v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->useBlur:Z
  .line 74
    invoke-direct { p0, p1, v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 4
  .line 66
    invoke-direct { p0, p1, p2 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/high16 v0, 16512
  .line 37
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDownsampleFactor:F
    const/4 v0, -1
  .line 38
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
    const/high16 v0, 16908
  .line 39
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurRadius:F
    const/4 v0, 0
  .line 41
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRadius:F
    const/4 v0, 0
  .line 42
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBoundPath:Landroid/graphics/Path;
  .line 51
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectSrc:Landroid/graphics/Rect;
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectDst:Landroid/graphics/Rect;
    const/4 v0, 0
  .line 83
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->isInit:Z
  .line 286
    new-instance v0, Lcom/kongzue/dialogx/util/views/BlurView$2;
    invoke-direct { v0, p0 }, Lcom/kongzue/dialogx/util/views/BlurView$2;-><init>(Lcom/kongzue/dialogx/util/views/BlurView;)V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;
    const/4 v0, 1
  .line 461
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->useBlur:Z
  .line 68
    invoke-direct { p0, p1, p2 }, Lcom/kongzue/dialogx/util/views/BlurView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "attrs",
      "defStyleAttr"
    }
  .end annotation
  .registers 4
  .line 78
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/high16 p3, 16512
  .line 37
    iput p3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDownsampleFactor:F
    const/4 p3, -1
  .line 38
    iput p3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
    const/high16 p3, 16908
  .line 39
    iput p3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurRadius:F
    const/4 p3, 0
  .line 41
    iput p3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRadius:F
    const/4 p3, 0
  .line 42
    iput-object p3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBoundPath:Landroid/graphics/Path;
  .line 51
    new-instance p3, Landroid/graphics/Rect;
    invoke-direct { p3 }, Landroid/graphics/Rect;-><init>()V
    iput-object p3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectSrc:Landroid/graphics/Rect;
    new-instance p3, Landroid/graphics/Rect;
    invoke-direct { p3 }, Landroid/graphics/Rect;-><init>()V
    iput-object p3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectDst:Landroid/graphics/Rect;
    const/4 p3, 0
  .line 83
    iput-boolean p3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->isInit:Z
  .line 286
    new-instance p3, Lcom/kongzue/dialogx/util/views/BlurView$2;
    invoke-direct { p3, p0 }, Lcom/kongzue/dialogx/util/views/BlurView$2;-><init>(Lcom/kongzue/dialogx/util/views/BlurView;)V
    iput-object p3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;
    const/4 p3, 1
  .line 461
    iput-boolean p3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->useBlur:Z
  .line 80
    invoke-direct { p0, p1, p2 }, Lcom/kongzue/dialogx/util/views/BlurView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/util/views/BlurView;)F
  .registers 1
  .line 36
    iget p0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRadius:F
    return p0
.end method

.method static synthetic access$100(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Bitmap;
  .registers 1
  .line 36
    iget-object p0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurredBitmap:Landroid/graphics/Bitmap;
    return-object p0
.end method

.method static synthetic access$200(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/view/View;
  .registers 1
  .line 36
    iget-object p0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDecorView:Landroid/view/View;
    return-object p0
.end method

.method static synthetic access$300(Lcom/kongzue/dialogx/util/views/BlurView;)I
  .registers 1
  .line 36
    iget p0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
    return p0
.end method

.method static synthetic access$400(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Bitmap;
  .registers 1
  .line 36
    iget-object p0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBitmapToBlur:Landroid/graphics/Bitmap;
    return-object p0
.end method

.method static synthetic access$500(Lcom/kongzue/dialogx/util/views/BlurView;)Landroid/graphics/Canvas;
  .registers 1
  .line 36
    iget-object p0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurringCanvas:Landroid/graphics/Canvas;
    return-object p0
.end method

.method static synthetic access$602(Lcom/kongzue/dialogx/util/views/BlurView;Z)Z
  .registers 2
  .line 36
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mIsRendering:Z
    return p1
.end method

.method static synthetic access$708()I
  .registers 2
  .line 36
    sget v0, Lcom/kongzue/dialogx/util/views/BlurView;->RENDERING_COUNT:I
    add-int/lit8 v1, v0, 1
    sput v1, Lcom/kongzue/dialogx/util/views/BlurView;->RENDERING_COUNT:I
    return v0
.end method

.method static synthetic access$710()I
  .registers 2
  .line 36
    sget v0, Lcom/kongzue/dialogx/util/views/BlurView;->RENDERING_COUNT:I
    add-int/lit8 v1, v0, -1
    sput v1, Lcom/kongzue/dialogx/util/views/BlurView;->RENDERING_COUNT:I
    return v0
.end method

.method static synthetic access$800(Lcom/kongzue/dialogx/util/views/BlurView;)Z
  .registers 1
  .line 36
    iget-boolean p0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDifferentRoot:Z
    return p0
.end method

.method static synthetic access$902(Z)Z
  .registers 1
  .line 36
    sput-boolean p0, Lcom/kongzue/dialogx/util/views/BlurView;->supportRenderScript:Z
    return p0
.end method

.method private drawBlurredBitmapCompat(Landroid/graphics/Canvas;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "canvas"
    }
  .end annotation
  .registers 7
  .line 387
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurredBitmap:Landroid/graphics/Bitmap;
    const/4 v1, 0
    const/4 v2, 0
    if-eqz v0, :L1
  .line 388
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectDst:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getWidth()I
    move-result v3
    iput v3, v0, Landroid/graphics/Rect;->right:I
  .line 389
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectDst:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getHeight()I
    move-result v3
    iput v3, v0, Landroid/graphics/Rect;->bottom:I
  .line 390
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getWidth()I
    move-result v0
    if-lez v0, :L2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getHeight()I
    move-result v0
    if-lez v0, :L2
  .line 391
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurredBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getWidth()I
    move-result v3
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getHeight()I
    move-result v4
    invoke-direct { p0, v0, v3, v4 }, Lcom/kongzue/dialogx/util/views/BlurView;->resizeImage(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    move-result-object v0
    iget-object v3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectDst:Landroid/graphics/Rect;
    invoke-direct { p0, v0, v3 }, Lcom/kongzue/dialogx/util/views/BlurView;->getRoundedCornerBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;
    move-result-object v0
    if-eqz v0, :L0
  .line 393
    invoke-virtual { p1, v0, v2, v2, v1 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    return-void
  :L0
  .line 395
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getHeight()I
    move-result v3
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v0, v3, v4 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->drawOverlyColor(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v0
    if-eqz v0, :L2
  .line 396
    invoke-virtual { p1, v0, v2, v2, v1 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    return-void
  :L1
  .line 400
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getWidth()I
    move-result v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getHeight()I
    move-result v3
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v0, v3, v4 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->drawOverlyColor(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object v0
    if-eqz v0, :L2
  .line 401
    invoke-virtual { p1, v0, v2, v2, v1 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  :L2
    return-void
.end method

.method private drawOverlyColor(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bitmap"
    }
  .end annotation
  .registers 8
    if-eqz p1, :L2
  .line 434
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v0, v1, v2 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 435
    new-instance v1, Landroid/graphics/Canvas;
    invoke-direct { v1, v0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 436
    new-instance v2, Landroid/graphics/Rect;
    invoke-direct { v2 }, Landroid/graphics/Rect;-><init>()V
  .line 437
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    const/4 v5, 0
    invoke-virtual { v2, v5, v5, v3, v4 }, Landroid/graphics/Rect;->set(IIII)V
  .line 438
    iget-object v3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->overlayPaint:Landroid/graphics/Paint;
    invoke-virtual { v1, p1, v2, v2, v3 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
  .line 439
    sget-boolean p1, Lcom/kongzue/dialogx/util/views/BlurView;->supportRenderScript:Z
    if-eqz p1, :L0
    iget-boolean p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->useBlur:Z
    if-eqz p1, :L0
    iget p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
    goto :L1
  :L0
    iget p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
    invoke-static { p1 }, Lcom/kongzue/dialogx/util/views/BlurView;->removeAlphaColor(I)I
    move-result p1
  :L1
    invoke-virtual { v1, p1 }, Landroid/graphics/Canvas;->drawColor(I)V
    return-object v0
  :L2
    const/4 p1, 0
    return-object p1
.end method

.method public static error(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "o"
    }
  .end annotation
  .registers 2
  .line 521
    invoke-static { }, Lcom/kongzue/dialogx/util/views/BlurView;->isDebug()Z
    move-result v0
    if-eqz v0, :L0
    const-string v0, ">>>"
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method private getRoundedCornerBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "bitmap",
      "mRectDst"
    }
  .end annotation
  .registers 8
  .line 420
    invoke-virtual { p2 }, Landroid/graphics/Rect;->width()I
    move-result v0
    invoke-virtual { p2 }, Landroid/graphics/Rect;->height()I
    move-result v1
    invoke-direct { p0, p1, v0, v1 }, Lcom/kongzue/dialogx/util/views/BlurView;->resizeImage(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/util/views/BlurView;->drawOverlyColor(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object p1
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 422
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v0
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v1
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v0, v1, v2 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
  .line 423
    new-instance v1, Landroid/graphics/Canvas;
    invoke-direct { v1, v0 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
  .line 424
    new-instance v2, Landroid/graphics/BitmapShader;
    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    sget-object v4, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    invoke-direct { v2, p1, v3, v4 }, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V
  .line 425
    new-instance p1, Landroid/graphics/Paint;
    invoke-direct { p1 }, Landroid/graphics/Paint;-><init>()V
    const/4 v3, 1
  .line 426
    invoke-virtual { p1, v3 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 427
    invoke-virtual { p1, v2 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 428
    new-instance v2, Landroid/graphics/RectF;
    invoke-direct { v2, p2 }, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V
    iget p2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRadius:F
    invoke-virtual { v1, v2, p2, p2, p1 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    return-object v0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 7
  .line 89
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->isInit:Z
    if-nez v0, :L0
  .line 90
    sget-object v0, Lcom/kongzue/dialogx/R$styleable;->RealtimeBlurView:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p2
  .line 91
    sget v0, Lcom/kongzue/dialogx/R$styleable;->RealtimeBlurView_realtimeBlurRadius:I
  .line 93
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    const/4 v2, 1
    const/high16 v3, 16908
    invoke-static { v2, v3, v1 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result v1
  .line 91
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurRadius:F
  .line 95
    sget v0, Lcom/kongzue/dialogx/R$styleable;->RealtimeBlurView_realtimeDownsampleFactor:I
    const/high16 v1, 16512
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDownsampleFactor:F
  .line 96
    sget v0, Lcom/kongzue/dialogx/R$styleable;->RealtimeBlurView_realtimeOverlayColor:I
    const v1, 16777215
    invoke-virtual { p2, v0, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
  .line 99
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mPaint:Landroid/graphics/Paint;
  .line 100
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 101
    new-instance v0, Landroid/graphics/RectF;
    invoke-direct { v0 }, Landroid/graphics/RectF;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectF:Landroid/graphics/RectF;
  .line 103
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->cutPaint:Landroid/graphics/Paint;
  .line 104
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 105
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->cutPaint:Landroid/graphics/Paint;
    iget v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 107
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->overlayPaint:Landroid/graphics/Paint;
  .line 108
    invoke-virtual { v0, v2 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 110
    sget v0, Lcom/kongzue/dialogx/R$styleable;->RealtimeBlurView_radius:I
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    const/high16 v1, 16752
    invoke-static { v2, v1, p1 }, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F
    move-result p1
    invoke-virtual { p2, v0, p1 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p1
    iput p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRadius:F
  .line 111
    invoke-virtual { p2 }, Landroid/content/res/TypedArray;->recycle()V
  .line 113
    iput-boolean v2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->isInit:Z
  .line 115
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->isCompatMode()Z
    move-result p1
    if-nez p1, :L0
  .line 116
    new-instance p1, Lcom/kongzue/dialogx/util/views/BlurView$1;
    invoke-direct { p1, p0 }, Lcom/kongzue/dialogx/util/views/BlurView$1;-><init>(Lcom/kongzue/dialogx/util/views/BlurView;)V
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/BlurView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V
  .line 122
    invoke-virtual { p0, v2 }, Lcom/kongzue/dialogx/util/views/BlurView;->setClipToOutline(Z)V
  :L0
    return-void
.end method

.method private isCompatMode()Z
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method static isDebug()Z
  .registers 1
  .line 513
    sget-boolean v0, Lcom/kongzue/dialogx/util/views/BlurView;->DEBUGMODE:Z
    if-eqz v0, :L0
    sget-boolean v0, Lcom/kongzue/dialogx/DialogX;->DEBUGMODE:Z
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method private static log(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "o"
    }
  .end annotation
  .registers 2
  .line 517
    invoke-static { }, Lcom/kongzue/dialogx/util/views/BlurView;->isDebug()Z
    move-result v0
    if-eqz v0, :L0
    const-string v0, ">>>"
    invoke-virtual { p0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { v0, p0 }, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
.end method

.method private releaseBitmap()V
  .registers 3
  .line 168
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurInput:Landroidx/renderscript/Allocation;
    const/4 v1, 0
    if-eqz v0, :L0
  .line 169
    invoke-virtual { v0 }, Landroidx/renderscript/Allocation;->destroy()V
  .line 170
    iput-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurInput:Landroidx/renderscript/Allocation;
  :L0
  .line 172
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurOutput:Landroidx/renderscript/Allocation;
    if-eqz v0, :L1
  .line 173
    invoke-virtual { v0 }, Landroidx/renderscript/Allocation;->destroy()V
  .line 174
    iput-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurOutput:Landroidx/renderscript/Allocation;
  :L1
  .line 176
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBitmapToBlur:Landroid/graphics/Bitmap;
    if-eqz v0, :L2
  .line 177
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->recycle()V
  .line 178
    iput-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBitmapToBlur:Landroid/graphics/Bitmap;
  :L2
  .line 180
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurredBitmap:Landroid/graphics/Bitmap;
    if-eqz v0, :L3
  .line 181
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->recycle()V
  .line 182
    iput-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurredBitmap:Landroid/graphics/Bitmap;
  :L3
    return-void
.end method

.method private releaseScript()V
  .registers 3
  .line 187
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRenderScript:Landroidx/renderscript/RenderScript;
    const/4 v1, 0
    if-eqz v0, :L0
  .line 188
    invoke-virtual { v0 }, Landroidx/renderscript/RenderScript;->destroy()V
  .line 189
    iput-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRenderScript:Landroidx/renderscript/RenderScript;
  :L0
  .line 191
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurScript:Landroidx/renderscript/ScriptIntrinsicBlur;
    if-eqz v0, :L1
  .line 192
    invoke-virtual { v0 }, Landroidx/renderscript/ScriptIntrinsicBlur;->destroy()V
  .line 193
    iput-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurScript:Landroidx/renderscript/ScriptIntrinsicBlur;
  :L1
    return-void
.end method

.method private static removeAlphaColor(I)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "color"
    }
  .end annotation
  .registers 4
  .line 482
    invoke-static { p0 }, Landroid/graphics/Color;->red(I)I
    move-result v0
  .line 483
    invoke-static { p0 }, Landroid/graphics/Color;->green(I)I
    move-result v1
  .line 484
    invoke-static { p0 }, Landroid/graphics/Color;->blue(I)I
    move-result p0
    const/16 v2, 255
  .line 485
    invoke-static { v2, v0, v1, p0 }, Landroid/graphics/Color;->argb(IIII)I
    move-result p0
    return p0
.end method

.method private static replaceAlphaColor(II)I
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "color",
      "alpha"
    }
  .end annotation
  .registers 4
  .line 474
    invoke-static { p0 }, Landroid/graphics/Color;->red(I)I
    move-result v0
  .line 475
    invoke-static { p0 }, Landroid/graphics/Color;->green(I)I
    move-result v1
  .line 476
    invoke-static { p0 }, Landroid/graphics/Color;->blue(I)I
    move-result p0
  .line 477
    invoke-static { p1, v0, v1, p0 }, Landroid/graphics/Color;->argb(IIII)I
    move-result p0
    return p0
.end method

.method private resizeImage(Landroid/graphics/Bitmap;II)Landroid/graphics/Bitmap;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "bitmap",
      "newWidth",
      "newHeight"
    }
  .end annotation
  .registers 11
    if-eqz p1, :L0
  .line 448
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
  .line 449
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v4
    int-to-float p2, p2
    int-to-float v0, v3
    div-float/2addr p2, v0
    int-to-float p3, p3
    int-to-float v0, v4
    div-float/2addr p3, v0
  .line 452
    new-instance v5, Landroid/graphics/Matrix;
    invoke-direct { v5 }, Landroid/graphics/Matrix;-><init>()V
  .line 453
    invoke-virtual { v5, p2, p3 }, Landroid/graphics/Matrix;->postScale(FF)Z
    const/4 v2, 0
    const/4 v6, 1
    const/4 v1, 0
    move-object v0, p1
  .line 454
    invoke-static/range { v0 .. v6 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;
    move-result-object p1
    return-object p1
  :L0
    const/4 p1, 0
    return-object p1
.end method

.method protected blur(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "bitmapToBlur",
      "blurredBitmap"
    }
  .end annotation
  .registers 4
  .line 280
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurInput:Landroidx/renderscript/Allocation;
    invoke-virtual { v0, p1 }, Landroidx/renderscript/Allocation;->copyFrom(Landroid/graphics/Bitmap;)V
  .line 281
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurScript:Landroidx/renderscript/ScriptIntrinsicBlur;
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurInput:Landroidx/renderscript/Allocation;
    invoke-virtual { p1, v0 }, Landroidx/renderscript/ScriptIntrinsicBlur;->setInput(Landroidx/renderscript/Allocation;)V
  .line 282
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurScript:Landroidx/renderscript/ScriptIntrinsicBlur;
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurOutput:Landroidx/renderscript/Allocation;
    invoke-virtual { p1, v0 }, Landroidx/renderscript/ScriptIntrinsicBlur;->forEach(Landroidx/renderscript/Allocation;)V
  .line 283
    iget-object p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurOutput:Landroidx/renderscript/Allocation;
    invoke-virtual { p1, p2 }, Landroidx/renderscript/Allocation;->copyTo(Landroid/graphics/Bitmap;)V
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "canvas"
    }
  .end annotation
  .registers 5
  .line 364
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->useBlur:Z
    if-eqz v0, :L2
    sget-boolean v0, Lcom/kongzue/dialogx/util/views/BlurView;->supportRenderScript:Z
    if-nez v0, :L0
    goto :L2
  :L0
  .line 370
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mIsRendering:Z
    if-nez v0, :L1
    sget v0, Lcom/kongzue/dialogx/util/views/BlurView;->RENDERING_COUNT:I
    if-gtz v0, :L1
  .line 371
    invoke-super { p0, p1 }, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V
  :L1
    return-void
  :L2
  .line 365
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectF:Landroid/graphics/RectF;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getWidth()I
    move-result v1
    int-to-float v1, v1
    iput v1, v0, Landroid/graphics/RectF;->right:F
  .line 366
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectF:Landroid/graphics/RectF;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getHeight()I
    move-result v1
    int-to-float v1, v1
    iput v1, v0, Landroid/graphics/RectF;->bottom:F
  .line 367
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->overlayPaint:Landroid/graphics/Paint;
    sget-boolean v1, Lcom/kongzue/dialogx/util/views/BlurView;->supportRenderScript:Z
    if-eqz v1, :L3
    iget-boolean v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->useBlur:Z
    if-eqz v1, :L3
    iget v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
    goto :L4
  :L3
    iget v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
    invoke-static { v1 }, Lcom/kongzue/dialogx/util/views/BlurView;->removeAlphaColor(I)I
    move-result v1
  :L4
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 368
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectF:Landroid/graphics/RectF;
    iget v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRadius:F
    iget-object v2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->overlayPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v1, v2 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    return-void
.end method

.method protected drawBlurredBitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "canvas",
      "blurredBitmap"
    }
  .end annotation
  .registers 6
    const/4 v0, 0
    if-eqz p2, :L2
  .line 407
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectSrc:Landroid/graphics/Rect;
    invoke-virtual { p2 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v2
    iput v2, v1, Landroid/graphics/Rect;->right:I
  .line 408
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectSrc:Landroid/graphics/Rect;
    invoke-virtual { p2 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v2
    iput v2, v1, Landroid/graphics/Rect;->bottom:I
  .line 409
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectDst:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getWidth()I
    move-result v2
    iput v2, v1, Landroid/graphics/Rect;->right:I
  .line 410
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectDst:Landroid/graphics/Rect;
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getHeight()I
    move-result v2
    iput v2, v1, Landroid/graphics/Rect;->bottom:I
  .line 411
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectSrc:Landroid/graphics/Rect;
    iget-object v2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRectDst:Landroid/graphics/Rect;
    invoke-virtual { p1, p2, v1, v2, v0 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
  .line 412
    sget-boolean p2, Lcom/kongzue/dialogx/util/views/BlurView;->supportRenderScript:Z
    if-eqz p2, :L0
    iget-boolean p2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->useBlur:Z
    if-eqz p2, :L0
    iget p2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
    goto :L1
  :L0
    iget p2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
    invoke-static { p2 }, Lcom/kongzue/dialogx/util/views/BlurView;->removeAlphaColor(I)I
    move-result p2
  :L1
    invoke-virtual { p1, p2 }, Landroid/graphics/Canvas;->drawColor(I)V
    return-void
  :L2
  .line 414
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getWidth()I
    move-result p2
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getHeight()I
    move-result v1
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { p2, v1, v2 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object p2
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/BlurView;->drawOverlyColor(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    move-result-object p2
    if-eqz p2, :L3
    const/4 v1, 0
  .line 415
    invoke-virtual { p1, p2, v1, v1, v0 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
  :L3
    return-void
.end method

.method public isUseBlur()Z
  .registers 2
  .line 464
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->useBlur:Z
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 5
  .line 336
    invoke-super { p0 }, Landroid/view/View;->onAttachedToWindow()V
  .line 337
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getRootFrameLayout()Landroid/widget/FrameLayout;
    move-result-object v0
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L0
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getRootFrameLayout()Landroid/widget/FrameLayout;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/FrameLayout;->getChildCount()I
    move-result v0
    if-lt v0, v1, :L0
  .line 338
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getRootFrameLayout()Landroid/widget/FrameLayout;
    move-result-object v0
    invoke-virtual { v0, v2 }, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDecorView:Landroid/view/View;
  :L0
  .line 340
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDecorView:Landroid/view/View;
    if-eqz v0, :L4
  .line 341
    const-string v0, "mDecorView is ok."
    invoke-static { v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->log(Ljava/lang/Object;)V
  .line 342
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDecorView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;
    invoke-virtual { v0, v3 }, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  .line 343
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDecorView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getRootView()Landroid/view/View;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getRootView()Landroid/view/View;
    move-result-object v3
    if-eq v0, v3, :L1
    goto :L2
  :L1
    move v1, v2
  :L2
    iput-boolean v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDifferentRoot:Z
    if-eqz v1, :L3
  .line 345
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDecorView:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->postInvalidate()V
  :L3
    return-void
  :L4
  .line 348
    const-string v0, "mDecorView is NULL."
    invoke-static { v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->log(Ljava/lang/Object;)V
  .line 349
    iput-boolean v2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDifferentRoot:Z
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .line 355
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDecorView:Landroid/view/View;
    if-eqz v0, :L0
  .line 356
    invoke-virtual { v0 }, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;
    move-result-object v0
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->preDrawListener:Landroid/view/ViewTreeObserver$OnPreDrawListener;
    invoke-virtual { v0, v1 }, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V
  :L0
  .line 358
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->release()V
  .line 359
    invoke-super { p0 }, Landroid/view/View;->onDetachedFromWindow()V
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "canvas"
    }
  .end annotation
  .registers 3
  .line 378
    invoke-super { p0, p1 }, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
  .line 379
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->isCompatMode()Z
    move-result v0
    if-eqz v0, :L0
  .line 380
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/util/views/BlurView;->drawBlurredBitmapCompat(Landroid/graphics/Canvas;)V
    return-void
  :L0
  .line 382
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurredBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { p0, p1, v0 }, Lcom/kongzue/dialogx/util/views/BlurView;->drawBlurredBitmap(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;)V
    return-void
.end method

.method protected prepare()Z
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L4
  .catch Ljava/lang/Exception; { :L9 .. :L10 } :L16
  .catchall { :L9 .. :L10 } :L19
  .catch Ljava/lang/Exception; { :L11 .. :L13 } :L16
  .catchall { :L11 .. :L13 } :L19
  .catchall { :L17 .. :L18 } :L19
  .registers 8
  .line 203
    iget v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurRadius:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    const/4 v1, 0
    if-nez v0, :L0
  .line 204
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->release()V
    return v1
  :L0
  .line 208
    iget v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDownsampleFactor:F
  .line 210
    iget-boolean v2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDirty:Z
    if-nez v2, :L1
    iget-object v2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRenderScript:Landroidx/renderscript/RenderScript;
    if-nez v2, :L7
  :L1
  .line 211
    sget-boolean v2, Lcom/kongzue/dialogx/util/views/BlurView;->supportRenderScript:Z
    if-eqz v2, :L7
    iget-boolean v2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->useBlur:Z
    if-eqz v2, :L7
  .line 212
    iget-object v2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRenderScript:Landroidx/renderscript/RenderScript;
    if-nez v2, :L5
  :L2
  .line 214
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-static { v2 }, Landroidx/renderscript/RenderScript;->create(Landroid/content/Context;)Landroidx/renderscript/RenderScript;
    move-result-object v2
    iput-object v2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRenderScript:Landroidx/renderscript/RenderScript;
  .line 215
    invoke-static { v2 }, Landroidx/renderscript/Element;->U8_4(Landroidx/renderscript/RenderScript;)Landroidx/renderscript/Element;
    move-result-object v3
    invoke-static { v2, v3 }, Landroidx/renderscript/ScriptIntrinsicBlur;->create(Landroidx/renderscript/RenderScript;Landroidx/renderscript/Element;)Landroidx/renderscript/ScriptIntrinsicBlur;
    move-result-object v2
    iput-object v2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurScript:Landroidx/renderscript/ScriptIntrinsicBlur;
  :L3
    goto :L5
  :L4
    move-exception v2
  .line 218
    sput-boolean v1, Lcom/kongzue/dialogx/util/views/BlurView;->supportRenderScript:Z
  .line 219
    invoke-static { }, Lcom/kongzue/dialogx/util/views/BlurView;->isDebug()Z
    move-result v3
    if-eqz v3, :L5
  .line 220
    invoke-virtual { v2 }, Ljava/lang/Exception;->printStackTrace()V
  :L5
  .line 225
    iput-boolean v1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDirty:Z
  .line 226
    iget v2, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurRadius:F
    div-float/2addr v2, v0
    const/high16 v3, 16840
    cmpl-float v4, v2, v3
    if-lez v4, :L6
    mul-float/2addr v0, v2
    div-float/2addr v0, v3
    move v2, v3
  :L6
  .line 231
    iget-object v3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurScript:Landroidx/renderscript/ScriptIntrinsicBlur;
    if-eqz v3, :L7
    invoke-virtual { v3, v2 }, Landroidx/renderscript/ScriptIntrinsicBlur;->setRadius(F)V
  :L7
  .line 235
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getWidth()I
    move-result v2
  .line 236
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->getHeight()I
    move-result v3
    int-to-float v2, v2
    div-float/2addr v2, v0
    float-to-int v2, v2
    const/4 v4, 1
  .line 238
    invoke-static { v4, v2 }, Ljava/lang/Math;->max(II)I
    move-result v2
    int-to-float v3, v3
    div-float/2addr v3, v0
    float-to-int v0, v3
  .line 239
    invoke-static { v4, v0 }, Ljava/lang/Math;->max(II)I
    move-result v0
  .line 241
    iget-object v3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurringCanvas:Landroid/graphics/Canvas;
    if-eqz v3, :L8
    iget-object v3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurredBitmap:Landroid/graphics/Bitmap;
    if-eqz v3, :L8
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result v3
    if-ne v3, v2, :L8
    iget-object v3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurredBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { v3 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result v3
    if-eq v3, v0, :L14
  :L8
  .line 242
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->releaseBitmap()V
  :L9
  .line 246
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v2, v0, v3 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v3
    iput-object v3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBitmapToBlur:Landroid/graphics/Bitmap;
  :L10
    if-nez v3, :L11
  .line 271
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->releaseBitmap()V
    return v1
  :L11
  .line 250
    new-instance v3, Landroid/graphics/Canvas;
    iget-object v5, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBitmapToBlur:Landroid/graphics/Bitmap;
    invoke-direct { v3, v5 }, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V
    iput-object v3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurringCanvas:Landroid/graphics/Canvas;
  .line 252
    sget-boolean v3, Lcom/kongzue/dialogx/util/views/BlurView;->supportRenderScript:Z
    if-eqz v3, :L15
    iget-boolean v3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->useBlur:Z
    if-nez v3, :L12
    goto :L15
  :L12
  .line 256
    iget-object v3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRenderScript:Landroidx/renderscript/RenderScript;
    iget-object v5, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBitmapToBlur:Landroid/graphics/Bitmap;
    sget-object v6, Landroidx/renderscript/Allocation$MipmapControl;->MIPMAP_NONE:Landroidx/renderscript/Allocation$MipmapControl;
    invoke-static { v3, v5, v6, v4 }, Landroidx/renderscript/Allocation;->createFromBitmap(Landroidx/renderscript/RenderScript;Landroid/graphics/Bitmap;Landroidx/renderscript/Allocation$MipmapControl;I)Landroidx/renderscript/Allocation;
    move-result-object v3
    iput-object v3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurInput:Landroidx/renderscript/Allocation;
  .line 259
    iget-object v5, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRenderScript:Landroidx/renderscript/RenderScript;
    invoke-virtual { v3 }, Landroidx/renderscript/Allocation;->getType()Landroidx/renderscript/Type;
    move-result-object v3
    invoke-static { v5, v3 }, Landroidx/renderscript/Allocation;->createTyped(Landroidx/renderscript/RenderScript;Landroidx/renderscript/Type;)Landroidx/renderscript/Allocation;
    move-result-object v3
    iput-object v3, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurOutput:Landroidx/renderscript/Allocation;
  .line 261
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    invoke-static { v2, v0, v3 }, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurredBitmap:Landroid/graphics/Bitmap;
  :L13
    if-nez v0, :L14
  .line 271
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->releaseBitmap()V
    return v1
  :L14
    return v4
  :L15
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->releaseBitmap()V
    return v1
  :L16
    move-exception v0
  :L17
  .line 268
    invoke-static { }, Lcom/kongzue/dialogx/util/views/BlurView;->isDebug()Z
    move-result v2
    if-eqz v2, :L18
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L18
  .line 271
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->releaseBitmap()V
    return v1
  :L19
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->releaseBitmap()V
    return v1
.end method

.method protected release()V
  .registers 1
  .line 198
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->releaseBitmap()V
  .line 199
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->releaseScript()V
    return-void
.end method

.method public setBlurRadius(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radius"
    }
  .end annotation
  .registers 3
  .line 132
    iget v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurRadius:F
    cmpl-float v0, v0, p1
    if-eqz v0, :L0
  .line 133
    iput p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mBlurRadius:F
    const/4 p1, 1
  .line 134
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDirty:Z
  .line 135
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->invalidate()V
  :L0
    return-void
.end method

.method public setDownsampleFactor(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "factor"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
    cmpg-float v0, p1, v0
    if-lez v0, :L1
  .line 152
    iget v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDownsampleFactor:F
    cmpl-float v0, v0, p1
    if-eqz v0, :L0
  .line 153
    iput p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDownsampleFactor:F
    const/4 p1, 1
  .line 154
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDirty:Z
  .line 155
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->releaseBitmap()V
  .line 156
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->invalidate()V
  :L0
    return-void
  :L1
  .line 149
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Downsample factor must be greater than 0."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setOverlayColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "color"
    }
  .end annotation
  .registers 3
  .line 161
    iget v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
    if-eq v0, p1, :L0
  .line 162
    iput p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mOverlayColor:I
  .line 163
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->invalidate()V
  :L0
    return-void
.end method

.method public setRadiusPx(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "r"
    }
  .end annotation
  .registers 3
  .line 140
    iget v0, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRadius:F
    cmpl-float v0, v0, p1
    if-eqz v0, :L0
  .line 141
    iput p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mRadius:F
    const/4 p1, 1
  .line 142
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->mDirty:Z
  .line 143
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->invalidate()V
  :L0
    return-void
.end method

.method public setUseBlur(Z)Lcom/kongzue/dialogx/util/views/BlurView;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "useBlur"
    }
  .end annotation
  .registers 2
  .line 468
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/BlurView;->useBlur:Z
  .line 469
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/BlurView;->invalidate()V
    return-object p0
.end method
