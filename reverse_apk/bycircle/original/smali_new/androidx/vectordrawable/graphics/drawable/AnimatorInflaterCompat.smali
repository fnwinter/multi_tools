.class public Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;
.super Ljava/lang/Object;
.source "AnimatorInflaterCompat.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat$PathDataEvaluator;
  }
.end annotation

.field private final static DBG_ANIMATOR_INFLATER:Z = false

.field private final static MAX_NUM_POINTS:I = 100

.field private final static TAG:Ljava/lang/String; = "AnimatorInflater"

.field private final static TOGETHER:I = 0

.field private final static VALUE_TYPE_COLOR:I = 3

.field private final static VALUE_TYPE_FLOAT:I = 0

.field private final static VALUE_TYPE_INT:I = 1

.field private final static VALUE_TYPE_PATH:I = 2

.field private final static VALUE_TYPE_UNDEFINED:I = 4

.method private constructor <init>()V
  .registers 1
  .line 921
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static createAnimatorFromXml(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;F)Landroid/animation/Animator;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/xmlpull/v1/XmlPullParserException;,
      Ljava/io/IOException;
    }
  .end annotation
  .registers 13
  .line 501
    invoke-static { p3 }, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;
    move-result-object v4
    const/4 v5, 0
    const/4 v6, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move v7, p4
    invoke-static/range { v0 .. v7 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->createAnimatorFromXml(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/animation/AnimatorSet;IF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
.end method

.method private static createAnimatorFromXml(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/animation/AnimatorSet;IF)Landroid/animation/Animator;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/xmlpull/v1/XmlPullParserException;,
      Ljava/io/IOException;
    }
  .end annotation
  .registers 21
    move-object/from16 v8, p5
  .line 514
    invoke-interface/range { p3 .. p3 }, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I
    move-result v9
    const/4 v0, 0
    move-object v6, v0
    move-object v10, v6
  :L0
  .line 516
    invoke-interface/range { p3 .. p3 }, Lorg/xmlpull/v1/XmlPullParser;->next()I
    move-result v0
    const/4 v1, 3
    const/4 v11, 0
    if-ne v0, v1, :L1
    invoke-interface/range { p3 .. p3 }, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I
    move-result v1
    if-le v1, v9, :L10
  :L1
    const/4 v7, 1
    if-eq v0, v7, :L10
    const/4 v1, 2
    if-eq v0, v1, :L2
    goto :L0
  :L2
  .line 523
    invoke-interface/range { p3 .. p3 }, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;
    move-result-object v12
  .line 526
    const-string v0, "objectAnimator"
    invoke-virtual { v12, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L3
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object/from16 v5, p3
    move-object/from16 v3, p4
    move/from16 v4, p7
  .line 527
    invoke-static/range { v0 .. v5 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->loadObjectAnimator(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;FLorg/xmlpull/v1/XmlPullParser;)Landroid/animation/ObjectAnimator;
    move-result-object v6
    move-object/from16 v3, p3
    goto/16 :L7
  :L3
  .line 528
    const-string v0, "animator"
    invoke-virtual { v12, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L4
    const/4 v4, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object/from16 v6, p3
    move-object/from16 v3, p4
    move/from16 v5, p7
  .line 529
    invoke-static/range { v0 .. v6 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->loadAnimator(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;Landroid/animation/ValueAnimator;FLorg/xmlpull/v1/XmlPullParser;)Landroid/animation/ValueAnimator;
    move-result-object v4
    move-object v3, v6
    move-object v6, v4
    goto :L7
  :L4
    move-object/from16 v3, p3
  .line 530
    const-string v0, "set"
    invoke-virtual { v12, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
  .line 531
    new-instance v5, Landroid/animation/AnimatorSet;
    invoke-direct { v5 }, Landroid/animation/AnimatorSet;-><init>()V
  .line 532
    sget-object v0, Landroidx/vectordrawable/graphics/drawable/AndroidResources;->STYLEABLE_ANIMATOR_SET:[I
    move-object/from16 v4, p4
    invoke-static { p1, p2, v4, v0 }, Landroidx/core/content/res/TypedArrayUtils;->obtainAttributes(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v12
  .line 535
    const-string v0, "ordering"
    invoke-static { v12, v3, v0, v11, v11 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedInt(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;II)I
    move-result v6
  .line 538
    move-object v0, v5
    check-cast v0, Landroid/animation/AnimatorSet;
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move/from16 v7, p7
    invoke-static/range { v0 .. v7 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->createAnimatorFromXml(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/animation/AnimatorSet;IF)Landroid/animation/Animator;
  .line 540
    invoke-virtual { v12 }, Landroid/content/res/TypedArray;->recycle()V
    move-object v6, v5
    goto :L7
  :L5
  .line 541
    const-string v4, "propertyValuesHolder"
    invoke-virtual { v12, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L9
  .line 543
    invoke-static { v3 }, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;
    move-result-object v4
  .line 542
    invoke-static { p0, p1, p2, v3, v4 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->loadValues(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)[Landroid/animation/PropertyValuesHolder;
    move-result-object v4
    if-eqz v4, :L6
  .line 544
    instance-of v5, v6, Landroid/animation/ValueAnimator;
    if-eqz v5, :L6
  .line 545
    move-object v5, v6
    check-cast v5, Landroid/animation/ValueAnimator;
    invoke-virtual { v5, v4 }, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V
  :L6
    move v11, v7
  :L7
    if-eqz v8, :L0
    if-nez v11, :L0
    if-nez v10, :L8
  .line 554
    new-instance v10, Ljava/util/ArrayList;
    invoke-direct { v10 }, Ljava/util/ArrayList;-><init>()V
  :L8
  .line 556
    invoke-virtual { v10, v6 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto/16 :L0
  :L9
  .line 549
    new-instance p0, Ljava/lang/RuntimeException;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p2, "Unknown animator name: "
    invoke-direct { p1, p2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-interface { v3 }, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p0
  :L10
    if-eqz v8, :L14
    if-eqz v10, :L14
  .line 560
    invoke-virtual { v10 }, Ljava/util/ArrayList;->size()I
    move-result p0
    new-array p0, p0, [Landroid/animation/Animator;
  .line 562
    invoke-virtual { v10 }, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L11
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result p2
    if-eqz p2, :L12
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Landroid/animation/Animator;
    add-int/lit8 v0, v11, 1
  .line 563
    aput-object p2, p0, v11
    move v11, v0
    goto :L11
  :L12
    if-nez p6, :L13
  .line 566
    invoke-virtual { v8, p0 }, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V
    return-object v6
  :L13
  .line 568
    invoke-virtual { v8, p0 }, Landroid/animation/AnimatorSet;->playSequentially([Landroid/animation/Animator;)V
  :L14
    return-object v6
.end method

.method private static createNewKeyframe(Landroid/animation/Keyframe;F)Landroid/animation/Keyframe;
  .registers 4
  .line 779
    invoke-virtual { p0 }, Landroid/animation/Keyframe;->getType()Ljava/lang/Class;
    move-result-object v0
    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;
    if-ne v0, v1, :L0
  .line 780
    invoke-static { p1 }, Landroid/animation/Keyframe;->ofFloat(F)Landroid/animation/Keyframe;
    move-result-object p0
    return-object p0
  :L0
  .line 781
    invoke-virtual { p0 }, Landroid/animation/Keyframe;->getType()Ljava/lang/Class;
    move-result-object p0
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L1
  .line 782
    invoke-static { p1 }, Landroid/animation/Keyframe;->ofInt(F)Landroid/animation/Keyframe;
    move-result-object p0
    return-object p0
  :L1
  .line 783
    invoke-static { p1 }, Landroid/animation/Keyframe;->ofObject(F)Landroid/animation/Keyframe;
    move-result-object p0
    return-object p0
.end method

.method private static distributeKeyframes([Landroid/animation/Keyframe;FII)V
  .registers 6
    sub-int v0, p3, p2
    add-int/lit8 v0, v0, 2
    int-to-float v0, v0
    div-float/2addr p1, v0
  :L0
    if-gt p2, p3, :L1
  .line 809
    aget-object v0, p0, p2
    add-int/lit8 v1, p2, -1
    aget-object v1, p0, v1
    invoke-virtual { v1 }, Landroid/animation/Keyframe;->getFraction()F
    move-result v1
    add-float/2addr v1, p1
    invoke-virtual { v0, v1 }, Landroid/animation/Keyframe;->setFraction(F)V
    add-int/lit8 p2, p2, 1
    goto :L0
  :L1
    return-void
.end method

.method private static dumpKeyframes([Ljava/lang/Object;Ljava/lang/String;)V
  .registers 8
    if-eqz p0, :L5
  .line 673
    array-length v0, p0
    if-nez v0, :L0
    goto :L5
  :L0
  .line 676
    const-string v0, "AnimatorInflater"
    invoke-static { v0, p1 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
  .line 677
    array-length p1, p0
    const/4 v1, 0
  :L1
    if-ge v1, p1, :L5
  .line 679
    aget-object v2, p0, v1
    check-cast v2, Landroid/animation/Keyframe;
  .line 680
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Keyframe "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, ": fraction "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 681
    invoke-virtual { v2 }, Landroid/animation/Keyframe;->getFraction()F
    move-result v4
    const/4 v5, 0
    cmpg-float v4, v4, v5
    const-string v5, "null"
    if-gez v4, :L2
    move-object v4, v5
    goto :L3
  :L2
    invoke-virtual { v2 }, Landroid/animation/Keyframe;->getFraction()F
    move-result v4
    invoke-static { v4 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v4
  :L3
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, ", , value : "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
  .line 682
    invoke-virtual { v2 }, Landroid/animation/Keyframe;->hasValue()Z
    move-result v4
    if-eqz v4, :L4
    invoke-virtual { v2 }, Landroid/animation/Keyframe;->getValue()Ljava/lang/Object;
    move-result-object v5
  :L4
    invoke-virtual { v3, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 680
    invoke-static { v0, v2 }, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    add-int/lit8 v1, v1, 1
    goto :L1
  :L5
    return-void
.end method

.method private static getPVH(Landroid/content/res/TypedArray;IIILjava/lang/String;)Landroid/animation/PropertyValuesHolder;
  .registers 16
  .line 207
    invoke-virtual { p0, p2 }, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;
    move-result-object v0
    const/4 v1, 1
    const/4 v2, 0
    if-eqz v0, :L0
    move v3, v1
    goto :L1
  :L0
    move v3, v2
  :L1
    if-eqz v3, :L2
  .line 209
    iget v0, v0, Landroid/util/TypedValue;->type:I
    goto :L3
  :L2
    move v0, v2
  :L3
  .line 210
    invoke-virtual { p0, p3 }, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;
    move-result-object v4
    if-eqz v4, :L4
    move v5, v1
    goto :L5
  :L4
    move v5, v2
  :L5
    if-eqz v5, :L6
  .line 212
    iget v4, v4, Landroid/util/TypedValue;->type:I
    goto :L7
  :L6
    move v4, v2
  :L7
    const/4 v6, 4
    const/4 v7, 3
    if-ne p1, v6, :L11
    if-eqz v3, :L8
  .line 216
    invoke-static { v0 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->isColorType(I)Z
    move-result p1
    if-nez p1, :L9
  :L8
    if-eqz v5, :L10
    invoke-static { v4 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->isColorType(I)Z
    move-result p1
    if-eqz p1, :L10
  :L9
    move p1, v7
    goto :L11
  :L10
    move p1, v2
  :L11
    if-nez p1, :L12
    move v6, v1
    goto :L13
  :L12
    move v6, v2
  :L13
    const/4 v8, 2
    const/4 v9, 0
    if-ne p1, v8, :L19
  .line 228
    invoke-virtual { p0, p2 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object p1
  .line 229
    invoke-virtual { p0, p3 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object p0
  .line 232
    invoke-static { p1 }, Landroidx/core/graphics/PathParser;->createNodesFromPathData(Ljava/lang/String;)[Landroidx/core/graphics/PathParser$PathDataNode;
    move-result-object p2
  .line 234
    invoke-static { p0 }, Landroidx/core/graphics/PathParser;->createNodesFromPathData(Ljava/lang/String;)[Landroidx/core/graphics/PathParser$PathDataNode;
    move-result-object p3
    if-nez p2, :L14
    if-eqz p3, :L18
  :L14
    if-eqz p2, :L17
  .line 237
    new-instance v0, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat$PathDataEvaluator;
    invoke-direct { v0 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat$PathDataEvaluator;-><init>()V
    if-eqz p3, :L16
  .line 239
    invoke-static { p2, p3 }, Landroidx/core/graphics/PathParser;->canMorph([Landroidx/core/graphics/PathParser$PathDataNode;[Landroidx/core/graphics/PathParser$PathDataNode;)Z
    move-result v1
    if-eqz v1, :L15
  .line 243
    filled-new-array { p2, p3 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p4, v0, p0 }, Landroid/animation/PropertyValuesHolder;->ofObject(Ljava/lang/String;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;
    move-result-object p0
    return-object p0
  :L15
  .line 240
    new-instance p2, Landroid/view/InflateException;
    new-instance p3, Ljava/lang/StringBuilder;
    const-string p4, " Can't morph from "
    invoke-direct { p3, p4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p3, " to "
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-direct { p2, p0 }, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V
    throw p2
  :L16
  .line 246
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-static { p4, v0, p0 }, Landroid/animation/PropertyValuesHolder;->ofObject(Ljava/lang/String;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;
    move-result-object p0
    return-object p0
  :L17
    if-eqz p3, :L18
  .line 250
    new-instance p0, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat$PathDataEvaluator;
    invoke-direct { p0 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat$PathDataEvaluator;-><init>()V
  .line 251
    filled-new-array { p3 }, [Ljava/lang/Object;
    move-result-object p1
    invoke-static { p4, p0, p1 }, Landroid/animation/PropertyValuesHolder;->ofObject(Ljava/lang/String;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/PropertyValuesHolder;
    move-result-object p0
    return-object p0
  :L18
    return-object v9
  :L19
    if-ne p1, v7, :L20
  .line 260
    invoke-static { }, Landroidx/vectordrawable/graphics/drawable/ArgbEvaluator;->getInstance()Landroidx/vectordrawable/graphics/drawable/ArgbEvaluator;
    move-result-object p1
    goto :L21
  :L20
    move-object p1, v9
  :L21
    const/4 v7, 5
    const/4 v10, 0
    if-eqz v6, :L31
    if-eqz v3, :L27
    if-ne v0, v7, :L22
  .line 267
    invoke-virtual { p0, p2, v10 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p2
    goto :L23
  :L22
  .line 269
    invoke-virtual { p0, p2, v10 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p2
  :L23
    if-eqz v5, :L26
    if-ne v4, v7, :L24
  .line 273
    invoke-virtual { p0, p3, v10 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p0
    goto :L25
  :L24
  .line 275
    invoke-virtual { p0, p3, v10 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p0
  :L25
  .line 277
    new-array p3, v8, [F
    aput p2, p3, v2
    aput p0, p3, v1
    invoke-static { p4, p3 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object p0
    goto :L30
  :L26
  .line 280
    new-array p0, v1, [F
    aput p2, p0, v2
    invoke-static { p4, p0 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object p0
    goto :L30
  :L27
    if-ne v4, v7, :L28
  .line 284
    invoke-virtual { p0, p3, v10 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p0
    goto :L29
  :L28
  .line 286
    invoke-virtual { p0, p3, v10 }, Landroid/content/res/TypedArray;->getFloat(IF)F
    move-result p0
  :L29
  .line 288
    new-array p2, v1, [F
    aput p0, p2, v2
    invoke-static { p4, p2 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object p0
  :L30
    move-object v9, p0
    goto/16 :L43
  :L31
    if-eqz v3, :L39
    if-ne v0, v7, :L32
  .line 295
    invoke-virtual { p0, p2, v10 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p2
    float-to-int p2, p2
    goto :L34
  :L32
  .line 296
    invoke-static { v0 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->isColorType(I)Z
    move-result v0
    if-eqz v0, :L33
  .line 297
    invoke-virtual { p0, p2, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p2
    goto :L34
  :L33
  .line 299
    invoke-virtual { p0, p2, v2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p2
  :L34
    if-eqz v5, :L38
    if-ne v4, v7, :L35
  .line 303
    invoke-virtual { p0, p3, v10 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p0
    float-to-int p0, p0
    goto :L37
  :L35
  .line 304
    invoke-static { v4 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->isColorType(I)Z
    move-result v0
    if-eqz v0, :L36
  .line 305
    invoke-virtual { p0, p3, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p0
    goto :L37
  :L36
  .line 307
    invoke-virtual { p0, p3, v2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p0
  :L37
  .line 309
    filled-new-array { p2, p0 }, [I
    move-result-object p0
    invoke-static { p4, p0 }, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;
    move-result-object v9
    goto :L43
  :L38
  .line 311
    filled-new-array { p2 }, [I
    move-result-object p0
    invoke-static { p4, p0 }, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;
    move-result-object v9
    goto :L43
  :L39
    if-eqz v5, :L43
    if-ne v4, v7, :L40
  .line 316
    invoke-virtual { p0, p3, v10 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result p0
    float-to-int p0, p0
    goto :L42
  :L40
  .line 317
    invoke-static { v4 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->isColorType(I)Z
    move-result p2
    if-eqz p2, :L41
  .line 318
    invoke-virtual { p0, p3, v2 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result p0
    goto :L42
  :L41
  .line 320
    invoke-virtual { p0, p3, v2 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result p0
  :L42
  .line 322
    filled-new-array { p0 }, [I
    move-result-object p0
    invoke-static { p4, p0 }, Landroid/animation/PropertyValuesHolder;->ofInt(Ljava/lang/String;[I)Landroid/animation/PropertyValuesHolder;
    move-result-object v9
  :L43
    if-eqz v9, :L44
    if-eqz p1, :L44
  .line 327
    invoke-virtual { v9, p1 }, Landroid/animation/PropertyValuesHolder;->setEvaluator(Landroid/animation/TypeEvaluator;)V
  :L44
    return-object v9
.end method

.method private static inferValueTypeFromValues(Landroid/content/res/TypedArray;II)I
  .registers 6
  .line 655
    invoke-virtual { p0, p1 }, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;
    move-result-object p1
    const/4 v0, 1
    const/4 v1, 0
    if-eqz p1, :L0
    move v2, v0
    goto :L1
  :L0
    move v2, v1
  :L1
    if-eqz v2, :L2
  .line 657
    iget p1, p1, Landroid/util/TypedValue;->type:I
    goto :L3
  :L2
    move p1, v1
  :L3
  .line 658
    invoke-virtual { p0, p2 }, Landroid/content/res/TypedArray;->peekValue(I)Landroid/util/TypedValue;
    move-result-object p0
    if-eqz p0, :L4
    goto :L5
  :L4
    move v0, v1
  :L5
    if-eqz v0, :L6
  .line 660
    iget p0, p0, Landroid/util/TypedValue;->type:I
    goto :L7
  :L6
    move p0, v1
  :L7
    if-eqz v2, :L8
  .line 664
    invoke-static { p1 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->isColorType(I)Z
    move-result p1
    if-nez p1, :L9
  :L8
    if-eqz v0, :L10
    invoke-static { p0 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->isColorType(I)Z
    move-result p0
    if-eqz p0, :L10
  :L9
    const/4 p0, 3
    return p0
  :L10
    return v1
.end method

.method private static inferValueTypeOfKeyframe(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;Lorg/xmlpull/v1/XmlPullParser;)I
  .registers 5
  .line 636
    sget-object v0, Landroidx/vectordrawable/graphics/drawable/AndroidResources;->STYLEABLE_KEYFRAME:[I
    invoke-static { p0, p1, p2, v0 }, Landroidx/core/content/res/TypedArrayUtils;->obtainAttributes(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p0
  .line 639
    const-string/jumbo p1, "value"
    const/4 p2, 0
    invoke-static { p0, p3, p1, p2 }, Landroidx/core/content/res/TypedArrayUtils;->peekNamedValue(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Landroid/util/TypedValue;
    move-result-object p1
    if-eqz p1, :L0
  .line 644
    iget p1, p1, Landroid/util/TypedValue;->type:I
    invoke-static { p1 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->isColorType(I)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p2, 3
  :L0
  .line 649
    invoke-virtual { p0 }, Landroid/content/res/TypedArray;->recycle()V
    return p2
.end method

.method private static isColorType(I)Z
  .registers 2
    const/16 v0, 28
    if-lt p0, v0, :L0
    const/16 v0, 31
    if-gt p0, v0, :L0
    const/4 p0, 1
    return p0
  :L0
    const/4 p0, 0
    return p0
.end method

.method public static loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/content/res/Resources$NotFoundException;
    }
  .end annotation
  .registers 2
  .line 101
    invoke-static { p0, p1 }, Landroid/animation/AnimatorInflater;->loadAnimator(Landroid/content/Context;I)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
.end method

.method public static loadAnimator(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;I)Landroid/animation/Animator;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/content/res/Resources$NotFoundException;
    }
  .end annotation
  .registers 5
    const/high16 v0, 16256
  .line 119
    invoke-static { p0, p1, p2, p3, v0 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->loadAnimator(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;IF)Landroid/animation/Animator;
    move-result-object p0
    return-object p0
.end method

.method public static loadAnimator(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;IF)Landroid/animation/Animator;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/content/res/Resources$NotFoundException;
    }
  .end annotation
  .catch Lorg/xmlpull/v1/XmlPullParserException; { :L0 .. :L1 } :L6
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L4
  .catchall { :L0 .. :L1 } :L3
  .catchall { :L5 .. :L7 } :L3
  .registers 7
    const-string v0, "Can't load animation resource ID #0x"
    const/4 v1, 0
  :L0
  .line 131
    invoke-virtual { p1, p3 }, Landroid/content/res/Resources;->getAnimation(I)Landroid/content/res/XmlResourceParser;
    move-result-object v1
  .line 132
    invoke-static { p0, p1, p2, v1, p4 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->createAnimatorFromXml(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;F)Landroid/animation/Animator;
    move-result-object p0
  :L1
    if-eqz v1, :L2
  .line 147
    invoke-interface { v1 }, Landroid/content/res/XmlResourceParser;->close()V
  :L2
    return-object p0
  :L3
    move-exception p0
    goto :L7
  :L4
    move-exception p0
  :L5
  .line 141
    new-instance p1, Landroid/content/res/Resources$NotFoundException;
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 143
    invoke-static { p3 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V
  .line 144
    invoke-virtual { p1, p0 }, Landroid/content/res/Resources$NotFoundException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
  .line 145
    throw p1
  :L6
    move-exception p0
  .line 135
    new-instance p1, Landroid/content/res/Resources$NotFoundException;
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 137
    invoke-static { p3 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Landroid/content/res/Resources$NotFoundException;-><init>(Ljava/lang/String;)V
  .line 138
    invoke-virtual { p1, p0 }, Landroid/content/res/Resources$NotFoundException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;
  .line 139
    throw p1
  :L7
    if-eqz v1, :L8
  .line 147
    invoke-interface { v1 }, Landroid/content/res/XmlResourceParser;->close()V
  :L8
  .line 148
    throw p0
.end method

.method private static loadAnimator(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;Landroid/animation/ValueAnimator;FLorg/xmlpull/v1/XmlPullParser;)Landroid/animation/ValueAnimator;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/content/res/Resources$NotFoundException;
    }
  .end annotation
  .registers 9
  .line 890
    sget-object v0, Landroidx/vectordrawable/graphics/drawable/AndroidResources;->STYLEABLE_ANIMATOR:[I
    invoke-static { p1, p2, p3, v0 }, Landroidx/core/content/res/TypedArrayUtils;->obtainAttributes(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v0
  .line 892
    sget-object v1, Landroidx/vectordrawable/graphics/drawable/AndroidResources;->STYLEABLE_PROPERTY_ANIMATOR:[I
    invoke-static { p1, p2, p3, v1 }, Landroidx/core/content/res/TypedArrayUtils;->obtainAttributes(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
    if-nez p4, :L0
  .line 896
    new-instance p4, Landroid/animation/ValueAnimator;
    invoke-direct { p4 }, Landroid/animation/ValueAnimator;-><init>()V
  :L0
  .line 899
    invoke-static { p4, v0, p1, p5, p6 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->parseAnimatorFromTypeArray(Landroid/animation/ValueAnimator;Landroid/content/res/TypedArray;Landroid/content/res/TypedArray;FLorg/xmlpull/v1/XmlPullParser;)V
  .line 902
    const-string p2, "interpolator"
    const/4 p3, 0
    invoke-static { v0, p6, p2, p3, p3 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedResourceId(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;II)I
    move-result p2
    if-lez p2, :L1
  .line 905
    invoke-static { p0, p2 }, Landroidx/vectordrawable/graphics/drawable/AnimationUtilsCompat;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object p0
  .line 906
    invoke-virtual { p4, p0 }, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  :L1
  .line 909
    invoke-virtual { v0 }, Landroid/content/res/TypedArray;->recycle()V
    if-eqz p1, :L2
  .line 911
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  :L2
    return-object p4
.end method

.method private static loadKeyframe(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;ILorg/xmlpull/v1/XmlPullParser;)Landroid/animation/Keyframe;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/xmlpull/v1/XmlPullParserException;,
      Ljava/io/IOException;
    }
  .end annotation
  .registers 12
  .line 818
    sget-object v0, Landroidx/vectordrawable/graphics/drawable/AndroidResources;->STYLEABLE_KEYFRAME:[I
    invoke-static { p1, p2, p3, v0 }, Landroidx/core/content/res/TypedArrayUtils;->obtainAttributes(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
    const/high16 p2, -16512
  .line 823
    const-string p3, "fraction"
    const/4 v0, 3
    invoke-static { p1, p5, p3, v0, p2 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedFloat(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IF)F
    move-result p2
  .line 826
    const-string/jumbo p3, "value"
    const/4 v1, 0
    invoke-static { p1, p5, p3, v1 }, Landroidx/core/content/res/TypedArrayUtils;->peekNamedValue(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Landroid/util/TypedValue;
    move-result-object v2
    const/4 v3, 1
    if-eqz v2, :L0
    move v4, v3
    goto :L1
  :L0
    move v4, v1
  :L1
    const/4 v5, 4
    if-ne p4, v5, :L3
    if-eqz v4, :L2
  .line 832
    iget p4, v2, Landroid/util/TypedValue;->type:I
    invoke-static { p4 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->isColorType(I)Z
    move-result p4
    if-eqz p4, :L2
    move p4, v0
    goto :L3
  :L2
    move p4, v1
  :L3
    if-eqz v4, :L6
    if-eqz p4, :L5
    if-eq p4, v3, :L4
    if-eq p4, v0, :L4
    const/4 p2, 0
    goto :L8
  :L4
  .line 848
    invoke-static { p1, p5, p3, v1, v1 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedInt(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;II)I
    move-result p3
  .line 850
    invoke-static { p2, p3 }, Landroid/animation/Keyframe;->ofInt(FI)Landroid/animation/Keyframe;
    move-result-object p2
    goto :L8
  :L5
    const/4 p4, 0
  .line 842
    invoke-static { p1, p5, p3, v1, p4 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedFloat(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;IF)F
    move-result p3
  .line 844
    invoke-static { p2, p3 }, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;
    move-result-object p2
    goto :L8
  :L6
    if-nez p4, :L7
  .line 854
    invoke-static { p2 }, Landroid/animation/Keyframe;->ofFloat(F)Landroid/animation/Keyframe;
    move-result-object p2
    goto :L8
  :L7
  .line 855
    invoke-static { p2 }, Landroid/animation/Keyframe;->ofInt(F)Landroid/animation/Keyframe;
    move-result-object p2
  :L8
  .line 858
    const-string p3, "interpolator"
    invoke-static { p1, p5, p3, v3, v1 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedResourceId(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;II)I
    move-result p3
    if-lez p3, :L9
  .line 861
    invoke-static { p0, p3 }, Landroidx/vectordrawable/graphics/drawable/AnimationUtilsCompat;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object p0
  .line 862
    invoke-virtual { p2, p0 }, Landroid/animation/Keyframe;->setInterpolator(Landroid/animation/TimeInterpolator;)V
  :L9
  .line 864
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
    return-object p2
.end method

.method private static loadObjectAnimator(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;FLorg/xmlpull/v1/XmlPullParser;)Landroid/animation/ObjectAnimator;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/content/res/Resources$NotFoundException;
    }
  .end annotation
  .registers 13
  .line 872
    new-instance v4, Landroid/animation/ObjectAnimator;
    invoke-direct { v4 }, Landroid/animation/ObjectAnimator;-><init>()V
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move v5, p4
    move-object v6, p5
  .line 874
    invoke-static/range { v0 .. v6 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->loadAnimator(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;Landroid/animation/ValueAnimator;FLorg/xmlpull/v1/XmlPullParser;)Landroid/animation/ValueAnimator;
    return-object v4
.end method

.method private static loadPvh(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Landroid/animation/PropertyValuesHolder;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/xmlpull/v1/XmlPullParserException;,
      Ljava/io/IOException;
    }
  .end annotation
  .registers 15
    const/4 v0, 0
    move-object v1, v0
  :L0
  .line 696
    invoke-interface { p3 }, Lorg/xmlpull/v1/XmlPullParser;->next()I
    move-result v2
    const/4 v3, 3
    if-eq v2, v3, :L6
    const/4 v4, 1
    if-eq v2, v4, :L6
  .line 698
    invoke-interface { p3 }, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;
    move-result-object v2
  .line 699
    const-string v3, "keyframe"
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L4
    const/4 v2, 4
    if-ne p5, v2, :L1
  .line 701
    invoke-static { p3 }, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;
    move-result-object p5
    invoke-static { p1, p2, p5, p3 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->inferValueTypeOfKeyframe(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;Lorg/xmlpull/v1/XmlPullParser;)I
    move-result p5
  :L1
    move v6, p5
  .line 704
    invoke-static { p3 }, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;
    move-result-object v5
    move-object v2, p0
    move-object v3, p1
    move-object v4, p2
    move-object v7, p3
    invoke-static/range { v2 .. v7 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->loadKeyframe(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;ILorg/xmlpull/v1/XmlPullParser;)Landroid/animation/Keyframe;
    move-result-object p0
    if-eqz p0, :L3
    if-nez v1, :L2
  .line 708
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  :L2
  .line 710
    invoke-virtual { v1, p0 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L3
  .line 712
    invoke-interface { v7 }, Lorg/xmlpull/v1/XmlPullParser;->next()I
    move p5, v6
    goto :L5
  :L4
    move-object v2, p0
    move-object v4, p2
    move-object v7, p3
  :L5
    move-object p0, v2
    move-object p2, v4
    move-object p3, v7
    goto :L0
  :L6
    if-eqz v1, :L20
  .line 717
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result p0
    if-lez p0, :L20
    const/4 p1, 0
  .line 723
    invoke-virtual { v1, p1 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Landroid/animation/Keyframe;
    add-int/lit8 p3, p0, -1
  .line 724
    invoke-virtual { v1, p3 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, Landroid/animation/Keyframe;
  .line 725
    invoke-virtual { p3 }, Landroid/animation/Keyframe;->getFraction()F
    move-result v0
    const/high16 v2, 16256
    cmpg-float v4, v0, v2
    const/4 v5, 0
    if-gez v4, :L8
    cmpg-float v0, v0, v5
    if-gez v0, :L7
  .line 728
    invoke-virtual { p3, v2 }, Landroid/animation/Keyframe;->setFraction(F)V
    goto :L8
  :L7
  .line 730
    invoke-virtual { v1 }, Ljava/util/ArrayList;->size()I
    move-result v0
    invoke-static { p3, v2 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->createNewKeyframe(Landroid/animation/Keyframe;F)Landroid/animation/Keyframe;
    move-result-object p3
    invoke-virtual { v1, v0, p3 }, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    add-int/lit8 p0, p0, 1
  :L8
  .line 734
    invoke-virtual { p2 }, Landroid/animation/Keyframe;->getFraction()F
    move-result p3
    cmpl-float v0, p3, v5
    if-eqz v0, :L10
    cmpg-float p3, p3, v5
    if-gez p3, :L9
  .line 737
    invoke-virtual { p2, v5 }, Landroid/animation/Keyframe;->setFraction(F)V
    goto :L10
  :L9
  .line 739
    invoke-static { p2, v5 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->createNewKeyframe(Landroid/animation/Keyframe;F)Landroid/animation/Keyframe;
    move-result-object p2
    invoke-virtual { v1, p1, p2 }, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V
    add-int/lit8 p0, p0, 1
  :L10
  .line 743
    new-array p2, p0, [Landroid/animation/Keyframe;
  .line 744
    invoke-virtual { v1, p2 }, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
  :L11
    if-ge p1, p0, :L18
  .line 746
    aget-object p3, p2, p1
  .line 747
    invoke-virtual { p3 }, Landroid/animation/Keyframe;->getFraction()F
    move-result v0
    cmpg-float v0, v0, v5
    if-gez v0, :L17
    if-nez p1, :L12
  .line 749
    invoke-virtual { p3, v5 }, Landroid/animation/Keyframe;->setFraction(F)V
    goto :L17
  :L12
    add-int/lit8 v0, p0, -1
    if-ne p1, v0, :L13
  .line 751
    invoke-virtual { p3, v2 }, Landroid/animation/Keyframe;->setFraction(F)V
    goto :L17
  :L13
    add-int/lit8 p3, p1, 1
    move v1, p1
  :L14
    if-ge p3, v0, :L16
  .line 758
    aget-object v4, p2, p3
    invoke-virtual { v4 }, Landroid/animation/Keyframe;->getFraction()F
    move-result v4
    cmpl-float v4, v4, v5
    if-ltz v4, :L15
    goto :L16
  :L15
    add-int/lit8 v1, p3, 1
    move v8, v1
    move v1, p3
    move p3, v8
    goto :L14
  :L16
    add-int/lit8 p3, v1, 1
  .line 763
    aget-object p3, p2, p3
    invoke-virtual { p3 }, Landroid/animation/Keyframe;->getFraction()F
    move-result p3
    add-int/lit8 v0, p1, -1
    aget-object v0, p2, v0
  .line 764
    invoke-virtual { v0 }, Landroid/animation/Keyframe;->getFraction()F
    move-result v0
    sub-float/2addr p3, v0
  .line 765
    invoke-static { p2, p3, p1, v1 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->distributeKeyframes([Landroid/animation/Keyframe;FII)V
  :L17
    add-int/lit8 p1, p1, 1
    goto :L11
  :L18
  .line 769
    invoke-static { p4, p2 }, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Ljava/lang/String;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;
    move-result-object p0
    if-ne p5, v3, :L19
  .line 771
    invoke-static { }, Landroidx/vectordrawable/graphics/drawable/ArgbEvaluator;->getInstance()Landroidx/vectordrawable/graphics/drawable/ArgbEvaluator;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroid/animation/PropertyValuesHolder;->setEvaluator(Landroid/animation/TypeEvaluator;)V
  :L19
    return-object p0
  :L20
    return-object v0
.end method

.method private static loadValues(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;)[Landroid/animation/PropertyValuesHolder;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/xmlpull/v1/XmlPullParserException;,
      Ljava/io/IOException;
    }
  .end annotation
  .registers 18
    move-object/from16 v3, p3
    const/4 v6, 0
    move-object v7, v6
  :L0
  .line 579
    invoke-interface { v3 }, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I
    move-result v0
    const/4 v8, 0
    const/4 v1, 3
    if-eq v0, v1, :L7
    const/4 v9, 1
    if-eq v0, v9, :L7
    const/4 v2, 2
    if-eq v0, v2, :L1
  .line 583
    invoke-interface { v3 }, Lorg/xmlpull/v1/XmlPullParser;->next()I
    goto :L0
  :L1
  .line 587
    invoke-interface { v3 }, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;
    move-result-object v0
  .line 589
    const-string v4, "propertyValuesHolder"
    invoke-virtual { v0, v4 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L5
  .line 590
    sget-object v0, Landroidx/vectordrawable/graphics/drawable/AndroidResources;->STYLEABLE_PROPERTY_VALUES_HOLDER:[I
    move-object/from16 v10, p4
    invoke-static { p1, p2, v10, v0 }, Landroidx/core/content/res/TypedArrayUtils;->obtainAttributes(Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object v11
  .line 593
    const-string v0, "propertyName"
    invoke-static { v11, v3, v0, v1 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedString(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;
    move-result-object v4
  .line 595
    const-string/jumbo v0, "valueType"
    const/4 v1, 4
    invoke-static { v11, v3, v0, v2, v1 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedInt(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;II)I
    move-result v5
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
  .line 599
    invoke-static/range { v0 .. v5 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->loadPvh(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Landroid/animation/PropertyValuesHolder;
    move-result-object v12
    if-nez v12, :L2
  .line 602
    invoke-static { v11, v5, v8, v9, v4 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->getPVH(Landroid/content/res/TypedArray;IIILjava/lang/String;)Landroid/animation/PropertyValuesHolder;
    move-result-object v12
  :L2
    if-eqz v12, :L4
    if-nez v7, :L3
  .line 609
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    move-object v7, v0
  :L3
  .line 611
    invoke-virtual { v7, v12 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  :L4
  .line 613
    invoke-virtual { v11 }, Landroid/content/res/TypedArray;->recycle()V
    goto :L6
  :L5
    move-object/from16 v10, p4
  :L6
  .line 616
    invoke-interface/range { p3 .. p3 }, Lorg/xmlpull/v1/XmlPullParser;->next()I
    move-object/from16 v3, p3
    goto :L0
  :L7
    if-eqz v7, :L10
  .line 621
    invoke-virtual { v7 }, Ljava/util/ArrayList;->size()I
    move-result p0
  .line 622
    new-array p1, p0, [Landroid/animation/PropertyValuesHolder;
  :L8
    if-ge v8, p0, :L9
  .line 624
    invoke-virtual { v7, v8 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Landroid/animation/PropertyValuesHolder;
    aput-object p2, p1, v8
    add-int/lit8 v8, v8, 1
    goto :L8
  :L9
    return-object p1
  :L10
    return-object v6
.end method

.method private static parseAnimatorFromTypeArray(Landroid/animation/ValueAnimator;Landroid/content/res/TypedArray;Landroid/content/res/TypedArray;FLorg/xmlpull/v1/XmlPullParser;)V
  .registers 16
    const/16 v0, 300
  .line 345
    const-string v1, "duration"
    const/4 v2, 1
    invoke-static { p1, p4, v1, v2, v0 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedInt(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;II)I
    move-result v0
    int-to-long v0, v0
  .line 347
    const-string v3, "startOffset"
    const/4 v4, 2
    const/4 v5, 0
    invoke-static { p1, p4, v3, v4, v5 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedInt(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;II)I
    move-result v3
    int-to-long v3, v3
  .line 349
    const-string/jumbo v6, "valueType"
    const/4 v7, 7
    const/4 v8, 4
    invoke-static { p1, p4, v6, v7, v8 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedInt(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;II)I
    move-result v6
  .line 353
    const-string/jumbo v7, "valueFrom"
    invoke-static { p4, v7 }, Landroidx/core/content/res/TypedArrayUtils;->hasAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L1
    const-string/jumbo v7, "valueTo"
  .line 354
    invoke-static { p4, v7 }, Landroidx/core/content/res/TypedArrayUtils;->hasAttribute(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L1
    const/4 v7, 6
    const/4 v9, 5
    if-ne v6, v8, :L0
  .line 356
    invoke-static { p1, v9, v7 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->inferValueTypeFromValues(Landroid/content/res/TypedArray;II)I
    move-result v6
  :L0
  .line 360
    const-string v10, ""
    invoke-static { p1, v6, v9, v7, v10 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->getPVH(Landroid/content/res/TypedArray;IIILjava/lang/String;)Landroid/animation/PropertyValuesHolder;
    move-result-object v7
    if-eqz v7, :L1
  .line 364
    new-array v9, v2, [Landroid/animation/PropertyValuesHolder;
    aput-object v7, v9, v5
    invoke-virtual { p0, v9 }, Landroid/animation/ValueAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V
  :L1
  .line 367
    invoke-virtual { p0, v0, v1 }, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;
  .line 368
    invoke-virtual { p0, v3, v4 }, Landroid/animation/ValueAnimator;->setStartDelay(J)V
  .line 370
    const-string v0, "repeatCount"
    const/4 v1, 3
    invoke-static { p1, p4, v0, v1, v5 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedInt(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;II)I
    move-result v0
    invoke-virtual { p0, v0 }, Landroid/animation/ValueAnimator;->setRepeatCount(I)V
  .line 372
    const-string v0, "repeatMode"
    invoke-static { p1, p4, v0, v8, v2 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedInt(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;II)I
    move-result p1
    invoke-virtual { p0, p1 }, Landroid/animation/ValueAnimator;->setRepeatMode(I)V
    if-eqz p2, :L2
  .line 376
    invoke-static { p0, p2, v6, p3, p4 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->setupObjectAnimator(Landroid/animation/ValueAnimator;Landroid/content/res/TypedArray;IFLorg/xmlpull/v1/XmlPullParser;)V
  :L2
    return-void
.end method

.method private static setupObjectAnimator(Landroid/animation/ValueAnimator;Landroid/content/res/TypedArray;IFLorg/xmlpull/v1/XmlPullParser;)V
  .registers 10
  .line 390
    check-cast p0, Landroid/animation/ObjectAnimator;
  .line 391
    const-string v0, "pathData"
    const/4 v1, 1
    invoke-static { p1, p4, v0, v1 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedString(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L3
  .line 403
    const-string v1, "propertyXName"
    const/4 v2, 2
    invoke-static { p1, p4, v1, v2 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedString(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;
    move-result-object v1
  .line 405
    const-string v3, "propertyYName"
    const/4 v4, 3
    invoke-static { p1, p4, v3, v4 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedString(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;
    move-result-object p4
    if-eq p2, v2, :L0
    const/4 v2, 4
  :L0
    if-nez v1, :L2
    if-eqz p4, :L1
    goto :L2
  :L1
  .line 415
    new-instance p0, Landroid/view/InflateException;
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->getPositionDescription()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, " propertyXName or propertyYName is needed for PathData"
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Landroid/view/InflateException;-><init>(Ljava/lang/String;)V
    throw p0
  :L2
  .line 418
    invoke-static { v0 }, Landroidx/core/graphics/PathParser;->createPathFromPathData(Ljava/lang/String;)Landroid/graphics/Path;
    move-result-object p1
    const/high16 p2, 16128
    mul-float/2addr p3, p2
  .line 419
    invoke-static { p1, p0, p3, v1, p4 }, Landroidx/vectordrawable/graphics/drawable/AnimatorInflaterCompat;->setupPathMotion(Landroid/graphics/Path;Landroid/animation/ObjectAnimator;FLjava/lang/String;Ljava/lang/String;)V
    return-void
  :L3
  .line 422
    const-string p2, "propertyName"
    const/4 p3, 0
  .line 423
    invoke-static { p1, p4, p2, p3 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedString(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;I)Ljava/lang/String;
    move-result-object p1
  .line 425
    invoke-virtual { p0, p1 }, Landroid/animation/ObjectAnimator;->setPropertyName(Ljava/lang/String;)V
    return-void
.end method

.method private static setupPathMotion(Landroid/graphics/Path;Landroid/animation/ObjectAnimator;FLjava/lang/String;Ljava/lang/String;)V
  .registers 23
    move-object/from16 v0, p0
    move-object/from16 v1, p1
    move-object/from16 v2, p3
    move-object/from16 v3, p4
  .line 436
    new-instance v4, Landroid/graphics/PathMeasure;
    const/4 v5, 0
    invoke-direct { v4, v0, v5 }, Landroid/graphics/PathMeasure;-><init>(Landroid/graphics/Path;Z)V
  .line 440
    new-instance v6, Ljava/util/ArrayList;
    invoke-direct { v6 }, Ljava/util/ArrayList;-><init>()V
    const/4 v7, 0
  .line 441
    invoke-static { v7 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v8
    invoke-virtual { v6, v8 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    move v8, v7
  :L0
  .line 443
    invoke-virtual { v4 }, Landroid/graphics/PathMeasure;->getLength()F
    move-result v9
    add-float/2addr v8, v9
  .line 445
    invoke-static { v8 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object v9
    invoke-virtual { v6, v9 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 447
    invoke-virtual { v4 }, Landroid/graphics/PathMeasure;->nextContour()Z
    move-result v9
    if-nez v9, :L0
  .line 450
    new-instance v4, Landroid/graphics/PathMeasure;
    invoke-direct { v4, v0, v5 }, Landroid/graphics/PathMeasure;-><init>(Landroid/graphics/Path;Z)V
    div-float v0, v8, p2
    float-to-int v0, v0
    const/4 v9, 1
    add-int/2addr v0, v9
    const/16 v10, 100
  .line 452
    invoke-static { v10, v0 }, Ljava/lang/Math;->min(II)I
    move-result v0
  .line 454
    new-array v10, v0, [F
  .line 455
    new-array v11, v0, [F
    const/4 v12, 2
  .line 456
    new-array v13, v12, [F
    add-int/lit8 v14, v0, -1
    int-to-float v14, v14
    div-float/2addr v8, v14
    move v14, v5
    move v15, v14
    move/from16 v16, v15
  :L1
    const/4 v5, 0
    if-ge v14, v0, :L3
  .line 466
    invoke-virtual { v6, v15 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v17
    check-cast v17, Ljava/lang/Float;
    invoke-virtual/range { v17 .. v17 }, Ljava/lang/Float;->floatValue()F
    move-result v17
    sub-float v12, v7, v17
    invoke-virtual { v4, v12, v13, v5 }, Landroid/graphics/PathMeasure;->getPosTan(F[F[F)Z
  .line 469
    aget v5, v13, v16
    aput v5, v10, v14
  .line 470
    aget v5, v13, v9
    aput v5, v11, v14
    add-float/2addr v7, v8
    add-int/lit8 v5, v15, 1
  .line 472
    invoke-virtual { v6 }, Ljava/util/ArrayList;->size()I
    move-result v12
    if-ge v5, v12, :L2
  .line 473
    invoke-virtual { v6, v5 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v12
    check-cast v12, Ljava/lang/Float;
    invoke-virtual { v12 }, Ljava/lang/Float;->floatValue()F
    move-result v12
    cmpl-float v12, v7, v12
    if-lez v12, :L2
  .line 475
    invoke-virtual { v4 }, Landroid/graphics/PathMeasure;->nextContour()Z
    move v15, v5
  :L2
    add-int/lit8 v14, v14, 1
    const/4 v12, 2
    goto :L1
  :L3
    if-eqz v2, :L4
  .line 483
    invoke-static { v2, v10 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v0
    goto :L5
  :L4
    move-object v0, v5
  :L5
    if-eqz v3, :L6
  .line 486
    invoke-static { v3, v11 }, Landroid/animation/PropertyValuesHolder;->ofFloat(Ljava/lang/String;[F)Landroid/animation/PropertyValuesHolder;
    move-result-object v5
  :L6
    if-nez v0, :L7
  .line 489
    new-array v0, v9, [Landroid/animation/PropertyValuesHolder;
    aput-object v5, v0, v16
    invoke-virtual { v1, v0 }, Landroid/animation/ObjectAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V
    return-void
  :L7
    if-nez v5, :L8
  .line 491
    new-array v2, v9, [Landroid/animation/PropertyValuesHolder;
    aput-object v0, v2, v16
    invoke-virtual { v1, v2 }, Landroid/animation/ObjectAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V
    return-void
  :L8
    const/4 v2, 2
  .line 493
    new-array v2, v2, [Landroid/animation/PropertyValuesHolder;
    aput-object v0, v2, v16
    aput-object v5, v2, v9
    invoke-virtual { v1, v2 }, Landroid/animation/ObjectAnimator;->setValues([Landroid/animation/PropertyValuesHolder;)V
    return-void
.end method
