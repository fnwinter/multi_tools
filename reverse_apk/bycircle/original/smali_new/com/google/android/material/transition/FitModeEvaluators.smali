.class Lcom/google/android/material/transition/FitModeEvaluators;
.super Ljava/lang/Object;
.source "FitModeEvaluators.java"

.field private final static HEIGHT:Lcom/google/android/material/transition/FitModeEvaluator;

.field private final static WIDTH:Lcom/google/android/material/transition/FitModeEvaluator;

.method static constructor <clinit>()V
  .registers 1
  .line 29
    new-instance v0, Lcom/google/android/material/transition/FitModeEvaluators$1;
    invoke-direct { v0 }, Lcom/google/android/material/transition/FitModeEvaluators$1;-><init>()V
    sput-object v0, Lcom/google/android/material/transition/FitModeEvaluators;->WIDTH:Lcom/google/android/material/transition/FitModeEvaluator;
  .line 75
    new-instance v0, Lcom/google/android/material/transition/FitModeEvaluators$2;
    invoke-direct { v0 }, Lcom/google/android/material/transition/FitModeEvaluators$2;-><init>()V
    sput-object v0, Lcom/google/android/material/transition/FitModeEvaluators;->HEIGHT:Lcom/google/android/material/transition/FitModeEvaluator;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 148
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static get(IZLandroid/graphics/RectF;Landroid/graphics/RectF;)Lcom/google/android/material/transition/FitModeEvaluator;
  .registers 4
    if-eqz p0, :L2
    const/4 p1, 1
    if-eq p0, p1, :L1
    const/4 p1, 2
    if-ne p0, p1, :L0
  .line 130
    sget-object p0, Lcom/google/android/material/transition/FitModeEvaluators;->HEIGHT:Lcom/google/android/material/transition/FitModeEvaluator;
    return-object p0
  :L0
  .line 132
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "Invalid fit mode: "
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p1, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 128
    sget-object p0, Lcom/google/android/material/transition/FitModeEvaluators;->WIDTH:Lcom/google/android/material/transition/FitModeEvaluator;
    return-object p0
  :L2
  .line 126
    invoke-static { p1, p2, p3 }, Lcom/google/android/material/transition/FitModeEvaluators;->shouldAutoFitToWidth(ZLandroid/graphics/RectF;Landroid/graphics/RectF;)Z
    move-result p0
    if-eqz p0, :L3
    sget-object p0, Lcom/google/android/material/transition/FitModeEvaluators;->WIDTH:Lcom/google/android/material/transition/FitModeEvaluator;
    return-object p0
  :L3
    sget-object p0, Lcom/google/android/material/transition/FitModeEvaluators;->HEIGHT:Lcom/google/android/material/transition/FitModeEvaluator;
    return-object p0
.end method

.method private static shouldAutoFitToWidth(ZLandroid/graphics/RectF;Landroid/graphics/RectF;)Z
  .registers 7
  .line 138
    invoke-virtual { p1 }, Landroid/graphics/RectF;->width()F
    move-result v0
  .line 139
    invoke-virtual { p1 }, Landroid/graphics/RectF;->height()F
    move-result p1
  .line 140
    invoke-virtual { p2 }, Landroid/graphics/RectF;->width()F
    move-result v1
  .line 141
    invoke-virtual { p2 }, Landroid/graphics/RectF;->height()F
    move-result p2
    mul-float v2, p2, v0
    div-float/2addr v2, v1
    mul-float/2addr v1, p1
    div-float/2addr v1, v0
    const/4 v0, 1
    const/4 v3, 0
    if-eqz p0, :L1
    cmpl-float p0, v2, p1
    if-ltz p0, :L0
    return v0
  :L0
    return v3
  :L1
    cmpl-float p0, v1, p2
    if-ltz p0, :L2
    return v0
  :L2
    return v3
.end method
