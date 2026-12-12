.class public Landroidx/transition/Slide;
.super Landroidx/transition/Visibility;
.source "Slide.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/transition/Slide$CalculateSlide;,
    Landroidx/transition/Slide$CalculateSlideVertical;,
    Landroidx/transition/Slide$CalculateSlideHorizontal;,
    Landroidx/transition/Slide$GravityFlag;
  }
.end annotation

.field private final static PROPNAME_SCREEN_POSITION:Ljava/lang/String; = "android:slide:screenPosition"

.field private final static sAccelerate:Landroid/animation/TimeInterpolator;

.field private final static sCalculateBottom:Landroidx/transition/Slide$CalculateSlide;

.field private final static sCalculateEnd:Landroidx/transition/Slide$CalculateSlide;

.field private final static sCalculateLeft:Landroidx/transition/Slide$CalculateSlide;

.field private final static sCalculateRight:Landroidx/transition/Slide$CalculateSlide;

.field private final static sCalculateStart:Landroidx/transition/Slide$CalculateSlide;

.field private final static sCalculateTop:Landroidx/transition/Slide$CalculateSlide;

.field private final static sDecelerate:Landroid/animation/TimeInterpolator;

.field private mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;

.field private mSlideEdge:I

.method static constructor <clinit>()V
  .registers 1
  .line 54
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/DecelerateInterpolator;-><init>()V
    sput-object v0, Landroidx/transition/Slide;->sDecelerate:Landroid/animation/TimeInterpolator;
  .line 55
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;
    invoke-direct { v0 }, Landroid/view/animation/AccelerateInterpolator;-><init>()V
    sput-object v0, Landroidx/transition/Slide;->sAccelerate:Landroid/animation/TimeInterpolator;
  .line 91
    new-instance v0, Landroidx/transition/Slide$1;
    invoke-direct { v0 }, Landroidx/transition/Slide$1;-><init>()V
    sput-object v0, Landroidx/transition/Slide;->sCalculateLeft:Landroidx/transition/Slide$CalculateSlide;
  .line 98
    new-instance v0, Landroidx/transition/Slide$2;
    invoke-direct { v0 }, Landroidx/transition/Slide$2;-><init>()V
    sput-object v0, Landroidx/transition/Slide;->sCalculateStart:Landroidx/transition/Slide$CalculateSlide;
  .line 113
    new-instance v0, Landroidx/transition/Slide$3;
    invoke-direct { v0 }, Landroidx/transition/Slide$3;-><init>()V
    sput-object v0, Landroidx/transition/Slide;->sCalculateTop:Landroidx/transition/Slide$CalculateSlide;
  .line 120
    new-instance v0, Landroidx/transition/Slide$4;
    invoke-direct { v0 }, Landroidx/transition/Slide$4;-><init>()V
    sput-object v0, Landroidx/transition/Slide;->sCalculateRight:Landroidx/transition/Slide$CalculateSlide;
  .line 127
    new-instance v0, Landroidx/transition/Slide$5;
    invoke-direct { v0 }, Landroidx/transition/Slide$5;-><init>()V
    sput-object v0, Landroidx/transition/Slide;->sCalculateEnd:Landroidx/transition/Slide$CalculateSlide;
  .line 142
    new-instance v0, Landroidx/transition/Slide$6;
    invoke-direct { v0 }, Landroidx/transition/Slide$6;-><init>()V
    sput-object v0, Landroidx/transition/Slide;->sCalculateBottom:Landroidx/transition/Slide$CalculateSlide;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 153
    invoke-direct { p0 }, Landroidx/transition/Visibility;-><init>()V
  .line 57
    sget-object v0, Landroidx/transition/Slide;->sCalculateBottom:Landroidx/transition/Slide$CalculateSlide;
    iput-object v0, p0, Landroidx/transition/Slide;->mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;
    const/16 v0, 80
  .line 58
    iput v0, p0, Landroidx/transition/Slide;->mSlideEdge:I
  .line 154
    invoke-virtual { p0, v0 }, Landroidx/transition/Slide;->setSlideEdge(I)V
    return-void
.end method

.method public constructor <init>(I)V
  .registers 3
  .line 160
    invoke-direct { p0 }, Landroidx/transition/Visibility;-><init>()V
  .line 57
    sget-object v0, Landroidx/transition/Slide;->sCalculateBottom:Landroidx/transition/Slide$CalculateSlide;
    iput-object v0, p0, Landroidx/transition/Slide;->mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;
    const/16 v0, 80
  .line 58
    iput v0, p0, Landroidx/transition/Slide;->mSlideEdge:I
  .line 161
    invoke-virtual { p0, p1 }, Landroidx/transition/Slide;->setSlideEdge(I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 6
  .line 165
    invoke-direct { p0, p1, p2 }, Landroidx/transition/Visibility;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 57
    sget-object v0, Landroidx/transition/Slide;->sCalculateBottom:Landroidx/transition/Slide$CalculateSlide;
    iput-object v0, p0, Landroidx/transition/Slide;->mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;
    const/16 v0, 80
  .line 58
    iput v0, p0, Landroidx/transition/Slide;->mSlideEdge:I
  .line 166
    sget-object v1, Landroidx/transition/Styleable;->SLIDE:[I
    invoke-virtual { p1, p2, v1 }, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;
    move-result-object p1
  .line 167
    check-cast p2, Lorg/xmlpull/v1/XmlPullParser;
    const-string v1, "slideEdge"
    const/4 v2, 0
    invoke-static { p1, p2, v1, v2, v0 }, Landroidx/core/content/res/TypedArrayUtils;->getNamedInt(Landroid/content/res/TypedArray;Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;II)I
    move-result p2
  .line 169
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 171
    invoke-virtual { p0, p2 }, Landroidx/transition/Slide;->setSlideEdge(I)V
    return-void
.end method

.method private captureValues(Landroidx/transition/TransitionValues;)V
  .registers 4
  .line 175
    iget-object v0, p1, Landroidx/transition/TransitionValues;->view:Landroid/view/View;
    const/4 v1, 2
  .line 176
    new-array v1, v1, [I
  .line 177
    invoke-virtual { v0, v1 }, Landroid/view/View;->getLocationOnScreen([I)V
  .line 178
    iget-object p1, p1, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v0, "android:slide:screenPosition"
    invoke-interface { p1, v0, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public captureEndValues(Landroidx/transition/TransitionValues;)V
  .registers 2
  .line 189
    invoke-super { p0, p1 }, Landroidx/transition/Visibility;->captureEndValues(Landroidx/transition/TransitionValues;)V
  .line 190
    invoke-direct { p0, p1 }, Landroidx/transition/Slide;->captureValues(Landroidx/transition/TransitionValues;)V
    return-void
.end method

.method public captureStartValues(Landroidx/transition/TransitionValues;)V
  .registers 2
  .line 183
    invoke-super { p0, p1 }, Landroidx/transition/Visibility;->captureStartValues(Landroidx/transition/TransitionValues;)V
  .line 184
    invoke-direct { p0, p1 }, Landroidx/transition/Slide;->captureValues(Landroidx/transition/TransitionValues;)V
    return-void
.end method

.method public getSlideEdge()I
  .registers 2
  .line 245
    iget v0, p0, Landroidx/transition/Slide;->mSlideEdge:I
    return v0
.end method

.method public isSeekingSupported()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public onAppear(Landroid/view/ViewGroup;Landroid/view/View;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
  .registers 15
    if-nez p4, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 255
    iget-object p3, p4, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v0, "android:slide:screenPosition"
    invoke-interface { p3, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p3
    check-cast p3, [I
  .line 256
    invoke-virtual { p2 }, Landroid/view/View;->getTranslationX()F
    move-result v6
  .line 257
    invoke-virtual { p2 }, Landroid/view/View;->getTranslationY()F
    move-result v7
  .line 258
    iget-object v0, p0, Landroidx/transition/Slide;->mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;
    invoke-interface { v0, p1, p2 }, Landroidx/transition/Slide$CalculateSlide;->getGoneX(Landroid/view/ViewGroup;Landroid/view/View;)F
    move-result v4
  .line 259
    iget-object v0, p0, Landroidx/transition/Slide;->mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;
    invoke-interface { v0, p1, p2 }, Landroidx/transition/Slide$CalculateSlide;->getGoneY(Landroid/view/ViewGroup;Landroid/view/View;)F
    move-result v5
    const/4 p1, 0
  .line 260
    aget v2, p3, p1
    const/4 p1, 1
    aget v3, p3, p1
    sget-object v8, Landroidx/transition/Slide;->sDecelerate:Landroid/animation/TimeInterpolator;
    move-object v9, p0
    move-object v0, p2
    move-object v1, p4
  .line 261
    invoke-static/range { v0 .. v9 }, Landroidx/transition/TranslationAnimationCreator;->createAnimation(Landroid/view/View;Landroidx/transition/TransitionValues;IIFFFFLandroid/animation/TimeInterpolator;Landroidx/transition/Transition;)Landroid/animation/Animator;
    move-result-object p1
    return-object p1
.end method

.method public onDisappear(Landroid/view/ViewGroup;Landroid/view/View;Landroidx/transition/TransitionValues;Landroidx/transition/TransitionValues;)Landroid/animation/Animator;
  .registers 15
    if-nez p3, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 272
    iget-object p4, p3, Landroidx/transition/TransitionValues;->values:Ljava/util/Map;
    const-string v0, "android:slide:screenPosition"
    invoke-interface { p4, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p4
    check-cast p4, [I
  .line 273
    invoke-virtual { p2 }, Landroid/view/View;->getTranslationX()F
    move-result v4
  .line 274
    invoke-virtual { p2 }, Landroid/view/View;->getTranslationY()F
    move-result v5
  .line 275
    iget-object v0, p0, Landroidx/transition/Slide;->mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;
    invoke-interface { v0, p1, p2 }, Landroidx/transition/Slide$CalculateSlide;->getGoneX(Landroid/view/ViewGroup;Landroid/view/View;)F
    move-result v6
  .line 276
    iget-object v0, p0, Landroidx/transition/Slide;->mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;
    invoke-interface { v0, p1, p2 }, Landroidx/transition/Slide$CalculateSlide;->getGoneY(Landroid/view/ViewGroup;Landroid/view/View;)F
    move-result v7
    const/4 p1, 0
  .line 277
    aget v2, p4, p1
    const/4 p1, 1
    aget v3, p4, p1
    sget-object v8, Landroidx/transition/Slide;->sAccelerate:Landroid/animation/TimeInterpolator;
    move-object v9, p0
    move-object v0, p2
    move-object v1, p3
  .line 278
    invoke-static/range { v0 .. v9 }, Landroidx/transition/TranslationAnimationCreator;->createAnimation(Landroid/view/View;Landroidx/transition/TransitionValues;IIFFFFLandroid/animation/TimeInterpolator;Landroidx/transition/Transition;)Landroid/animation/Animator;
    move-result-object p1
    return-object p1
.end method

.method public setSlideEdge(I)V
  .registers 3
    const/4 v0, 3
    if-eq p1, v0, :L5
    const/4 v0, 5
    if-eq p1, v0, :L4
    const/16 v0, 48
    if-eq p1, v0, :L3
    const/16 v0, 80
    if-eq p1, v0, :L2
    const v0, 8388611
    if-eq p1, v0, :L1
    const v0, 8388613
    if-ne p1, v0, :L0
  .line 224
    sget-object v0, Landroidx/transition/Slide;->sCalculateEnd:Landroidx/transition/Slide$CalculateSlide;
    iput-object v0, p0, Landroidx/transition/Slide;->mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;
    goto :L6
  :L0
  .line 227
    new-instance p1, Ljava/lang/IllegalArgumentException;
    const-string v0, "Invalid slide direction"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 221
    sget-object v0, Landroidx/transition/Slide;->sCalculateStart:Landroidx/transition/Slide$CalculateSlide;
    iput-object v0, p0, Landroidx/transition/Slide;->mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;
    goto :L6
  :L2
  .line 218
    sget-object v0, Landroidx/transition/Slide;->sCalculateBottom:Landroidx/transition/Slide$CalculateSlide;
    iput-object v0, p0, Landroidx/transition/Slide;->mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;
    goto :L6
  :L3
  .line 212
    sget-object v0, Landroidx/transition/Slide;->sCalculateTop:Landroidx/transition/Slide$CalculateSlide;
    iput-object v0, p0, Landroidx/transition/Slide;->mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;
    goto :L6
  :L4
  .line 215
    sget-object v0, Landroidx/transition/Slide;->sCalculateRight:Landroidx/transition/Slide$CalculateSlide;
    iput-object v0, p0, Landroidx/transition/Slide;->mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;
    goto :L6
  :L5
  .line 209
    sget-object v0, Landroidx/transition/Slide;->sCalculateLeft:Landroidx/transition/Slide$CalculateSlide;
    iput-object v0, p0, Landroidx/transition/Slide;->mSlideCalculator:Landroidx/transition/Slide$CalculateSlide;
  :L6
  .line 229
    iput p1, p0, Landroidx/transition/Slide;->mSlideEdge:I
  .line 230
    new-instance v0, Landroidx/transition/SidePropagation;
    invoke-direct { v0 }, Landroidx/transition/SidePropagation;-><init>()V
  .line 231
    invoke-virtual { v0, p1 }, Landroidx/transition/SidePropagation;->setSide(I)V
  .line 232
    invoke-virtual { p0, v0 }, Landroidx/transition/Slide;->setPropagation(Landroidx/transition/TransitionPropagation;)V
    return-void
.end method
