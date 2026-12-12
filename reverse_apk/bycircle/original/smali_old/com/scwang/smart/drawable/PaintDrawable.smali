.class public abstract Lcom/scwang/smart/drawable/PaintDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "PaintDrawable.java"

.field protected mPaint:Landroid/graphics/Paint;

.method protected constructor <init>()V
  .registers 3
  .line 16
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 14
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/scwang/smart/drawable/PaintDrawable;->mPaint:Landroid/graphics/Paint;
  .line 17
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 18
    iget-object v0, p0, Lcom/scwang/smart/drawable/PaintDrawable;->mPaint:Landroid/graphics/Paint;
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 19
    iget-object v0, p0, Lcom/scwang/smart/drawable/PaintDrawable;->mPaint:Landroid/graphics/Paint;
    const v1, -5592406
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setColor(I)V
    return-void
.end method

.method public getOpacity()I
  .registers 2
    const/4 v0, -3
    return v0
.end method

.method public setAlpha(I)V
  .registers 3
  .line 28
    iget-object v0, p0, Lcom/scwang/smart/drawable/PaintDrawable;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setAlpha(I)V
    return-void
.end method

.method public setColor(I)V
  .registers 3
  .line 23
    iget-object v0, p0, Lcom/scwang/smart/drawable/PaintDrawable;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 3
  .line 33
    iget-object v0, p0, Lcom/scwang/smart/drawable/PaintDrawable;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;
    return-void
.end method
