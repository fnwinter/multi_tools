.class public Lcom/yalantis/ucrop/model/ImageState;
.super Ljava/lang/Object;
.source "ImageState.java"

.field private mCropRect:Landroid/graphics/RectF;

.field private mCurrentAngle:F

.field private mCurrentImageRect:Landroid/graphics/RectF;

.field private mCurrentScale:F

.method public constructor <init>(Landroid/graphics/RectF;Landroid/graphics/RectF;FF)V
  .registers 5
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 16
    iput-object p1, p0, Lcom/yalantis/ucrop/model/ImageState;->mCropRect:Landroid/graphics/RectF;
  .line 17
    iput-object p2, p0, Lcom/yalantis/ucrop/model/ImageState;->mCurrentImageRect:Landroid/graphics/RectF;
  .line 18
    iput p3, p0, Lcom/yalantis/ucrop/model/ImageState;->mCurrentScale:F
  .line 19
    iput p4, p0, Lcom/yalantis/ucrop/model/ImageState;->mCurrentAngle:F
    return-void
.end method

.method public getCropRect()Landroid/graphics/RectF;
  .registers 2
  .line 23
    iget-object v0, p0, Lcom/yalantis/ucrop/model/ImageState;->mCropRect:Landroid/graphics/RectF;
    return-object v0
.end method

.method public getCurrentAngle()F
  .registers 2
  .line 35
    iget v0, p0, Lcom/yalantis/ucrop/model/ImageState;->mCurrentAngle:F
    return v0
.end method

.method public getCurrentImageRect()Landroid/graphics/RectF;
  .registers 2
  .line 27
    iget-object v0, p0, Lcom/yalantis/ucrop/model/ImageState;->mCurrentImageRect:Landroid/graphics/RectF;
    return-object v0
.end method

.method public getCurrentScale()F
  .registers 2
  .line 31
    iget v0, p0, Lcom/yalantis/ucrop/model/ImageState;->mCurrentScale:F
    return v0
.end method
