.class Lcom/google/android/material/button/MaterialButtonHelper;
.super Ljava/lang/Object;
.source "MaterialButtonHelper.java"

.field private backgroundOverwritten:Z

.field private backgroundTint:Landroid/content/res/ColorStateList;

.field private backgroundTintMode:Landroid/graphics/PorterDuff$Mode;

.field private checkable:Z

.field private cornerRadius:I

.field private cornerRadiusSet:Z

.field private cornerSpringForce:Landroidx/dynamicanimation/animation/SpringForce;

.field private elevation:I

.field private insetBottom:I

.field private insetLeft:I

.field private insetRight:I

.field private insetTop:I

.field private maskDrawable:Landroid/graphics/drawable/Drawable;

.field private final materialButton:Lcom/google/android/material/button/MaterialButton;

.field private onCornerSizeChangeListener:Lcom/google/android/material/shape/MaterialShapeDrawable$OnCornerSizeChangeListener;

.field private rippleColor:Landroid/content/res/ColorStateList;

.field private rippleDrawable:Landroid/graphics/drawable/LayerDrawable;

.field private shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;

.field private shouldDrawSurfaceColorStroke:Z

.field private stateListShapeAppearanceModel:Lcom/google/android/material/shape/StateListShapeAppearanceModel;

.field private strokeColor:Landroid/content/res/ColorStateList;

.field private strokeWidth:I

.field private toggleCheckedStateOnClick:Z

.method constructor <init>(Lcom/google/android/material/button/MaterialButton;Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .registers 4
  .line 80
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 72
    iput-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shouldDrawSurfaceColorStroke:Z
  .line 73
    iput-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundOverwritten:Z
  .line 74
    iput-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerRadiusSet:Z
    const/4 v0, 1
  .line 76
    iput-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->toggleCheckedStateOnClick:Z
  .line 81
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
  .line 82
    iput-object p2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    return-void
.end method

.method private createBackground()Landroid/graphics/drawable/Drawable;
  .registers 8
  .line 211
    new-instance v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-direct { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .line 212
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->stateListShapeAppearanceModel:Lcom/google/android/material/shape/StateListShapeAppearanceModel;
    if-eqz v1, :L0
  .line 213
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStateListShapeAppearanceModel(Lcom/google/android/material/shape/StateListShapeAppearanceModel;)V
  :L0
  .line 215
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerSpringForce:Landroidx/dynamicanimation/animation/SpringForce;
    if-eqz v1, :L1
  .line 216
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setCornerSpringForce(Landroidx/dynamicanimation/animation/SpringForce;)V
  :L1
  .line 218
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->onCornerSizeChangeListener:Lcom/google/android/material/shape/MaterialShapeDrawable$OnCornerSizeChangeListener;
    if-eqz v1, :L2
  .line 219
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setOnCornerSizeChangeListener(Lcom/google/android/material/shape/MaterialShapeDrawable$OnCornerSizeChangeListener;)V
  :L2
  .line 221
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v1 }, Lcom/google/android/material/button/MaterialButton;->getContext()Landroid/content/Context;
    move-result-object v1
  .line 222
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->initializeElevationOverlay(Landroid/content/Context;)V
  .line 223
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTint:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setTintList(Landroid/content/res/ColorStateList;)V
  .line 224
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTintMode:Landroid/graphics/PorterDuff$Mode;
    if-eqz v1, :L3
  .line 225
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V
  :L3
  .line 227
    iget v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeWidth:I
    int-to-float v1, v1
    iget-object v2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeColor:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v1, v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStroke(FLandroid/content/res/ColorStateList;)V
  .line 229
    new-instance v1, Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget-object v2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-direct { v1, v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .line 231
    iget-object v2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->stateListShapeAppearanceModel:Lcom/google/android/material/shape/StateListShapeAppearanceModel;
    if-eqz v2, :L4
  .line 232
    invoke-virtual { v1, v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStateListShapeAppearanceModel(Lcom/google/android/material/shape/StateListShapeAppearanceModel;)V
  :L4
  .line 234
    iget-object v2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerSpringForce:Landroidx/dynamicanimation/animation/SpringForce;
    if-eqz v2, :L5
  .line 235
    invoke-virtual { v1, v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setCornerSpringForce(Landroidx/dynamicanimation/animation/SpringForce;)V
  :L5
    const/4 v2, 0
  .line 237
    invoke-virtual { v1, v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setTint(I)V
  .line 238
    iget v3, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeWidth:I
    int-to-float v3, v3
  .line 240
    iget-boolean v4, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shouldDrawSurfaceColorStroke:Z
    if-eqz v4, :L6
  .line 241
    iget-object v4, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    sget v5, Lcom/google/android/material/R$attr;->colorSurface:I
    invoke-static { v4, v5 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/view/View;I)I
    move-result v4
    goto :L7
  :L6
    move v4, v2
  :L7
  .line 238
    invoke-virtual { v1, v3, v4 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStroke(FI)V
  .line 244
    new-instance v3, Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget-object v4, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-direct { v3, v4 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    iput-object v3, p0, Lcom/google/android/material/button/MaterialButtonHelper;->maskDrawable:Landroid/graphics/drawable/Drawable;
  .line 245
    iget-object v4, p0, Lcom/google/android/material/button/MaterialButtonHelper;->stateListShapeAppearanceModel:Lcom/google/android/material/shape/StateListShapeAppearanceModel;
    if-eqz v4, :L8
  .line 246
    move-object v5, v3
    check-cast v5, Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 247
    invoke-virtual { v3, v4 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStateListShapeAppearanceModel(Lcom/google/android/material/shape/StateListShapeAppearanceModel;)V
  :L8
  .line 249
    iget-object v3, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerSpringForce:Landroidx/dynamicanimation/animation/SpringForce;
    if-eqz v3, :L9
  .line 250
    iget-object v4, p0, Lcom/google/android/material/button/MaterialButtonHelper;->maskDrawable:Landroid/graphics/drawable/Drawable;
    check-cast v4, Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v4, v3 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setCornerSpringForce(Landroidx/dynamicanimation/animation/SpringForce;)V
  :L9
  .line 252
    iget-object v3, p0, Lcom/google/android/material/button/MaterialButtonHelper;->maskDrawable:Landroid/graphics/drawable/Drawable;
    const/4 v4, -1
    invoke-virtual { v3, v4 }, Landroid/graphics/drawable/Drawable;->setTint(I)V
  .line 253
    new-instance v3, Landroid/graphics/drawable/RippleDrawable;
    iget-object v4, p0, Lcom/google/android/material/button/MaterialButtonHelper;->rippleColor:Landroid/content/res/ColorStateList;
  .line 255
    invoke-static { v4 }, Lcom/google/android/material/ripple/RippleUtils;->sanitizeRippleDrawableColor(Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;
    move-result-object v4
    new-instance v5, Landroid/graphics/drawable/LayerDrawable;
    const/4 v6, 2
    new-array v6, v6, [Landroid/graphics/drawable/Drawable;
    aput-object v1, v6, v2
    const/4 v1, 1
    aput-object v0, v6, v1
    invoke-direct { v5, v6 }, Landroid/graphics/drawable/LayerDrawable;-><init>([Landroid/graphics/drawable/Drawable;)V
  .line 256
    invoke-direct { p0, v5 }, Lcom/google/android/material/button/MaterialButtonHelper;->wrapDrawableWithInset(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/InsetDrawable;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->maskDrawable:Landroid/graphics/drawable/Drawable;
    invoke-direct { v3, v4, v0, v1 }, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    iput-object v3, p0, Lcom/google/android/material/button/MaterialButtonHelper;->rippleDrawable:Landroid/graphics/drawable/LayerDrawable;
    return-object v3
.end method

.method private getMaterialShapeDrawable(Z)Lcom/google/android/material/shape/MaterialShapeDrawable;
  .registers 4
  .line 345
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->rippleDrawable:Landroid/graphics/drawable/LayerDrawable;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I
    move-result v0
    if-lez v0, :L0
  .line 346
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->rippleDrawable:Landroid/graphics/drawable/LayerDrawable;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/InsetDrawable;
  .line 347
    invoke-virtual { v0 }, Landroid/graphics/drawable/InsetDrawable;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/LayerDrawable;
    xor-int/lit8 p1, p1, 1
  .line 349
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object p1
    check-cast p1, Lcom/google/android/material/shape/MaterialShapeDrawable;
    return-object p1
  :L0
    const/4 p1, 0
    return-object p1
.end method

.method private getSurfaceColorStrokeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
  .registers 2
    const/4 v0, 1
  .line 387
    invoke-direct { p0, v0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getMaterialShapeDrawable(Z)Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
    return-object v0
.end method

.method private setVerticalInsets(II)V
  .registers 10
  .line 504
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v0 }, Lcom/google/android/material/button/MaterialButton;->getPaddingStart()I
    move-result v0
  .line 505
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v1 }, Lcom/google/android/material/button/MaterialButton;->getPaddingTop()I
    move-result v1
  .line 506
    iget-object v2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v2 }, Lcom/google/android/material/button/MaterialButton;->getPaddingEnd()I
    move-result v2
  .line 507
    iget-object v3, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v3 }, Lcom/google/android/material/button/MaterialButton;->getPaddingBottom()I
    move-result v3
  .line 508
    iget v4, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetTop:I
  .line 509
    iget v5, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetBottom:I
  .line 510
    iput p2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetBottom:I
  .line 511
    iput p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetTop:I
  .line 512
    iget-boolean v6, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundOverwritten:Z
    if-nez v6, :L0
  .line 513
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->updateBackground()V
  :L0
  .line 516
    iget-object v6, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    add-int/2addr v1, p1
    sub-int/2addr v1, v4
    add-int/2addr v3, p2
    sub-int/2addr v3, v5
    invoke-virtual { v6, v0, v1, v2, v3 }, Lcom/google/android/material/button/MaterialButton;->setPaddingRelative(IIII)V
    return-void
.end method

.method private updateBackground()V
  .registers 3
  .line 142
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->createBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/button/MaterialButton;->setInternalBackground(Landroid/graphics/drawable/Drawable;)V
  .line 143
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getMaterialShapeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 145
    iget v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->elevation:I
    int-to-float v1, v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setElevation(F)V
  .line 148
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v1 }, Lcom/google/android/material/button/MaterialButton;->getDrawableState()[I
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setState([I)Z
  :L0
    return-void
.end method

.method private updateButtonShape()V
  .registers 3
  .line 403
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getMaterialShapeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
    if-eqz v0, :L2
  .line 405
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->stateListShapeAppearanceModel:Lcom/google/android/material/shape/StateListShapeAppearanceModel;
    if-eqz v1, :L0
  .line 406
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStateListShapeAppearanceModel(Lcom/google/android/material/shape/StateListShapeAppearanceModel;)V
    goto :L1
  :L0
  .line 408
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  :L1
  .line 410
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerSpringForce:Landroidx/dynamicanimation/animation/SpringForce;
    if-eqz v1, :L2
  .line 411
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setCornerSpringForce(Landroidx/dynamicanimation/animation/SpringForce;)V
  :L2
  .line 414
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getSurfaceColorStrokeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
    if-eqz v0, :L5
  .line 416
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->stateListShapeAppearanceModel:Lcom/google/android/material/shape/StateListShapeAppearanceModel;
    if-eqz v1, :L3
  .line 417
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStateListShapeAppearanceModel(Lcom/google/android/material/shape/StateListShapeAppearanceModel;)V
    goto :L4
  :L3
  .line 419
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  :L4
  .line 421
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerSpringForce:Landroidx/dynamicanimation/animation/SpringForce;
    if-eqz v1, :L5
  .line 422
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setCornerSpringForce(Landroidx/dynamicanimation/animation/SpringForce;)V
  :L5
  .line 425
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getMaskDrawable()Lcom/google/android/material/shape/Shapeable;
    move-result-object v0
    if-eqz v0, :L7
  .line 427
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-interface { v0, v1 }, Lcom/google/android/material/shape/Shapeable;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .line 428
    instance-of v1, v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
    if-eqz v1, :L7
  .line 429
    check-cast v0, Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 430
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->stateListShapeAppearanceModel:Lcom/google/android/material/shape/StateListShapeAppearanceModel;
    if-eqz v1, :L6
  .line 431
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStateListShapeAppearanceModel(Lcom/google/android/material/shape/StateListShapeAppearanceModel;)V
  :L6
  .line 433
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerSpringForce:Landroidx/dynamicanimation/animation/SpringForce;
    if-eqz v1, :L7
  .line 434
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setCornerSpringForce(Landroidx/dynamicanimation/animation/SpringForce;)V
  :L7
    return-void
.end method

.method private updateStroke()V
  .registers 5
  .line 314
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getMaterialShapeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
  .line 315
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getSurfaceColorStrokeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v1
    if-eqz v0, :L2
  .line 317
    iget v2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeWidth:I
    int-to-float v2, v2
    iget-object v3, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeColor:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v2, v3 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStroke(FLandroid/content/res/ColorStateList;)V
    if-eqz v1, :L2
  .line 319
    iget v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeWidth:I
    int-to-float v0, v0
  .line 321
    iget-boolean v2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shouldDrawSurfaceColorStroke:Z
    if-eqz v2, :L0
  .line 322
    iget-object v2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    sget v3, Lcom/google/android/material/R$attr;->colorSurface:I
    invoke-static { v2, v3 }, Lcom/google/android/material/color/MaterialColors;->getColor(Landroid/view/View;I)I
    move-result v2
    goto :L1
  :L0
    const/4 v2, 0
  :L1
  .line 319
    invoke-virtual { v1, v0, v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setStroke(FI)V
  :L2
    return-void
.end method

.method private wrapDrawableWithInset(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/InsetDrawable;
  .registers 8
  .line 171
    new-instance v0, Landroid/graphics/drawable/InsetDrawable;
    iget v2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetLeft:I
    iget v3, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetTop:I
    iget v4, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetRight:I
    iget v5, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetBottom:I
    move-object v1, p1
    invoke-direct/range { v0 .. v5 }, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V
    return-object v0
.end method

.method getCornerRadius()I
  .registers 2
  .line 340
    iget v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerRadius:I
    return v0
.end method

.method getCornerSpringForce()Landroidx/dynamicanimation/animation/SpringForce;
  .registers 2
  .line 465
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerSpringForce:Landroidx/dynamicanimation/animation/SpringForce;
    return-object v0
.end method

.method public getInsetBottom()I
  .registers 2
  .line 495
    iget v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetBottom:I
    return v0
.end method

.method public getInsetTop()I
  .registers 2
  .line 524
    iget v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetTop:I
    return v0
.end method

.method public getMaskDrawable()Lcom/google/android/material/shape/Shapeable;
  .registers 4
  .line 443
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->rippleDrawable:Landroid/graphics/drawable/LayerDrawable;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I
    move-result v0
    const/4 v1, 1
    if-le v0, v1, :L1
  .line 444
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->rippleDrawable:Landroid/graphics/drawable/LayerDrawable;
    invoke-virtual { v0 }, Landroid/graphics/drawable/LayerDrawable;->getNumberOfLayers()I
    move-result v0
    const/4 v2, 2
    if-le v0, v2, :L0
  .line 446
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->rippleDrawable:Landroid/graphics/drawable/LayerDrawable;
    invoke-virtual { v0, v2 }, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/shape/Shapeable;
    return-object v0
  :L0
  .line 449
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->rippleDrawable:Landroid/graphics/drawable/LayerDrawable;
    invoke-virtual { v0, v1 }, Landroid/graphics/drawable/LayerDrawable;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Lcom/google/android/material/shape/Shapeable;
    return-object v0
  :L1
    const/4 v0, 0
    return-object v0
.end method

.method getMaterialShapeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
  .registers 2
    const/4 v0, 0
  .line 357
    invoke-direct { p0, v0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getMaterialShapeDrawable(Z)Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
    return-object v0
.end method

.method getRippleColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 287
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->rippleColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
  .registers 2
  .line 487
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    return-object v0
.end method

.method getStateListShapeAppearanceModel()Lcom/google/android/material/shape/StateListShapeAppearanceModel;
  .registers 2
  .line 476
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->stateListShapeAppearanceModel:Lcom/google/android/material/shape/StateListShapeAppearanceModel;
    return-object v0
.end method

.method getStrokeColor()Landroid/content/res/ColorStateList;
  .registers 2
  .line 299
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeColor:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method getStrokeWidth()I
  .registers 2
  .line 310
    iget v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeWidth:I
    return v0
.end method

.method getSupportBackgroundTintList()Landroid/content/res/ColorStateList;
  .registers 2
  .line 184
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTint:Landroid/content/res/ColorStateList;
    return-object v0
.end method

.method getSupportBackgroundTintMode()Landroid/graphics/PorterDuff$Mode;
  .registers 2
  .line 197
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTintMode:Landroid/graphics/PorterDuff$Mode;
    return-object v0
.end method

.method isBackgroundOverwritten()Z
  .registers 2
  .line 166
    iget-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundOverwritten:Z
    return v0
.end method

.method isCheckable()Z
  .registers 2
  .line 365
    iget-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->checkable:Z
    return v0
.end method

.method isToggleCheckedStateOnClick()Z
  .registers 2
  .line 369
    iget-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->toggleCheckedStateOnClick:Z
    return v0
.end method

.method loadFromAttributes(Landroid/content/res/TypedArray;)V
  .registers 7
  .line 86
    sget v0, Lcom/google/android/material/R$styleable;->MaterialButton_android_insetLeft:I
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetLeft:I
  .line 87
    sget v0, Lcom/google/android/material/R$styleable;->MaterialButton_android_insetRight:I
  .line 88
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetRight:I
  .line 89
    sget v0, Lcom/google/android/material/R$styleable;->MaterialButton_android_insetTop:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetTop:I
  .line 90
    sget v0, Lcom/google/android/material/R$styleable;->MaterialButton_android_insetBottom:I
  .line 91
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetBottom:I
  .line 94
    sget v0, Lcom/google/android/material/R$styleable;->MaterialButton_cornerRadius:I
    invoke-virtual { p1, v0 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v0
    const/4 v2, 1
    const/4 v3, -1
    if-eqz v0, :L0
  .line 95
    sget v0, Lcom/google/android/material/R$styleable;->MaterialButton_cornerRadius:I
    invoke-virtual { p1, v0, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerRadius:I
  .line 96
    iget-object v4, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    int-to-float v0, v0
    invoke-virtual { v4, v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->withCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/google/android/material/button/MaterialButtonHelper;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .line 97
    iput-boolean v2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerRadiusSet:Z
  :L0
  .line 100
    sget v0, Lcom/google/android/material/R$styleable;->MaterialButton_strokeWidth:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeWidth:I
  .line 102
    sget v0, Lcom/google/android/material/R$styleable;->MaterialButton_backgroundTintMode:I
  .line 104
    invoke-virtual { p1, v0, v3 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v0
    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
  .line 103
    invoke-static { v0, v3 }, Lcom/google/android/material/internal/ViewUtils;->parseTintMode(ILandroid/graphics/PorterDuff$Mode;)Landroid/graphics/PorterDuff$Mode;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 105
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
  .line 107
    invoke-virtual { v0 }, Lcom/google/android/material/button/MaterialButton;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v3, Lcom/google/android/material/R$styleable;->MaterialButton_backgroundTint:I
  .line 106
    invoke-static { v0, p1, v3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTint:Landroid/content/res/ColorStateList;
  .line 108
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
  .line 110
    invoke-virtual { v0 }, Lcom/google/android/material/button/MaterialButton;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v3, Lcom/google/android/material/R$styleable;->MaterialButton_strokeColor:I
  .line 109
    invoke-static { v0, p1, v3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeColor:Landroid/content/res/ColorStateList;
  .line 111
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
  .line 113
    invoke-virtual { v0 }, Lcom/google/android/material/button/MaterialButton;->getContext()Landroid/content/Context;
    move-result-object v0
    sget v3, Lcom/google/android/material/R$styleable;->MaterialButton_rippleColor:I
  .line 112
    invoke-static { v0, p1, v3 }, Lcom/google/android/material/resources/MaterialResources;->getColorStateList(Landroid/content/Context;Landroid/content/res/TypedArray;I)Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->rippleColor:Landroid/content/res/ColorStateList;
  .line 115
    sget v0, Lcom/google/android/material/R$styleable;->MaterialButton_android_checkable:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v0
    iput-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->checkable:Z
  .line 116
    sget v0, Lcom/google/android/material/R$styleable;->MaterialButton_elevation:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->elevation:I
  .line 118
    sget v0, Lcom/google/android/material/R$styleable;->MaterialButton_toggleCheckedStateOnClick:I
  .line 119
    invoke-virtual { p1, v0, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v0
    iput-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->toggleCheckedStateOnClick:Z
  .line 122
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v0 }, Lcom/google/android/material/button/MaterialButton;->getPaddingStart()I
    move-result v0
  .line 123
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v1 }, Lcom/google/android/material/button/MaterialButton;->getPaddingTop()I
    move-result v1
  .line 124
    iget-object v2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v2 }, Lcom/google/android/material/button/MaterialButton;->getPaddingEnd()I
    move-result v2
  .line 125
    iget-object v3, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v3 }, Lcom/google/android/material/button/MaterialButton;->getPaddingBottom()I
    move-result v3
  .line 128
    sget v4, Lcom/google/android/material/R$styleable;->MaterialButton_android_background:I
    invoke-virtual { p1, v4 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result p1
    if-eqz p1, :L1
  .line 129
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->setBackgroundOverwritten()V
    goto :L2
  :L1
  .line 131
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->updateBackground()V
  :L2
  .line 134
    iget-object p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    iget v4, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetLeft:I
    add-int/2addr v0, v4
    iget v4, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetTop:I
    add-int/2addr v1, v4
    iget v4, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetRight:I
    add-int/2addr v2, v4
    iget v4, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetBottom:I
    add-int/2addr v3, v4
    invoke-virtual { p1, v0, v1, v2, v3 }, Lcom/google/android/material/button/MaterialButton;->setPaddingRelative(IIII)V
    return-void
.end method

.method setBackgroundColor(I)V
  .registers 3
  .line 270
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getMaterialShapeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 271
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getMaterialShapeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setTint(I)V
  :L0
    return-void
.end method

.method setBackgroundOverwritten()V
  .registers 3
    const/4 v0, 1
  .line 158
    iput-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundOverwritten:Z
  .line 161
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTint:Landroid/content/res/ColorStateList;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/button/MaterialButton;->setSupportBackgroundTintList(Landroid/content/res/ColorStateList;)V
  .line 162
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    iget-object v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTintMode:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/button/MaterialButton;->setSupportBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V
    return-void
.end method

.method setCheckable(Z)V
  .registers 2
  .line 361
    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->checkable:Z
    return-void
.end method

.method setCornerRadius(I)V
  .registers 3
  .line 331
    iget-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerRadiusSet:Z
    if-eqz v0, :L1
    iget v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerRadius:I
    if-eq v0, p1, :L0
    goto :L1
  :L0
    return-void
  :L1
  .line 332
    iput p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerRadius:I
    const/4 v0, 1
  .line 333
    iput-boolean v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerRadiusSet:Z
  .line 335
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    int-to-float p1, p1
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->withCornerSize(F)Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/button/MaterialButtonHelper;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
    return-void
.end method

.method setCornerSizeChangeListener(Lcom/google/android/material/shape/MaterialShapeDrawable$OnCornerSizeChangeListener;)V
  .registers 3
  .line 378
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->onCornerSizeChangeListener:Lcom/google/android/material/shape/MaterialShapeDrawable$OnCornerSizeChangeListener;
  .line 379
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getMaterialShapeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object v0
    if-eqz v0, :L0
  .line 381
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setOnCornerSizeChangeListener(Lcom/google/android/material/shape/MaterialShapeDrawable$OnCornerSizeChangeListener;)V
  :L0
    return-void
.end method

.method setCornerSpringForce(Landroidx/dynamicanimation/animation/SpringForce;)V
  .registers 2
  .line 456
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->cornerSpringForce:Landroidx/dynamicanimation/animation/SpringForce;
  .line 458
    iget-object p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->stateListShapeAppearanceModel:Lcom/google/android/material/shape/StateListShapeAppearanceModel;
    if-eqz p1, :L0
  .line 459
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->updateButtonShape()V
  :L0
    return-void
.end method

.method public setInsetBottom(I)V
  .registers 3
  .line 491
    iget v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetTop:I
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/button/MaterialButtonHelper;->setVerticalInsets(II)V
    return-void
.end method

.method public setInsetTop(I)V
  .registers 3
  .line 499
    iget v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetBottom:I
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/button/MaterialButtonHelper;->setVerticalInsets(II)V
    return-void
.end method

.method setRippleColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 276
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->rippleColor:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L0
  .line 277
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->rippleColor:Landroid/content/res/ColorStateList;
  .line 278
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v0 }, Lcom/google/android/material/button/MaterialButton;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    instance-of v0, v0, Landroid/graphics/drawable/RippleDrawable;
    if-eqz v0, :L0
  .line 279
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->materialButton:Lcom/google/android/material/button/MaterialButton;
    invoke-virtual { v0 }, Lcom/google/android/material/button/MaterialButton;->getBackground()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    check-cast v0, Landroid/graphics/drawable/RippleDrawable;
  .line 280
    invoke-static { p1 }, Lcom/google/android/material/ripple/RippleUtils;->sanitizeRippleDrawableColor(Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;
    move-result-object p1
    invoke-virtual { v0, p1 }, Landroid/graphics/drawable/RippleDrawable;->setColor(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .registers 2
  .line 480
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    const/4 p1, 0
  .line 481
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->stateListShapeAppearanceModel:Lcom/google/android/material/shape/StateListShapeAppearanceModel;
  .line 482
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->updateButtonShape()V
    return-void
.end method

.method setShouldDrawSurfaceColorStroke(Z)V
  .registers 2
  .line 201
    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->shouldDrawSurfaceColorStroke:Z
  .line 202
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->updateStroke()V
    return-void
.end method

.method setStateListShapeAppearanceModel(Lcom/google/android/material/shape/StateListShapeAppearanceModel;)V
  .registers 2
  .line 470
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->stateListShapeAppearanceModel:Lcom/google/android/material/shape/StateListShapeAppearanceModel;
  .line 471
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->updateButtonShape()V
    return-void
.end method

.method setStrokeColor(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 291
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeColor:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L0
  .line 292
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeColor:Landroid/content/res/ColorStateList;
  .line 293
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->updateStroke()V
  :L0
    return-void
.end method

.method setStrokeWidth(I)V
  .registers 3
  .line 303
    iget v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeWidth:I
    if-eq v0, p1, :L0
  .line 304
    iput p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->strokeWidth:I
  .line 305
    invoke-direct { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->updateStroke()V
  :L0
    return-void
.end method

.method setSupportBackgroundTintList(Landroid/content/res/ColorStateList;)V
  .registers 3
  .line 175
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTint:Landroid/content/res/ColorStateList;
    if-eq v0, p1, :L0
  .line 176
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTint:Landroid/content/res/ColorStateList;
  .line 177
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getMaterialShapeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object p1
    if-eqz p1, :L0
  .line 178
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getMaterialShapeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object p1
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTint:Landroid/content/res/ColorStateList;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setTintList(Landroid/content/res/ColorStateList;)V
  :L0
    return-void
.end method

.method setSupportBackgroundTintMode(Landroid/graphics/PorterDuff$Mode;)V
  .registers 3
  .line 188
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTintMode:Landroid/graphics/PorterDuff$Mode;
    if-eq v0, p1, :L0
  .line 189
    iput-object p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTintMode:Landroid/graphics/PorterDuff$Mode;
  .line 190
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getMaterialShapeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object p1
    if-eqz p1, :L0
    iget-object p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTintMode:Landroid/graphics/PorterDuff$Mode;
    if-eqz p1, :L0
  .line 191
    invoke-virtual { p0 }, Lcom/google/android/material/button/MaterialButtonHelper;->getMaterialShapeDrawable()Lcom/google/android/material/shape/MaterialShapeDrawable;
    move-result-object p1
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->backgroundTintMode:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { p1, v0 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setTintMode(Landroid/graphics/PorterDuff$Mode;)V
  :L0
    return-void
.end method

.method setToggleCheckedStateOnClick(Z)V
  .registers 2
  .line 373
    iput-boolean p1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->toggleCheckedStateOnClick:Z
    return-void
.end method

.method updateMaskBounds(II)V
  .registers 7
  .line 264
    iget-object v0, p0, Lcom/google/android/material/button/MaterialButtonHelper;->maskDrawable:Landroid/graphics/drawable/Drawable;
    if-eqz v0, :L0
  .line 265
    iget v1, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetLeft:I
    iget v2, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetTop:I
    iget v3, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetRight:I
    sub-int/2addr p2, v3
    iget v3, p0, Lcom/google/android/material/button/MaterialButtonHelper;->insetBottom:I
    sub-int/2addr p1, v3
    invoke-virtual { v0, v1, v2, p2, p1 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  :L0
    return-void
.end method
