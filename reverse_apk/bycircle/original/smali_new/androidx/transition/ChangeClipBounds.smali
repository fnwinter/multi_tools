.class public Landroidx/transition/ChangeClipBounds;
.super Landroidx/transition/Transition;
.source "ChangeClipBounds.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/transition/ChangeClipBounds$Listener;
  }
.end annotation

.field final static NULL_SENTINEL:Landroid/graphics/Rect;

.field private final static PROPNAME_BOUNDS:Ljava/lang/String; = "android:clipBounds:bounds"

.field private final static PROPNAME_CLIP:Ljava/lang/String; = "android:clipBounds:clip"

.field private final static sTransitionProperties:[Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 1
  .line 42
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "android:clipBounds:clip"
    aput-object v2, v0, v1
    sput-object v0, Landroidx/transition/ChangeClipBounds;->sTransitionProperties:[Ljava/lang/String;
  .line 48
    new-instance v0, Landroid/graphics/Rect;
    invoke-direct { v0 }, Landroid/graphics/Rect;-><init>()V
    sput-object v0, Landroidx/transition/ChangeClipBounds;->NULL_SENTINEL:Landroid/graphics/Rect;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 56
    invoke-direct { p0 }, Landroidx/transition/Transition;-><init>()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 3
  .line 60
    invoke-direct { p0, p1, p2 }, Landroidx/transition/Transition;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method private captureValues(Landroidx/transition/TransitionValues;Z)V
  .registers 6
  .line 70
    iget-object v0, p1, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
  .line 71
    invoke-virtual { v0 }, Landroid/view/View;->getVisibility()I
    move-result v1
    const/16 v2, 8
    if-ne v1, v2, :L0
    goto :L6
  :L0
    const/4 v1, 0
    if-eqz p2, :L1
  .line 77
    sget p2, Landroidx/transition/R$id;->transition_clip:I
    invoke-virtual { v0, p2 }, Landroid/view/View;->getTag(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Landroid/graphics/Rect;
    goto :L2
  :L1
    move-object p2, v1
  :L2
    if-nez p2, :L3
  .line 80
    invoke-virtual { v0 }, Landroid/view/View;->getClipBounds()Landroid/graphics/Rect;
    move-result-object p2
  :L3
  .line 82
    sget-object v2, Landroidx/transition/ChangeClipBounds;->NULL_SENTINEL:Landroid/graphics/Rect;
    if-ne p2, v2, :L4
    goto :L5
  :L4
    move-object v1, p2
  :L5
  .line 85
    iget-object p2, p1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v2, "android:clipBounds:clip"
    invoke-interface { p2, v2, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    if-nez v1, :L6
  .line 87
    new-instance p2, Landroid/graphics/Rect;
    invoke-virtual { v0 }, Landroid/view/View;->getWidth()I
    move-result v1
    invoke-virtual { v0 }, Landroid/view/View;->getHeight()I
    move-result v0
    const/4 v2, 0
    invoke-direct { p2, v2, v2, v1, v0 }, Landroid/graphics/Rect;-><init>(IIII)V
  .line 88
    iget-object p1, p1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v0, "android:clipBounds:bounds"
    invoke-interface { p1, v0, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L6
    return-void
.end method

.method public captureEndValues(Landroidx/transition/TransitionValues;)V
  .registers 3
    const/4 v0, 0
  .line 99
    invoke-direct { p0, p1, v0 }, Landroidx/transition/ChangeClipBounds;->captureValues(Landroidx/transition/TransitionValues;Z)V
    return-void
.end method

.method public captureStartValues(Landroidx/transition/TransitionValues;)V
  .registers 3
    const/4 v0, 1
  .line 94
    invoke-direct { p0, p1, v0 }, Landroidx/transition/ChangeClipBounds;->captureValues(Landroidx/transition/TransitionValues;Z)V
    return-void
.end method

.method public createAnimator(Landroid/view/ViewGroup;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
  .registers 11
    const/4 p1, 0
    if-eqz p2, :L7
    if-eqz p3, :L7
  .line 107
    iget-object v0, p2, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
  .line 108
    const-string v1, "android:clipBounds:clip"
    invoke-interface { v0, v1 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L7
    iget-object v0, p3, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
  .line 109
    invoke-interface { v0, v1 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    goto :L7
  :L0
  .line 112
    iget-object v0, p2, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    invoke-interface { v0, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/graphics/Rect;
  .line 113
    iget-object v2, p3, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    invoke-interface { v2, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/graphics/Rect;
    if-nez v0, :L1
    if-nez v1, :L1
    return-object p1
  :L1
  .line 118
    const-string v2, "android:clipBounds:bounds"
    if-nez v0, :L2
    iget-object p2, p2, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    invoke-interface { p2, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Landroid/graphics/Rect;
    goto :L3
  :L2
    move-object p2, v0
  :L3
    if-nez v1, :L4
  .line 119
    iget-object v3, p3, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    invoke-interface { v3, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/graphics/Rect;
    goto :L5
  :L4
    move-object v2, v1
  :L5
  .line 121
    invoke-virtual { p2, v2 }, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L6
    return-object p1
  :L6
  .line 125
    iget-object p1, p3, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    invoke-virtual { p1, v0 }, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V
  .line 126
    new-instance p1, Landroidx/transition/RectEvaluator;
    new-instance v3, Landroid/graphics/Rect;
    invoke-direct { v3 }, Landroid/graphics/Rect;-><init>()V
    invoke-direct { p1, v3 }, Landroidx/transition/RectEvaluator;-><init>(Landroid/graphics/Rect;)V
  .line 127
    iget-object v3, p3, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    sget-object v4, Landroidx/transition/ViewUtils;->CLIP_BOUNDS:Landroid/util/Property;
    const/4 v5, 2
    new-array v5, v5, [Landroid/graphics/Rect;
    const/4 v6, 0
    aput-object p2, v5, v6
    const/4 p2, 1
    aput-object v2, v5, p2
    invoke-static { v3, v4, p1, v5 }, Landroid/animation/ObjectAnimator;->ofObject(Ljava/lang/Object;Landroid/util/Property;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ObjectAnimator;
    move-result-object p1
  .line 129
    iget-object p2, p3, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
  .line 130
    new-instance p3, Landroidx/transition/ChangeClipBounds$Listener;
    invoke-direct { p3, p2, v0, v1 }, Landroidx/transition/ChangeClipBounds$Listener;-><init>(Landroid/view/View;Landroid/graphics/Rect;Landroid/graphics/Rect;)V
  .line 131
    invoke-virtual { p1, p3 }, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 132
    invoke-virtual { p0, p3 }, Landroidx/transition/ChangeClipBounds;->addListener(Landroidx/transition/Transition$TransitionListener;)Landroidx/transition/Transition;
  :L7
    return-object p1
.end method

.method public getTransitionProperties()[Ljava/lang/String;
  .registers 2
  .line 53
    sget-object v0, Landroidx/transition/ChangeClipBounds;->sTransitionProperties:[Ljava/lang/String;
    return-object v0
.end method

.method public isSeekingSupported()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method
