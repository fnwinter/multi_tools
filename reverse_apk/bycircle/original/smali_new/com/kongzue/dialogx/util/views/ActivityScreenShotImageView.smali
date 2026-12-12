.class public Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;
.super Landroid/widget/ImageView;
.source "ActivityScreenShotImageView.java"

.field public static hideContentView:Z = false

.field private contentView:Ljava/lang/ref/WeakReference;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/ref/WeakReference<",
      "Landroid/view/View;",
      ">;"
    }
  .end annotation
.end field

.field height:F

.field private inited:Z

.field private isScreenshotSuccess:Z

.field mRadius:F

.field private screenHeight:I

.field private screenWidth:I

.field width:F

.method static constructor <clinit>()V
  .registers 0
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
  .registers 2
  .line 37
    invoke-direct { p0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
    const/4 p1, 0
  .line 155
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->inited:Z
    const/4 p1, 0
  .line 38
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->init(Landroid/util/AttributeSet;)V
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
  .registers 3
  .line 42
    invoke-direct { p0, p1, p2 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 p1, 0
  .line 155
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->inited:Z
  .line 43
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->init(Landroid/util/AttributeSet;)V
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
  .line 47
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, 0
  .line 155
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->inited:Z
  .line 48
    invoke-direct { p0, p2 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method static synthetic access$000(Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;Landroid/view/View;)V
  .registers 2
  .line 32
    invoke-direct { p0, p1 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->drawViewImage(Landroid/view/View;)V
    return-void
.end method

.method static synthetic access$102(Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;Z)Z
  .registers 2
  .line 32
    iput-boolean p1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->inited:Z
    return p1
.end method

.method private doScreenshotActivityAndZoom()V
  .registers 3
  .line 113
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->getContentView()Landroid/view/View;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 118
    iget-boolean v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->inited:Z
    if-nez v1, :L1
    invoke-direct { p0, v0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->drawViewImage(Landroid/view/View;)V
  :L1
  .line 119
    new-instance v1, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView$1;
    invoke-direct { v1, p0, v0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView$1;-><init>(Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;Landroid/view/View;)V
    invoke-virtual { v0, v1 }, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method private drawViewImage(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "view"
    }
  .end annotation
  .registers 7
  .line 161
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v0
    if-eqz v0, :L3
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v0
    if-nez v0, :L0
    goto :L3
  :L0
  .line 162
    invoke-virtual { p1 }, Landroid/view/View;->buildDrawingCache()V
  .line 163
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
  .line 164
    invoke-virtual { p1, v0 }, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V
    const/4 v0, 1
  .line 165
    invoke-virtual { p1, v0 }, Landroid/view/View;->setDrawingCacheEnabled(Z)V
  .line 166
    invoke-virtual { p1 }, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;
    move-result-object v1
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result v2
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result v3
    const/4 v4, 0
    invoke-static { v1, v4, v4, v2, v3 }, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
  .line 167
    invoke-virtual { p1 }, Landroid/view/View;->destroyDrawingCache()V
  .line 168
    sget-boolean v1, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->hideContentView:Z
    if-eqz v1, :L2
  .line 169
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->contentView:Ljava/lang/ref/WeakReference;
    if-eqz v1, :L1
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    if-eqz v1, :L1
  .line 170
    iget-object v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->contentView:Ljava/lang/ref/WeakReference;
    invoke-virtual { v1 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/view/View;
    invoke-virtual { v1, v4 }, Landroid/view/View;->setVisibility(I)V
  :L1
  .line 172
    check-cast p1, Landroid/view/ViewGroup;
    invoke-virtual { p1, v4 }, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object p1
    const/16 v1, 8
  .line 173
    invoke-virtual { p1, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 174
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-direct { v1, p1 }, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    iput-object v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->contentView:Ljava/lang/ref/WeakReference;
  :L2
  .line 176
    iput-boolean v0, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->isScreenshotSuccess:Z
  :L3
    return-void
.end method

.method private getContentView()Landroid/view/View;
  .registers 4
  .line 130
    invoke-static { }, Lcom/kongzue/dialogx/impl/ActivityLifecycleImpl;->getTopActivity()Landroid/app/Activity;
    move-result-object v0
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 143
    instance-of v1, v0, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
    if-eqz v1, :L2
  .line 144
    move-object v1, v0
    check-cast v1, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
    invoke-virtual { v1 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->isScreenshot()Z
    move-result v2
    if-eqz v2, :L1
  .line 145
    invoke-virtual { v0 }, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/FrameLayout;
    return-object v0
  :L1
    const/4 v0, 1
  .line 147
    invoke-virtual { v1, v0 }, Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;->setScreenshot(Z)Lcom/kongzue/dialogx/util/DialogXFloatingWindowActivity;
  .line 148
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getRootFrameLayout()Landroid/widget/FrameLayout;
    move-result-object v0
    return-object v0
  :L2
  .line 151
    invoke-static { }, Lcom/kongzue/dialogx/interfaces/BaseDialog;->getRootFrameLayout()Landroid/widget/FrameLayout;
    move-result-object v0
    return-object v0
.end method

.method private init(Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "attrs"
    }
  .end annotation
  .registers 3
    const/4 p1, 2
    const/4 v0, 0
  .line 53
    invoke-virtual { p0, p1, v0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->setLayerType(ILandroid/graphics/Paint;)V
    return-void
.end method

.method private refreshImage()V
  .registers 3
  .line 105
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->screenWidth:I
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->getMeasuredWidth()I
    move-result v1
    if-ne v0, v1, :L1
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->screenHeight:I
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->getMeasuredHeight()I
    move-result v1
    if-eq v0, v1, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 106
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->getMeasuredWidth()I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->screenWidth:I
  .line 107
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->getMeasuredHeight()I
    move-result v0
    iput v0, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->screenHeight:I
  .line 108
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->doScreenshotActivityAndZoom()V
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 3
  .line 181
    invoke-super { p0 }, Landroid/widget/ImageView;->onDetachedFromWindow()V
  .line 182
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->contentView:Ljava/lang/ref/WeakReference;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    if-eqz v0, :L0
    sget-boolean v0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->hideContentView:Z
    if-eqz v0, :L0
  .line 183
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->contentView:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/view/View;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/view/View;->setVisibility(I)V
  .line 184
    iget-object v0, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->contentView:Ljava/lang/ref/WeakReference;
    invoke-virtual { v0 }, Ljava/lang/ref/WeakReference;->clear()V
  :L0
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
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L3
  .registers 7
  .line 71
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->width:F
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->mRadius:F
    cmpl-float v0, v0, v1
    if-ltz v0, :L1
    iget v0, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->height:F
    cmpl-float v0, v0, v1
    if-lez v0, :L1
  .line 72
    iget-boolean v0, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->isScreenshotSuccess:Z
    if-eqz v0, :L0
    const/high16 v0, -256
  .line 73
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->drawColor(I)V
  :L0
  .line 75
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
  .line 76
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->mRadius:F
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 77
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->width:F
    iget v3, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->mRadius:F
    sub-float/2addr v1, v3
    invoke-virtual { v0, v1, v2 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 78
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->width:F
    iget v3, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->mRadius:F
    invoke-virtual { v0, v1, v2, v1, v3 }, Landroid/graphics/Path;->quadTo(FFFF)V
  .line 79
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->width:F
    iget v3, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->height:F
    iget v4, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->mRadius:F
    sub-float/2addr v3, v4
    invoke-virtual { v0, v1, v3 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 80
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->width:F
    iget v3, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->height:F
    iget v4, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->mRadius:F
    sub-float v4, v1, v4
    invoke-virtual { v0, v1, v3, v4, v3 }, Landroid/graphics/Path;->quadTo(FFFF)V
  .line 81
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->mRadius:F
    iget v3, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->height:F
    invoke-virtual { v0, v1, v3 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 82
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->height:F
    iget v3, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->mRadius:F
    sub-float v3, v1, v3
    invoke-virtual { v0, v2, v1, v2, v3 }, Landroid/graphics/Path;->quadTo(FFFF)V
  .line 83
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->mRadius:F
    invoke-virtual { v0, v2, v1 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 84
    iget v1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->mRadius:F
    invoke-virtual { v0, v2, v2, v1, v2 }, Landroid/graphics/Path;->quadTo(FFFF)V
  .line 86
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z
  :L1
    const/4 v0, -1
  :L2
  .line 89
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->drawColor(I)V
  .line 90
    invoke-super { p0, p1 }, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V
  :L3
    return-void
.end method

.method protected onLayout(ZIIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "changed",
      "left",
      "top",
      "right",
      "bottom"
    }
  .end annotation
  .registers 6
  .line 64
    invoke-super/range { p0 .. p5 }, Landroid/widget/ImageView;->onLayout(ZIIII)V
    move-object p1, p0
  .line 65
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->getWidth()I
    move-result p2
    int-to-float p2, p2
    iput p2, p1, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->width:F
  .line 66
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->getHeight()I
    move-result p2
    int-to-float p2, p2
    iput p2, p1, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->height:F
    return-void
.end method

.method protected onMeasure(II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "widthMeasureSpec",
      "heightMeasureSpec"
    }
  .end annotation
  .registers 3
  .line 98
    invoke-super { p0, p1, p2 }, Landroid/widget/ImageView;->onMeasure(II)V
  .line 99
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->isAttachedToWindow()Z
    move-result p1
    if-eqz p1, :L0
    iget-boolean p1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->isScreenshotSuccess:Z
    if-nez p1, :L0
    invoke-direct { p0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->refreshImage()V
  :L0
    return-void
.end method

.method public setRadius(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "mRadius"
    }
  .end annotation
  .registers 2
  .line 58
    iput p1, p0, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->mRadius:F
  .line 59
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/ActivityScreenShotImageView;->invalidate()V
    return-void
.end method
