.class public final Lcom/ltwoo/estep/view/BalanceRingView;
.super Landroid/view/View;
.source "BalanceRingView.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000<\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B'\u0008\u0007\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\u0016\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u000b2\u0006\u0010\u0015\u001a\u00020\u000bJ\u0010\u0010\u0016\u001a\u00020\u00132\u0006\u0010\u0017\u001a\u00020\u0018H\u0014R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u000eX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
  }
  d2 = {
    "Lcom/ltwoo/estep/view/BalanceRingView;",
    "Landroid/view/View;",
    "context",
    "Landroid/content/Context;",
    "attrs",
    "Landroid/util/AttributeSet;",
    "defStyleAttr",
    "",
    "<init>",
    "(Landroid/content/Context;Landroid/util/AttributeSet;I)V",
    "leftRatio",
    "",
    "rightRatio",
    "trackPaint",
    "Landroid/graphics/Paint;",
    "leftPaint",
    "rightPaint",
    "dividerPaint",
    "setRatios",
    "",
    "left",
    "right",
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

.field private final dividerPaint:Landroid/graphics/Paint;

.field private final leftPaint:Landroid/graphics/Paint;

.field private leftRatio:F

.field private final rightPaint:Landroid/graphics/Paint;

.field private rightRatio:F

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
    invoke-direct/range { v1 .. v6 }, Lcom/ltwoo/estep/view/BalanceRingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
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
    invoke-direct/range { v1 .. v6 }, Lcom/ltwoo/estep/view/BalanceRingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 11
    const-string v0, "context"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 16
    invoke-direct { p0, p1, p2, p3 }, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/high16 p3, 16968
  .line 20
    iput p3, p0, Lcom/ltwoo/estep/view/BalanceRingView;->leftRatio:F
  .line 21
    iput p3, p0, Lcom/ltwoo/estep/view/BalanceRingView;->rightRatio:F
  .line 23
    new-instance p3, Landroid/graphics/Paint;
    const/4 v0, 1
    invoke-direct { p3, v0 }, Landroid/graphics/Paint;-><init>(I)V
  .line 24
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { p3, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const v1, -12961222
  .line 25
    invoke-virtual { p3, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 23
    iput-object p3, p0, Lcom/ltwoo/estep/view/BalanceRingView;->trackPaint:Landroid/graphics/Paint;
  .line 27
    new-instance p3, Landroid/graphics/Paint;
    invoke-direct { p3, v0 }, Landroid/graphics/Paint;-><init>(I)V
  .line 28
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { p3, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const v1, -7373825
  .line 29
    invoke-virtual { p3, v1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 30
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { p3, v1 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 27
    iput-object p3, p0, Lcom/ltwoo/estep/view/BalanceRingView;->leftPaint:Landroid/graphics/Paint;
  .line 32
    new-instance v1, Landroid/graphics/Paint;
    invoke-direct { v1, v0 }, Landroid/graphics/Paint;-><init>(I)V
  .line 33
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const v2, -11542328
  .line 34
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 35
    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;
    invoke-virtual { v1, v2 }, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
  .line 32
    iput-object v1, p0, Lcom/ltwoo/estep/view/BalanceRingView;->rightPaint:Landroid/graphics/Paint;
  .line 37
    new-instance v2, Landroid/graphics/Paint;
    invoke-direct { v2, v0 }, Landroid/graphics/Paint;-><init>(I)V
  .line 38
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/4 v3, -1
  .line 39
    invoke-virtual { v2, v3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 40
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/BalanceRingView;->getResources()Landroid/content/res/Resources;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v3
    iget v3, v3, Landroid/util/DisplayMetrics;->density:F
    const/high16 v4, 16320
    mul-float/2addr v4, v3
  .line 41
    invoke-virtual { v2, v4 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 42
    new-instance v4, Landroid/graphics/DashPathEffect;
    const/high16 v5, 16576
    mul-float/2addr v3, v5
    const/4 v5, 2
    new-array v5, v5, [F
    const/4 v6, 0
    aput v3, v5, v6
    aput v3, v5, v0
    const/4 v0, 0
    invoke-direct { v4, v5, v0 }, Landroid/graphics/DashPathEffect;-><init>([FF)V
    check-cast v4, Landroid/graphics/PathEffect;
    invoke-virtual { v2, v4 }, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;
  .line 37
    iput-object v2, p0, Lcom/ltwoo/estep/view/BalanceRingView;->dividerPaint:Landroid/graphics/Paint;
  .line 46
    sget-object v0, Lcom/ltwoo/estep/R$styleable;->BalanceRingView:[I
    invoke-virtual { p1, p2, v0 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
    const-string p2, "obtainStyledAttributes(...)"
    invoke-static { p1, p2 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 47
    sget p2, Lcom/ltwoo/estep/R$styleable;->BalanceRingView_leftColor:I
    invoke-virtual { p3 }, Landroid/graphics/Paint;->getColor()I
    move-result v0
    invoke-virtual { p1, p2, v0 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    invoke-virtual { p3, p2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 48
    sget p2, Lcom/ltwoo/estep/R$styleable;->BalanceRingView_rightColor:I
    invoke-virtual { v1 }, Landroid/graphics/Paint;->getColor()I
    move-result p3
    invoke-virtual { p1, p2, p3 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    invoke-virtual { v1, p2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 49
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
  .line 16
    invoke-direct { p0, p1, p2, p3 }, Lcom/ltwoo/estep/view/BalanceRingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
  .registers 14
    const-string v0, "canvas"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 63
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/BalanceRingView;->getWidth()I
    move-result v0
    int-to-float v0, v0
    const v2, 1035489772
    mul-float/2addr v0, v2
  .line 64
    iget-object v2, p0, Lcom/ltwoo/estep/view/BalanceRingView;->trackPaint:Landroid/graphics/Paint;
    invoke-virtual { v2, v0 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 65
    iget-object v2, p0, Lcom/ltwoo/estep/view/BalanceRingView;->leftPaint:Landroid/graphics/Paint;
    invoke-virtual { v2, v0 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 66
    iget-object v2, p0, Lcom/ltwoo/estep/view/BalanceRingView;->rightPaint:Landroid/graphics/Paint;
    invoke-virtual { v2, v0 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    const/high16 v10, 16384
    div-float v2, v0, v10
  .line 70
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/BalanceRingView;->getWidth()I
    move-result v3
    int-to-float v3, v3
    sub-float v4, v3, v2
  .line 71
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/BalanceRingView;->getHeight()I
    move-result v3
    int-to-float v3, v3
    sub-float v5, v3, v2
    const/4 v8, 0
  .line 73
    iget-object v9, p0, Lcom/ltwoo/estep/view/BalanceRingView;->trackPaint:Landroid/graphics/Paint;
    const/4 v6, 0
    const/high16 v7, 17332
    move v3, v2
    move-object v1, p1
    invoke-virtual/range { v1 .. v9 }, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V
    const/high16 v1, -15436
  .line 77
    iget v3, p0, Lcom/ltwoo/estep/view/BalanceRingView;->leftRatio:F
    mul-float/2addr v3, v1
    const/high16 v11, 17096
    div-float v7, v3, v11
    iget-object v9, p0, Lcom/ltwoo/estep/view/BalanceRingView;->leftPaint:Landroid/graphics/Paint;
    const/high16 v6, -15692
    move v3, v2
    move-object v1, p1
  .line 75
    invoke-virtual/range { v1 .. v9 }, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V
    const/high16 v1, 17332
  .line 82
    iget v3, p0, Lcom/ltwoo/estep/view/BalanceRingView;->rightRatio:F
    mul-float/2addr v3, v1
    div-float v7, v3, v11
    iget-object v9, p0, Lcom/ltwoo/estep/view/BalanceRingView;->rightPaint:Landroid/graphics/Paint;
    move v3, v2
    move-object v1, p1
  .line 80
    invoke-virtual/range { v1 .. v9 }, Landroid/graphics/Canvas;->drawArc(FFFFFFZLandroid/graphics/Paint;)V
  .line 85
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/BalanceRingView;->getWidth()I
    move-result v1
    int-to-float v1, v1
    div-float/2addr v1, v10
    const v3, 1053609165
    mul-float/2addr v0, v3
    add-float v3, v2, v0
  .line 88
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/BalanceRingView;->getHeight()I
    move-result v4
    int-to-float v4, v4
    sub-float/2addr v4, v2
    sub-float v5, v4, v0
  .line 89
    iget-object v6, p0, Lcom/ltwoo/estep/view/BalanceRingView;->dividerPaint:Landroid/graphics/Paint;
    move v4, v1
    move v2, v1
    move-object v1, p1
  .line 86
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V
    return-void
.end method

.method public final setRatios(FF)V
  .registers 5
    const/4 v0, 0
    const/high16 v1, 17096
  .line 57
    invoke-static { p1, v0, v1 }, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F
    move-result p1
    iput p1, p0, Lcom/ltwoo/estep/view/BalanceRingView;->leftRatio:F
  .line 58
    invoke-static { p2, v0, v1 }, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F
    move-result p1
    iput p1, p0, Lcom/ltwoo/estep/view/BalanceRingView;->rightRatio:F
  .line 59
    invoke-virtual { p0 }, Lcom/ltwoo/estep/view/BalanceRingView;->invalidate()V
    return-void
.end method
