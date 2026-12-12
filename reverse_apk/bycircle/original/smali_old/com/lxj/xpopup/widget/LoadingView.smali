.class public Lcom/lxj/xpopup/widget/LoadingView;
.super Landroid/view/View;
.source "LoadingView.java"

.field private argbEvaluator:Landroid/animation/ArgbEvaluator;

.field avgAngle:F

.field centerX:F

.field centerY:F

.field private endColor:I

.field endX:F

.field private increaseTask:Ljava/lang/Runnable;

.field lineCount:I

.field private paint:Landroid/graphics/Paint;

.field private radius:F

.field private radiusOffset:F

.field private startColor:I

.field startX:F

.field private stokeWidth:F

.field time:I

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
  .line 31
    invoke-direct { p0, p1, v0 }, Lcom/lxj/xpopup/widget/LoadingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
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
  .line 35
    invoke-direct { p0, p1, p2, v0 }, Lcom/lxj/xpopup/widget/LoadingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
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
  .line 39
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/high16 p2, 16384
  .line 21
    iput p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->stokeWidth:F
  .line 22
    new-instance p2, Landroid/animation/ArgbEvaluator;
    invoke-direct { p2 }, Landroid/animation/ArgbEvaluator;-><init>()V
    iput-object p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->argbEvaluator:Landroid/animation/ArgbEvaluator;
  .line 23
    const-string p2, "#EEEEEE"
    invoke-static { p2 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result p2
    iput p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->startColor:I
  .line 24
    const-string p2, "#111111"
    invoke-static { p2 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result p2
    iput p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->endColor:I
    const/16 p2, 10
  .line 25
    iput p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->lineCount:I
    const/high16 p3, 17332
    int-to-float p2, p2
    div-float/2addr p3, p2
  .line 26
    iput p3, p0, Lcom/lxj/xpopup/widget/LoadingView;->avgAngle:F
    const/4 p2, 0
  .line 27
    iput p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->time:I
  .line 88
    new-instance p2, Lcom/lxj/xpopup/widget/LoadingView$1;
    invoke-direct { p2, p0 }, Lcom/lxj/xpopup/widget/LoadingView$1;-><init>(Lcom/lxj/xpopup/widget/LoadingView;)V
    iput-object p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->increaseTask:Ljava/lang/Runnable;
  .line 40
    new-instance p2, Landroid/graphics/Paint;
    const/4 p3, 1
    invoke-direct { p2, p3 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;
  .line 41
    iget p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->stokeWidth:F
    invoke-static { p1, p2 }, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I
    move-result p1
    int-to-float p1, p1
    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->stokeWidth:F
  .line 42
    iget-object p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p2, p1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/widget/LoadingView;)Ljava/lang/Runnable;
  .registers 1
  .line 16
    iget-object p0, p0, Lcom/lxj/xpopup/widget/LoadingView;->increaseTask:Ljava/lang/Runnable;
    return-object p0
.end method

.method protected onAttachedToWindow()V
  .registers 1
  .line 99
    invoke-super { p0 }, Landroid/view/View;->onAttachedToWindow()V
  .line 100
    invoke-virtual { p0 }, Lcom/lxj/xpopup/widget/LoadingView;->start()V
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 2
  .line 105
    invoke-super { p0 }, Landroid/view/View;->onDetachedFromWindow()V
  .line 106
    iget-object v0, p0, Lcom/lxj/xpopup/widget/LoadingView;->increaseTask:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/widget/LoadingView;->removeCallbacks(Ljava/lang/Runnable;)Z
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "canvas"
    }
  .end annotation
  .registers 11
  .line 64
    invoke-super { p0, p1 }, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V
  .line 69
    iget v0, p0, Lcom/lxj/xpopup/widget/LoadingView;->lineCount:I
    add-int/lit8 v0, v0, -1
  :L0
    if-ltz v0, :L1
  .line 70
    iget v1, p0, Lcom/lxj/xpopup/widget/LoadingView;->time:I
    add-int/2addr v1, v0
    invoke-static { v1 }, Ljava/lang/Math;->abs(I)I
    move-result v1
    iget v2, p0, Lcom/lxj/xpopup/widget/LoadingView;->lineCount:I
    rem-int/2addr v1, v2
    add-int/lit8 v1, v1, 1
    int-to-float v1, v1
    const/high16 v3, 16256
    mul-float/2addr v1, v3
    int-to-float v2, v2
    div-float/2addr v1, v2
  .line 72
    iget-object v2, p0, Lcom/lxj/xpopup/widget/LoadingView;->argbEvaluator:Landroid/animation/ArgbEvaluator;
    iget v3, p0, Lcom/lxj/xpopup/widget/LoadingView;->startColor:I
    invoke-static { v3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    iget v4, p0, Lcom/lxj/xpopup/widget/LoadingView;->endColor:I
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-virtual { v2, v1, v3, v4 }, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Integer;
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
  .line 73
    iget-object v2, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;
    invoke-virtual { v2, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 75
    iget v4, p0, Lcom/lxj/xpopup/widget/LoadingView;->startX:F
    iget v7, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerY:F
    iget v6, p0, Lcom/lxj/xpopup/widget/LoadingView;->endX:F
    iget-object v8, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;
    move-object v3, p1
    move v5, v7
    invoke-virtual/range { v3 .. v8 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
  .line 77
    iget v1, p0, Lcom/lxj/xpopup/widget/LoadingView;->startX:F
    iget v2, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerY:F
    iget v3, p0, Lcom/lxj/xpopup/widget/LoadingView;->stokeWidth:F
    const/high16 v4, 16384
    div-float/2addr v3, v4
    iget-object v5, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v1, v2, v3, v5 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 78
    iget v1, p0, Lcom/lxj/xpopup/widget/LoadingView;->endX:F
    iget v2, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerY:F
    iget v3, p0, Lcom/lxj/xpopup/widget/LoadingView;->stokeWidth:F
    div-float/2addr v3, v4
    iget-object v4, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p1, v1, v2, v3, v4 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  .line 79
    iget v1, p0, Lcom/lxj/xpopup/widget/LoadingView;->avgAngle:F
    iget v2, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerX:F
    iget v3, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerY:F
    invoke-virtual { p1, v1, v2, v3 }, Landroid/graphics/Canvas;->rotate(FFF)V
    add-int/lit8 v0, v0, -1
    goto :L0
  :L1
    return-void
.end method

.method protected onSizeChanged(IIII)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "w",
      "h",
      "oldw",
      "oldh"
    }
  .end annotation
  .registers 5
  .line 48
    invoke-super { p0, p1, p2, p3, p4 }, Landroid/view/View;->onSizeChanged(IIII)V
  .line 49
    invoke-virtual { p0 }, Lcom/lxj/xpopup/widget/LoadingView;->getMeasuredWidth()I
    move-result p1
    int-to-float p1, p1
    const/high16 p2, 16384
    div-float/2addr p1, p2
    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->radius:F
    const/high16 p3, 16416
    div-float/2addr p1, p3
  .line 50
    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->radiusOffset:F
  .line 52
    invoke-virtual { p0 }, Lcom/lxj/xpopup/widget/LoadingView;->getMeasuredWidth()I
    move-result p1
    int-to-float p1, p1
    div-float/2addr p1, p2
    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerX:F
  .line 53
    invoke-virtual { p0 }, Lcom/lxj/xpopup/widget/LoadingView;->getMeasuredHeight()I
    move-result p1
    int-to-float p1, p1
    div-float/2addr p1, p2
    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerY:F
  .line 55
    invoke-virtual { p0 }, Lcom/lxj/xpopup/widget/LoadingView;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-static { p1, p2 }, Lcom/lxj/xpopup/util/XPopupUtils;->dp2px(Landroid/content/Context;F)I
    move-result p1
    int-to-float p1, p1
    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->stokeWidth:F
  .line 57
    iget-object p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->paint:Landroid/graphics/Paint;
    invoke-virtual { p2, p1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 58
    iget p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->centerX:F
    iget p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->radiusOffset:F
    add-float/2addr p1, p2
    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->startX:F
  .line 59
    iget p2, p0, Lcom/lxj/xpopup/widget/LoadingView;->radius:F
    const/high16 p3, 16448
    div-float/2addr p2, p3
    add-float/2addr p1, p2
    iput p1, p0, Lcom/lxj/xpopup/widget/LoadingView;->endX:F
    return-void
.end method

.method public start()V
  .registers 4
  .line 84
    iget-object v0, p0, Lcom/lxj/xpopup/widget/LoadingView;->increaseTask:Ljava/lang/Runnable;
    invoke-virtual { p0, v0 }, Lcom/lxj/xpopup/widget/LoadingView;->removeCallbacks(Ljava/lang/Runnable;)Z
  .line 85
    iget-object v0, p0, Lcom/lxj/xpopup/widget/LoadingView;->increaseTask:Ljava/lang/Runnable;
    const-wide/16 v1, 80
    invoke-virtual { p0, v0, v1, v2 }, Lcom/lxj/xpopup/widget/LoadingView;->postDelayed(Ljava/lang/Runnable;J)Z
    return-void
.end method
