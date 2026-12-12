.class public final Lcom/google/android/material/transition/platform/MaterialContainerTransform;
.super Landroid/transition/Transition;
.source "MaterialContainerTransform.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;,
    Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;,
    Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;,
    Lcom/google/android/material/transition/platform/MaterialContainerTransform$FitMode;,
    Lcom/google/android/material/transition/platform/MaterialContainerTransform$FadeMode;,
    Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDirection;
  }
.end annotation

.field private final static DEFAULT_ENTER_THRESHOLDS:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;

.field private final static DEFAULT_ENTER_THRESHOLDS_ARC:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;

.field private final static DEFAULT_RETURN_THRESHOLDS:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;

.field private final static DEFAULT_RETURN_THRESHOLDS_ARC:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;

.field private final static ELEVATION_NOT_SET:F = -1.0F

.field public final static FADE_MODE_CROSS:I = 2

.field public final static FADE_MODE_IN:I = 0

.field public final static FADE_MODE_OUT:I = 1

.field public final static FADE_MODE_THROUGH:I = 3

.field public final static FIT_MODE_AUTO:I = 0

.field public final static FIT_MODE_HEIGHT:I = 2

.field public final static FIT_MODE_WIDTH:I = 1

.field private final static PROP_BOUNDS:Ljava/lang/String; = "materialContainerTransition:bounds"

.field private final static PROP_SHAPE_APPEARANCE:Ljava/lang/String; = "materialContainerTransition:shapeAppearance"

.field private final static TAG:Ljava/lang/String; = "MaterialContainerTransform"

.field public final static TRANSITION_DIRECTION_AUTO:I = 0

.field public final static TRANSITION_DIRECTION_ENTER:I = 1

.field public final static TRANSITION_DIRECTION_RETURN:I = 2

.field private final static TRANSITION_PROPS:[Ljava/lang/String;

.field private appliedThemeValues:Z

.field private containerColor:I

.field private drawDebugEnabled:Z

.field private drawingViewId:I

.field private elevationShadowEnabled:Z

.field private endContainerColor:I

.field private endElevation:F

.field private endShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;

.field private endView:Landroid/view/View;

.field private endViewId:I

.field private fadeMode:I

.field private fadeProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;

.field private fitMode:I

.field private holdAtEndEnabled:Z

.field private pathMotionCustom:Z

.field private scaleMaskProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;

.field private scaleProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;

.field private scrimColor:I

.field private shapeMaskProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;

.field private startContainerColor:I

.field private startElevation:F

.field private startShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;

.field private startView:Landroid/view/View;

.field private startViewId:I

.field private transitionDirection:I

.method static constructor <clinit>()V
  .registers 21
    const/4 v0, 2
  .line 199
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "materialContainerTransition:bounds"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "materialContainerTransition:shapeAppearance"
    aput-object v2, v0, v1
    sput-object v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->TRANSITION_PROPS:[Ljava/lang/String;
  .line 205
    new-instance v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    new-instance v4, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    const/high16 v1, 16000
    const/4 v2, 0
    invoke-direct { v4, v2, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    new-instance v5, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    const/high16 v1, 16256
    invoke-direct { v5, v2, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    new-instance v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    invoke-direct { v6, v2, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    new-instance v7, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    const/high16 v3, 16192
    invoke-direct { v7, v2, v3 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    const/4 v8, 0
    move-object v3, v0
    invoke-direct/range { v3 .. v8 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;-><init>(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$1;)V
    sput-object v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->DEFAULT_ENTER_THRESHOLDS:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
  .line 211
    new-instance v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    new-instance v10, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    const v3, 1058642330
    const v4, 1063675494
    invoke-direct { v10, v3, v4 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    new-instance v11, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    invoke-direct { v11, v2, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    new-instance v12, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    invoke-direct { v12, v2, v4 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    new-instance v13, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    const v5, 1050253722
    invoke-direct { v13, v5, v4 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    const/4 v14, 0
    move-object v9, v0
    invoke-direct/range { v9 .. v14 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;-><init>(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$1;)V
    sput-object v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->DEFAULT_RETURN_THRESHOLDS:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
  .line 220
    new-instance v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    new-instance v5, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    const v6, 1053609165
    const v7, 1036831949
    invoke-direct { v5, v7, v6 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    new-instance v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    invoke-direct { v6, v7, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    new-instance v8, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    invoke-direct { v8, v7, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    new-instance v1, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    invoke-direct { v1, v7, v4 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    const/16 v20, 0
    move-object v15, v0
    move-object/from16 v16, v5
    move-object/from16 v17, v6
    move-object/from16 v18, v8
    move-object/from16 v19, v1
    invoke-direct/range { v15 .. v20 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;-><init>(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$1;)V
    sput-object v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->DEFAULT_ENTER_THRESHOLDS_ARC:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
  .line 226
    new-instance v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    new-instance v10, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    invoke-direct { v10, v3, v4 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    new-instance v11, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    invoke-direct { v11, v2, v4 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    new-instance v12, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    invoke-direct { v12, v2, v4 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    new-instance v13, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    const v1, 1045220557
    invoke-direct { v13, v1, v4 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;-><init>(FF)V
    move-object v9, v0
    invoke-direct/range { v9 .. v14 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;-><init>(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$1;)V
    sput-object v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->DEFAULT_RETURN_THRESHOLDS_ARC:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    return-void
.end method

.method public constructor <init>()V
  .registers 4
  .line 261
    invoke-direct { p0 }, Landroid/transition/Transition;-><init>()V
    const/4 v0, 0
  .line 235
    iput-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->drawDebugEnabled:Z
  .line 236
    iput-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->holdAtEndEnabled:Z
  .line 237
    iput-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->pathMotionCustom:Z
  .line 238
    iput-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->appliedThemeValues:Z
    const v1, 16908290
  .line 239
    iput v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->drawingViewId:I
    const/4 v1, -1
  .line 240
    iput v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startViewId:I
  .line 241
    iput v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endViewId:I
  .line 242
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->containerColor:I
  .line 243
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startContainerColor:I
  .line 244
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endContainerColor:I
    const/high16 v1, 20992
  .line 245
    iput v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->scrimColor:I
  .line 246
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->transitionDirection:I
  .line 247
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->fadeMode:I
  .line 248
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->fitMode:I
  .line 257
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 28
    if-lt v1, v2, :L0
    const/4 v0, 1
  :L0
    iput-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->elevationShadowEnabled:Z
    const/high16 v0, -16512
  .line 258
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startElevation:F
  .line 259
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endElevation:F
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Z)V
  .registers 7
  .line 265
    invoke-direct { p0 }, Landroid/transition/Transition;-><init>()V
    const/4 v0, 0
  .line 235
    iput-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->drawDebugEnabled:Z
  .line 236
    iput-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->holdAtEndEnabled:Z
  .line 237
    iput-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->pathMotionCustom:Z
  .line 238
    iput-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->appliedThemeValues:Z
    const v1, 16908290
  .line 239
    iput v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->drawingViewId:I
    const/4 v1, -1
  .line 240
    iput v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startViewId:I
  .line 241
    iput v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endViewId:I
  .line 242
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->containerColor:I
  .line 243
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startContainerColor:I
  .line 244
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endContainerColor:I
    const/high16 v1, 20992
  .line 245
    iput v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->scrimColor:I
  .line 246
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->transitionDirection:I
  .line 247
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->fadeMode:I
  .line 248
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->fitMode:I
  .line 257
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v2, 28
    const/4 v3, 1
    if-lt v1, v2, :L0
    move v0, v3
  :L0
    iput-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->elevationShadowEnabled:Z
    const/high16 v0, -16512
  .line 258
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startElevation:F
  .line 259
    iput v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endElevation:F
  .line 266
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->maybeApplyThemeValues(Landroid/content/Context;Z)V
  .line 267
    iput-boolean v3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->appliedThemeValues:Z
    return-void
.end method

.method static synthetic access$300(Lcom/google/android/material/transition/platform/MaterialContainerTransform;)Z
  .registers 1
  .line 124
    iget-boolean p0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->holdAtEndEnabled:Z
    return p0
.end method

.method private buildThresholdsGroup(Z)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
  .registers 4
  .line 1051
    invoke-virtual { p0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->getPathMotion()Landroid/transition/PathMotion;
    move-result-object v0
  .line 1052
    instance-of v1, v0, Landroid/transition/ArcMotion;
    if-nez v1, :L1
    instance-of v0, v0, Lcom/google/android/material/transition/platform/MaterialArcMotion;
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 1056
    sget-object v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->DEFAULT_ENTER_THRESHOLDS:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    sget-object v1, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->DEFAULT_RETURN_THRESHOLDS:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    invoke-direct { p0, p1, v0, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->getThresholdsOrDefault(ZLcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    move-result-object p1
    return-object p1
  :L1
  .line 1053
    sget-object v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->DEFAULT_ENTER_THRESHOLDS_ARC:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    sget-object v1, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->DEFAULT_RETURN_THRESHOLDS_ARC:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    invoke-direct { p0, p1, v0, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->getThresholdsOrDefault(ZLcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    move-result-object p1
    return-object p1
.end method

.method private static calculateDrawableBounds(Landroid/view/View;Landroid/view/View;FF)Landroid/graphics/RectF;
  .registers 4
    if-eqz p1, :L0
  .line 1029
    invoke-static { p1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->getLocationInWindow(Landroid/view/View;)Landroid/graphics/RectF;
    move-result-object p0
  .line 1030
    invoke-virtual { p0, p2, p3 }, Landroid/graphics/RectF;->offset(FF)V
    return-object p0
  :L0
  .line 1033
    new-instance p1, Landroid/graphics/RectF;
    invoke-virtual { p0 }, Landroid/view/View;->getWidth()I
    move-result p2
    int-to-float p2, p2
    invoke-virtual { p0 }, Landroid/view/View;->getHeight()I
    move-result p0
    int-to-float p0, p0
    const/4 p3, 0
    invoke-direct { p1, p3, p3, p2, p0 }, Landroid/graphics/RectF;-><init>(FFFF)V
    return-object p1
.end method

.method private static captureShapeAppearance(Landroid/view/View;Landroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/ShapeAppearanceModel;
  .registers 3
  .line 848
    invoke-static { p0, p2 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->getShapeAppearance(Landroid/view/View;Lcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p0
  .line 849
    invoke-static { p0, p1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->convertToRelativeCornerSizes(Lcom/google/android/material/shape/ShapeAppearanceModel;Landroid/graphics/RectF;)Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p0
    return-object p0
.end method

.method private static captureValues(Landroid/transition/TransitionValues;Landroid/view/View;ILcom/google/android/material/shape/ShapeAppearanceModel;)V
  .registers 6
    const/4 v0, -1
    if-eq p2, v0, :L0
  .line 818
    iget-object p1, p0, Landroid/transition/TransitionValues;->view:Landroid/view/View;
    invoke-static { p1, p2 }, Lcom/google/android/material/transition/platform/TransitionUtils;->findDescendantOrAncestorById(Landroid/view/View;I)Landroid/view/View;
    move-result-object p1
    iput-object p1, p0, Landroid/transition/TransitionValues;->view:Landroid/view/View;
    goto :L2
  :L0
    if-eqz p1, :L1
  .line 820
    iput-object p1, p0, Landroid/transition/TransitionValues;->view:Landroid/view/View;
    goto :L2
  :L1
  .line 821
    iget-object p1, p0, Landroid/transition/TransitionValues;->view:Landroid/view/View;
    sget p2, Lcom/google/android/material/R$id;->mtrl_motion_snapshot_view:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object p1
    instance-of p1, p1, Landroid/view/View;
    if-eqz p1, :L2
  .line 822
    iget-object p1, p0, Landroid/transition/TransitionValues;->view:Landroid/view/View;
    sget p2, Lcom/google/android/material/R$id;->mtrl_motion_snapshot_view:I
    invoke-virtual { p1, p2 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/view/View;
  .line 825
    iget-object p2, p0, Landroid/transition/TransitionValues;->view:Landroid/view/View;
    sget v0, Lcom/google/android/material/R$id;->mtrl_motion_snapshot_view:I
    const/4 v1, 0
    invoke-virtual { p2, v0, v1 }, Landroid/view/View;->setTag(ILjava/lang/Object;)V
  .line 828
    iput-object p1, p0, Landroid/transition/TransitionValues;->view:Landroid/view/View;
  :L2
  .line 830
    iget-object p1, p0, Landroid/transition/TransitionValues;->view:Landroid/view/View;
  .line 832
    invoke-virtual { p1 }, Landroid/view/View;->isLaidOut()Z
    move-result p2
    if-nez p2, :L3
    invoke-virtual { p1 }, Landroid/view/View;->getWidth()I
    move-result p2
    if-nez p2, :L3
    invoke-virtual { p1 }, Landroid/view/View;->getHeight()I
    move-result p2
    if-eqz p2, :L6
  :L3
  .line 834
    invoke-virtual { p1 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object p2
    if-nez p2, :L4
    invoke-static { p1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->getRelativeBounds(Landroid/view/View;)Landroid/graphics/RectF;
    move-result-object p2
    goto :L5
  :L4
    invoke-static { p1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->getLocationInWindow(Landroid/view/View;)Landroid/graphics/RectF;
    move-result-object p2
  :L5
  .line 835
    iget-object v0, p0, Landroid/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v1, "materialContainerTransition:bounds"
    invoke-interface { v0, v1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 836
    iget-object p0, p0, Landroid/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v0, "materialContainerTransition:shapeAppearance"
  .line 838
    invoke-static { p1, p2, p3 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->captureShapeAppearance(Landroid/view/View;Landroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p1
  .line 836
    invoke-interface { p0, v0, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    return-void
.end method

.method private static getElevationOrDefault(FLandroid/view/View;)F
  .registers 3
    const/high16 v0, -16512
    cmpl-float v0, p0, v0
    if-eqz v0, :L0
    goto :L1
  :L0
  .line 1023
    invoke-virtual { p1 }, Landroid/view/View;->getElevation()F
    move-result p0
  :L1
    return p0
.end method

.method private static getShapeAppearance(Landroid/view/View;Lcom/google/android/material/shape/ShapeAppearanceModel;)Lcom/google/android/material/shape/ShapeAppearanceModel;
  .registers 4
    if-eqz p1, :L0
    return-object p1
  :L0
  .line 860
    sget p1, Lcom/google/android/material/R$id;->mtrl_motion_snapshot_view:I
    invoke-virtual { p0, p1 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object p1
    instance-of p1, p1, Lcom/google/android/material/shape/ShapeAppearanceModel;
    if-eqz p1, :L1
  .line 861
    sget p1, Lcom/google/android/material/R$id;->mtrl_motion_snapshot_view:I
    invoke-virtual { p0, p1 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/google/android/material/shape/ShapeAppearanceModel;
    return-object p0
  :L1
  .line 864
    invoke-virtual { p0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object p1
  .line 865
    invoke-static { p1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->getTransitionShapeAppearanceResId(Landroid/content/Context;)I
    move-result v0
    const/4 v1, -1
    if-eq v0, v1, :L2
    const/4 p0, 0
  .line 867
    invoke-static { p1, v0, p0 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->builder(Landroid/content/Context;II)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p0
    return-object p0
  :L2
  .line 870
    instance-of p1, p0, Lcom/google/android/material/shape/Shapeable;
    if-eqz p1, :L3
  .line 871
    check-cast p0, Lcom/google/android/material/shape/Shapeable;
    invoke-interface { p0 }, Lcom/google/android/material/shape/Shapeable;->getShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p0
    return-object p0
  :L3
  .line 874
    invoke-static { }, Lcom/google/android/material/shape/ShapeAppearanceModel;->builder()Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object p0
    return-object p0
.end method

.method private getThresholdsOrDefault(ZLcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
  .registers 10
    if-eqz p1, :L0
    goto :L1
  :L0
    move-object p2, p3
  :L1
  .line 1066
    new-instance p1, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    iget-object p3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->fadeProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
  .line 1067
    invoke-static { p2 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;->access$400(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    move-result-object v0
    invoke-static { p3, v0 }, Lcom/google/android/material/transition/platform/TransitionUtils;->defaultIfNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p3
    move-object v1, p3
    check-cast v1, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    iget-object p3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->scaleProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
  .line 1068
    invoke-static { p2 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;->access$500(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    move-result-object v0
    invoke-static { p3, v0 }, Lcom/google/android/material/transition/platform/TransitionUtils;->defaultIfNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p3
    move-object v2, p3
    check-cast v2, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    iget-object p3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->scaleMaskProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
  .line 1069
    invoke-static { p2 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;->access$600(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    move-result-object v0
    invoke-static { p3, v0 }, Lcom/google/android/material/transition/platform/TransitionUtils;->defaultIfNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p3
    move-object v3, p3
    check-cast v3, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    iget-object p3, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->shapeMaskProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
  .line 1070
    invoke-static { p2 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;->access$700(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    move-result-object p2
    invoke-static { p3, p2 }, Lcom/google/android/material/transition/platform/TransitionUtils;->defaultIfNull(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
    move-object v4, p2
    check-cast v4, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    const/4 v5, 0
    move-object v0, p1
    invoke-direct/range { v0 .. v5 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;-><init>(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;Lcom/google/android/material/transition/platform/MaterialContainerTransform$1;)V
    return-object p1
.end method

.method private static getTransitionShapeAppearanceResId(Landroid/content/Context;)I
  .registers 3
  .line 879
    sget v0, Lcom/google/android/material/R$attr;->transitionShapeAppearance:I
    filled-new-array { v0 }, [I
    move-result-object v0
    invoke-virtual { p0, v0 }, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;
    move-result-object p0
    const/4 v0, 0
    const/4 v1, -1
  .line 880
    invoke-virtual { p0, v0, v1 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v0
  .line 881
    invoke-virtual { p0 }, Landroid/content/res/TypedArray;->recycle()V
    return v0
.end method

.method private isEntering(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z
  .registers 6
  .line 1038
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->transitionDirection:I
    const/4 v1, 0
    const/4 v2, 1
    if-eqz v0, :L2
    if-eq v0, v2, :L1
    const/4 p1, 2
    if-ne v0, p1, :L0
    return v1
  :L0
  .line 1046
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string v0, "Invalid transition direction: "
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->transitionDirection:I
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
    return v2
  :L2
  .line 1040
    invoke-static { p2 }, Lcom/google/android/material/transition/platform/TransitionUtils;->calculateArea(Landroid/graphics/RectF;)F
    move-result p2
    invoke-static { p1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->calculateArea(Landroid/graphics/RectF;)F
    move-result p1
    cmpl-float p1, p2, p1
    if-lez p1, :L3
    move v1, v2
  :L3
    return v1
.end method

.method private maybeApplyThemeValues(Landroid/content/Context;Z)V
  .registers 5
  .line 1010
    sget v0, Lcom/google/android/material/R$attr;->motionEasingEmphasizedInterpolator:I
    sget-object v1, Lcom/google/android/material/animation/AnimationUtils;->FAST_OUT_SLOW_IN_INTERPOLATOR:Landroid/animation/TimeInterpolator;
    invoke-static { p0, p1, v0, v1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->maybeApplyThemeInterpolator(Landroid/transition/Transition;Landroid/content/Context;ILandroid/animation/TimeInterpolator;)Z
    if-eqz p2, :L0
  .line 1016
    sget p2, Lcom/google/android/material/R$attr;->motionDurationLong2:I
    goto :L1
  :L0
    sget p2, Lcom/google/android/material/R$attr;->motionDurationMedium4:I
  :L1
  .line 1015
    invoke-static { p0, p1, p2 }, Lcom/google/android/material/transition/platform/TransitionUtils;->maybeApplyThemeDuration(Landroid/transition/Transition;Landroid/content/Context;I)Z
  .line 1017
    iget-boolean p2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->pathMotionCustom:Z
    if-nez p2, :L2
  .line 1018
    sget p2, Lcom/google/android/material/R$attr;->motionPath:I
    invoke-static { p0, p1, p2 }, Lcom/google/android/material/transition/platform/TransitionUtils;->maybeApplyThemePath(Landroid/transition/Transition;Landroid/content/Context;I)Z
  :L2
    return-void
.end method

.method public captureEndValues(Landroid/transition/TransitionValues;)V
  .registers 5
  .line 809
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endView:Landroid/view/View;
    iget v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endViewId:I
    iget-object v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-static { p1, v0, v1, v2 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->captureValues(Landroid/transition/TransitionValues;Landroid/view/View;ILcom/google/android/material/shape/ShapeAppearanceModel;)V
    return-void
.end method

.method public captureStartValues(Landroid/transition/TransitionValues;)V
  .registers 5
  .line 804
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startView:Landroid/view/View;
    iget v1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startViewId:I
    iget-object v2, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    invoke-static { p1, v0, v1, v2 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->captureValues(Landroid/transition/TransitionValues;Landroid/view/View;ILcom/google/android/material/shape/ShapeAppearanceModel;)V
    return-void
.end method

.method public createAnimator(Landroid/view/ViewGroup;Landroid/transition/TransitionValues;Landroid/transition/TransitionValues;)Landroid/animation/Animator;
  .registers 33
    move-object/from16 v6, p0
    move-object/from16 v0, p2
    move-object/from16 v1, p3
    const/4 v2, 0
    if-eqz v0, :L10
    if-nez v1, :L0
    goto/16 :L10
  :L0
  .line 895
    iget-object v3, v0, Landroid/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v4, "materialContainerTransition:bounds"
    invoke-interface { v3, v4 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    move-object v10, v3
    check-cast v10, Landroid/graphics/RectF;
  .line 896
    iget-object v3, v0, Landroid/transition/TransitionValues;->values:Ljava/util/Map;
  .line 897
    const-string v5, "materialContainerTransition:shapeAppearance"
    invoke-interface { v3, v5 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    move-object v11, v3
    check-cast v11, Lcom/google/android/material/shape/ShapeAppearanceModel;
    if-eqz v10, :L9
    if-nez v11, :L1
    goto/16 :L9
  :L1
  .line 903
    iget-object v3, v1, Landroid/transition/TransitionValues;->values:Ljava/util/Map;
    invoke-interface { v3, v4 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    move-object v14, v3
    check-cast v14, Landroid/graphics/RectF;
  .line 904
    iget-object v3, v1, Landroid/transition/TransitionValues;->values:Ljava/util/Map;
  .line 905
    invoke-interface { v3, v5 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    move-object v15, v3
    check-cast v15, Lcom/google/android/material/shape/ShapeAppearanceModel;
    if-eqz v14, :L8
    if-nez v15, :L2
    goto/16 :L8
  :L2
  .line 911
    iget-object v4, v0, Landroid/transition/TransitionValues;->view:Landroid/view/View;
  .line 912
    iget-object v5, v1, Landroid/transition/TransitionValues;->view:Landroid/view/View;
  .line 915
    invoke-virtual { v5 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v0
    if-eqz v0, :L3
    move-object v0, v5
    goto :L4
  :L3
    move-object v0, v4
  :L4
  .line 916
    iget v1, v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->drawingViewId:I
    invoke-virtual { v0 }, Landroid/view/View;->getId()I
    move-result v3
    if-ne v1, v3, :L5
  .line 917
    invoke-virtual { v0 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    check-cast v1, Landroid/view/View;
    move-object v2, v1
    move-object v1, v0
    goto :L6
  :L5
  .line 920
    iget v1, v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->drawingViewId:I
    invoke-static { v0, v1 }, Lcom/google/android/material/transition/platform/TransitionUtils;->findAncestorById(Landroid/view/View;I)Landroid/view/View;
    move-result-object v1
    move-object/from16 v28, v2
    move-object v2, v1
    move-object/from16 v1, v28
  :L6
  .line 925
    invoke-static { v2 }, Lcom/google/android/material/transition/platform/TransitionUtils;->getLocationInWindow(Landroid/view/View;)Landroid/graphics/RectF;
    move-result-object v3
  .line 926
    iget v7, v3, Landroid/graphics/RectF;->left:F
    neg-float v7, v7
  .line 927
    iget v3, v3, Landroid/graphics/RectF;->top:F
    neg-float v3, v3
  .line 928
    invoke-static { v2, v1, v7, v3 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->calculateDrawableBounds(Landroid/view/View;Landroid/view/View;FF)Landroid/graphics/RectF;
    move-result-object v1
  .line 929
    invoke-virtual { v10, v7, v3 }, Landroid/graphics/RectF;->offset(FF)V
  .line 930
    invoke-virtual { v14, v7, v3 }, Landroid/graphics/RectF;->offset(FF)V
  .line 932
    invoke-direct { v6, v10, v14 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->isEntering(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z
    move-result v3
  .line 934
    iget-boolean v7, v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->appliedThemeValues:Z
    if-nez v7, :L7
  .line 937
    invoke-virtual { v0 }, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct { v6, v0, v3 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->maybeApplyThemeValues(Landroid/content/Context;Z)V
  :L7
  .line 940
    new-instance v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;
    move-object v7, v0
  .line 942
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->getPathMotion()Landroid/transition/PathMotion;
    move-result-object v8
    iget v9, v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startElevation:F
  .line 946
    invoke-static { v9, v4 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->getElevationOrDefault(FLandroid/view/View;)F
    move-result v12
    iget v9, v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endElevation:F
  .line 950
    invoke-static { v9, v5 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->getElevationOrDefault(FLandroid/view/View;)F
    move-result v16
    iget v9, v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->containerColor:I
    move/from16 v17, v9
    iget v9, v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startContainerColor:I
    move/from16 v18, v9
    iget v9, v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endContainerColor:I
    move/from16 v19, v9
    iget v9, v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->scrimColor:I
    move/from16 v20, v9
    iget-boolean v9, v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->elevationShadowEnabled:Z
    move/from16 v22, v9
    iget v9, v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->fadeMode:I
  .line 957
    invoke-static { v9, v3 }, Lcom/google/android/material/transition/platform/FadeModeEvaluators;->get(IZ)Lcom/google/android/material/transition/platform/FadeModeEvaluator;
    move-result-object v23
    iget v9, v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->fitMode:I
  .line 958
    invoke-static { v9, v3, v10, v14 }, Lcom/google/android/material/transition/platform/FitModeEvaluators;->get(IZLandroid/graphics/RectF;Landroid/graphics/RectF;)Lcom/google/android/material/transition/platform/FitModeEvaluator;
    move-result-object v24
  .line 959
    invoke-direct { v6, v3 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->buildThresholdsGroup(Z)Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;
    move-result-object v25
    iget-boolean v9, v6, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->drawDebugEnabled:Z
    move/from16 v26, v9
    const/16 v27, 0
    move-object v9, v4
    move-object v13, v5
    move/from16 v21, v3
    invoke-direct/range { v7 .. v27 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;-><init>(Landroid/transition/PathMotion;Landroid/view/View;Landroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearanceModel;FLandroid/view/View;Landroid/graphics/RectF;Lcom/google/android/material/shape/ShapeAppearanceModel;FIIIIZZLcom/google/android/material/transition/platform/FadeModeEvaluator;Lcom/google/android/material/transition/platform/FitModeEvaluator;Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholdsGroup;ZLcom/google/android/material/transition/platform/MaterialContainerTransform$1;)V
  .line 963
    iget v3, v1, Landroid/graphics/RectF;->left:F
  .line 964
    invoke-static { v3 }, Ljava/lang/Math;->round(F)I
    move-result v3
    iget v7, v1, Landroid/graphics/RectF;->top:F
  .line 965
    invoke-static { v7 }, Ljava/lang/Math;->round(F)I
    move-result v7
    iget v8, v1, Landroid/graphics/RectF;->right:F
  .line 966
    invoke-static { v8 }, Ljava/lang/Math;->round(F)I
    move-result v8
    iget v1, v1, Landroid/graphics/RectF;->bottom:F
  .line 967
    invoke-static { v1 }, Ljava/lang/Math;->round(F)I
    move-result v1
  .line 963
    invoke-virtual { v0, v3, v7, v8, v1 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;->setBounds(IIII)V
    const/4 v1, 2
  .line 969
    new-array v1, v1, [F
    fill-array-data v1, :L11
    invoke-static { v1 }, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;
    move-result-object v7
  .line 970
    new-instance v1, Lcom/google/android/material/transition/platform/MaterialContainerTransform$1;
    invoke-direct { v1, v6, v0 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$1;-><init>(Lcom/google/android/material/transition/platform/MaterialContainerTransform;Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;)V
    invoke-virtual { v7, v1 }, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V
  .line 978
    new-instance v8, Lcom/google/android/material/transition/platform/MaterialContainerTransform$2;
    move-object v3, v0
    move-object v0, v8
    move-object/from16 v1, p0
    invoke-direct/range { v0 .. v5 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform$2;-><init>(Lcom/google/android/material/transition/platform/MaterialContainerTransform;Landroid/view/View;Lcom/google/android/material/transition/platform/MaterialContainerTransform$TransitionDrawable;Landroid/view/View;Landroid/view/View;)V
    invoke-virtual { v6, v8 }, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->addListener(Landroid/transition/Transition$TransitionListener;)Landroid/transition/Transition;
    return-object v7
  :L8
  .line 907
    sget-object v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->TAG:Ljava/lang/String;
    const-string v1, "Skipping due to null end bounds. Ensure end view is laid out and measured."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-object v2
  :L9
  .line 899
    sget-object v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->TAG:Ljava/lang/String;
    const-string v1, "Skipping due to null start bounds. Ensure start view is laid out and measured."
    invoke-static { v0, v1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  :L10
    return-object v2
  :L11
  .array-data 4
    0t 0t 0t 0t
    0t 0t -128t 63t
  .end array-data
.end method

.method public getContainerColor()I
  .registers 2
  .line 489
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->containerColor:I
    return v0
.end method

.method public getDrawingViewId()I
  .registers 2
  .line 461
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->drawingViewId:I
    return v0
.end method

.method public getEndContainerColor()I
  .registers 2
  .line 548
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endContainerColor:I
    return v0
.end method

.method public getEndElevation()F
  .registers 2
  .line 445
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endElevation:F
    return v0
.end method

.method public getEndShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
  .registers 2
  .line 381
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    return-object v0
.end method

.method public getEndView()Landroid/view/View;
  .registers 2
  .line 338
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endView:Landroid/view/View;
    return-object v0
.end method

.method public getEndViewId()I
  .registers 2
  .line 306
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endViewId:I
    return v0
.end method

.method public getFadeMode()I
  .registers 2
  .line 635
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->fadeMode:I
    return v0
.end method

.method public getFadeProgressThresholds()Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
  .registers 2
  .line 674
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->fadeProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    return-object v0
.end method

.method public getFitMode()I
  .registers 2
  .line 655
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->fitMode:I
    return v0
.end method

.method public getScaleMaskProgressThresholds()Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
  .registers 2
  .line 716
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->scaleMaskProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    return-object v0
.end method

.method public getScaleProgressThresholds()Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
  .registers 2
  .line 695
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->scaleProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    return-object v0
.end method

.method public getScrimColor()I
  .registers 2
  .line 589
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->scrimColor:I
    return v0
.end method

.method public getShapeMaskProgressThresholds()Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
  .registers 2
  .line 738
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->shapeMaskProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    return-object v0
.end method

.method public getStartContainerColor()I
  .registers 2
  .line 521
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startContainerColor:I
    return v0
.end method

.method public getStartElevation()F
  .registers 2
  .line 425
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startElevation:F
    return v0
.end method

.method public getStartShapeAppearanceModel()Lcom/google/android/material/shape/ShapeAppearanceModel;
  .registers 2
  .line 356
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    return-object v0
.end method

.method public getStartView()Landroid/view/View;
  .registers 2
  .line 323
    iget-object v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startView:Landroid/view/View;
    return-object v0
.end method

.method public getStartViewId()I
  .registers 2
  .line 273
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startViewId:I
    return v0
.end method

.method public getTransitionDirection()I
  .registers 2
  .line 617
    iget v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->transitionDirection:I
    return v0
.end method

.method public getTransitionProperties()[Ljava/lang/String;
  .registers 2
  .line 799
    sget-object v0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->TRANSITION_PROPS:[Ljava/lang/String;
    return-object v0
.end method

.method public isDrawDebugEnabled()Z
  .registers 2
  .line 778
    iget-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->drawDebugEnabled:Z
    return v0
.end method

.method public isElevationShadowEnabled()Z
  .registers 2
  .line 399
    iget-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->elevationShadowEnabled:Z
    return v0
.end method

.method public isHoldAtEndEnabled()Z
  .registers 2
  .line 759
    iget-boolean v0, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->holdAtEndEnabled:Z
    return v0
.end method

.method public setAllContainerColors(I)V
  .registers 2
  .line 578
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->containerColor:I
  .line 579
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startContainerColor:I
  .line 580
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endContainerColor:I
    return-void
.end method

.method public setContainerColor(I)V
  .registers 2
  .line 511
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->containerColor:I
    return-void
.end method

.method public setDrawDebugEnabled(Z)V
  .registers 2
  .line 787
    iput-boolean p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->drawDebugEnabled:Z
    return-void
.end method

.method public setDrawingViewId(I)V
  .registers 2
  .line 479
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->drawingViewId:I
    return-void
.end method

.method public setElevationShadowEnabled(Z)V
  .registers 2
  .line 415
    iput-boolean p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->elevationShadowEnabled:Z
    return-void
.end method

.method public setEndContainerColor(I)V
  .registers 2
  .line 563
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endContainerColor:I
    return-void
.end method

.method public setEndElevation(F)V
  .registers 2
  .line 455
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endElevation:F
    return-void
.end method

.method public setEndShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .registers 2
  .line 391
    iput-object p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    return-void
.end method

.method public setEndView(Landroid/view/View;)V
  .registers 2
  .line 347
    iput-object p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endView:Landroid/view/View;
    return-void
.end method

.method public setEndViewId(I)V
  .registers 2
  .line 317
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->endViewId:I
    return-void
.end method

.method public setFadeMode(I)V
  .registers 2
  .line 649
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->fadeMode:I
    return-void
.end method

.method public setFadeProgressThresholds(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)V
  .registers 2
  .line 685
    iput-object p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->fadeProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    return-void
.end method

.method public setFitMode(I)V
  .registers 2
  .line 664
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->fitMode:I
    return-void
.end method

.method public setHoldAtEndEnabled(Z)V
  .registers 2
  .line 769
    iput-boolean p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->holdAtEndEnabled:Z
    return-void
.end method

.method public setPathMotion(Landroid/transition/PathMotion;)V
  .registers 2
  .line 792
    invoke-super { p0, p1 }, Landroid/transition/Transition;->setPathMotion(Landroid/transition/PathMotion;)V
    const/4 p1, 1
  .line 793
    iput-boolean p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->pathMotionCustom:Z
    return-void
.end method

.method public setScaleMaskProgressThresholds(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)V
  .registers 2
  .line 728
    iput-object p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->scaleMaskProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    return-void
.end method

.method public setScaleProgressThresholds(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)V
  .registers 2
  .line 706
    iput-object p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->scaleProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    return-void
.end method

.method public setScrimColor(I)V
  .registers 2
  .line 605
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->scrimColor:I
    return-void
.end method

.method public setShapeMaskProgressThresholds(Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;)V
  .registers 2
  .line 750
    iput-object p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->shapeMaskProgressThresholds:Lcom/google/android/material/transition/platform/MaterialContainerTransform$ProgressThresholds;
    return-void
.end method

.method public setStartContainerColor(I)V
  .registers 2
  .line 538
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startContainerColor:I
    return-void
.end method

.method public setStartElevation(F)V
  .registers 2
  .line 435
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startElevation:F
    return-void
.end method

.method public setStartShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .registers 2
  .line 372
    iput-object p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startShapeAppearanceModel:Lcom/google/android/material/shape/ShapeAppearanceModel;
    return-void
.end method

.method public setStartView(Landroid/view/View;)V
  .registers 2
  .line 332
    iput-object p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startView:Landroid/view/View;
    return-void
.end method

.method public setStartViewId(I)V
  .registers 2
  .line 291
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->startViewId:I
    return-void
.end method

.method public setTransitionDirection(I)V
  .registers 2
  .line 629
    iput p1, p0, Lcom/google/android/material/transition/platform/MaterialContainerTransform;->transitionDirection:I
    return-void
.end method
