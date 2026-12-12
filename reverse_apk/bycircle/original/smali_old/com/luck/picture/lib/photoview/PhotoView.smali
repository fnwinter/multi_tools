.class public Lcom/luck/picture/lib/photoview/PhotoView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "PhotoView.java"

.field private attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;

.field private pendingScaleType:Landroid/widget/ImageView$ScaleType;

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 25
    invoke-direct { p0, p1, v0 }, Lcom/luck/picture/lib/photoview/PhotoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
    const/4 v0, 0
  .line 29
    invoke-direct { p0, p1, p2, v0 }, Lcom/luck/picture/lib/photoview/PhotoView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 4
  .line 33
    invoke-direct { p0, p1, p2, p3 }, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 34
    invoke-direct { p0 }, Lcom/luck/picture/lib/photoview/PhotoView;->init()V
    return-void
.end method

.method private init()V
  .registers 2
  .line 38
    new-instance v0, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-direct { v0, p0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;-><init>(Landroid/widget/ImageView;)V
    iput-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
  .line 41
    sget-object v0, Landroid/widget/ImageView$ScaleType;->MATRIX:Landroid/widget/ImageView$ScaleType;
    invoke-super { p0, v0 }, Landroidx/appcompat/widget/AppCompatImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .line 43
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->pendingScaleType:Landroid/widget/ImageView$ScaleType;
    if-eqz v0, :L0
  .line 44
    invoke-virtual { p0, v0 }, Lcom/luck/picture/lib/photoview/PhotoView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
    const/4 v0, 0
  .line 45
    iput-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->pendingScaleType:Landroid/widget/ImageView$ScaleType;
  :L0
    return-void
.end method

.method public getAttacher()Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
  .registers 2
  .line 57
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    return-object v0
.end method

.method public getDisplayMatrix(Landroid/graphics/Matrix;)V
  .registers 3
  .line 144
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDisplayMatrix(Landroid/graphics/Matrix;)V
    return-void
.end method

.method public getDisplayRect()Landroid/graphics/RectF;
  .registers 2
  .line 140
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;
    move-result-object v0
    return-object v0
.end method

.method public getImageMatrix()Landroid/graphics/Matrix;
  .registers 2
  .line 67
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getImageMatrix()Landroid/graphics/Matrix;
    move-result-object v0
    return-object v0
.end method

.method public getMaximumScale()F
  .registers 2
  .line 169
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getMaximumScale()F
    move-result v0
    return v0
.end method

.method public getMediumScale()F
  .registers 2
  .line 165
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getMediumScale()F
    move-result v0
    return v0
.end method

.method public getMinimumScale()F
  .registers 2
  .line 161
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getMinimumScale()F
    move-result v0
    return v0
.end method

.method public getScale()F
  .registers 2
  .line 173
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getScale()F
    move-result v0
    return v0
.end method

.method public getScaleType()Landroid/widget/ImageView$ScaleType;
  .registers 2
  .line 62
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getScaleType()Landroid/widget/ImageView$ScaleType;
    move-result-object v0
    return-object v0
.end method

.method public getSuppMatrix(Landroid/graphics/Matrix;)V
  .registers 3
  .line 153
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->getSuppMatrix(Landroid/graphics/Matrix;)V
    return-void
.end method

.method public isZoomable()Z
  .registers 2
  .line 132
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->isZoomable()Z
    move-result v0
    return v0
.end method

.method public setAllowParentInterceptOnEdge(Z)V
  .registers 3
  .line 177
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setAllowParentInterceptOnEdge(Z)V
    return-void
.end method

.method public setDisplayMatrix(Landroid/graphics/Matrix;)Z
  .registers 3
  .line 149
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setDisplayMatrix(Landroid/graphics/Matrix;)Z
    move-result p1
    return p1
.end method

.method protected setFrame(IIII)Z
  .registers 5
  .line 116
    invoke-super { p0, p1, p2, p3, p4 }, Landroidx/appcompat/widget/AppCompatImageView;->setFrame(IIII)Z
    move-result p1
    if-eqz p1, :L0
  .line 118
    iget-object p2, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { p2 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->update()V
  :L0
    return p1
.end method

.method public setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .registers 2
  .line 91
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V
  .line 93
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    if-eqz p1, :L0
  .line 94
    invoke-virtual { p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->update()V
  :L0
    return-void
.end method

.method public setImageResource(I)V
  .registers 2
  .line 100
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatImageView;->setImageResource(I)V
  .line 101
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    if-eqz p1, :L0
  .line 102
    invoke-virtual { p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->update()V
  :L0
    return-void
.end method

.method public setImageURI(Landroid/net/Uri;)V
  .registers 2
  .line 108
    invoke-super { p0, p1 }, Landroidx/appcompat/widget/AppCompatImageView;->setImageURI(Landroid/net/Uri;)V
  .line 109
    iget-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    if-eqz p1, :L0
  .line 110
    invoke-virtual { p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->update()V
  :L0
    return-void
.end method

.method public setMaximumScale(F)V
  .registers 3
  .line 189
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setMaximumScale(F)V
    return-void
.end method

.method public setMediumScale(F)V
  .registers 3
  .line 185
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setMediumScale(F)V
    return-void
.end method

.method public setMinimumScale(F)V
  .registers 3
  .line 181
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setMinimumScale(F)V
    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
  .registers 3
  .line 77
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method public setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V
  .registers 3
  .line 233
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V
    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
  .registers 3
  .line 72
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    return-void
.end method

.method public setOnMatrixChangeListener(Lcom/luck/picture/lib/photoview/OnMatrixChangedListener;)V
  .registers 3
  .line 197
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setOnMatrixChangeListener(Lcom/luck/picture/lib/photoview/OnMatrixChangedListener;)V
    return-void
.end method

.method public setOnOutsidePhotoTapListener(Lcom/luck/picture/lib/photoview/OnOutsidePhotoTapListener;)V
  .registers 3
  .line 205
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setOnOutsidePhotoTapListener(Lcom/luck/picture/lib/photoview/OnOutsidePhotoTapListener;)V
    return-void
.end method

.method public setOnPhotoTapListener(Lcom/luck/picture/lib/photoview/OnPhotoTapListener;)V
  .registers 3
  .line 201
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setOnPhotoTapListener(Lcom/luck/picture/lib/photoview/OnPhotoTapListener;)V
    return-void
.end method

.method public setOnScaleChangeListener(Lcom/luck/picture/lib/photoview/OnScaleChangedListener;)V
  .registers 3
  .line 237
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setOnScaleChangeListener(Lcom/luck/picture/lib/photoview/OnScaleChangedListener;)V
    return-void
.end method

.method public setOnSingleFlingListener(Lcom/luck/picture/lib/photoview/OnSingleFlingListener;)V
  .registers 3
  .line 241
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setOnSingleFlingListener(Lcom/luck/picture/lib/photoview/OnSingleFlingListener;)V
    return-void
.end method

.method public setOnViewDragListener(Lcom/luck/picture/lib/photoview/OnViewDragListener;)V
  .registers 3
  .line 213
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setOnViewDragListener(Lcom/luck/picture/lib/photoview/OnViewDragListener;)V
    return-void
.end method

.method public setOnViewTapListener(Lcom/luck/picture/lib/photoview/OnViewTapListener;)V
  .registers 3
  .line 209
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setOnViewTapListener(Lcom/luck/picture/lib/photoview/OnViewTapListener;)V
    return-void
.end method

.method public setRotationBy(F)V
  .registers 3
  .line 128
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setRotationBy(F)V
    return-void
.end method

.method public setRotationTo(F)V
  .registers 3
  .line 124
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setRotationTo(F)V
    return-void
.end method

.method public setScale(F)V
  .registers 3
  .line 217
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setScale(F)V
    return-void
.end method

.method public setScale(FFFZ)V
  .registers 6
  .line 225
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1, p2, p3, p4 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setScale(FFFZ)V
    return-void
.end method

.method public setScale(FZ)V
  .registers 4
  .line 221
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1, p2 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setScale(FZ)V
    return-void
.end method

.method public setScaleLevels(FFF)V
  .registers 5
  .line 193
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1, p2, p3 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setScaleLevels(FFF)V
    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
  .registers 3
  .line 82
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    if-nez v0, :L0
  .line 83
    iput-object p1, p0, Lcom/luck/picture/lib/photoview/PhotoView;->pendingScaleType:Landroid/widget/ImageView$ScaleType;
    goto :L1
  :L0
  .line 85
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setScaleType(Landroid/widget/ImageView$ScaleType;)V
  :L1
    return-void
.end method

.method public setSuppMatrix(Landroid/graphics/Matrix;)Z
  .registers 3
  .line 157
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setDisplayMatrix(Landroid/graphics/Matrix;)Z
    move-result p1
    return p1
.end method

.method public setZoomTransitionDuration(I)V
  .registers 3
  .line 229
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setZoomTransitionDuration(I)V
    return-void
.end method

.method public setZoomable(Z)V
  .registers 3
  .line 136
    iget-object v0, p0, Lcom/luck/picture/lib/photoview/PhotoView;->attacher:Lcom/luck/picture/lib/photoview/PhotoViewAttacher;
    invoke-virtual { v0, p1 }, Lcom/luck/picture/lib/photoview/PhotoViewAttacher;->setZoomable(Z)V
    return-void
.end method
