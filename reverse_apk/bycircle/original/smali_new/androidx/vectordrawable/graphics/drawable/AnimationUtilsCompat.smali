.class public Landroidx/vectordrawable/graphics/drawable/AnimationUtilsCompat;
.super Ljava/lang/Object;
.source "AnimationUtilsCompat.java"

.method private constructor <init>()V
  .registers 1
  .line 149
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static createInterpolatorFromXml(Landroid/content/Context;Landroid/content/res/Resources;Landroid/content/res/Resources$Theme;Lorg/xmlpull/v1/XmlPullParser;)Landroid/view/animation/Interpolator;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lorg/xmlpull/v1/XmlPullParserException;,
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 109
    invoke-interface { p3 }, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I
    move-result p1
    const/4 p2, 0
  :L0
  .line 111
    invoke-interface { p3 }, Lorg/xmlpull/v1/XmlPullParser;->next()I
    move-result v0
    const/4 v1, 3
    if-ne v0, v1, :L1
    invoke-interface { p3 }, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I
    move-result v1
    if-le v1, p1, :L14
  :L1
    const/4 v1, 1
    if-eq v0, v1, :L14
    const/4 v1, 2
    if-eq v0, v1, :L2
    goto :L0
  :L2
  .line 118
    invoke-static { p3 }, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;
    move-result-object p2
  .line 120
    invoke-interface { p3 }, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;
    move-result-object v0
  .line 122
    const-string v1, "linearInterpolator"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
  .line 123
    new-instance p2, Landroid/view/animation/LinearInterpolator;
    invoke-direct { p2 }, Landroid/view/animation/LinearInterpolator;-><init>()V
    goto :L0
  :L3
  .line 124
    const-string v1, "accelerateInterpolator"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L5
  .line 125
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v0, p0, p2 }, Landroid/view/animation/AccelerateInterpolator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  :L4
    move-object p2, v0
    goto :L0
  :L5
  .line 126
    const-string v1, "decelerateInterpolator"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L6
  .line 127
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v0, p0, p2 }, Landroid/view/animation/DecelerateInterpolator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    goto :L4
  :L6
  .line 128
    const-string v1, "accelerateDecelerateInterpolator"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L7
  .line 129
    new-instance p2, Landroid/view/animation/AccelerateDecelerateInterpolator;
    invoke-direct { p2 }, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V
    goto :L0
  :L7
  .line 130
    const-string v1, "cycleInterpolator"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L8
  .line 131
    new-instance v0, Landroid/view/animation/CycleInterpolator;
    invoke-direct { v0, p0, p2 }, Landroid/view/animation/CycleInterpolator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    goto :L4
  :L8
  .line 132
    const-string v1, "anticipateInterpolator"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L9
  .line 133
    new-instance v0, Landroid/view/animation/AnticipateInterpolator;
    invoke-direct { v0, p0, p2 }, Landroid/view/animation/AnticipateInterpolator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    goto :L4
  :L9
  .line 134
    const-string v1, "overshootInterpolator"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L10
  .line 135
    new-instance v0, Landroid/view/animation/OvershootInterpolator;
    invoke-direct { v0, p0, p2 }, Landroid/view/animation/OvershootInterpolator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    goto :L4
  :L10
  .line 136
    const-string v1, "anticipateOvershootInterpolator"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L11
  .line 137
    new-instance v0, Landroid/view/animation/AnticipateOvershootInterpolator;
    invoke-direct { v0, p0, p2 }, Landroid/view/animation/AnticipateOvershootInterpolator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    goto :L4
  :L11
  .line 138
    const-string v1, "bounceInterpolator"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L12
  .line 139
    new-instance p2, Landroid/view/animation/BounceInterpolator;
    invoke-direct { p2 }, Landroid/view/animation/BounceInterpolator;-><init>()V
    goto/16 :L0
  :L12
  .line 140
    const-string v1, "pathInterpolator"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L13
  .line 141
    new-instance v0, Landroidx/vectordrawable/graphics/drawable/PathInterpolatorCompat;
    invoke-direct { v0, p0, p2, p3 }, Landroidx/vectordrawable/graphics/drawable/PathInterpolatorCompat;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;Lorg/xmlpull/v1/XmlPullParser;)V
    goto :L4
  :L13
  .line 143
    new-instance p0, Ljava/lang/RuntimeException;
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p2, "Unknown interpolator name: "
    invoke-direct { p1, p2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-interface { p3 }, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V
    throw p0
  :L14
    return-object p2
.end method

.method public static loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Landroid/content/res/Resources$NotFoundException;
    }
  .end annotation
  .registers 2
  .line 68
    invoke-static { p0, p1 }, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;
    move-result-object p0
    return-object p0
.end method
