.class public Landroidx/transition/ChangeBounds;
.super Landroidx/transition/Transition;
.source "ChangeBounds.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/transition/ChangeBounds$ViewBounds;,
    Landroidx/transition/ChangeBounds$ClipListener;,
    Landroidx/transition/ChangeBounds$SuppressLayoutListener;
  }
.end annotation

.field private final static BOTTOM_RIGHT_ONLY_PROPERTY:Landroid/util/Property;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/Property<",
      "Landroid/view/View;",
      "Landroid/graphics/PointF;",
      ">;"
    }
  .end annotation
.end field

.field private final static BOTTOM_RIGHT_PROPERTY:Landroid/util/Property;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/Property<",
      "Landroidx/transition/ChangeBounds$ViewBounds;",
      "Landroid/graphics/PointF;",
      ">;"
    }
  .end annotation
.end field

.field private final static POSITION_PROPERTY:Landroid/util/Property;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/Property<",
      "Landroid/view/View;",
      "Landroid/graphics/PointF;",
      ">;"
    }
  .end annotation
.end field

.field private final static PROPNAME_BOUNDS:Ljava/lang/String; = "android:changeBounds:bounds"

.field private final static PROPNAME_CLIP:Ljava/lang/String; = "android:changeBounds:clip"

.field private final static PROPNAME_PARENT:Ljava/lang/String; = "android:changeBounds:parent"

.field private final static PROPNAME_WINDOW_X:Ljava/lang/String; = "android:changeBounds:windowX"

.field private final static PROPNAME_WINDOW_Y:Ljava/lang/String; = "android:changeBounds:windowY"

.field private final static TOP_LEFT_ONLY_PROPERTY:Landroid/util/Property;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/Property<",
      "Landroid/view/View;",
      "Landroid/graphics/PointF;",
      ">;"
    }
  .end annotation
.end field

.field private final static TOP_LEFT_PROPERTY:Landroid/util/Property;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/Property<",
      "Landroidx/transition/ChangeBounds$ViewBounds;",
      "Landroid/graphics/PointF;",
      ">;"
    }
  .end annotation
.end field

.field private final static sRectEvaluator:Landroidx/transition/RectEvaluator;

.field private final static sTransitionProperties:[Ljava/lang/String;

.field private mResizeClip:Z

.method static constructor <clinit>()V
  .registers 4
    const/4 v0, 5
  .line 54
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android:changeBounds:bounds"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "android:changeBounds:clip"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "android:changeBounds:parent"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "android:changeBounds:windowX"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "android:changeBounds:windowY"
    aput-object v2, v0, v1
    sput-object v0, Landroidx/transition/ChangeBounds;->sTransitionProperties:[Ljava/lang/String;
  .line 62
    new-instance v0, Landroidx/transition/ChangeBounds$1;
    const-class v1, Landroid/graphics/PointF;
    const-string/jumbo v2, "topLeft"
    invoke-direct { v0, v1, v2 }, Landroidx/transition/ChangeBounds$1;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    sput-object v0, Landroidx/transition/ChangeBounds;->TOP_LEFT_PROPERTY:Landroid/util/Property;
  .line 75
    new-instance v0, Landroidx/transition/ChangeBounds$2;
    const-class v1, Landroid/graphics/PointF;
    const-string v3, "bottomRight"
    invoke-direct { v0, v1, v3 }, Landroidx/transition/ChangeBounds$2;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    sput-object v0, Landroidx/transition/ChangeBounds;->BOTTOM_RIGHT_PROPERTY:Landroid/util/Property;
  .line 88
    new-instance v0, Landroidx/transition/ChangeBounds$3;
    const-class v1, Landroid/graphics/PointF;
    invoke-direct { v0, v1, v3 }, Landroidx/transition/ChangeBounds$3;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    sput-object v0, Landroidx/transition/ChangeBounds;->BOTTOM_RIGHT_ONLY_PROPERTY:Landroid/util/Property;
  .line 105
    new-instance v0, Landroidx/transition/ChangeBounds$4;
    const-class v1, Landroid/graphics/PointF;
    invoke-direct { v0, v1, v2 }, Landroidx/transition/ChangeBounds$4;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    sput-object v0, Landroidx/transition/ChangeBounds;->TOP_LEFT_ONLY_PROPERTY:Landroid/util/Property;
  .line 122
    new-instance v0, Landroidx/transition/ChangeBounds$5;
    const-class v1, Landroid/graphics/PointF;
    const-string v2, "position"
    invoke-direct { v0, v1, v2 }, Landroidx/transition/ChangeBounds$5;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    sput-object v0, Landroidx/transition/ChangeBounds;->POSITION_PROPERTY:Landroid/util/Property;
  .line 141
    new-instance v0, Landroidx/transition/RectEvaluator;
    invoke-direct { v0 }, Landroidx/transition/RectEvaluator;-><init>()V
    sput-object v0, Landroidx/transition/ChangeBounds;->sRectEvaluator:Landroidx/transition/RectEvaluator;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 143
    invoke-direct { p0 }, Landroidx/transition/Transition;-><init>()V
    const/4 v0, 0
  .line 139
    iput-boolean v0, p0, Landroidx/transition/ChangeBounds;->mResizeClip:Z
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 5
  .line 147
    invoke-direct { p0, p1, p2 }, Landroidx/transition/Transition;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    const/4 v0, 0
  .line 139
    iput-boolean v0, p0, Landroidx/transition/ChangeBounds;->mResizeClip:Z
  .line 149
    sget-object v1, Landroidx/transition/Styleable;->CHANGE_BOUNDS:[I
    invoke-virtual { p1, p2, v1 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 150
    check-cast p2, Landroid/content/res/XmlResourceParser;
    const-string v1, "resizeClip"
    invoke-static { p1, p2, v1, v0, v0 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedBoolean(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IZ)Z
    move-result p2
  .line 152
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 153
    invoke-virtual { p0, p2 }, Landroidx/transition/ChangeBounds;->setResizeClip(Z)V
    return-void
.end method

.method private captureValues(Landroidx/transition/TransitionValues;)V
  .registers 9
  .line 196
    iget-object v0, p1, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
  .line 198
    invoke-virtual { v0 }, Landroid/view/View;->isLaidOut()Z
    move-result v1
    if-nez v1, :L0
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v1
    if-nez v1, :L0
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v1
    if-eqz v1, :L1
  :L0
  .line 199
    iget-object v1, p1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    new-instance v2, Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/view/View;->getLeft()I
    move-result v3
    invoke-virtual { v0 }, Landroid/view/View;->getTop()I
    move-result v4
  .line 200
    invoke-virtual { v0 }, Landroid/view/View;->getRight()I
    move-result v5
    invoke-virtual { v0 }, Landroid/view/View;->getBottom()I
    move-result v6
    invoke-direct { v2, v3, v4, v5, v6 }, Landroid/graphics/Rect;-><init>(IIII)V
  .line 199
    const-string v3, "android:changeBounds:bounds"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 201
    iget-object v1, p1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    iget-object v2, p1, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    invoke-virtual { v2 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    const-string v3, "android:changeBounds:parent"
    invoke-interface { v1, v3, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 202
    iget-boolean v1, p0, Landroidx/transition/ChangeBounds;->mResizeClip:Z
    if-eqz v1, :L1
  .line 203
    iget-object p1, p1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v1, "android:changeBounds:clip"
    invoke-virtual { v0 }, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;
    move-result-object v0
    invoke-interface { p1, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L1
    return-void
.end method

.method public captureEndValues(Landroidx/transition/TransitionValues;)V
  .registers 2
  .line 222
    invoke-direct { p0, p1 }, Landroidx/transition/ChangeBounds;->captureValues(Landroidx/transition/TransitionValues;)V
    return-void
.end method

.method public captureStartValues(Landroidx/transition/TransitionValues;)V
  .registers 4
  .line 210
    invoke-direct { p0, p1 }, Landroidx/transition/ChangeBounds;->captureValues(Landroidx/transition/TransitionValues;)V
  .line 211
    iget-boolean v0, p0, Landroidx/transition/ChangeBounds;->mResizeClip:Z
    if-eqz v0, :L0
  .line 212
    iget-object v0, p1, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    sget v1, Landroidx/transition/R$id;->transition_clip:I
  .line 213
    invoke-virtual { v0, v1 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Rect;
    if-eqz v0, :L0
  .line 215
    iget-object p1, p1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v1, "android:changeBounds:clip"
    invoke-interface { p1, v1, v0 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    return-void
.end method

.method public createAnimator(Landroid/view/ViewGroup;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
  .registers 25
    move-object/from16 v0, p0
    move-object/from16 v1, p2
    move-object/from16 v2, p3
    if-eqz v1, :L35
    if-nez v2, :L0
    goto/16 :L35
  :L0
  .line 232
    iget-object v4, v1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
  .line 233
    iget-object v5, v2, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
  .line 234
    const-string v6, "android:changeBounds:parent"
    invoke-interface { v4, v6 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/view/ViewGroup;
  .line 235
    invoke-interface { v5, v6 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroid/view/ViewGroup;
    if-eqz v4, :L34
    if-nez v5, :L1
    goto/16 :L34
  :L1
  .line 239
    iget-object v7, v2, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
  .line 240
    iget-object v4, v1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v5, "android:changeBounds:bounds"
    invoke-interface { v4, v5 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Landroid/graphics/Rect;
  .line 241
    iget-object v6, v2, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    invoke-interface { v6, v5 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroid/graphics/Rect;
  .line 242
    iget v12, v4, Landroid/graphics/Rect;->left:I
  .line 243
    iget v6, v5, Landroid/graphics/Rect;->left:I
  .line 244
    iget v13, v4, Landroid/graphics/Rect;->top:I
  .line 245
    iget v8, v5, Landroid/graphics/Rect;->top:I
  .line 246
    iget v14, v4, Landroid/graphics/Rect;->right:I
  .line 247
    iget v9, v5, Landroid/graphics/Rect;->right:I
  .line 248
    iget v15, v4, Landroid/graphics/Rect;->bottom:I
  .line 249
    iget v4, v5, Landroid/graphics/Rect;->bottom:I
    sub-int v5, v14, v12
    sub-int v10, v15, v13
    sub-int v11, v9, v6
    const/16 p1, 0
    sub-int v3, v4, v8
  .line 254
    iget-object v1, v1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    move/from16 v16, v3
    const-string v3, "android:changeBounds:clip"
    invoke-interface { v1, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/graphics/Rect;
  .line 255
    iget-object v2, v2, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    invoke-interface { v2, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/graphics/Rect;
    const/16 p2, 1
    if-eqz v5, :L2
    if-nez v10, :L3
  :L2
    if-eqz v11, :L8
    if-eqz v16, :L8
  :L3
    if-ne v12, v6, :L5
    if-eq v13, v8, :L4
    goto :L5
  :L4
    const/16 v17, 0
    goto :L6
  :L5
    move/from16 v17, p2
  :L6
    if-ne v14, v9, :L7
    if-eq v15, v4, :L9
  :L7
    add-int/lit8 v17, v17, 1
    goto :L9
  :L8
    const/16 v17, 0
  :L9
    if-eqz v1, :L10
  .line 261
    invoke-virtual { v1, v2 }, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z
    move-result v18
    if-eqz v18, :L11
  :L10
    if-nez v1, :L12
    if-eqz v2, :L12
  :L11
    add-int/lit8 v17, v17, 1
  :L12
    move/from16 v3, v17
    const/16 p3, 0
    if-lez v3, :L33
    move-object/from16 v17, v1
  .line 267
    iget-boolean v1, v0, Landroidx/transition/ChangeBounds;->mResizeClip:Z
    if-nez v1, :L17
  .line 268
    invoke-static { v7, v12, v13, v14, v15 }, Landroidx/transition/ViewUtils;->setLeftTopRightBottom(Landroid/view/View;IIII)V
    const/4 v1, 2
    if-ne v3, v1, :L14
    if-ne v5, v11, :L13
    move/from16 v3, v16
    if-ne v10, v3, :L13
  .line 272
    invoke-virtual { v0 }, Landroidx/transition/ChangeBounds;->getPathMotion()Landroidx/transition/PathMotion;
    move-result-object v1
    int-to-float v2, v12
    int-to-float v3, v13
    int-to-float v4, v6
    int-to-float v5, v8
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroidx/transition/PathMotion;->getPath(FFFF)Landroid/graphics/Path;
    move-result-object v1
  .line 274
    sget-object v2, Landroidx/transition/ChangeBounds;->POSITION_PROPERTY:Landroid/util/Property;
    invoke-static { v7, v2, v1 }, Landroidx/transition/ObjectAnimatorUtils;->ofPointF(Ljava/lang/Object;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;
    move-result-object v1
    goto/16 :L31
  :L13
  .line 277
    new-instance v2, Landroidx/transition/ChangeBounds$ViewBounds;
    invoke-direct { v2, v7 }, Landroidx/transition/ChangeBounds$ViewBounds;-><init>(Landroid/view/View;)V
  .line 278
    invoke-virtual { v0 }, Landroidx/transition/ChangeBounds;->getPathMotion()Landroidx/transition/PathMotion;
    move-result-object v3
    int-to-float v5, v12
    int-to-float v10, v13
    int-to-float v6, v6
    int-to-float v8, v8
    invoke-virtual { v3, v5, v10, v6, v8 }, Landroidx/transition/PathMotion;->getPath(FFFF)Landroid/graphics/Path;
    move-result-object v3
  .line 280
    sget-object v5, Landroidx/transition/ChangeBounds;->TOP_LEFT_PROPERTY:Landroid/util/Property;
  .line 281
    invoke-static { v2, v5, v3 }, Landroidx/transition/ObjectAnimatorUtils;->ofPointF(Ljava/lang/Object;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;
    move-result-object v3
  .line 283
    invoke-virtual { v0 }, Landroidx/transition/ChangeBounds;->getPathMotion()Landroidx/transition/PathMotion;
    move-result-object v5
    int-to-float v6, v14
    int-to-float v8, v15
    int-to-float v9, v9
    int-to-float v4, v4
    invoke-virtual { v5, v6, v8, v9, v4 }, Landroidx/transition/PathMotion;->getPath(FFFF)Landroid/graphics/Path;
    move-result-object v4
  .line 285
    sget-object v5, Landroidx/transition/ChangeBounds;->BOTTOM_RIGHT_PROPERTY:Landroid/util/Property;
    invoke-static { v2, v5, v4 }, Landroidx/transition/ObjectAnimatorUtils;->ofPointF(Ljava/lang/Object;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;
    move-result-object v4
  .line 287
    new-instance v5, Landroid/animation/AnimatorSet;
    invoke-direct { v5 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 288
    new-array v1, v1, [Landroid/animation/Animator;
    aput-object v3, v1, p3
    aput-object v4, v1, p2
    invoke-virtual { v5, v1 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
  .line 290
    new-instance v1, Landroidx/transition/ChangeBounds$6;
    invoke-direct { v1, v0, v2 }, Landroidx/transition/ChangeBounds$6;-><init>(Landroidx/transition/ChangeBounds;Landroidx/transition/ChangeBounds$ViewBounds;)V
    invoke-virtual { v5, v1 }, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    move-object v1, v5
    goto/16 :L31
  :L14
    if-ne v12, v6, :L16
    if-eq v13, v8, :L15
    goto :L16
  :L15
  .line 303
    invoke-virtual { v0 }, Landroidx/transition/ChangeBounds;->getPathMotion()Landroidx/transition/PathMotion;
    move-result-object v1
    int-to-float v2, v14
    int-to-float v3, v15
    int-to-float v5, v9
    int-to-float v4, v4
    invoke-virtual { v1, v2, v3, v5, v4 }, Landroidx/transition/PathMotion;->getPath(FFFF)Landroid/graphics/Path;
    move-result-object v1
  .line 305
    sget-object v2, Landroidx/transition/ChangeBounds;->BOTTOM_RIGHT_ONLY_PROPERTY:Landroid/util/Property;
    invoke-static { v7, v2, v1 }, Landroidx/transition/ObjectAnimatorUtils;->ofPointF(Ljava/lang/Object;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;
    move-result-object v1
    goto/16 :L31
  :L16
  .line 298
    invoke-virtual { v0 }, Landroidx/transition/ChangeBounds;->getPathMotion()Landroidx/transition/PathMotion;
    move-result-object v1
    int-to-float v2, v12
    int-to-float v3, v13
    int-to-float v4, v6
    int-to-float v5, v8
    invoke-virtual { v1, v2, v3, v4, v5 }, Landroidx/transition/PathMotion;->getPath(FFFF)Landroid/graphics/Path;
    move-result-object v1
  .line 300
    sget-object v2, Landroidx/transition/ChangeBounds;->TOP_LEFT_ONLY_PROPERTY:Landroid/util/Property;
    invoke-static { v7, v2, v1 }, Landroidx/transition/ObjectAnimatorUtils;->ofPointF(Ljava/lang/Object;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;
    move-result-object v1
    goto/16 :L31
  :L17
    move/from16 v3, v16
  .line 309
    invoke-static { v5, v11 }, Ljava/lang/Math;->max(II)I
    move-result v1
  .line 310
    invoke-static { v10, v3 }, Ljava/lang/Math;->max(II)I
    move-result v16
    add-int/2addr v1, v12
    move-object/from16 v18, v2
    add-int v2, v13, v16
  .line 312
    invoke-static { v7, v12, v13, v1, v2 }, Landroidx/transition/ViewUtils;->setLeftTopRightBottom(Landroid/view/View;IIII)V
    if-ne v12, v6, :L19
    if-eq v13, v8, :L18
    goto :L19
  :L18
    move-object/from16 v1, p1
    move/from16 v19, v4
    move/from16 v20, v6
    move/from16 v16, v9
    goto :L20
  :L19
  .line 317
    invoke-virtual { v0 }, Landroidx/transition/ChangeBounds;->getPathMotion()Landroidx/transition/PathMotion;
    move-result-object v1
    int-to-float v2, v12
    move/from16 v19, v4
    int-to-float v4, v13
    move/from16 v16, v9
    int-to-float v9, v6
    move/from16 v20, v6
    int-to-float v6, v8
    invoke-virtual { v1, v2, v4, v9, v6 }, Landroidx/transition/PathMotion;->getPath(FFFF)Landroid/graphics/Path;
    move-result-object v1
  .line 319
    sget-object v2, Landroidx/transition/ChangeBounds;->POSITION_PROPERTY:Landroid/util/Property;
    invoke-static { v7, v2, v1 }, Landroidx/transition/ObjectAnimatorUtils;->ofPointF(Ljava/lang/Object;Landroid/util/Property;Landroid/graphics/Path;)Landroid/animation/ObjectAnimator;
    move-result-object v1
  :L20
    if-nez v17, :L21
    move/from16 v9, p2
    goto :L22
  :L21
    move/from16 v9, p3
  :L22
    if-eqz v9, :L23
  .line 324
    new-instance v2, Landroid/graphics/Rect;
    move/from16 v4, p3
    invoke-direct { v2, v4, v4, v5, v10 }, Landroid/graphics/Rect;-><init>(IIII)V
    goto :L24
  :L23
    move/from16 v4, p3
    move-object/from16 v2, v17
  :L24
    if-nez v18, :L25
    move/from16 v5, p2
    goto :L26
  :L25
    move v5, v4
  :L26
    if-eqz v5, :L27
  .line 328
    new-instance v6, Landroid/graphics/Rect;
    invoke-direct { v6, v4, v4, v11, v3 }, Landroid/graphics/Rect;-><init>(IIII)V
    move-object v10, v6
    goto :L28
  :L27
    move-object/from16 v10, v18
  :L28
  .line 331
    invoke-virtual { v2, v10 }, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L29
  .line 332
    invoke-virtual { v7, v2 }, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V
  .line 333
    sget-object v3, Landroidx/transition/ChangeBounds;->sRectEvaluator:Landroidx/transition/RectEvaluator;
    filled-new-array { v2, v10 }, [Ljava/lang/Object;
    move-result-object v4
    const-string v6, "clipBounds"
    invoke-static { v7, v6, v3, v4 }, Landroid/animation/ObjectAnimator;->ofObject(Ljava/lang/Object;Ljava/lang/String;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ObjectAnimator;
    move-result-object v3
  .line 335
    new-instance v6, Landroidx/transition/ChangeBounds$ClipListener;
    move v11, v5
    move/from16 v17, v8
    move/from16 v18, v16
    move/from16 v16, v20
    move-object v8, v2
    invoke-direct/range { v6 .. v19 }, Landroidx/transition/ChangeBounds$ClipListener;-><init>(Landroid/view/View;Landroid/graphics/Rect;ZLandroid/graphics/Rect;ZIIIIIIII)V
  .line 340
    invoke-virtual { v3, v6 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 341
    invoke-virtual { v0, v6 }, Landroidx/transition/ChangeBounds;->addListener(Landroidx/transition/Transition$TransitionListener;)Landroidx/transition/Transition;
    goto :L30
  :L29
    move-object/from16 v3, p1
  :L30
  .line 343
    invoke-static { v1, v3 }, Landroidx/transition/TransitionUtils;->mergeAnimators(Landroid/animation/Animator;Landroid/animation/Animator;)Landroid/animation/Animator;
    move-result-object v1
  :L31
  .line 346
    invoke-virtual { v7 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    instance-of v2, v2, Landroid/view/ViewGroup;
    if-eqz v2, :L32
  .line 347
    invoke-virtual { v7 }, Landroid/view/View;->getParent()Landroid/view/ViewParent;
    move-result-object v2
    check-cast v2, Landroid/view/ViewGroup;
    move/from16 v3, p2
  .line 348
    invoke-static { v2, v3 }, Landroidx/transition/ViewGroupUtils;->suppressLayout(Landroid/view/ViewGroup;Z)V
  .line 349
    invoke-virtual { v0 }, Landroidx/transition/ChangeBounds;->getRootTransition()Landroidx/transition/Transition;
    move-result-object v3
    new-instance v4, Landroidx/transition/ChangeBounds$SuppressLayoutListener;
    invoke-direct { v4, v2 }, Landroidx/transition/ChangeBounds$SuppressLayoutListener;-><init>(Landroid/view/ViewGroup;)V
    invoke-virtual { v3, v4 }, Landroidx/transition/Transition;->addListener(Landroidx/transition/Transition$TransitionListener;)Landroidx/transition/Transition;
  :L32
    return-object v1
  :L33
    return-object p1
  :L34
    const/16 p1, 0
    return-object p1
  :L35
    const/16 p1, 0
    return-object p1
.end method

.method public getResizeClip()Z
  .registers 2
  .line 192
    iget-boolean v0, p0, Landroidx/transition/ChangeBounds;->mResizeClip:Z
    return v0
.end method

.method public getTransitionProperties()[Ljava/lang/String;
  .registers 2
  .line 164
    sget-object v0, Landroidx/transition/ChangeBounds;->sTransitionProperties:[Ljava/lang/String;
    return-object v0
.end method

.method public isSeekingSupported()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public setResizeClip(Z)V
  .registers 2
  .line 181
    iput-boolean p1, p0, Landroidx/transition/ChangeBounds;->mResizeClip:Z
    return-void
.end method
