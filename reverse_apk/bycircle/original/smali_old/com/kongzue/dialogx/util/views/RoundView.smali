.class public Lcom/kongzue/dialogx/util/views/RoundView;
.super Landroid/widget/RelativeLayout;
.source "RoundView.java"

.field private mBoundPath:Landroid/graphics/Path;

.field private mRadius:F

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 17
    invoke-direct { p0, p1, v0 }, Lcom/kongzue/dialogx/util/views/RoundView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
    const/4 v0, 0
  .line 21
    invoke-direct { p0, p1, p2, v0 }, Lcom/kongzue/dialogx/util/views/RoundView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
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
  .line 25
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 p1, 0
  .line 13
    iput p1, p0, Lcom/kongzue/dialogx/util/views/RoundView;->mRadius:F
    const/4 p1, 0
  .line 14
    iput-object p1, p0, Lcom/kongzue/dialogx/util/views/RoundView;->mBoundPath:Landroid/graphics/Path;
    const/4 p1, 0
  .line 26
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/util/views/RoundView;->setWillNotDraw(Z)V
    const/high16 p1, 16968
  .line 27
    iput p1, p0, Lcom/kongzue/dialogx/util/views/RoundView;->mRadius:F
    return-void
.end method

.method private caculateRoundRectPath(Landroid/graphics/Rect;)Landroid/graphics/Path;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "r"
    }
  .end annotation
  .registers 9
  .line 50
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
  .line 51
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/RoundView;->getRadius()F
    move-result v1
  .line 53
    new-instance v2, Landroid/graphics/RectF;
    iget v3, p1, Landroid/graphics/Rect;->left:I
    int-to-float v3, v3
    const/4 v4, 0
    add-float/2addr v3, v4
    iget v5, p1, Landroid/graphics/Rect;->top:I
    int-to-float v5, v5
    add-float/2addr v5, v4
    iget v6, p1, Landroid/graphics/Rect;->right:I
    int-to-float v6, v6
    sub-float/2addr v6, v4
    iget p1, p1, Landroid/graphics/Rect;->bottom:I
    int-to-float p1, p1
    sub-float/2addr p1, v4
    invoke-direct { v2, v3, v5, v6, p1 }, Landroid/graphics/RectF;-><init>(FFFF)V
    sget-object p1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;
    invoke-virtual { v0, v2, v1, v1, p1 }, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V
    return-object v0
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
  .registers 3
  .line 42
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
  .line 43
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/util/views/RoundView;->getLocalVisibleRect(Landroid/graphics/Rect;)Z
  .line 44
    invoke-direct { p0, v0 }, Lcom/kongzue/dialogx/util/views/RoundView;->caculateRoundRectPath(Landroid/graphics/Rect;)Landroid/graphics/Path;
    move-result-object v0
    iput-object v0, p0, Lcom/kongzue/dialogx/util/views/RoundView;->mBoundPath:Landroid/graphics/Path;
  .line 45
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z
  .line 46
    invoke-super { p0, p1 }, Landroid/widget/RelativeLayout;->draw(Landroid/graphics/Canvas;)V
    return-void
.end method

.method public getRadius()F
  .registers 2
  .line 38
    iget v0, p0, Lcom/kongzue/dialogx/util/views/RoundView;->mRadius:F
    return v0
.end method

.method public setRadius(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radius"
    }
  .end annotation
  .registers 3
  .line 31
    iget v0, p0, Lcom/kongzue/dialogx/util/views/RoundView;->mRadius:F
    cmpl-float v0, v0, p1
    if-nez v0, :L0
    return-void
  :L0
  .line 33
    iput p1, p0, Lcom/kongzue/dialogx/util/views/RoundView;->mRadius:F
  .line 34
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/util/views/RoundView;->postInvalidate()V
    return-void
.end method
