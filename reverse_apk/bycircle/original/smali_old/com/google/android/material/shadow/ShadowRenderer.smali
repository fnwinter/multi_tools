.class public Lcom/google/android/material/shadow/ShadowRenderer;
.super Ljava/lang/Object;
.source "ShadowRenderer.java"

.field private final static COLOR_ALPHA_END:I = 0

.field private final static COLOR_ALPHA_MIDDLE:I = 20

.field private final static COLOR_ALPHA_START:I = 68

.field private final static cornerColors:[I

.field private final static cornerPositions:[F

.field private final static edgeColors:[I

.field private final static edgePositions:[F

.field private final cornerShadowPaint:Landroid/graphics/Paint;

.field private final edgeShadowPaint:Landroid/graphics/Paint;

.field private final scratch:Landroid/graphics/Path;

.field private shadowEndColor:I

.field private shadowMiddleColor:I

.field private final shadowPaint:Landroid/graphics/Paint;

.field private shadowStartColor:I

.field private final transparentPaint:Landroid/graphics/Paint;

.method static constructor <clinit>()V
  .registers 2
    const/4 v0, 3
  .line 60
    new-array v1, v0, [I
    sput-object v1, Lcom/google/android/material/shadow/ShadowRenderer;->edgeColors:[I
  .line 62
    new-array v0, v0, [F
    fill-array-data v0, :L0
    sput-object v0, Lcom/google/android/material/shadow/ShadowRenderer;->edgePositions:[F
    const/4 v0, 4
  .line 64
    new-array v1, v0, [I
    sput-object v1, Lcom/google/android/material/shadow/ShadowRenderer;->cornerColors:[I
  .line 66
    new-array v0, v0, [F
    fill-array-data v0, :L1
    sput-object v0, Lcom/google/android/material/shadow/ShadowRenderer;->cornerPositions:[F
    return-void
  :L0
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 63t
    0t 0t -128t 63t
  .end array-data
  :L1
  .array-data 4
    0t 0t 0t 0t
    0t 0t 0t 0t
    0t 0t 0t 63t
    0t 0t -128t 63t
  .end array-data
.end method

.method public constructor <init>()V
  .registers 2
    const/high16 v0, -256
  .line 72
    invoke-direct { p0, v0 }, Lcom/google/android/material/shadow/ShadowRenderer;-><init>(I)V
    return-void
.end method

.method public constructor <init>(I)V
  .registers 4
  .line 75
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 68
    new-instance v0, Landroid/graphics/Path;
    invoke-direct { v0 }, Landroid/graphics/Path;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/shadow/ShadowRenderer;->scratch:Landroid/graphics/Path;
  .line 69
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0 }, Landroid/graphics/Paint;-><init>()V
    iput-object v0, p0, Lcom/google/android/material/shadow/ShadowRenderer;->transparentPaint:Landroid/graphics/Paint;
  .line 76
    new-instance v1, Landroid/graphics/Paint;
    invoke-direct { v1 }, Landroid/graphics/Paint;-><init>()V
    iput-object v1, p0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowPaint:Landroid/graphics/Paint;
  .line 77
    invoke-virtual { p0, p1 }, Lcom/google/android/material/shadow/ShadowRenderer;->setShadowColor(I)V
    const/4 p1, 0
  .line 79
    invoke-virtual { v0, p1 }, Landroid/graphics/Paint;->setColor(I)V
  .line 80
    new-instance p1, Landroid/graphics/Paint;
    const/4 v0, 4
    invoke-direct { p1, v0 }, Landroid/graphics/Paint;-><init>(I)V
    iput-object p1, p0, Lcom/google/android/material/shadow/ShadowRenderer;->cornerShadowPaint:Landroid/graphics/Paint;
  .line 81
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 83
    new-instance v0, Landroid/graphics/Paint;
    invoke-direct { v0, p1 }, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V
    iput-object v0, p0, Lcom/google/android/material/shadow/ShadowRenderer;->edgeShadowPaint:Landroid/graphics/Paint;
    return-void
.end method

.method public drawCornerShadow(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Landroid/graphics/RectF;IFF)V
  .registers 27
    move-object/from16 v0, p0
    move-object/from16 v7, p1
    move-object/from16 v2, p3
    move/from16 v1, p4
    move/from16 v4, p6
    const/4 v3, 0
    cmpg-float v5, v4, v3
    const/4 v6, 1
    const/4 v8, 0
    if-gez v5, :L0
    move v5, v6
    goto :L1
  :L0
    move v5, v8
  :L1
  .line 132
    iget-object v9, v0, Lcom/google/android/material/shadow/ShadowRenderer;->scratch:Landroid/graphics/Path;
    const/4 v10, 3
    const/4 v11, 2
    if-eqz v5, :L2
  .line 135
    sget-object v12, Lcom/google/android/material/shadow/ShadowRenderer;->cornerColors:[I
    aput v8, v12, v8
  .line 136
    iget v8, v0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowEndColor:I
    aput v8, v12, v6
  .line 137
    iget v8, v0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowMiddleColor:I
    aput v8, v12, v11
  .line 138
    iget v8, v0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowStartColor:I
    aput v8, v12, v10
    move/from16 v12, p5
    goto :L3
  :L2
  .line 141
    invoke-virtual { v9 }, Landroid/graphics/Path;->rewind()V
  .line 142
    invoke-virtual/range { p3 .. p3 }, Landroid/graphics/RectF;->centerX()F
    move-result v12
    invoke-virtual/range { p3 .. p3 }, Landroid/graphics/RectF;->centerY()F
    move-result v13
    invoke-virtual { v9, v12, v13 }, Landroid/graphics/Path;->moveTo(FF)V
    move/from16 v12, p5
  .line 143
    invoke-virtual { v9, v2, v12, v4 }, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FF)V
  .line 144
    invoke-virtual { v9 }, Landroid/graphics/Path;->close()V
    neg-int v13, v1
    int-to-float v13, v13
  .line 146
    invoke-virtual { v2, v13, v13 }, Landroid/graphics/RectF;->inset(FF)V
  .line 147
    sget-object v13, Lcom/google/android/material/shadow/ShadowRenderer;->cornerColors:[I
    aput v8, v13, v8
  .line 148
    iget v8, v0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowStartColor:I
    aput v8, v13, v6
  .line 149
    iget v8, v0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowMiddleColor:I
    aput v8, v13, v11
  .line 150
    iget v8, v0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowEndColor:I
    aput v8, v13, v10
  :L3
  .line 153
    invoke-virtual/range { p3 .. p3 }, Landroid/graphics/RectF;->width()F
    move-result v8
    const/high16 v10, 16384
    div-float v16, v8, v10
    cmpg-float v3, v16, v3
    if-gtz v3, :L4
    return-void
  :L4
    int-to-float v1, v1
    div-float v1, v1, v16
    const/high16 v3, 16256
    sub-float v1, v3, v1
    sub-float v8, v3, v1
    div-float/2addr v8, v10
    add-float/2addr v8, v1
  .line 161
    sget-object v18, Lcom/google/android/material/shadow/ShadowRenderer;->cornerPositions:[F
    aput v1, v18, v6
  .line 162
    aput v8, v18, v11
  .line 163
    new-instance v1, Landroid/graphics/RadialGradient;
  .line 165
    invoke-virtual/range { p3 .. p3 }, Landroid/graphics/RectF;->centerX()F
    move-result v14
  .line 166
    invoke-virtual/range { p3 .. p3 }, Landroid/graphics/RectF;->centerY()F
    move-result v15
    sget-object v17, Lcom/google/android/material/shadow/ShadowRenderer;->cornerColors:[I
    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    move-object v13, v1
    invoke-direct/range { v13 .. v19 }, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V
  .line 171
    iget-object v6, v0, Lcom/google/android/material/shadow/ShadowRenderer;->cornerShadowPaint:Landroid/graphics/Paint;
    invoke-virtual { v6, v1 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 172
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->save()I
  .line 173
    invoke-virtual/range { p1 .. p2 }, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V
  .line 174
    invoke-virtual/range { p3 .. p3 }, Landroid/graphics/RectF;->height()F
    move-result v1
    invoke-virtual/range { p3 .. p3 }, Landroid/graphics/RectF;->width()F
    move-result v6
    div-float/2addr v1, v6
    invoke-virtual { v7, v3, v1 }, Landroid/graphics/Canvas;->scale(FF)V
    if-nez v5, :L5
  .line 177
    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;
    invoke-virtual { v7, v9, v1 }, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z
  .line 179
    iget-object v1, v0, Lcom/google/android/material/shadow/ShadowRenderer;->transparentPaint:Landroid/graphics/Paint;
    invoke-virtual { v7, v9, v1 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L5
    const/4 v5, 1
  .line 182
    iget-object v6, v0, Lcom/google/android/material/shadow/ShadowRenderer;->cornerShadowPaint:Landroid/graphics/Paint;
    move-object/from16 v1, p1
    move-object/from16 v2, p3
    move/from16 v3, p5
    move/from16 v4, p6
    invoke-virtual/range { v1 .. v6 }, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V
  .line 183
    invoke-virtual/range { p1 .. p1 }, Landroid/graphics/Canvas;->restore()V
    return-void
.end method

.method public drawEdgeShadow(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Landroid/graphics/RectF;I)V
  .registers 14
  .line 96
    iget v0, p3, Landroid/graphics/RectF;->bottom:F
    int-to-float v1, p4
    add-float/2addr v0, v1
    iput v0, p3, Landroid/graphics/RectF;->bottom:F
    neg-int p4, p4
    int-to-float p4, p4
    const/4 v0, 0
  .line 97
    invoke-virtual { p3, v0, p4 }, Landroid/graphics/RectF;->offset(FF)V
  .line 99
    sget-object v6, Lcom/google/android/material/shadow/ShadowRenderer;->edgeColors:[I
    const/4 p4, 0
    iget v0, p0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowEndColor:I
    aput v0, v6, p4
    const/4 p4, 1
  .line 100
    iget v0, p0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowMiddleColor:I
    aput v0, v6, p4
    const/4 p4, 2
  .line 101
    iget v0, p0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowStartColor:I
    aput v0, v6, p4
  .line 103
    iget-object p4, p0, Lcom/google/android/material/shadow/ShadowRenderer;->edgeShadowPaint:Landroid/graphics/Paint;
    new-instance v0, Landroid/graphics/LinearGradient;
    iget v2, p3, Landroid/graphics/RectF;->left:F
    iget v3, p3, Landroid/graphics/RectF;->top:F
    iget v4, p3, Landroid/graphics/RectF;->left:F
    iget v5, p3, Landroid/graphics/RectF;->bottom:F
    sget-object v7, Lcom/google/android/material/shadow/ShadowRenderer;->edgePositions:[F
    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;
    move-object v1, v0
    invoke-direct/range { v1 .. v8 }, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V
    invoke-virtual { p4, v0 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 113
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 114
    invoke-virtual { p1, p2 }, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V
  .line 115
    iget-object p2, p0, Lcom/google/android/material/shadow/ShadowRenderer;->edgeShadowPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, p3, p2 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
  .line 116
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
    return-void
.end method

.method public drawInnerCornerShadow(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Landroid/graphics/RectF;IFF[F)V
  .registers 15
    const/4 v0, 0
    cmpl-float v0, p6, v0
    if-lez v0, :L0
    add-float/2addr p5, p6
    neg-float p6, p6
  :L0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move v4, p4
    move v5, p5
    move v6, p6
  .line 199
    invoke-virtual/range { v0 .. v6 }, Lcom/google/android/material/shadow/ShadowRenderer;->drawCornerShadow(Landroid/graphics/Canvas;Landroid/graphics/Matrix;Landroid/graphics/RectF;IFF)V
  .line 201
    iget-object p4, p0, Lcom/google/android/material/shadow/ShadowRenderer;->scratch:Landroid/graphics/Path;
  .line 202
    invoke-virtual { p4 }, Landroid/graphics/Path;->rewind()V
    const/4 v0, 0
  .line 203
    aget v0, p7, v0
    const/4 v1, 1
    aget p7, p7, v1
    invoke-virtual { p4, v0, p7 }, Landroid/graphics/Path;->moveTo(FF)V
  .line 204
    invoke-virtual { p4, p3, p5, p6 }, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FF)V
  .line 205
    invoke-virtual { p4 }, Landroid/graphics/Path;->close()V
  .line 207
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 208
    invoke-virtual { p1, p2 }, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V
  .line 209
    invoke-virtual { p3 }, Landroid/graphics/RectF;->height()F
    move-result p2
    invoke-virtual { p3 }, Landroid/graphics/RectF;->width()F
    move-result p3
    div-float/2addr p2, p3
    const/high16 p3, 16256
    invoke-virtual { p1, p3, p2 }, Landroid/graphics/Canvas;->scale(FF)V
  .line 211
    iget-object p2, p0, Lcom/google/android/material/shadow/ShadowRenderer;->transparentPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, p4, p2 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  .line 212
    iget-object p2, p0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, p4, p2 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  .line 213
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
    return-void
.end method

.method public getShadowPaint()Landroid/graphics/Paint;
  .registers 2
  .line 218
    iget-object v0, p0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowPaint:Landroid/graphics/Paint;
    return-object v0
.end method

.method public setShadowColor(I)V
  .registers 3
    const/16 v0, 68
  .line 87
    invoke-static { p1, v0 }, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowStartColor:I
    const/16 v0, 20
  .line 88
    invoke-static { p1, v0 }, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I
    move-result v0
    iput v0, p0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowMiddleColor:I
    const/4 v0, 0
  .line 89
    invoke-static { p1, v0 }, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I
    move-result p1
    iput p1, p0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowEndColor:I
  .line 90
    iget-object p1, p0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowPaint:Landroid/graphics/Paint;
    iget v0, p0, Lcom/google/android/material/shadow/ShadowRenderer;->shadowStartColor:I
    invoke-virtual { p1, v0 }, Landroid/graphics/Paint;->setColor(I)V
    return-void
.end method
