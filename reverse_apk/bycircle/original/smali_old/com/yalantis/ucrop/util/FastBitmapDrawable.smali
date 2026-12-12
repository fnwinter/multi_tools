.class public Lcom/yalantis/ucrop/util/FastBitmapDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "FastBitmapDrawable.java"

.field private mAlpha:I

.field private mBitmap:Landroid/graphics/Bitmap;

.field private mHeight:I

.field private final mPaint:Landroid/graphics/Paint;

.field private mWidth:I

.method public constructor <init>(Landroid/graphics/Bitmap;)V
  .registers 4
  .line 33
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 27
    new-instance v0, Landroid/graphics/Paint;
    const/4 v1, 2
    invoke-direct { v0, v1 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object v0, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mPaint:Landroid/graphics/Paint;
    const/16 v0, 255
  .line 34
    iput v0, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mAlpha:I
  .line 35
    invoke-virtual { p0, p1 }, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->setBitmap(Landroid/graphics/Bitmap;)V
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 6
  .line 40
    iget-object v0, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mBitmap:Landroid/graphics/Bitmap;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/graphics/Bitmap;->isRecycled()Z
    move-result v0
    if-nez v0, :L0
  .line 41
    iget-object v0, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { p0 }, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v1
    iget-object v2, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mPaint:Landroid/graphics/Paint;
    const/4 v3, 0
    invoke-virtual { p1, v0, v3, v1, v2 }, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V
  :L0
    return-void
.end method

.method public getAlpha()I
  .registers 2
  .line 60
    iget v0, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mAlpha:I
    return v0
.end method

.method public getBitmap()Landroid/graphics/Bitmap;
  .registers 2
  .line 90
    iget-object v0, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mBitmap:Landroid/graphics/Bitmap;
    return-object v0
.end method

.method public getIntrinsicHeight()I
  .registers 2
  .line 76
    iget v0, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mHeight:I
    return v0
.end method

.method public getIntrinsicWidth()I
  .registers 2
  .line 71
    iget v0, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mWidth:I
    return v0
.end method

.method public getMinimumHeight()I
  .registers 2
  .line 86
    iget v0, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mHeight:I
    return v0
.end method

.method public getMinimumWidth()I
  .registers 2
  .line 81
    iget v0, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mWidth:I
    return v0
.end method

.method public getOpacity()I
  .registers 2
    const/4 v0, -3
    return v0
.end method

.method public setAlpha(I)V
  .registers 3
  .line 65
    iput p1, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mAlpha:I
  .line 66
    iget-object v0, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setAlpha(I)V
    return-void
.end method

.method public setBitmap(Landroid/graphics/Bitmap;)V
  .registers 2
  .line 94
    iput-object p1, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mBitmap:Landroid/graphics/Bitmap;
    if-eqz p1, :L0
  .line 96
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getWidth()I
    move-result p1
    iput p1, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mWidth:I
  .line 97
    iget-object p1, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mBitmap:Landroid/graphics/Bitmap;
    invoke-virtual { p1 }, Landroid/graphics/Bitmap;->getHeight()I
    move-result p1
    iput p1, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mHeight:I
    goto :L1
  :L0
    const/4 p1, 0
  .line 99
    iput p1, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mHeight:I
    iput p1, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mWidth:I
  :L1
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 3
  .line 47
    iget-object v0, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;
    return-void
.end method

.method public setFilterBitmap(Z)V
  .registers 3
  .line 56
    iget-object v0, p0, Lcom/yalantis/ucrop/util/FastBitmapDrawable;->mPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setFilterBitmap(Z)V
    return-void
.end method
