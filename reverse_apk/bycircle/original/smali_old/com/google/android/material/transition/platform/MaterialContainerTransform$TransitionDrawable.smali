.class final Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "MaterialContainerTransform.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/transition/platform/MaterialContainerTransform;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 26
  name = "TransitionDrawable"
.end annotation

.field private final static COMPAT_SHADOW_COLOR:I = -7829368

.field private final static SHADOW_COLOR:I = 754974720

.field private final static SHADOW_DX_MULTIPLIER_ADJUSTMENT:F = 0.3F

.field private final static SHADOW_DY_MULTIPLIER_ADJUSTMENT:F = 1.5F

.field private final compatShadowDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;

.field private final containerPaint:Landroid/graphics/Paint;

.field private currentElevation:F

.field private currentElevationDy:F

.field private final currentEndBounds:Landroid/graphics/RectF;

.field private final currentEndBoundsMasked:Landroid/graphics/RectF;

.field private currentMaskBounds:Landroid/graphics/RectF;

.field private final currentStartBounds:Landroid/graphics/RectF;

.field private final currentStartBoundsMasked:Landroid/graphics/RectF;

.field private final debugPaint:Landroid/graphics/Paint;

.field private final debugPath:Landroid/graphics/Path;

.field private final displayHeight:F

.field private final displayWidth:F

.field private final drawDebugEnabled:Z

.field private final elevationShadowEnabled:Z

.field private final endBounds:Landroid/graphics/RectF;

.field private final endContainerPaint:Landroid/graphics/Paint;

.field private final endElevation:F

.field private final endShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;

.field private final endView:Landroid/view/View;

.field private final entering:Z

.field private final fadeModeEvaluator:Lcom/google/android/material/transition/platform/FadeModeEvaluator;

.field private fadeModeResult:Lcom/google/android/material/transition/platform/FadeModeResult;

.field private final fitModeEvaluator:Lcom/google/android/material/transition/platform/FitModeEvaluator;

.field private fitModeResult:Lcom/google/android/material/transition/platform/FitModeResult;

.field private final maskEvaluator:Lcom/google/android/material/transition/platform/MaskEvaluator;

.field private final motionPathLength:F

.field private final motionPathMeasure:Landroid/graphics/PathMeasure;

.field private final motionPathPosition:[F

.field private progress:F

.field private final progressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;

.field private final scrimPaint:Landroid/graphics/Paint;

.field private final shadowPaint:Landroid/graphics/Paint;

.field private final startBounds:Landroid/graphics/RectF;

.field private final startContainerPaint:Landroid/graphics/Paint;

.field private final startElevation:F

.field private final startShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;

.field private final startView:Landroid/view/View;

.method private constructor <init>(Landroid/transition/PathMotion;Landroid/view/View;Landroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearanceModel;FLandroid/view/View;Landroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearanceModel;FIIIIZZLcom/google/android/material/transition/platform/FadeModeEvaluator;Lcom/google/android/material/transition/platform/FitModeEvaluator;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;Z)V
  .registers 33
    move-object v0, p0
    move-object/from16 v1, p3
  .line 1158
    invoke-direct { p0 }, Landroid/graphics/drawable/Drawable;-><init>()V
  .line 1100
    new-instance v2, Landroid/graphics/Paint;
    invoke-direct { v2 }, Landroid/graphics/Paint;-><init>()V
    iput-object v2, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->containerPaint:Landroid/graphics/Paint;
  .line 1101
    new-instance v3, Landroid/graphics/Paint;
    invoke-direct { v3 }, Landroid/graphics/Paint;-><init>()V
    iput-object v3, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->startContainerPaint:Landroid/graphics/Paint;
  .line 1102
    new-instance v4, Landroid/graphics/Paint;
    invoke-direct { v4 }, Landroid/graphics/Paint;-><init>()V
    iput-object v4, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->endContainerPaint:Landroid/graphics/Paint;
  .line 1103
    new-instance v5, Landroid/graphics/Paint;
    invoke-direct { v5 }, Landroid/graphics/Paint;-><init>()V
    iput-object v5, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->shadowPaint:Landroid/graphics/Paint;
  .line 1104
    new-instance v5, Landroid/graphics/Paint;
    invoke-direct { v5 }, Landroid/graphics/Paint;-><init>()V
    iput-object v5, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->scrimPaint:Landroid/graphics/Paint;
  .line 1107
    new-instance v6, Lcom/google/android/material/transition/platform/MaskEvaluator;
    invoke-direct { v6 }, Lcom/google/android/material/transition/platform/MaskEvaluator;-><init>()V
    iput-object v6, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->maskEvaluator:Lcom/google/android/material/transition/platform/MaskEvaluator;
    const/4 v6, 2
  .line 1110
    new-array v7, v6, [F
    iput-object v7, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->motionPathPosition:[F
  .line 1117
    new-instance v8, Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-direct { v8 }, Lcom/google/android/material/shape/MaterialShapeDrawable;-><init>()V
    iput-object v8, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->compatShadowDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
  .line 1128
    new-instance v9, Landroid/graphics/Paint;
    invoke-direct { v9 }, Landroid/graphics/Paint;-><init>()V
    iput-object v9, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->debugPaint:Landroid/graphics/Paint;
  .line 1129
    new-instance v10, Landroid/graphics/Path;
    invoke-direct { v10 }, Landroid/graphics/Path;-><init>()V
    iput-object v10, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->debugPath:Landroid/graphics/Path;
    move-object v10, p2
  .line 1159
    iput-object v10, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->startView:Landroid/view/View;
  .line 1160
    iput-object v1, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->startBounds:Landroid/graphics/RectF;
    move-object/from16 v11, p4
  .line 1161
    iput-object v11, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->startShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    move/from16 v11, p5
  .line 1162
    iput v11, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->startElevation:F
    move-object/from16 v11, p6
  .line 1163
    iput-object v11, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->endView:Landroid/view/View;
    move-object/from16 v11, p7
  .line 1164
    iput-object v11, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->endBounds:Landroid/graphics/RectF;
    move-object/from16 v12, p8
  .line 1165
    iput-object v12, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->endShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    move/from16 v12, p9
  .line 1166
    iput v12, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->endElevation:F
    move/from16 v12, p14
  .line 1167
    iput-boolean v12, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->entering:Z
    move/from16 v12, p15
  .line 1168
    iput-boolean v12, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->elevationShadowEnabled:Z
    move-object/from16 v12, p16
  .line 1169
    iput-object v12, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fadeModeEvaluator:Lcom/google/android/material/transition/platform/FadeModeEvaluator;
    move-object/from16 v12, p17
  .line 1170
    iput-object v12, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeEvaluator:Lcom/google/android/material/transition/platform/FitModeEvaluator;
    move-object/from16 v12, p18
  .line 1171
    iput-object v12, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->progressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    move/from16 v12, p19
  .line 1172
    iput-boolean v12, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawDebugEnabled:Z
  .line 1175
    invoke-virtual { p2 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v10
    const-string v12, "window"
    invoke-virtual { v10, v12 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v10
    check-cast v10, Landroid/view/WindowManager;
  .line 1176
    new-instance v12, Landroid/util/DisplayMetrics;
    invoke-direct { v12 }, Landroid/util/DisplayMetrics;-><init>()V
  .line 1177
    invoke-interface { v10 }, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;
    move-result-object v10
    invoke-virtual { v10, v12 }, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V
  .line 1178
    iget v10, v12, Landroid/util/DisplayMetrics;->widthPixels:I
    int-to-float v10, v10
    iput v10, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->displayWidth:F
  .line 1179
    iget v10, v12, Landroid/util/DisplayMetrics;->heightPixels:I
    int-to-float v10, v10
    iput v10, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->displayHeight:F
    move/from16 v10, p10
  .line 1181
    invoke-virtual { v2, v10 }, Landroid/graphics/Paint;->setColor(I)V
    move/from16 v2, p11
  .line 1182
    invoke-virtual { v3, v2 }, Landroid/graphics/Paint;->setColor(I)V
    move/from16 v2, p12
  .line 1183
    invoke-virtual { v4, v2 }, Landroid/graphics/Paint;->setColor(I)V
    const/4 v2, 0
  .line 1185
    invoke-static { v2 }, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v3
    invoke-virtual { v8, v3 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setFillColor(Landroid/content/res/ColorStateList;)V
  .line 1186
    invoke-virtual { v8, v6 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShadowCompatibilityMode(I)V
  .line 1188
    invoke-virtual { v8, v2 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShadowBitmapDrawingEnable(Z)V
    const v3, -7829368
  .line 1189
    invoke-virtual { v8, v3 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShadowColor(I)V
  .line 1191
    new-instance v3, Landroid/graphics/RectF;
    invoke-direct { v3, v1 }, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V
    iput-object v3, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBounds:Landroid/graphics/RectF;
  .line 1192
    new-instance v4, Landroid/graphics/RectF;
    invoke-direct { v4, v3 }, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V
    iput-object v4, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBoundsMasked:Landroid/graphics/RectF;
  .line 1193
    new-instance v4, Landroid/graphics/RectF;
    invoke-direct { v4, v3 }, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V
    iput-object v4, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBounds:Landroid/graphics/RectF;
  .line 1194
    new-instance v3, Landroid/graphics/RectF;
    invoke-direct { v3, v4 }, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V
    iput-object v3, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBoundsMasked:Landroid/graphics/RectF;
  .line 1197
    invoke-static/range { p3 .. p3 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->getMotionPathPoint(Landroid/graphics/RectF;)Landroid/graphics/PointF;
    move-result-object v3
  .line 1198
    invoke-static/range { p7 .. p7 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->getMotionPathPoint(Landroid/graphics/RectF;)Landroid/graphics/PointF;
    move-result-object v4
  .line 1199
    iget v6, v3, Landroid/graphics/PointF;->x:F
    iget v3, v3, Landroid/graphics/PointF;->y:F
    iget v8, v4, Landroid/graphics/PointF;->x:F
    iget v4, v4, Landroid/graphics/PointF;->y:F
    move-object v10, p1
    invoke-virtual { p1, v6, v3, v8, v4 }, Landroid/transition/PathMotion;->getPath(FFFF)Landroid/graphics/Path;
    move-result-object v3
  .line 1200
    new-instance v4, Landroid/graphics/PathMeasure;
    invoke-direct { v4, v3, v2 }, Landroid/graphics/PathMeasure;-><init>(Landroid/graphics/Path;Z)V
    iput-object v4, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->motionPathMeasure:Landroid/graphics/PathMeasure;
  .line 1201
    invoke-virtual { v4 }, Landroid/graphics/PathMeasure;->getLength()F
    move-result v3
    iput v3, v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->motionPathLength:F
  .line 1206
    invoke-virtual/range { p3 .. p3 }, Landroid/graphics/RectF;->centerX()F
    move-result v3
    aput v3, v7, v2
    const/4 v2, 1
  .line 1207
    iget v1, v1, Landroid/graphics/RectF;->top:F
    aput v1, v7, v2
  .line 1209
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;
    invoke-virtual { v5, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
  .line 1210
    invoke-static/range { p13 .. p13 }, Lcom/google/android/material/transition/platform/TransitionUtils;->createColorShader(I)Landroid/graphics/Shader;
    move-result-object v1
    invoke-virtual { v5, v1 }, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;
  .line 1212
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;
    invoke-virtual { v9, v1 }, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V
    const/high16 v1, 16672
  .line 1213
    invoke-virtual { v9, v1 }, Landroid/graphics/Paint;->setStrokeWidth(F)V
    const/4 v1, 0
  .line 1216
    invoke-direct { p0, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->updateProgress(F)V
    return-void
.end method

.method synthetic constructor <init>(Landroid/transition/PathMotion;Landroid/view/View;Landroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearanceModel;FLandroid/view/View;Landroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearanceModel;FIIIIZZLcom/google/android/material/transition/platform/FadeModeEvaluator;Lcom/google/android/material/transition/platform/FitModeEvaluator;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;ZLcom/google/android/material/transition/platform/MaterialContainerTransform$1;)V
  .registers 21
  .line 1077
    invoke-direct/range { p0 .. p19 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;-><init>(Landroid/transition/PathMotion;Landroid/view/View;Landroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearanceModel;FLandroid/view/View;Landroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearanceModel;FIIIIZZLcom/google/android/material/transition/platform/FadeModeEvaluator;Lcom/google/android/material/transition/platform/FitModeEvaluator;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;Z)V
    return-void
.end method

.method static synthetic access$200(Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;F)V
  .registers 2
  .line 1077
    invoke-direct { p0, p1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->setProgress(F)V
    return-void
.end method

.method static synthetic access$800(Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;)Landroid/view/View;
  .registers 1
  .line 1077
    iget-object p0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->startView:Landroid/view/View;
    return-object p0
.end method

.method static synthetic access$900(Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;)Landroid/view/View;
  .registers 1
  .line 1077
    iget-object p0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->endView:Landroid/view/View;
    return-object p0
.end method

.method private static calculateElevationDxMultiplier(Landroid/graphics/RectF;F)F
  .registers 3
  .line 1491
    invoke-virtual { p0 }, Landroid/graphics/RectF;->centerX()F
    move-result p0
    const/high16 v0, 16384
    div-float/2addr p1, v0
    div-float/2addr p0, p1
    const/high16 p1, 16256
    sub-float/2addr p0, p1
    const p1, 1050253722
    mul-float/2addr p0, p1
    return p0
.end method

.method private static calculateElevationDyMultiplier(Landroid/graphics/RectF;F)F
  .registers 2
  .line 1503
    invoke-virtual { p0 }, Landroid/graphics/RectF;->centerY()F
    move-result p0
    div-float/2addr p0, p1
    const/high16 p1, 16320
    mul-float/2addr p0, p1
    return p0
.end method

.method private drawDebugCumulativePath(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Path;I)V
  .registers 7
  .line 1508
    invoke-static { p2 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->getMotionPathPoint(Landroid/graphics/RectF;)Landroid/graphics/PointF;
    move-result-object p2
  .line 1509
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->progress:F
    const/4 v1, 0
    cmpl-float v0, v0, v1
    if-nez v0, :L0
  .line 1510
    invoke-virtual { p3 }, Landroid/graphics/Path;->reset()V
  .line 1511
    iget p1, p2, Landroid/graphics/PointF;->x:F
    iget p2, p2, Landroid/graphics/PointF;->y:F
    invoke-virtual { p3, p1, p2 }, Landroid/graphics/Path;->moveTo(FF)V
    goto :L1
  :L0
  .line 1513
    iget v0, p2, Landroid/graphics/PointF;->x:F
    iget p2, p2, Landroid/graphics/PointF;->y:F
    invoke-virtual { p3, v0, p2 }, Landroid/graphics/Path;->lineTo(FF)V
  .line 1514
    iget-object p2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->debugPaint:Landroid/graphics/Paint;
    invoke-virtual { p2, p4 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1515
    iget-object p2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->debugPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, p3, p2 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L1
    return-void
.end method

.method private drawDebugRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;I)V
  .registers 5
  .line 1520
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->debugPaint:Landroid/graphics/Paint;
    invoke-virtual { v0, p3 }, Landroid/graphics/Paint;->setColor(I)V
  .line 1521
    iget-object p3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->debugPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, p2, p3 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    return-void
.end method

.method private drawElevationShadow(Landroid/graphics/Canvas;)V
  .registers 4
  .line 1257
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
  .line 1258
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->maskEvaluator:Lcom/google/android/material/transition/platform/MaskEvaluator;
    invoke-virtual { v0 }, Lcom/google/android/material/transition/platform/MaskEvaluator;->getPath()Landroid/graphics/Path;
    move-result-object v0
    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;Landroid/graphics/Region$Op;)Z
  .line 1260
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 28
    if-le v0, v1, :L0
  .line 1261
    invoke-direct { p0, p1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawElevationShadowWithPaintShadowLayer(Landroid/graphics/Canvas;)V
    goto :L1
  :L0
  .line 1263
    invoke-direct { p0, p1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawElevationShadowWithMaterialShapeDrawable(Landroid/graphics/Canvas;)V
  :L1
  .line 1266
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->restore()V
    return-void
.end method

.method private drawElevationShadowWithMaterialShapeDrawable(Landroid/graphics/Canvas;)V
  .registers 7
  .line 1284
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->compatShadowDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentMaskBounds:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->left:F
    float-to-int v1, v1
    iget-object v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentMaskBounds:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->top:F
    float-to-int v2, v2
    iget-object v3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentMaskBounds:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->right:F
    float-to-int v3, v3
    iget-object v4, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentMaskBounds:Landroid/graphics/RectF;
    iget v4, v4, Landroid/graphics/RectF;->bottom:F
    float-to-int v4, v4
    invoke-virtual { v0, v1, v2, v3, v4 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setBounds(IIII)V
  .line 1289
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->compatShadowDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentElevation:F
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setElevation(F)V
  .line 1290
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->compatShadowDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentElevationDy:F
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShadowVerticalOffset(I)V
  .line 1291
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->compatShadowDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->maskEvaluator:Lcom/google/android/material/transition/platform/MaskEvaluator;
    invoke-virtual { v1 }, Lcom/google/android/material/transition/platform/MaskEvaluator;->getCurrentShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .line 1292
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->compatShadowDrawable:Lcom/google/android/material/shape/MaterialShapeDrawable;
    invoke-virtual { v0, p1 }, Lcom/google/android/material/shape/MaterialShapeDrawable;->draw(Landroid/graphics/Canvas;)V
    return-void
.end method

.method private drawElevationShadowWithPaintShadowLayer(Landroid/graphics/Canvas;)V
  .registers 5
  .line 1270
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->maskEvaluator:Lcom/google/android/material/transition/platform/MaskEvaluator;
  .line 1271
    invoke-virtual { v0 }, Lcom/google/android/material/transition/platform/MaskEvaluator;->getCurrentShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v0
  .line 1272
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentMaskBounds:Landroid/graphics/RectF;
    invoke-virtual { v0, v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->isRoundRect(Landroid/graphics/RectF;)Z
    move-result v1
    if-eqz v1, :L0
  .line 1275
    invoke-virtual { v0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->getTopLeftCornerSize()Lcom/google/android/material/shape/CornerSize;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentMaskBounds:Landroid/graphics/RectF;
    invoke-interface { v0, v1 }, Lcom/google/android/material/shape/CornerSize;->getCornerSize(Landroid/graphics/RectF;)F
    move-result v0
  .line 1276
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentMaskBounds:Landroid/graphics/RectF;
    iget-object v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->shadowPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v1, v0, v0, v2 }, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    goto :L1
  :L0
  .line 1279
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->maskEvaluator:Lcom/google/android/material/transition/platform/MaskEvaluator;
    invoke-virtual { v0 }, Lcom/google/android/material/transition/platform/MaskEvaluator;->getPath()Landroid/graphics/Path;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->shadowPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V
  :L1
    return-void
.end method

.method private drawEndView(Landroid/graphics/Canvas;)V
  .registers 10
  .line 1315
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->endContainerPaint:Landroid/graphics/Paint;
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->maybeDrawContainerColor(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
  .line 1318
    invoke-virtual { p0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v2
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBounds:Landroid/graphics/RectF;
    iget v3, v0, Landroid/graphics/RectF;->left:F
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBounds:Landroid/graphics/RectF;
    iget v4, v0, Landroid/graphics/RectF;->top:F
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeResult:Lcom/google/android/material/transition/platform/FitModeResult;
    iget v5, v0, Lcom/google/android/material/transition/platform/FitModeResult;->endScale:F
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fadeModeResult:Lcom/google/android/material/transition/platform/FadeModeResult;
    iget v6, v0, Lcom/google/android/material/transition/platform/FadeModeResult;->endAlpha:I
    new-instance v7, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable$2;
    invoke-direct { v7, p0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable$2;-><init>(Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;)V
    move-object v1, p1
  .line 1316
    invoke-static/range { v1 .. v7 }, Lcom/google/android/material/transition/platform/TransitionUtils;->transform(Landroid/graphics/Canvas;Landroid/graphics/Rect;FFFILcom/google/android/material/canvas/CanvasCompat$CanvasOperation;)V
    return-void
.end method

.method private drawStartView(Landroid/graphics/Canvas;)V
  .registers 10
  .line 1297
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->startContainerPaint:Landroid/graphics/Paint;
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->maybeDrawContainerColor(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
  .line 1300
    invoke-virtual { p0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v2
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBounds:Landroid/graphics/RectF;
    iget v3, v0, Landroid/graphics/RectF;->left:F
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBounds:Landroid/graphics/RectF;
    iget v4, v0, Landroid/graphics/RectF;->top:F
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeResult:Lcom/google/android/material/transition/platform/FitModeResult;
    iget v5, v0, Lcom/google/android/material/transition/platform/FitModeResult;->startScale:F
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fadeModeResult:Lcom/google/android/material/transition/platform/FadeModeResult;
    iget v6, v0, Lcom/google/android/material/transition/platform/FadeModeResult;->startAlpha:I
    new-instance v7, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable$1;
    invoke-direct { v7, p0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable$1;-><init>(Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;)V
    move-object v1, p1
  .line 1298
    invoke-static/range { v1 .. v7 }, Lcom/google/android/material/transition/platform/TransitionUtils;->transform(Landroid/graphics/Canvas;Landroid/graphics/Rect;FFFILcom/google/android/material/canvas/CanvasCompat$CanvasOperation;)V
    return-void
.end method

.method private static getMotionPathPoint(Landroid/graphics/RectF;)Landroid/graphics/PointF;
  .registers 3
  .line 1473
    new-instance v0, Landroid/graphics/PointF;
    invoke-virtual { p0 }, Landroid/graphics/RectF;->centerX()F
    move-result v1
    iget p0, p0, Landroid/graphics/RectF;->top:F
    invoke-direct { v0, v1, p0 }, Landroid/graphics/PointF;-><init>(FF)V
    return-object v0
.end method

.method private maybeDrawContainerColor(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
  .registers 4
  .line 1335
    invoke-virtual { p2 }, Landroid/graphics/Paint;->getColor()I
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p2 }, Landroid/graphics/Paint;->getAlpha()I
    move-result v0
    if-lez v0, :L0
  .line 1336
    invoke-virtual { p0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    invoke-virtual { p1, v0, p2 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V
  :L0
    return-void
.end method

.method private setProgress(F)V
  .registers 3
  .line 1355
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->progress:F
    cmpl-float v0, v0, p1
    if-eqz v0, :L0
  .line 1356
    invoke-direct { p0, p1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->updateProgress(F)V
  :L0
    return-void
.end method

.method private updateProgress(F)V
  .registers 14
  .line 1361
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->progress:F
  .line 1364
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->scrimPaint:Landroid/graphics/Paint;
    iget-boolean v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->entering:Z
    const/high16 v2, 17279
    const/4 v8, 0
    if-eqz v1, :L0
    invoke-static { v8, v2, p1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->lerp(FFF)F
    move-result v1
    goto :L1
  :L0
    invoke-static { v2, v8, p1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->lerp(FFF)F
    move-result v1
  :L1
    float-to-int v1, v1
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAlpha(I)V
  .line 1367
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->motionPathMeasure:Landroid/graphics/PathMeasure;
    iget v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->motionPathLength:F
    mul-float/2addr v1, p1
    iget-object v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->motionPathPosition:[F
    const/4 v3, 0
    invoke-virtual { v0, v1, v2, v3 }, Landroid/graphics/PathMeasure;->getPosTan(F[F[F)Z
  .line 1368
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->motionPathPosition:[F
    const/4 v1, 0
    aget v2, v0, v1
    const/4 v4, 1
  .line 1369
    aget v5, v0, v4
    const/high16 v9, 16256
    cmpl-float v6, p1, v9
    if-gtz v6, :L3
    cmpg-float v7, p1, v8
    if-gez v7, :L2
    goto :L3
  :L2
    move v10, v2
    move v11, v5
    goto :L6
  :L3
    if-lez v6, :L4
    sub-float v6, p1, v9
    const v7, 1008981760
    div-float/2addr v6, v7
    const v7, 1065185444
    goto :L5
  :L4
    const v7, 1008981770
    div-float v6, p1, v7
    const/high16 v10, -16512
    mul-float/2addr v6, v10
  :L5
  .line 1383
    iget-object v10, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->motionPathMeasure:Landroid/graphics/PathMeasure;
    iget v11, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->motionPathLength:F
    mul-float/2addr v11, v7
    invoke-virtual { v10, v11, v0, v3 }, Landroid/graphics/PathMeasure;->getPosTan(F[F[F)Z
  .line 1385
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->motionPathPosition:[F
    aget v1, v0, v1
  .line 1386
    aget v0, v0, v4
    sub-float v1, v2, v1
    mul-float/2addr v1, v6
    add-float/2addr v2, v1
    sub-float v0, v5, v0
    mul-float/2addr v0, v6
    add-float/2addr v5, v0
    goto :L2
  :L6
  .line 1392
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->progressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    invoke-static { v0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;->access$500(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;->access$1000(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)F
    move-result v0
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    invoke-static { v0 }, Landroidx/core/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v2
  .line 1393
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->progressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    invoke-static { v0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;->access$500(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;->access$1100(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)F
    move-result v0
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    invoke-static { v0 }, Landroidx/core/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v3
  .line 1394
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeEvaluator:Lcom/google/android/material/transition/platform/FitModeEvaluator;
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->startBounds:Landroid/graphics/RectF;
  .line 1399
    invoke-virtual { v1 }, Landroid/graphics/RectF;->width()F
    move-result v4
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->startBounds:Landroid/graphics/RectF;
  .line 1400
    invoke-virtual { v1 }, Landroid/graphics/RectF;->height()F
    move-result v5
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->endBounds:Landroid/graphics/RectF;
  .line 1401
    invoke-virtual { v1 }, Landroid/graphics/RectF;->width()F
    move-result v6
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->endBounds:Landroid/graphics/RectF;
  .line 1402
    invoke-virtual { v1 }, Landroid/graphics/RectF;->height()F
    move-result v7
    move v1, p1
  .line 1395
    invoke-interface/range { v0 .. v7 }, Lcom/google/android/material/transition/platform/FitModeEvaluator;->evaluate(FFFFFFF)Lcom/google/android/material/transition/platform/FitModeResult;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeResult:Lcom/google/android/material/transition/platform/FitModeResult;
  .line 1403
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBounds:Landroid/graphics/RectF;
    iget v0, v0, Lcom/google/android/material/transition/platform/FitModeResult;->currentStartWidth:F
    const/high16 v2, 16384
    div-float/2addr v0, v2
    sub-float v0, v10, v0
    iget-object v3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeResult:Lcom/google/android/material/transition/platform/FitModeResult;
    iget v3, v3, Lcom/google/android/material/transition/platform/FitModeResult;->currentStartWidth:F
    div-float/2addr v3, v2
    add-float/2addr v3, v10
    iget-object v4, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeResult:Lcom/google/android/material/transition/platform/FitModeResult;
    iget v4, v4, Lcom/google/android/material/transition/platform/FitModeResult;->currentStartHeight:F
    add-float/2addr v4, v11
    invoke-virtual { v1, v0, v11, v3, v4 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 1408
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBounds:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeResult:Lcom/google/android/material/transition/platform/FitModeResult;
    iget v1, v1, Lcom/google/android/material/transition/platform/FitModeResult;->currentEndWidth:F
    div-float/2addr v1, v2
    sub-float v1, v10, v1
    iget-object v3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeResult:Lcom/google/android/material/transition/platform/FitModeResult;
    iget v3, v3, Lcom/google/android/material/transition/platform/FitModeResult;->currentEndWidth:F
    div-float/2addr v3, v2
    add-float/2addr v10, v3
    iget-object v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeResult:Lcom/google/android/material/transition/platform/FitModeResult;
    iget v2, v2, Lcom/google/android/material/transition/platform/FitModeResult;->currentEndHeight:F
    add-float/2addr v2, v11
    invoke-virtual { v0, v1, v11, v10, v2 }, Landroid/graphics/RectF;->set(FFFF)V
  .line 1415
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBoundsMasked:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBounds:Landroid/graphics/RectF;
    invoke-virtual { v0, v1 }, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V
  .line 1416
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBoundsMasked:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBounds:Landroid/graphics/RectF;
    invoke-virtual { v0, v1 }, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V
  .line 1417
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->progressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    invoke-static { v0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;->access$600(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;->access$1000(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)F
    move-result v0
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    invoke-static { v0 }, Landroidx/core/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
  .line 1418
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->progressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    invoke-static { v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;->access$600(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    move-result-object v1
    invoke-static { v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;->access$1100(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)F
    move-result v1
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-static { v1 }, Landroidx/core/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
  .line 1419
    iget-object v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeEvaluator:Lcom/google/android/material/transition/platform/FitModeEvaluator;
    iget-object v3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeResult:Lcom/google/android/material/transition/platform/FitModeResult;
    invoke-interface { v2, v3 }, Lcom/google/android/material/transition/platform/FitModeEvaluator;->shouldMaskStartBounds(Lcom/google/android/material/transition/platform/FitModeResult;)Z
    move-result v2
    if-eqz v2, :L7
  .line 1420
    iget-object v3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBoundsMasked:Landroid/graphics/RectF;
    goto :L8
  :L7
    iget-object v3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBoundsMasked:Landroid/graphics/RectF;
  :L8
  .line 1421
    invoke-static { v8, v9, v0, v1, p1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->lerp(FFFFF)F
    move-result v0
    if-eqz v2, :L9
    goto :L10
  :L9
    sub-float v0, v9, v0
  :L10
  .line 1423
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeEvaluator:Lcom/google/android/material/transition/platform/FitModeEvaluator;
    iget-object v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fitModeResult:Lcom/google/android/material/transition/platform/FitModeResult;
    invoke-interface { v1, v3, v0, v2 }, Lcom/google/android/material/transition/platform/FitModeEvaluator;->applyMask(Landroid/graphics/RectF;FLcom/google/android/material/transition/platform/FitModeResult;)V
  .line 1426
    new-instance v0, Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBoundsMasked:Landroid/graphics/RectF;
    iget v1, v1, Landroid/graphics/RectF;->left:F
    iget-object v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBoundsMasked:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->left:F
  .line 1428
    invoke-static { v1, v2 }, Ljava/lang/Math;->min(FF)F
    move-result v1
    iget-object v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBoundsMasked:Landroid/graphics/RectF;
    iget v2, v2, Landroid/graphics/RectF;->top:F
    iget-object v3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBoundsMasked:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->top:F
  .line 1429
    invoke-static { v2, v3 }, Ljava/lang/Math;->min(FF)F
    move-result v2
    iget-object v3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBoundsMasked:Landroid/graphics/RectF;
    iget v3, v3, Landroid/graphics/RectF;->right:F
    iget-object v4, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBoundsMasked:Landroid/graphics/RectF;
    iget v4, v4, Landroid/graphics/RectF;->right:F
  .line 1430
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(FF)F
    move-result v3
    iget-object v4, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBoundsMasked:Landroid/graphics/RectF;
    iget v4, v4, Landroid/graphics/RectF;->bottom:F
    iget-object v5, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBoundsMasked:Landroid/graphics/RectF;
    iget v5, v5, Landroid/graphics/RectF;->bottom:F
  .line 1431
    invoke-static { v4, v5 }, Ljava/lang/Math;->max(FF)F
    move-result v4
    invoke-direct { v0, v1, v2, v3, v4 }, Landroid/graphics/RectF;-><init>(FFFF)V
    iput-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentMaskBounds:Landroid/graphics/RectF;
  .line 1433
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->maskEvaluator:Lcom/google/android/material/transition/platform/MaskEvaluator;
    iget-object v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->startShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    iget-object v3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->endShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    iget-object v4, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBounds:Landroid/graphics/RectF;
    iget-object v5, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBoundsMasked:Landroid/graphics/RectF;
    iget-object v6, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBoundsMasked:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->progressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
  .line 1440
    invoke-static { v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;->access$700(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    move-result-object v7
    move v1, p1
  .line 1433
    invoke-virtual/range { v0 .. v7 }, Lcom/google/android/material/transition/platform/MaskEvaluator;->evaluate(FLcom/google/android/material/shape/ShapeAppearanceModel;Lcom/google/android/material/shape/ShapeAppearanceModel;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/RectF;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)V
  .line 1443
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->startElevation:F
    iget v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->endElevation:F
    invoke-static { v0, v1, p1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->lerp(FFF)F
    move-result v0
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentElevation:F
  .line 1444
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentMaskBounds:Landroid/graphics/RectF;
    iget v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->displayWidth:F
    invoke-static { v0, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->calculateElevationDxMultiplier(Landroid/graphics/RectF;F)F
    move-result v0
  .line 1445
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentMaskBounds:Landroid/graphics/RectF;
    iget v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->displayHeight:F
    invoke-static { v1, v2 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->calculateElevationDyMultiplier(Landroid/graphics/RectF;F)F
    move-result v1
  .line 1446
    iget v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentElevation:F
    mul-float/2addr v0, v2
    float-to-int v0, v0
    int-to-float v0, v0
    mul-float/2addr v1, v2
    float-to-int v1, v1
    int-to-float v1, v1
  .line 1447
    iput v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentElevationDy:F
  .line 1448
    iget-object v3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->shadowPaint:Landroid/graphics/Paint;
    const/high16 v4, 11520
    invoke-virtual { v3, v2, v0, v1, v4 }, Landroid/graphics/Paint;->setShadowLayer(FFFI)V
  .line 1452
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->progressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    invoke-static { v0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;->access$400(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;->access$1000(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)F
    move-result v0
    invoke-static { v0 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v0
    invoke-static { v0 }, Landroidx/core/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Float;
    invoke-virtual { v0 }, Ljava/lang/Float;->floatValue()F
    move-result v0
  .line 1453
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->progressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    invoke-static { v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;->access$400(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    move-result-object v1
    invoke-static { v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;->access$1100(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)F
    move-result v1
    invoke-static { v1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v1
    invoke-static { v1 }, Landroidx/core/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/Float;
    invoke-virtual { v1 }, Ljava/lang/Float;->floatValue()F
    move-result v1
  .line 1454
    iget-object v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fadeModeEvaluator:Lcom/google/android/material/transition/platform/FadeModeEvaluator;
    const v3, 1051931443
  .line 1455
    invoke-interface { v2, p1, v0, v1, v3 }, Lcom/google/android/material/transition/platform/FadeModeEvaluator;->evaluate(FFFF)Lcom/google/android/material/transition/platform/FadeModeResult;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fadeModeResult:Lcom/google/android/material/transition/platform/FadeModeResult;
  .line 1462
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->startContainerPaint:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Landroid/graphics/Paint;->getColor()I
    move-result v0
    if-eqz v0, :L11
  .line 1463
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->startContainerPaint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fadeModeResult:Lcom/google/android/material/transition/platform/FadeModeResult;
    iget v1, v1, Lcom/google/android/material/transition/platform/FadeModeResult;->startAlpha:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAlpha(I)V
  :L11
  .line 1465
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->endContainerPaint:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Landroid/graphics/Paint;->getColor()I
    move-result v0
    if-eqz v0, :L12
  .line 1466
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->endContainerPaint:Landroid/graphics/Paint;
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fadeModeResult:Lcom/google/android/material/transition/platform/FadeModeResult;
    iget v1, v1, Lcom/google/android/material/transition/platform/FadeModeResult;->endAlpha:I
    invoke-virtual { v0, v1 }, Landroid/graphics/Paint;->setAlpha(I)V
  :L12
  .line 1469
    invoke-virtual { p0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->invalidateSelf()V
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
  .registers 5
  .line 1221
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->scrimPaint:Landroid/graphics/Paint;
    invoke-virtual { v0 }, Landroid/graphics/Paint;->getAlpha()I
    move-result v0
    if-lez v0, :L0
  .line 1222
    invoke-virtual { p0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->getBounds()Landroid/graphics/Rect;
    move-result-object v0
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->scrimPaint:Landroid/graphics/Paint;
    invoke-virtual { p1, v0, v1 }, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V
  :L0
  .line 1225
    iget-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawDebugEnabled:Z
    if-eqz v0, :L1
    invoke-virtual { p1 }, Landroid/graphics/Canvas;->save()I
    move-result v0
    goto :L2
  :L1
    const/4 v0, -1
  :L2
  .line 1227
    iget-boolean v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->elevationShadowEnabled:Z
    if-eqz v1, :L3
    iget v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentElevation:F
    const/4 v2, 0
    cmpl-float v1, v1, v2
    if-lez v1, :L3
  .line 1228
    invoke-direct { p0, p1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawElevationShadow(Landroid/graphics/Canvas;)V
  :L3
  .line 1233
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->maskEvaluator:Lcom/google/android/material/transition/platform/MaskEvaluator;
    invoke-virtual { v1, p1 }, Lcom/google/android/material/transition/platform/MaskEvaluator;->clip(Landroid/graphics/Canvas;)V
  .line 1235
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->containerPaint:Landroid/graphics/Paint;
    invoke-direct { p0, p1, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->maybeDrawContainerColor(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
  .line 1237
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->fadeModeResult:Lcom/google/android/material/transition/platform/FadeModeResult;
    iget-boolean v1, v1, Lcom/google/android/material/transition/platform/FadeModeResult;->endOnTop:Z
    if-eqz v1, :L4
  .line 1238
    invoke-direct { p0, p1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawStartView(Landroid/graphics/Canvas;)V
  .line 1239
    invoke-direct { p0, p1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawEndView(Landroid/graphics/Canvas;)V
    goto :L5
  :L4
  .line 1241
    invoke-direct { p0, p1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawEndView(Landroid/graphics/Canvas;)V
  .line 1242
    invoke-direct { p0, p1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawStartView(Landroid/graphics/Canvas;)V
  :L5
  .line 1245
    iget-boolean v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawDebugEnabled:Z
    if-eqz v1, :L6
  .line 1246
    invoke-virtual { p1, v0 }, Landroid/graphics/Canvas;->restoreToCount(I)V
  .line 1247
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBounds:Landroid/graphics/RectF;
    iget-object v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->debugPath:Landroid/graphics/Path;
    const v2, -65281
    invoke-direct { p0, p1, v0, v1, v2 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawDebugCumulativePath(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Path;I)V
  .line 1248
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBoundsMasked:Landroid/graphics/RectF;
    const/16 v1, -256
    invoke-direct { p0, p1, v0, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawDebugRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;I)V
  .line 1249
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentStartBounds:Landroid/graphics/RectF;
    const v1, -16711936
    invoke-direct { p0, p1, v0, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawDebugRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;I)V
  .line 1250
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBoundsMasked:Landroid/graphics/RectF;
    const v1, -16711681
    invoke-direct { p0, p1, v0, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawDebugRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;I)V
  .line 1251
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->currentEndBounds:Landroid/graphics/RectF;
    const v1, -16776961
    invoke-direct { p0, p1, v0, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->drawDebugRect(Landroid/graphics/Canvas;Landroid/graphics/RectF;I)V
  :L6
    return-void
.end method

.method public getOpacity()I
  .registers 2
    const/4 v0, -3
    return v0
.end method

.method public setAlpha(I)V
  .registers 3
  .line 1342
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Setting alpha on is not supported"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
  .registers 3
  .line 1346
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Setting a color filter is not supported"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method
