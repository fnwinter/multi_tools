.class public Landroidx/transition/ChangeImageTransform;
.super Landroidx/transition/Transition;
.source "ChangeImageTransform.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/transition/ChangeImageTransform$Listener;
  }
.end annotation

.field private final static ANIMATED_TRANSFORM_PROPERTY:Landroid/util/Property;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/Property<",
      "Landroid/widget/ImageView;",
      "Landroid/graphics/Matrix;",
      ">;"
    }
  .end annotation
.end field

.field private final static NULL_MATRIX_EVALUATOR:Landroid/animation/TypeEvaluator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/animation/TypeEvaluator<",
      "Landroid/graphics/Matrix;",
      ">;"
    }
  .end annotation
.end field

.field private final static PROPNAME_BOUNDS:Ljava/lang/String; = "android:changeImageTransform:bounds"

.field private final static PROPNAME_MATRIX:Ljava/lang/String; = "android:changeImageTransform:matrix"

.field private final static sTransitionProperties:[Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 2
  .line 51
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android:changeImageTransform:matrix"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "android:changeImageTransform:bounds"
    aput-object v2, v0, v1
    sput-object v0, Landroidx/transition/ChangeImageTransform;->sTransitionProperties:[Ljava/lang/String;
  .line 56
    new-instance v0, Landroidx/transition/ChangeImageTransform$1;
    invoke-direct { v0 }, Landroidx/transition/ChangeImageTransform$1;-><init>()V
    sput-object v0, Landroidx/transition/ChangeImageTransform;->NULL_MATRIX_EVALUATOR:Landroid/animation/TypeEvaluator;
  .line 63
    new-instance v0, Landroidx/transition/ChangeImageTransform$2;
    const-class v1, Landroid/graphics/Matrix;
    const-string v2, "animatedTransform"
    invoke-direct { v0, v1, v2 }, Landroidx/transition/ChangeImageTransform$2;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    sput-object v0, Landroidx/transition/ChangeImageTransform;->ANIMATED_TRANSFORM_PROPERTY:Landroid/util/Property;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 76
    invoke-direct { p0 }, Landroidx/transition/Transition;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 80
    invoke-direct { p0, p1, p2 }, Landroidx/transition/Transition;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method private captureValues(Landroidx/transition/TransitionValues;Z)V
  .registers 9
  .line 89
    iget-object v0, p1, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
  .line 90
    instance-of v1, v0, Landroid/widget/ImageView;
    if-eqz v1, :L5
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v1
    if-eqz v1, :L0
    goto :L5
  :L0
  .line 93
    move-object v1, v0
    check-cast v1, Landroid/widget/ImageView;
  .line 94
    invoke-virtual { v1 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v2
    if-nez v2, :L1
    goto :L5
  :L1
  .line 98
    iget-object p1, p1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
  .line 100
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result v2
  .line 101
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v3
  .line 102
    invoke-virtual { v0 }, Landroid/view/View;->getRight()I
    move-result v4
  .line 103
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v0
  .line 105
    new-instance v5, Landroid/graphics/Rect;
    invoke-direct { v5, v2, v3, v4, v0 }, Landroid/graphics/Rect;-><init>(IIII)V
  .line 106
    const-string v0, "android:changeImageTransform:bounds"
    invoke-interface { p1, v0, v5 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    if-eqz p2, :L2
  .line 109
    sget p2, Landroidx/transition/R$id;->transition_image_transform:I
    invoke-virtual { v1, p2 }, Landroid/widget/ImageView;->getTag(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Landroid/graphics/Matrix;
    goto :L3
  :L2
    const/4 p2, 0
  :L3
    if-nez p2, :L4
  .line 112
    invoke-static { v1 }, Landroidx/transition/ChangeImageTransform;->copyImageMatrix(Landroid/widget/ImageView;)Landroid/graphics/Matrix;
    move-result-object p2
  :L4
  .line 114
    const-string v0, "android:changeImageTransform:matrix"
    invoke-interface { p1, v0, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L5
    return-void
.end method

.method private static centerCropMatrix(Landroid/widget/ImageView;)Landroid/graphics/Matrix;
  .registers 6
  .line 239
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 240
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
  .line 241
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getWidth()I
    move-result v2
    int-to-float v2, v2
    int-to-float v1, v1
    div-float v3, v2, v1
  .line 244
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
  .line 245
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getHeight()I
    move-result p0
    int-to-float p0, p0
    int-to-float v0, v0
    div-float v4, p0, v0
  .line 248
    invoke-static { v3, v4 }, Ljava/lang/Math;->max(FF)F
    move-result v3
    mul-float/2addr v1, v3
    mul-float/2addr v0, v3
    sub-float/2addr v2, v1
    const/high16 v1, 16384
    div-float/2addr v2, v1
  .line 252
    invoke-static { v2 }, Ljava/lang/Math;->round(F)I
    move-result v2
    sub-float/2addr p0, v0
    div-float/2addr p0, v1
  .line 253
    invoke-static { p0 }, Ljava/lang/Math;->round(F)I
    move-result p0
  .line 255
    new-instance v0, Landroid/graphics/Matrix;
    invoke-direct { v0 }, Landroid/graphics/Matrix;-><init>()V
  .line 256
    invoke-virtual { v0, v3, v3 }, Landroid/graphics/Matrix;->postScale(FF)Z
    int-to-float v1, v2
    int-to-float p0, p0
  .line 257
    invoke-virtual { v0, v1, p0 }, Landroid/graphics/Matrix;->postTranslate(FF)Z
    return-object v0
.end method

.method private static copyImageMatrix(Landroid/widget/ImageView;)Landroid/graphics/Matrix;
  .registers 3
  .line 207
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 208
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v1
    if-lez v1, :L2
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    if-lez v0, :L2
  .line 209
    sget-object v0, Landroidx/transition/ChangeImageTransform$3;->$SwitchMap$android$widget$ImageView$ScaleType:[I
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/widget/ImageView$ScaleType;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 1
    if-eq v0, v1, :L1
    const/4 v1, 2
    if-eq v0, v1, :L0
  .line 215
    new-instance v0, Landroid/graphics/Matrix;
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getImageMatrix()Landroid/graphics/Matrix;
    move-result-object p0
    invoke-direct { v0, p0 }, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V
    return-object v0
  :L0
  .line 213
    invoke-static { p0 }, Landroidx/transition/ChangeImageTransform;->centerCropMatrix(Landroid/widget/ImageView;)Landroid/graphics/Matrix;
    move-result-object p0
    return-object p0
  :L1
  .line 211
    invoke-static { p0 }, Landroidx/transition/ChangeImageTransform;->fitXYMatrix(Landroid/widget/ImageView;)Landroid/graphics/Matrix;
    move-result-object p0
    return-object p0
  :L2
  .line 218
    new-instance v0, Landroid/graphics/Matrix;
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getImageMatrix()Landroid/graphics/Matrix;
    move-result-object p0
    invoke-direct { v0, p0 }, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V
    return-object v0
.end method

.method private createMatrixAnimator(Landroid/widget/ImageView;Landroid/graphics/Matrix;Landroid/graphics/Matrix;)Landroid/animation/ObjectAnimator;
  .registers 8
  .line 201
    sget-object v0, Landroidx/transition/ChangeImageTransform;->ANIMATED_TRANSFORM_PROPERTY:Landroid/util/Property;
    new-instance v1, Landroidx/transition/TransitionUtils$MatrixEvaluator;
    invoke-direct { v1 }, Landroidx/transition/TransitionUtils$MatrixEvaluator;-><init>()V
    const/4 v2, 2
    new-array v2, v2, [Landroid/graphics/Matrix;
    const/4 v3, 0
    aput-object p2, v2, v3
    const/4 p2, 1
    aput-object p3, v2, p2
    invoke-static { p1, v0, v1, v2 }, Landroid/animation/ObjectAnimator;->ofObject(Ljava/lang/Object;Landroid/util/Property;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ObjectAnimator;
    move-result-object p1
    return-object p1
.end method

.method private createNullAnimator(Landroid/widget/ImageView;)Landroid/animation/ObjectAnimator;
  .registers 7
  .line 195
    sget-object v0, Landroidx/transition/ChangeImageTransform;->ANIMATED_TRANSFORM_PROPERTY:Landroid/util/Property;
    sget-object v1, Landroidx/transition/ChangeImageTransform;->NULL_MATRIX_EVALUATOR:Landroid/animation/TypeEvaluator;
    const/4 v2, 2
    new-array v2, v2, [Landroid/graphics/Matrix;
    const/4 v3, 0
    sget-object v4, Landroidx/transition/MatrixUtils;->IDENTITY_MATRIX:Landroid/graphics/Matrix;
    aput-object v4, v2, v3
    const/4 v3, 1
    sget-object v4, Landroidx/transition/MatrixUtils;->IDENTITY_MATRIX:Landroid/graphics/Matrix;
    aput-object v4, v2, v3
    invoke-static { p1, v0, v1, v2 }, Landroid/animation/ObjectAnimator;->ofObject(Ljava/lang/Object;Landroid/util/Property;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ObjectAnimator;
    move-result-object p1
    return-object p1
.end method

.method private static fitXYMatrix(Landroid/widget/ImageView;)Landroid/graphics/Matrix;
  .registers 5
  .line 226
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object v0
  .line 227
    new-instance v1, Landroid/graphics/Matrix;
    invoke-direct { v1 }, Landroid/graphics/Matrix;-><init>()V
  .line 229
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getWidth()I
    move-result v2
    int-to-float v2, v2
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v3
    int-to-float v3, v3
    div-float/2addr v2, v3
  .line 230
    invoke-virtual { p0 }, Landroid/widget/ImageView;->getHeight()I
    move-result p0
    int-to-float p0, p0
    invoke-virtual { v0 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result v0
    int-to-float v0, v0
    div-float/2addr p0, v0
  .line 228
    invoke-virtual { v1, v2, p0 }, Landroid/graphics/Matrix;->postScale(FF)Z
    return-object v1
.end method

.method public captureEndValues(Landroidx/transition/TransitionValues;)V
  .registers 3
    const/4 v0, 0
  .line 124
    invoke-direct { p0, p1, v0 }, Landroidx/transition/ChangeImageTransform;->captureValues(Landroidx/transition/TransitionValues;Z)V
    return-void
.end method

.method public captureStartValues(Landroidx/transition/TransitionValues;)V
  .registers 3
    const/4 v0, 1
  .line 119
    invoke-direct { p0, p1, v0 }, Landroidx/transition/ChangeImageTransform;->captureValues(Landroidx/transition/TransitionValues;Z)V
    return-void
.end method

.method public createAnimator(Landroid/view/ViewGroup;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
  .registers 8
    const/4 p1, 0
    if-eqz p2, :L11
    if-nez p3, :L0
    goto/16 :L11
  :L0
  .line 151
    iget-object v0, p2, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v1, "android:changeImageTransform:bounds"
    invoke-interface { v0, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Rect;
  .line 152
    iget-object v2, p3, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    invoke-interface { v2, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/graphics/Rect;
    if-eqz v0, :L11
    if-nez v1, :L1
    goto :L11
  :L1
  .line 157
    iget-object p2, p2, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v2, "android:changeImageTransform:matrix"
    invoke-interface { p2, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Landroid/graphics/Matrix;
  .line 158
    iget-object v3, p3, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    invoke-interface { v3, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/graphics/Matrix;
    if-nez p2, :L2
    if-eqz v2, :L3
  :L2
    if-eqz p2, :L4
  .line 161
    invoke-virtual { p2, v2 }, Landroid/graphics/Matrix;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L4
  :L3
    const/4 v3, 1
    goto :L5
  :L4
    const/4 v3, 0
  :L5
  .line 163
    invoke-virtual { v0, v1 }, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L6
    if-eqz v3, :L6
    return-object p1
  :L6
  .line 167
    iget-object p1, p3, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    check-cast p1, Landroid/widget/ImageView;
  .line 168
    invoke-virtual { p1 }, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;
    move-result-object p3
  .line 169
    invoke-virtual { p3 }, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I
    move-result v0
  .line 170
    invoke-virtual { p3 }, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    move-result p3
    if-lez v0, :L10
    if-gtz p3, :L7
    goto :L10
  :L7
    if-nez p2, :L8
  .line 177
    sget-object p2, Landroidx/transition/MatrixUtils;->IDENTITY_MATRIX:Landroid/graphics/Matrix;
  :L8
    if-nez v2, :L9
  .line 180
    sget-object v2, Landroidx/transition/MatrixUtils;->IDENTITY_MATRIX:Landroid/graphics/Matrix;
  :L9
  .line 182
    sget-object p3, Landroidx/transition/ChangeImageTransform;->ANIMATED_TRANSFORM_PROPERTY:Landroid/util/Property;
    invoke-virtual { p3, p1, p2 }, Landroid/util/Property;->set(Ljava/lang/Object;Ljava/lang/Object;)V
  .line 183
    invoke-direct { p0, p1, p2, v2 }, Landroidx/transition/ChangeImageTransform;->createMatrixAnimator(Landroid/widget/ImageView;Landroid/graphics/Matrix;Landroid/graphics/Matrix;)Landroid/animation/ObjectAnimator;
    move-result-object p3
  .line 184
    new-instance v0, Landroidx/transition/ChangeImageTransform$Listener;
    invoke-direct { v0, p1, p2, v2 }, Landroidx/transition/ChangeImageTransform$Listener;-><init>(Landroid/widget/ImageView;Landroid/graphics/Matrix;Landroid/graphics/Matrix;)V
  .line 185
    invoke-virtual { p3, v0 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 186
    invoke-virtual { p3, v0 }, Landroid/animation/ObjectAnimator;->addPauseListener(Landroid/animation/Animator$AnimatorPauseListener;)V
  .line 187
    invoke-virtual { p0, v0 }, Landroidx/transition/ChangeImageTransform;->addListener(Landroidx/transition/Transition$TransitionListener;)Landroidx/transition/Transition;
    return-object p3
  :L10
  .line 174
    invoke-direct { p0, p1 }, Landroidx/transition/ChangeImageTransform;->createNullAnimator(Landroid/widget/ImageView;)Landroid/animation/ObjectAnimator;
    move-result-object p1
  :L11
    return-object p1
.end method

.method public getTransitionProperties()[Ljava/lang/String;
  .registers 2
  .line 130
    sget-object v0, Landroidx/transition/ChangeImageTransform;->sTransitionProperties:[Ljava/lang/String;
    return-object v0
.end method

.method public isSeekingSupported()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method
