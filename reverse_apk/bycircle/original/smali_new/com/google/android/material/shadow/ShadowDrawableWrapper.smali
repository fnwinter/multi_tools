.class public Lcom/google/android/material/shadow/ShadowDrawableWrapper;
.super Landroidx/appcompat/graphics/drawable/DrawableWrapperCompat;
.source "ShadowDrawableWrapper.java"

.annotation runtime Ljava/lang/Deprecated;
.end annotation

.field final static COS_45:D = 0.0D

.field final static SHADOW_BOTTOM_SCALE:F = 1.0F

.field final static SHADOW_HORIZ_SCALE:F = 0.5F

.field final static SHADOW_MULTIPLIER:F = 1.5F

.field final static SHADOW_TOP_SCALE:F = 0.25F

.field private addPaddingForCorners:Z

.field final contentBounds:Landroid/graphics/RectF;

.field cornerRadius:F

.field final cornerShadowPaint:Landroid/graphics/Paint;

.field cornerShadowPath:Landroid/graphics/Path;

.field private dirty:Z

.field final edgeShadowPaint:Landroid/graphics/Paint;

.field maxShadowSize:F

.field private printedShadowClipWarning:Z

.field rawMaxShadowSize:F

.field rawShadowSize:F

.field private rotation:F

.field private final shadowEndColor:I

.field private final shadowMiddleColor:I

.field shadowSize:F

.field private final shadowStartColor:I

.method static constructor <clinit>()V
  .registers 2
    const-wide v0, 4631530004285489152L
  .line 45
    invoke-static { v0, v1 }, Ljava/lang/Math;->toRadians(D)D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Math;->cos(D)D
    move-result-wide v0
    sput-wide v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->COS_45:D
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/graphics/drawable/Drawable;FFF)V
  .registers 7
  .line 87
    invoke-direct { p0, p2 }, Landroidx/appcompat/graphics/drawable/DrawableWrapperCompat;-><init>(Landroid/graphics/drawable/Drawable;)V
    const/4 p2, 1
  .line 72
    iput-boolean p2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->dirty:Z
  .line 78
    iput-boolean p2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->addPaddingForCorners:Z
    const/4 p2, 0
  .line 83
    iput-boolean p2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->printedShadowClipWarning:Z
  .line 89
    sget v0, Lcom/google/android/material/R$color;->design_fab_shadow_start_color:I
    invoke-static { p1, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowStartColor:I
  .line 90
    sget v0, Lcom/google/android/material/R$color;->design_fab_shadow_mid_color:I
    invoke-static { p1, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowMiddleColor:I
  .line 91
    sget v0, Lcom/google/android/material/R$color;->design_fab_shadow_end_color:I
    invoke-static { p1, v0 }, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowEndColor:I
  .line 93
    new-instance p1, Landroid/graphics/Paint;
    const/4 v0, 5
    invoke-direct { p1, v0 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object p1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPaint:Landroid/graphics/Paint;
  .line 94
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 95
    invoke-static { p3 }, Ljava/lang/Math;->round(F)I
    move-result p3
    int-to-float p3, p3
    iput p3, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
  .line 96
    new-instance p3, Landroid/graphics/RectF;
    invoke-direct { p3 }, Landroid/graphics/RectF;-><init>()V
    iput-object p3, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
  .line 97
    new-instance p3, Landroid/graphics/Paint;
    invoke-direct { p3, p1 }, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V
    iput-object p3, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->edgeShadowPaint:Landroid/graphics/Paint;
  .line 98
    invoke-virtual { p3, p2 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
  .line 99
    invoke-virtual { p0, p4, p5 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->setShadowSize(FF)V
    return-void
.end method

.method private buildComponents(Landroid/graphics/Rect;)V
  .registers 8
  .line 361
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawMaxShadowSize:F
    const/high16 v1, 16320
    mul-float/2addr v0, v1
  .line 362
    iget-object v1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    iget v2, p1, Landroid/graphics/Rect;->left:I
    int-to-float v2, v2
    iget v3, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawMaxShadowSize:F
    add-float/2addr v2, v3
    iget v3, p1, Landroid/graphics/Rect;->top:I
    int-to-float v3, v3
    add-float/2addr v3, v0
    iget v4, p1, Landroid/graphics/Rect;->right:I
    int-to-float v4, v4
    iget v5, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawMaxShadowSize:F
    sub-float/2addr v4, v5
    iget p1, p1, Landroid/graphics/Rect;->bottom:I
    int-to-float p1, p1
    sub-float/2addr p1, v0
    invoke-virtual { v1, v2, v3, v4, p1 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 368
    invoke-virtual { p0 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p1
    iget-object v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    iget v0, v0, Landroid/graphics/RectF;->left:F
    float-to-int v0, v0
    iget-object v1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->top:F
    float-to-int v1, v1
    iget-object v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->right:F
    float-to-int v2, v2
    iget-object v3, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->bottom:F
    float-to-int v3, v3
  .line 369
    invoke-virtual { p1, v0, v1, v2, v3 }, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V
  .line 375
    invoke-direct { p0 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->buildShadowCorners()V
    return-void
.end method

.method private buildShadowCorners()V
  .registers 16
  .line 310
    new-instance v0, Landroid/graphics/RectF;
    iget v1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    neg-float v2, v1
    neg-float v3, v1
    invoke-direct { v0, v2, v3, v1, v1 }, Landroid/graphics/RectF;-><init>(FFFF)V
  .line 311
    new-instance v1, Landroid/graphics/RectF;
    invoke-direct { v1, v0 }, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V
  .line 312
    iget v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowSize:F
    neg-float v3, v2
    neg-float v2, v2
    invoke-virtual { v1, v3, v2 }, Landroid/graphics/RectF;->inset(FF)V
  .line 314
    iget-object v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPath:Landroid/graphics/Path;
    if-nez v2, :L0
  .line 315
    new-instance v2, Landroid/graphics/Path;
    invoke-direct { v2 }, Landroid/graphics/Path;-><init>()V
    iput-object v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPath:Landroid/graphics/Path;
    goto :L1
  :L0
  .line 317
    invoke-virtual { v2 }, Landroid/graphics/Path;->reset()V
  :L1
  .line 319
    iget-object v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPath:Landroid/graphics/Path;
    sget-object v3, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;
    invoke-virtual { v2, v3 }, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V
  .line 320
    iget-object v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPath:Landroid/graphics/Path;
    iget v3, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    neg-float v3, v3
    const/4 v4, 0
    invoke-virtual { v2, v3, v4 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 321
    iget-object v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPath:Landroid/graphics/Path;
    iget v3, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowSize:F
    neg-float v3, v3
    invoke-virtual { v2, v3, v4 }, Landroid/graphics/Path;->rLineTo(FF)V
  .line 323
    iget-object v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPath:Landroid/graphics/Path;
    const/high16 v3, 17204
    const/high16 v5, 17076
    const/4 v6, 0
    invoke-virtual { v2, v1, v3, v5, v6 }, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V
  .line 325
    iget-object v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPath:Landroid/graphics/Path;
    const/high16 v3, 17287
    const/high16 v5, -15692
    invoke-virtual { v2, v0, v3, v5, v6 }, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V
  .line 326
    iget-object v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPath:Landroid/graphics/Path;
    invoke-virtual { v2 }, Landroid/graphics/Path;->close()V
  .line 328
    iget v2, v1, Landroid/graphics/RectF;->top:F
    neg-float v10, v2
    cmpl-float v2, v10, v4
    const/4 v3, 3
    if-lez v2, :L2
  .line 330
    iget v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    div-float/2addr v2, v10
    const/high16 v5, 16256
    sub-float v7, v5, v2
    const/high16 v8, 16384
    div-float/2addr v7, v8
    add-float/2addr v7, v2
  .line 332
    iget-object v14, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPaint:Landroid/graphics/Paint;
    move v8, v7
    new-instance v7, Landroid/graphics/RadialGradient;
    iget v9, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowStartColor:I
    iget v11, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowMiddleColor:I
    iget v12, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowEndColor:I
    filled-new-array { v6, v9, v11, v12 }, [I
    move-result-object v11
    const/4 v9, 4
    new-array v12, v9, [F
    aput v4, v12, v6
    const/4 v4, 1
    aput v2, v12, v4
    const/4 v2, 2
    aput v8, v12, v2
    aput v5, v12, v3
    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    const/4 v8, 0
    const/4 v9, 0
    invoke-direct/range { v7 .. v13 }, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V
    invoke-virtual { v14, v7 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  :L2
  .line 345
    iget-object v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->edgeShadowPaint:Landroid/graphics/Paint;
    new-instance v7, Landroid/graphics/LinearGradient;
    iget v9, v0, Landroid/graphics/RectF;->top:F
    iget v11, v1, Landroid/graphics/RectF;->top:F
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowStartColor:I
    iget v1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowMiddleColor:I
    iget v4, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowEndColor:I
    filled-new-array { v0, v1, v4 }, [I
    move-result-object v12
    new-array v13, v3, [F
    fill-array-data v13, :L3
    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    const/4 v8, 0
    const/4 v10, 0
    invoke-direct/range { v7 .. v14 }, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V
    invoke-virtual { v2, v7 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 354
    iget-object v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->edgeShadowPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, v6 }, Landroid/graphics/Paint;->setAntiAlias(Z)V
    return-void
  :L3
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 63t
    0t 0t -128t 63t
  .end array-data
.end method

.method public static calculateHorizontalPadding(FFZ)F
  .registers 9
    if-eqz p2, :L0
    float-to-double v0, p0
    const-wide/high16 v2, 16368
  .line 182
    sget-wide v4, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->COS_45:D
    sub-double/2addr v2, v4
    float-to-double p0, p1
    mul-double/2addr v2, p0
    add-double/2addr v0, v2
    double-to-float p0, v0
  :L0
    return p0
.end method

.method public static calculateVerticalPadding(FFZ)F
  .registers 9
    const/high16 v0, 16320
    if-eqz p2, :L0
    mul-float/2addr p0, v0
    float-to-double v0, p0
    const-wide/high16 v2, 16368
  .line 173
    sget-wide v4, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->COS_45:D
    sub-double/2addr v2, v4
    float-to-double p0, p1
    mul-double/2addr v2, p0
    add-double/2addr v0, v2
    double-to-float p0, v0
    return p0
  :L0
    mul-float/2addr p0, v0
    return p0
.end method

.method private drawShadow(Landroid/graphics/Canvas;)V
  .registers 20
    move-object/from16 v0, p0
    move-object/from16 v1, p1
  .line 222
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->save()I
    move-result v7
  .line 223
    iget v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rotation:F
    iget-object v3, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    invoke-virtual { v3 }, Landroid/graphics/RectF;->centerX()F
    move-result v3
    iget-object v4, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    invoke-virtual { v4 }, Landroid/graphics/RectF;->centerY()F
    move-result v4
    invoke-virtual { v1, v2, v3, v4 }, Landroid/graphics/Canvas;->rotate(FFF)V
  .line 225
    iget v8, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    neg-float v2, v8
    iget v3, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowSize:F
    sub-float v3, v2, v3
  .line 227
    iget-object v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->width()F
    move-result v2
    const/high16 v4, 16384
    mul-float v9, v8, v4
    sub-float/2addr v2, v9
    const/4 v4, 0
    cmpl-float v2, v2, v4
    const/4 v5, 1
    const/4 v6, 0
    if-lez v2, :L0
    move v10, v5
    goto :L1
  :L0
    move v10, v6
  :L1
  .line 228
    iget-object v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    invoke-virtual { v2 }, Landroid/graphics/RectF;->height()F
    move-result v2
    sub-float/2addr v2, v9
    cmpl-float v2, v2, v4
    if-lez v2, :L2
    move v11, v5
    goto :L3
  :L2
    move v11, v6
  :L3
  .line 230
    iget v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawShadowSize:F
    const/high16 v4, 16000
    mul-float/2addr v4, v2
    sub-float v4, v2, v4
    const/high16 v5, 16128
    mul-float/2addr v5, v2
    sub-float v5, v2, v5
    const/high16 v12, 16256
    mul-float v6, v2, v12
    sub-float/2addr v2, v6
    add-float/2addr v5, v8
    div-float v13, v8, v5
    add-float/2addr v4, v8
    div-float v14, v8, v4
    add-float/2addr v2, v8
    div-float v15, v8, v2
  .line 239
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->save()I
    move-result v2
  .line 240
    iget-object v4, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    iget v4, v4, Landroid/graphics/RectF;->left:F
    add-float/2addr v4, v8
    iget-object v5, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->top:F
    add-float/2addr v5, v8
    invoke-virtual { v1, v4, v5 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 241
    invoke-virtual { v1, v13, v14 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 242
    iget-object v4, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPath:Landroid/graphics/Path;
    iget-object v5, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPaint:Landroid/graphics/Paint;
    invoke-virtual { v1, v4, v5 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    if-eqz v10, :L4
    div-float v4, v12, v13
  .line 245
    invoke-virtual { v1, v4, v12 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 246
    iget-object v4, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
  .line 249
    invoke-virtual { v4 }, Landroid/graphics/RectF;->width()F
    move-result v4
    sub-float/2addr v4, v9
    iget v5, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    neg-float v5, v5
    iget-object v6, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->edgeShadowPaint:Landroid/graphics/Paint;
    move/from16 v16, v2
    const/4 v2, 0
    move/from16 v17, v12
    move/from16 v12, v16
  .line 246
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
    goto :L5
  :L4
    move/from16 v17, v12
    move v12, v2
  :L5
  .line 253
    invoke-virtual { v1, v12 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  .line 255
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->save()I
    move-result v12
  .line 256
    iget-object v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->right:F
    sub-float/2addr v2, v8
    iget-object v4, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    iget v4, v4, Landroid/graphics/RectF;->bottom:F
    sub-float/2addr v4, v8
    invoke-virtual { v1, v2, v4 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 257
    invoke-virtual { v1, v13, v15 }, Landroid/graphics/Canvas;->scale(FF)V
    const/high16 v2, 17204
  .line 258
    invoke-virtual { v1, v2 }, Landroid/graphics/Canvas;->rotate(F)V
  .line 259
    iget-object v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPath:Landroid/graphics/Path;
    iget-object v4, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPaint:Landroid/graphics/Paint;
    invoke-virtual { v1, v2, v4 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    if-eqz v10, :L6
    div-float v2, v17, v13
    move/from16 v4, v17
  .line 262
    invoke-virtual { v1, v2, v4 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 263
    iget-object v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
  .line 266
    invoke-virtual { v2 }, Landroid/graphics/RectF;->width()F
    move-result v2
    sub-float v4, v2, v9
    iget v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    neg-float v2, v2
    iget v5, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowSize:F
    add-float/2addr v5, v2
    iget-object v6, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->edgeShadowPaint:Landroid/graphics/Paint;
    const/4 v2, 0
  .line 263
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  :L6
  .line 270
    invoke-virtual { v1, v12 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  .line 272
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->save()I
    move-result v10
  .line 273
    iget-object v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->left:F
    add-float/2addr v2, v8
    iget-object v4, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    iget v4, v4, Landroid/graphics/RectF;->bottom:F
    sub-float/2addr v4, v8
    invoke-virtual { v1, v2, v4 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 274
    invoke-virtual { v1, v13, v15 }, Landroid/graphics/Canvas;->scale(FF)V
    const/high16 v2, 17287
  .line 275
    invoke-virtual { v1, v2 }, Landroid/graphics/Canvas;->rotate(F)V
  .line 276
    iget-object v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPath:Landroid/graphics/Path;
    iget-object v4, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPaint:Landroid/graphics/Paint;
    invoke-virtual { v1, v2, v4 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    if-eqz v11, :L7
    const/high16 v4, 16256
    div-float v12, v4, v15
  .line 279
    invoke-virtual { v1, v12, v4 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 280
    iget-object v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
  .line 283
    invoke-virtual { v2 }, Landroid/graphics/RectF;->height()F
    move-result v2
    sub-float v4, v2, v9
    iget v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    neg-float v5, v2
    iget-object v6, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->edgeShadowPaint:Landroid/graphics/Paint;
    const/4 v2, 0
  .line 280
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  :L7
  .line 287
    invoke-virtual { v1, v10 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  .line 289
    invoke-virtual { v1 }, Landroid/graphics/Canvas;->save()I
    move-result v10
  .line 290
    iget-object v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->right:F
    sub-float/2addr v2, v8
    iget-object v4, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
    iget v4, v4, Landroid/graphics/RectF;->top:F
    add-float/2addr v4, v8
    invoke-virtual { v1, v2, v4 }, Landroid/graphics/Canvas;->translate(FF)V
  .line 291
    invoke-virtual { v1, v13, v14 }, Landroid/graphics/Canvas;->scale(FF)V
    const/high16 v2, 17076
  .line 292
    invoke-virtual { v1, v2 }, Landroid/graphics/Canvas;->rotate(F)V
  .line 293
    iget-object v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPath:Landroid/graphics/Path;
    iget-object v4, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPaint:Landroid/graphics/Paint;
    invoke-virtual { v1, v2, v4 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
    if-eqz v11, :L8
    const/high16 v4, 16256
    div-float v12, v4, v14
  .line 296
    invoke-virtual { v1, v12, v4 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 297
    iget-object v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->contentBounds:Landroid/graphics/RectF;
  .line 300
    invoke-virtual { v2 }, Landroid/graphics/RectF;->height()F
    move-result v2
    sub-float v4, v2, v9
    iget v2, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    neg-float v5, v2
    iget-object v6, v0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->edgeShadowPaint:Landroid/graphics/Paint;
    const/4 v2, 0
  .line 297
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V
  :L8
  .line 304
    invoke-virtual { v1, v10 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  .line 306
    invoke-virtual { v1, v7 }, Landroid/graphics/Canvas;->restoreToCount(I)V
    return-void
.end method

.method private static toEven(F)I
  .registers 3
  .line 104
    invoke-static { p0 }, Ljava/lang/Math;->round(F)I
    move-result p0
  .line 105
    rem-int/lit8 v0, p0, 2
    const/4 v1, 1
    if-ne v0, v1, :L0
    sub-int/2addr p0, v1
  :L0
    return p0
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 3
  .line 205
    iget-boolean v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->dirty:Z
    if-eqz v0, :L0
  .line 206
    invoke-virtual { p0 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->buildComponents(Landroid/graphics/Rect;)V
    const/4 v0, 0
  .line 207
    iput-boolean v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->dirty:Z
  :L0
  .line 209
    invoke-direct { p0, p1 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->drawShadow(Landroid/graphics/Canvas;)V
  .line 211
    invoke-super { p0, p1 }, Landroidx/appcompat/graphics/drawable/DrawableWrapperCompat;->draw(Landroid/graphics/Canvas;)V
    return-void
.end method

.method public getCornerRadius()F
  .registers 2
  .line 379
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    return v0
.end method

.method public getMaxShadowSize()F
  .registers 2
  .line 387
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawMaxShadowSize:F
    return v0
.end method

.method public getMinHeight()F
  .registers 6
  .line 396
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawMaxShadowSize:F
    iget v1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    const/high16 v2, 16320
    mul-float v3, v0, v2
    const/high16 v4, 16384
    div-float/2addr v3, v4
    add-float/2addr v1, v3
  .line 397
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    mul-float/2addr v0, v4
  .line 398
    iget v1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawMaxShadowSize:F
    mul-float/2addr v1, v2
    mul-float/2addr v1, v4
    add-float/2addr v0, v1
    return v0
.end method

.method public getMinWidth()F
  .registers 5
  .line 391
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawMaxShadowSize:F
    iget v1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    const/high16 v2, 16384
    div-float v3, v0, v2
    add-float/2addr v1, v3
    invoke-static { v0, v1 }, Ljava/lang/Math;->max(FF)F
    move-result v0
    mul-float/2addr v0, v2
  .line 392
    iget v1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawMaxShadowSize:F
    mul-float/2addr v1, v2
    add-float/2addr v0, v1
    return v0
.end method

.method public getOpacity()I
  .registers 2
    const/4 v0, -3
    return v0
.end method

.method public getPadding(Landroid/graphics/Rect;)Z
  .registers 6
  .line 158
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawMaxShadowSize:F
    iget v1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    iget-boolean v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->addPaddingForCorners:Z
  .line 161
    invoke-static { v0, v1, v2 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->calculateVerticalPadding(FFZ)F
    move-result v0
    float-to-double v0, v0
  .line 160
    invoke-static { v0, v1 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v0
    double-to-int v0, v0
  .line 162
    iget v1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawMaxShadowSize:F
    iget v2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    iget-boolean v3, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->addPaddingForCorners:Z
  .line 165
    invoke-static { v1, v2, v3 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->calculateHorizontalPadding(FFZ)F
    move-result v1
    float-to-double v1, v1
  .line 164
    invoke-static { v1, v2 }, Ljava/lang/Math;->ceil(D)D
    move-result-wide v1
    double-to-int v1, v1
  .line 166
    invoke-virtual { p1, v1, v0, v1, v0 }, Landroid/graphics/Rect;->set(IIII)V
    const/4 p1, 1
    return p1
.end method

.method public getShadowSize()F
  .registers 2
  .line 153
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawShadowSize:F
    return v0
.end method

.method protected onBoundsChange(Landroid/graphics/Rect;)V
  .registers 2
    const/4 p1, 1
  .line 122
    iput-boolean p1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->dirty:Z
    return-void
.end method

.method public setAddPaddingForCorners(Z)V
  .registers 2
  .line 109
    iput-boolean p1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->addPaddingForCorners:Z
  .line 110
    invoke-virtual { p0 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->invalidateSelf()V
    return-void
.end method

.method public setAlpha(I)V
  .registers 3
  .line 115
    invoke-super { p0, p1 }, Landroidx/appcompat/graphics/drawable/DrawableWrapperCompat;->setAlpha(I)V
  .line 116
    iget-object v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerShadowPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 117
    iget-object v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->edgeShadowPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setAlpha(I)V
    return-void
.end method

.method public setCornerRadius(F)V
  .registers 3
  .line 194
    invoke-static { p1 }, Ljava/lang/Math;->round(F)I
    move-result p1
    int-to-float p1, p1
  .line 195
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    cmpl-float v0, v0, p1
    if-nez v0, :L0
    return-void
  :L0
  .line 198
    iput p1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->cornerRadius:F
    const/4 p1, 1
  .line 199
    iput-boolean p1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->dirty:Z
  .line 200
    invoke-virtual { p0 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->invalidateSelf()V
    return-void
.end method

.method public setMaxShadowSize(F)V
  .registers 3
  .line 383
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawShadowSize:F
    invoke-virtual { p0, v0, p1 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->setShadowSize(FF)V
    return-void
.end method

.method public final setRotation(F)V
  .registers 3
  .line 215
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rotation:F
    cmpl-float v0, v0, p1
    if-eqz v0, :L0
  .line 216
    iput p1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rotation:F
  .line 217
    invoke-virtual { p0 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->invalidateSelf()V
  :L0
    return-void
.end method

.method public setShadowSize(F)V
  .registers 3
  .line 149
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawMaxShadowSize:F
    invoke-virtual { p0, p1, v0 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->setShadowSize(FF)V
    return-void
.end method

.method public setShadowSize(FF)V
  .registers 5
    const/4 v0, 0
    cmpg-float v1, p1, v0
    if-ltz v1, :L3
    cmpg-float v0, p2, v0
    if-ltz v0, :L3
  .line 129
    invoke-static { p1 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->toEven(F)I
    move-result p1
    int-to-float p1, p1
  .line 130
    invoke-static { p2 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->toEven(F)I
    move-result p2
    int-to-float p2, p2
    cmpl-float v0, p1, p2
    const/4 v1, 1
    if-lez v0, :L1
  .line 133
    iget-boolean p1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->printedShadowClipWarning:Z
    if-nez p1, :L0
  .line 134
    iput-boolean v1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->printedShadowClipWarning:Z
  :L0
    move p1, p2
  :L1
  .line 137
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawShadowSize:F
    cmpl-float v0, v0, p1
    if-nez v0, :L2
    iget v0, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawMaxShadowSize:F
    cmpl-float v0, v0, p2
    if-nez v0, :L2
    return-void
  :L2
  .line 140
    iput p1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawShadowSize:F
  .line 141
    iput p2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->rawMaxShadowSize:F
    const/high16 v0, 16320
    mul-float/2addr p1, v0
  .line 142
    invoke-static { p1 }, Ljava/lang/Math;->round(F)I
    move-result p1
    int-to-float p1, p1
    iput p1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->shadowSize:F
  .line 143
    iput p2, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->maxShadowSize:F
  .line 144
    iput-boolean v1, p0, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->dirty:Z
  .line 145
    invoke-virtual { p0 }, Lcom/google/android/material/shadow/ShadowDrawableWrapper;->invalidateSelf()V
    return-void
  :L3
  .line 127
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string p2, "invalid shadow size"
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
