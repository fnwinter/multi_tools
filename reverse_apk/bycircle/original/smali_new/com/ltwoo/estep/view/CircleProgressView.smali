.class public final Lcom/ltwoo/estep/view/CircleProgressView;
.super Landroid/view/View;
.source "CircleProgressView.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000:\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B'\u0008\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0007J\u000e\u0010\u0012\u001a\u00020\u00102\u0006\u0010\u0013\u001a\u00020\u000bJ\u0010\u0010\u0014\u001a\u00020\u00102\u0006\u0010\u0015\u001a\u00020\u0016H\u0014R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0017"
  }
  d2 = {
    "Lcom/ltwoo/estep/view/CircleProgressView;",
    "Landroid/view/View;",
    "context",
    "Landroid/content/Context;",
    "attrs",
    "Landroid/util/AttributeSet;",
    "defStyleAttr",
    "",
    "<init>",
    "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
    "progress",
    "",
    "trackPaint",
    "Landroid/graphics/Paint;",
    "progressPaint",
    "setRingColor",
    "",
    "color",
    "setProgress",
    "p",
    "onDraw",
    "canvas",
    "Landroid/graphics/Canvas;",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field private progress:F

.field private final progressPaint:Landroid/graphics/Paint;

.field private final trackPaint:Landroid/graphics/Paint;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 9
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v5, 6
    const/4 v6, 0
    const/4 v3, 0
    const/4 v4, 0
    move-object v1, p0
    move-object v2, p1
    invoke-direct/range { v1 .. v6 }, Lcom/ltwoo/estep/view/CircleProgressView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 10
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v5, 4
    const/4 v6, 0
    const/4 v4, 0
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    invoke-direct/range { v1 .. v6 }, Lcom/ltwoo/estep/view/CircleProgressView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 6
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 13
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 19
    new-instance p3, Landroid/graphics/Paint;
    const/4 v0, 1
    invoke-direct { p3, v0 }, Landroid/graphics/Paint;-><init>(I)V
  .line 20
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { p3, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const v1, -12961222
  .line 21
    invoke-virtual { p3, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 19
    iput-object p3, p0, Lcom/ltwoo/estep/view/CircleProgressView;->trackPaint:Landroid/graphics/Paint;
  .line 23
    new-instance p3, Landroid/graphics/Paint;
    invoke-direct { p3, v0 }, Landroid/graphics/Paint;-><init>(I)V
  .line 24
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { p3, v0 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const v0, -7373825
  .line 25
    invoke-virtual { p3, v0 }, Landroid/graphics/Paint;->setColor(I)V
  .line 26
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { p3, v0 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 23
    iput-object p3, p0, Lcom/ltwoo/estep/view/CircleProgressView;->progressPaint:Landroid/graphics/Paint;
  .line 30
    sget-object v0, Lcom/ltwoo/estep/R$styleable;->CircleProgressView:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
    const-string p2, "obtainStyledAttributes(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 31
    sget p2, Lcom/ltwoo/estep/R$styleable;->CircleProgressView_ringColor:I
    invoke-virtual { p3 }, Landroid/graphics/Paint;->getColor()I
    move-result v0
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    invoke-virtual { p3, p2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 32
    sget p2, Lcom/ltwoo/estep/R$styleable;->CircleProgressView_ringProgress:I
    const/4 p3, 0
    invoke-virtual { p1, p2, p3 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p2
    const/high16 v0, 17096
    invoke-static { p2, p3, v0 }, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F
    move-result p2
    iput p2, p0, Lcom/ltwoo/estep/view/CircleProgressView;->progress:F
  .line 33
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 6
    and-int/lit8 p5, p4, 2
    if-eqz p5, :L0
    const/4 p2, 0
  :L0
    and-int/lit8 p4, p4, 4
    if-eqz p4, :L1
    const/4 p3, 0
  :L1
  .line 13
    invoke-direct { p0, p1, p2, p3 }, Lcom/ltwoo/estep/view/CircleProgressView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 13
    const-string v0, "canvas"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 50
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/CircleProgressView;->getWidth()I
    move-result v0
    int-to-float v0, v0
    const v1, 1039516303
    mul-float/2addr v0, v1
  .line 51
    iget-object v1, p0, Lcom/ltwoo/estep/view/CircleProgressView;->trackPaint:Landroid/graphics/Paint;
    invoke-virtual { v1, v0 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 52
    iget-object v1, p0, Lcom/ltwoo/estep/view/CircleProgressView;->progressPaint:Landroid/graphics/Paint;
    invoke-virtual { v1, v0 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    const/high16 v1, 16384
    div-float v3, v0, v1
  .line 55
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/CircleProgressView;->getWidth()I
    move-result v0
    int-to-float v0, v0
    sub-float v5, v0, v3
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/CircleProgressView;->getHeight()I
    move-result v0
    int-to-float v0, v0
    sub-float v6, v0, v3
    const/4 v9, 0
    iget-object v10, p0, Lcom/ltwoo/estep/view/CircleProgressView;->trackPaint:Landroid/graphics/Paint;
    const/4 v7, 0
    const/high16 v8, 17332
    move v4, v3
    move-object v2, p1
    invoke-virtual/range { v2 .. v10 }, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V
  .line 56
    iget p1, p0, Lcom/ltwoo/estep/view/CircleProgressView;->progress:F
    const/4 v0, 0
    cmpl-float p1, p1, v0
    if-lez p1, :L0
  .line 58
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/CircleProgressView;->getWidth()I
    move-result p1
    int-to-float p1, p1
    sub-float v5, p1, v3
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/CircleProgressView;->getHeight()I
    move-result p1
    int-to-float p1, p1
    sub-float v6, p1, v3
    const/high16 p1, 17332
  .line 59
    iget v0, p0, Lcom/ltwoo/estep/view/CircleProgressView;->progress:F
    mul-float/2addr v0, p1
    const/high16 p1, 17096
    div-float v8, v0, p1
    const/4 v9, 0
    iget-object v10, p0, Lcom/ltwoo/estep/view/CircleProgressView;->progressPaint:Landroid/graphics/Paint;
    const/high16 v7, -15692
    move v4, v3
  .line 57
    invoke-virtual/range { v2 .. v10 }, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V
  :L0
    return-void
.end method

.method public final setProgress(F)V
  .registers 4
    const/4 v0, 0
    const/high16 v1, 17096
  .line 45
    invoke-static { p1, v0, v1 }, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F
    move-result p1
    iput p1, p0, Lcom/ltwoo/estep/view/CircleProgressView;->progress:F
  .line 46
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/CircleProgressView;->invalidate()V
    return-void
.end method

.method public final setRingColor(I)V
  .registers 3
  .line 37
    iget-object v0, p0, Lcom/ltwoo/estep/view/CircleProgressView;->progressPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 38
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/CircleProgressView;->invalidate()V
    return-void
.end method
