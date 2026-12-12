.class public Lcom/google/android/material/circularreveal/CircularRevealHelper;
.super Ljava/lang/Object;
.source "CircularRevealHelper.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/circularreveal/CircularRevealHelper$Delegate;,
    Lcom/google/android/material/circularreveal/CircularRevealHelper$Strategy;
  }
.end annotation

.field public final static BITMAP_SHADER:I = 0

.field public final static CLIP_PATH:I = 1

.field private final static DEBUG:Z = false

.field public final static REVEAL_ANIMATOR:I = 2

.field public final static STRATEGY:I = 2

.field private buildingCircularRevealCache:Z

.field private debugPaint:Landroid/graphics/Paint;

.field private final delegate:Lcom/google/android/material/circularreveal/CircularRevealHelper$Delegate;

.field private hasCircularRevealCache:Z

.field private overlayDrawable:Landroid/graphics/drawable/Drawable;

.field private revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;

.field private final revealPaint:Landroid/graphics/Paint;

.field private final revealPath:Landroid/graphics/Path;

.field private final scrimPaint:Landroid/graphics/Paint;

.field private final view:Landroid/view/View;

.method public constructor <init>(Lcom/google/android/material/circularreveal/CircularRevealHelper$Delegate;)V
  .registers 4
  .line 122
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 123
    iput-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->delegate:Lcom/google/android/material/circularreveal/CircularRevealHelper$Delegate;
  .line 124
    check-cast p1, Landroid/view/View;
    iput-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->view:Landroid/view/View;
    const/4 v0, 0
  .line 125
    invoke-virtual { p1, v0 }, Landroid/view/View;->setWillNotDraw(Z)V
  .line 127
    new-instance p1, Landroid/graphics/Path;
    invoke-direct { p1 }, Landroid/graphics/Path;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealPath:Landroid/graphics/Path;
  .line 128
    new-instance p1, Landroid/graphics/Paint;
    const/4 v1, 7
    invoke-direct { p1, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealPaint:Landroid/graphics/Paint;
  .line 129
    new-instance p1, Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-direct { p1, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->scrimPaint:Landroid/graphics/Paint;
  .line 130
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setColor(I)V
    return-void
.end method

.method private drawDebugCircle(Landroid/graphics/Canvas;IF)V
  .registers 7
  .line 338
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->debugPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 339
    iget-object p2, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->debugPaint:Landroid/graphics/Paint;
    invoke-virtual { p2, p3 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
  .line 340
    iget-object p2, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    iget p2, p2, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->centerX:F
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    iget v0, v0, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->centerY:F
    iget-object v1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    iget v1, v1, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->radius:F
    const/high16 v2, 16384
    div-float/2addr p3, v2
    sub-float/2addr v1, p3
    iget-object p3, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->debugPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, p2, v0, v1, p3 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
    return-void
.end method

.method private drawDebugMode(Landroid/graphics/Canvas;)V
  .registers 6
  .line 323
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->delegate:Lcom/google/android/material/circularreveal/CircularRevealHelper$Delegate;
    invoke-interface { v0, p1 }, Lcom/google/android/material/circularreveal/CircularRevealHelper$Delegate;->actualDraw(Landroid/graphics/Canvas;)V
  .line 324
    invoke-direct { p0 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->shouldDrawScrim()Z
    move-result v0
    if-eqz v0, :L0
  .line 325
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    iget v0, v0, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->centerX:F
    iget-object v1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    iget v1, v1, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->centerY:F
    iget-object v2, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    iget v2, v2, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->radius:F
    iget-object v3, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->scrimPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V
  :L0
  .line 329
    invoke-direct { p0 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->shouldDrawCircularReveal()Z
    move-result v0
    if-eqz v0, :L1
    const/high16 v0, -256
    const/high16 v1, 16672
  .line 330
    invoke-direct { p0, p1, v0, v1 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->drawDebugCircle(Landroid/graphics/Canvas;IF)V
    const/high16 v0, -1
    const/high16 v1, 16544
  .line 331
    invoke-direct { p0, p1, v0, v1 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->drawDebugCircle(Landroid/graphics/Canvas;IF)V
  :L1
  .line 334
    invoke-direct { p0, p1 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->drawOverlayDrawable(Landroid/graphics/Canvas;)V
    return-void
.end method

.method private drawOverlayDrawable(Landroid/graphics/Canvas;)V
  .registers 6
  .line 290
    invoke-direct { p0 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->shouldDrawOverlayDrawable()Z
    move-result v0
    if-eqz v0, :L0
  .line 291
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->overlayDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
  .line 292
    iget-object v1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    iget v1, v1, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->centerX:F
    invoke-virtual { v0 }, Landroid/graphics/Rect;->width()I
    move-result v2
    int-to-float v2, v2
    const/high16 v3, 16384
    div-float/2addr v2, v3
    sub-float/2addr v1, v2
  .line 293
    iget-object v2, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    iget v2, v2, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->centerY:F
    invoke-virtual { v0 }, Landroid/graphics/Rect;->height()I
    move-result v0
    int-to-float v0, v0
    div-float/2addr v0, v3
    sub-float/2addr v2, v0
  .line 295
    invoke-virtual { p1, v1, v2 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 296
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->overlayDrawable:Landroid/graphics/drawable/Drawable;
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V
    neg-float v0, v1
    neg-float v1, v2
  .line 297
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->translate(FF)V
  :L0
    return-void
.end method

.method private getDistanceToFurthestCorner(Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;)F
  .registers 8
  .line 240
    iget v0, p1, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->centerX:F
    iget v1, p1, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->centerY:F
    iget-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->view:Landroid/view/View;
  .line 241
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p1
    int-to-float v4, p1
    iget-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->view:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result p1
    int-to-float v5, p1
    const/4 v2, 0
    const/4 v3, 0
  .line 240
    invoke-static/range { v0 .. v5 }, Lcom/google/android/material/math/MathUtils;->distanceToFurthestCorner(FFFFFF)F
    move-result p1
    return p1
.end method

.method private invalidateRevealInfo()V
  .registers 2
  .line 236
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->invalidate()V
    return-void
.end method

.method private shouldDrawCircularReveal()Z
  .registers 3
  .line 306
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    const/4 v1, 1
    if-eqz v0, :L1
    invoke-virtual { v0 }, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->isInvalid()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    move v0, v1
  :L2
    xor-int/2addr v0, v1
    return v0
.end method

.method private shouldDrawOverlayDrawable()Z
  .registers 2
  .line 319
    iget-boolean v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->buildingCircularRevealCache:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->overlayDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method private shouldDrawScrim()Z
  .registers 2
  .line 315
    iget-boolean v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->buildingCircularRevealCache:Z
    if-nez v0, :L0
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->scrimPaint:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Landroid/graphics/Paint;->getColor()I
    move-result v0
    invoke-static { v0 }, Landroid/graphics/Color;->alpha(I)I
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public buildCircularRevealCache()V
  .registers 1
    return-void
.end method

.method public destroyCircularRevealCache()V
  .registers 1
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 15
  .line 250
    invoke-direct { p0 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->shouldDrawCircularReveal()Z
    move-result v0
    if-eqz v0, :L1
  .line 253
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->delegate:Lcom/google/android/material/circularreveal/CircularRevealHelper$Delegate;
    invoke-interface { v0, p1 }, Lcom/google/android/material/circularreveal/CircularRevealHelper$Delegate;->actualDraw(Landroid/graphics/Canvas;)V
  .line 254
    invoke-direct { p0 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->shouldDrawScrim()Z
    move-result v0
    if-eqz v0, :L0
  .line 255
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v0
    int-to-float v4, v0
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->view:Landroid/view/View;
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
    int-to-float v5, v0
    iget-object v6, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->scrimPaint:Landroid/graphics/Paint;
    const/4 v2, 0
    const/4 v3, 0
    move-object v1, p1
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
    goto :L2
  :L0
    move-object v1, p1
    goto :L2
  :L1
    move-object v1, p1
  .line 280
    iget-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->delegate:Lcom/google/android/material/circularreveal/CircularRevealHelper$Delegate;
    invoke-interface { p1, v1 }, Lcom/google/android/material/circularreveal/CircularRevealHelper$Delegate;->actualDraw(Landroid/graphics/Canvas;)V
  .line 281
    invoke-direct { p0 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->shouldDrawScrim()Z
    move-result p1
    if-eqz p1, :L2
  .line 282
    iget-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->view:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p1
    int-to-float v10, p1
    iget-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->view:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result p1
    int-to-float v11, p1
    iget-object v12, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->scrimPaint:Landroid/graphics/Paint;
    const/4 v8, 0
    const/4 v9, 0
    move-object v7, v1
    invoke-virtual/range { v7 .. v12 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  :L2
  .line 286
    invoke-direct { p0, v1 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->drawOverlayDrawable(Landroid/graphics/Canvas;)V
    return-void
.end method

.method public getCircularRevealOverlayDrawable()Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 219
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->overlayDrawable:Landroid/graphics/drawable/Drawable;
    return-object v0
.end method

.method public getCircularRevealScrimColor()I
  .registers 2
  .line 214
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->scrimPaint:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Landroid/graphics/Paint;->getColor()I
    move-result v0
    return v0
.end method

.method public getRevealInfo()Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
  .registers 3
  .line 196
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
  .line 200
    new-instance v0, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    iget-object v1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    invoke-direct { v0, v1 }, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;-><init>(Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;)V
  .line 201
    invoke-virtual { v0 }, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->isInvalid()Z
    move-result v1
    if-eqz v1, :L1
  .line 202
    invoke-direct { p0, v0 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->getDistanceToFurthestCorner(Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;)F
    move-result v1
    iput v1, v0, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->radius:F
  :L1
    return-object v0
.end method

.method public isOpaque()Z
  .registers 2
  .line 302
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->delegate:Lcom/google/android/material/circularreveal/CircularRevealHelper$Delegate;
    invoke-interface { v0 }, Lcom/google/android/material/circularreveal/CircularRevealHelper$Delegate;->actualIsOpaque()Z
    move-result v0
    if-eqz v0, :L0
    invoke-direct { p0 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->shouldDrawCircularReveal()Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public setCircularRevealOverlayDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 223
    iput-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->overlayDrawable:Landroid/graphics/drawable/Drawable;
  .line 224
    iget-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->view:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->invalidate()V
    return-void
.end method

.method public setCircularRevealScrimColor(I)V
  .registers 3
  .line 208
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->scrimPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 209
    iget-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->view:Landroid/view/View;
    invoke-virtual { p1 }, Landroid/view/View;->invalidate()V
    return-void
.end method

.method public setRevealInfo(Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;)V
  .registers 4
    if-nez p1, :L0
    const/4 p1, 0
  .line 176
    iput-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    goto :L3
  :L0
  .line 178
    iget-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    if-nez v0, :L1
  .line 179
    new-instance v0, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    invoke-direct { v0, p1 }, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;-><init>(Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;)V
    iput-object v0, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    goto :L2
  :L1
  .line 181
    invoke-virtual { v0, p1 }, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->set(Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;)V
  :L2
  .line 185
    iget v0, p1, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->radius:F
  .line 186
    invoke-direct { p0, p1 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->getDistanceToFurthestCorner(Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;)F
    move-result p1
    const v1, 953267991
  .line 185
    invoke-static { v0, p1, v1 }, Lcom/google/android/material/math/MathUtils;->geq(FFF)Z
    move-result p1
    if-eqz p1, :L3
  .line 187
    iget-object p1, p0, Lcom/google/android/material/circularreveal/CircularRevealHelper;->revealInfo:Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;
    const v0, 2139095039
    iput v0, p1, Lcom/google/android/material/circularreveal/CircularRevealWidget$RevealInfo;->radius:F
  :L3
  .line 191
    invoke-direct { p0 }, Lcom/google/android/material/circularreveal/CircularRevealHelper;->invalidateRevealInfo()V
    return-void
.end method
