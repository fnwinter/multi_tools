.class Landroidx/swiperefreshlayout/widget/CircleImageView;
.super Landroid/widget/ImageView;
.source "CircleImageView.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/swiperefreshlayout/widget/CircleImageView$OvalShadow;
  }
.end annotation

.field private final static FILL_SHADOW_COLOR:I = 1023410176

.field private final static KEY_SHADOW_COLOR:I = 503316480

.field private final static SHADOW_ELEVATION:I = 4

.field private final static SHADOW_RADIUS:F = 3.5F

.field private final static X_OFFSET:F = 0.0F

.field private final static Y_OFFSET:F = 1.75F

.field private mListener:Landroid/view/animation/Animation$AnimationListener;

.field mShadowRadius:I

.method constructor <init>(Landroid/content/Context;I)V
  .registers 8
  .line 53
    invoke-direct { p0, p1 }, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V
  .line 54
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object p1
    invoke-virtual { p1 }, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object p1
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F
    const/high16 v0, 16352
    mul-float/2addr v0, p1
    float-to-int v0, v0
    const/4 v1, 0
    mul-float/2addr v1, p1
    float-to-int v1, v1
    const/high16 v2, 16480
    mul-float/2addr v2, p1
    float-to-int v2, v2
  .line 58
    iput v2, p0, Landroidx/swiperefreshlayout/widget/CircleImageView;->mShadowRadius:I
  .line 61
    invoke-direct { p0 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->elevationSupported()Z
    move-result v2
    if-eqz v2, :L0
  .line 62
    new-instance v0, Landroid/graphics/drawable/ShapeDrawable;
    new-instance v1, Landroid/graphics/drawable/shapes/OvalShape;
    invoke-direct { v1 }, Landroid/graphics/drawable/shapes/OvalShape;-><init>()V
    invoke-direct { v0, v1 }, Landroid/graphics/drawable/ShapeDrawable;-><init>(Landroid/graphics/drawable/shapes/Shape;)V
    const/high16 v1, 16512
    mul-float/2addr p1, v1
  .line 63
    invoke-static { p0, p1 }, Landroidx/core/view/ViewCompat;->setElevation(Landroid/view/View;F)V
    goto :L1
  :L0
  .line 65
    new-instance p1, Landroidx/swiperefreshlayout/widget/CircleImageView$OvalShadow;
    iget v2, p0, Landroidx/swiperefreshlayout/widget/CircleImageView;->mShadowRadius:I
    invoke-direct { p1, p0, v2 }, Landroidx/swiperefreshlayout/widget/CircleImageView$OvalShadow;-><init>(Landroidx/swiperefreshlayout/widget/CircleImageView;I)V
  .line 66
    new-instance v2, Landroid/graphics/drawable/ShapeDrawable;
    invoke-direct { v2, p1 }, Landroid/graphics/drawable/ShapeDrawable;-><init>(Landroid/graphics/drawable/shapes/Shape;)V
    const/4 p1, 1
  .line 67
    invoke-virtual { v2 }, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;
    move-result-object v3
    invoke-virtual { p0, p1, v3 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->setLayerType(ILandroid/graphics/Paint;)V
  .line 68
    invoke-virtual { v2 }, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;
    move-result-object p1
    iget v3, p0, Landroidx/swiperefreshlayout/widget/CircleImageView;->mShadowRadius:I
    int-to-float v3, v3
    int-to-float v1, v1
    int-to-float v0, v0
    const/high16 v4, 7680
    invoke-virtual { p1, v3, v1, v0, v4 }, Landroid/graphics/Paint;->setShadowLayer(FFFI)V
  .line 70
    iget p1, p0, Landroidx/swiperefreshlayout/widget/CircleImageView;->mShadowRadius:I
  .line 72
    invoke-virtual { p0, p1, p1, p1, p1 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->setPadding(IIII)V
    move-object v0, v2
  :L1
  .line 74
    invoke-virtual { v0 }, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;
    move-result-object p1
    invoke-virtual { p1, p2 }, Landroid/graphics/Paint;->setColor(I)V
  .line 75
    invoke-static { p0, v0 }, Landroidx/core/view/ViewCompat;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
    return-void
.end method

.method private elevationSupported()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public onAnimationEnd()V
  .registers 3
  .line 105
    invoke-super { p0 }, Landroid/widget/ImageView;->onAnimationEnd()V
  .line 106
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircleImageView;->mListener:Landroid/view/animation/Animation$AnimationListener;
    if-eqz v0, :L0
  .line 107
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->getAnimation()Landroid/view/animation/Animation;
    move-result-object v1
    invoke-interface { v0, v1 }, Landroid/view/animation/Animation$AnimationListener;->onAnimationEnd(Landroid/view/animation/Animation;)V
  :L0
    return-void
.end method

.method public onAnimationStart()V
  .registers 3
  .line 97
    invoke-super { p0 }, Landroid/widget/ImageView;->onAnimationStart()V
  .line 98
    iget-object v0, p0, Landroidx/swiperefreshlayout/widget/CircleImageView;->mListener:Landroid/view/animation/Animation$AnimationListener;
    if-eqz v0, :L0
  .line 99
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->getAnimation()Landroid/view/animation/Animation;
    move-result-object v1
    invoke-interface { v0, v1 }, Landroid/view/animation/Animation$AnimationListener;->onAnimationStart(Landroid/view/animation/Animation;)V
  :L0
    return-void
.end method

.method protected onMeasure(II)V
  .registers 4
  .line 84
    invoke-super { p0, p1, p2 }, Landroid/widget/ImageView;->onMeasure(II)V
  .line 85
    invoke-direct { p0 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->elevationSupported()Z
    move-result p1
    if-nez p1, :L0
  .line 86
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->getMeasuredWidth()I
    move-result p1
    iget p2, p0, Landroidx/swiperefreshlayout/widget/CircleImageView;->mShadowRadius:I
    mul-int/lit8 p2, p2, 2
    add-int/2addr p1, p2
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->getMeasuredHeight()I
    move-result p2
    iget v0, p0, Landroidx/swiperefreshlayout/widget/CircleImageView;->mShadowRadius:I
    mul-int/lit8 v0, v0, 2
    add-int/2addr p2, v0
    invoke-virtual { p0, p1, p2 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->setMeasuredDimension(II)V
  :L0
    return-void
.end method

.method public setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V
  .registers 2
  .line 92
    iput-object p1, p0, Landroidx/swiperefreshlayout/widget/CircleImageView;->mListener:Landroid/view/animation/Animation$AnimationListener;
    return-void
.end method

.method public setBackgroundColor(I)V
  .registers 3
  .line 122
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    instance-of v0, v0, Landroid/graphics/drawable/ShapeDrawable;
    if-eqz v0, :L0
  .line 123
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/ShapeDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  :L0
    return-void
.end method

.method public setBackgroundColorRes(I)V
  .registers 3
  .line 117
    invoke-virtual { p0 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p1
    invoke-virtual { p0, p1 }, Landroidx/swiperefreshlayout/widget/CircleImageView;->setBackgroundColor(I)V
    return-void
.end method
