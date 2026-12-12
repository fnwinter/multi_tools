.class public Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;
.super Lcom/google/android/material/button/MaterialButton;
.implements Landroidx/coordinatorlayout/widget/CoordinatorLayout$AttachedBehavior;
.source "ExtendedFloatingActionButton.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;,
    Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ShowStrategy;,
    Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$HideStrategy;,
    Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior;,
    Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ChangeSizeStrategy;,
    Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$Size;
  }
.end annotation

.field private final static ANIM_STATE_HIDING:I = 1

.field private final static ANIM_STATE_NONE:I = 0

.field private final static ANIM_STATE_SHOWING:I = 2

.field private final static DEF_STYLE_RES:I = 0

.field private final static EXTEND:I = 3

.field private final static EXTEND_STRATEGY_AUTO:I = 0

.field private final static EXTEND_STRATEGY_MATCH_PARENT:I = 2

.field private final static EXTEND_STRATEGY_WRAP_CONTENT:I = 1

.field final static HEIGHT:Landroid/util/Property;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/Property<",
      "Landroid/view/View;",
      "Ljava/lang/Float;",
      ">;"
    }
  .end annotation
.end field

.field private final static HIDE:I = 1

.field final static PADDING_END:Landroid/util/Property;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/Property<",
      "Landroid/view/View;",
      "Ljava/lang/Float;",
      ">;"
    }
  .end annotation
.end field

.field final static PADDING_START:Landroid/util/Property;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/Property<",
      "Landroid/view/View;",
      "Ljava/lang/Float;",
      ">;"
    }
  .end annotation
.end field

.field private final static SHOW:I = 0

.field private final static SHRINK:I = 2

.field final static WIDTH:Landroid/util/Property;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/Property<",
      "Landroid/view/View;",
      "Ljava/lang/Float;",
      ">;"
    }
  .end annotation
.end field

.field private animState:I

.field private animateShowBeforeLayout:Z

.field private animationEnabled:Z

.field private final behavior:Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior<",
      "Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;",
      ">;"
    }
  .end annotation
.end field

.field private final changeVisibilityTracker:Lcom/google/android/material/floatingactionbutton/AnimatorTracker;

.field private final collapsedSize:I

.field private final extendStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;

.field private final extendStrategyType:I

.field private extendedPaddingEnd:I

.field private extendedPaddingStart:I

.field private final hideStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;

.field private isExtended:Z

.field private isTransforming:Z

.field private originalHeight:I

.field protected originalTextCsl:Landroid/content/res/ColorStateList;

.field private originalWidth:I

.field private final showStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;

.field private final shrinkStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;

.method static constructor <clinit>()V
  .registers 3
  .line 88
    sget v0, Lcom/google/android/material/R$style;->Widget_MaterialComponents_ExtendedFloatingActionButton_Icon:I
    sput v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->DEF_STYLE_RES:I
  .line 943
    new-instance v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$6;
    const-class v1, Ljava/lang/Float;
    const-string v2, "width"
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$6;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    sput-object v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->WIDTH:Landroid/util/Property;
  .line 966
    new-instance v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$7;
    const-class v1, Ljava/lang/Float;
    const-string v2, "height"
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$7;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    sput-object v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->HEIGHT:Landroid/util/Property;
  .line 989
    new-instance v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$8;
    const-class v1, Ljava/lang/Float;
    const-string v2, "paddingStart"
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$8;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    sput-object v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->PADDING_START:Landroid/util/Property;
  .line 1011
    new-instance v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$9;
    const-class v1, Ljava/lang/Float;
    const-string v2, "paddingEnd"
    invoke-direct { v0, v1, v2 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$9;-><init>(Ljava/lang/Class;Ljava/lang/String;)V
    sput-object v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->PADDING_END:Landroid/util/Property;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .registers 3
    const/4 v0, 0
  .line 198
    invoke-direct { p0, p1, v0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .registers 4
  .line 202
    sget v0, Lcom/google/android/material/R$attr;->extendedFloatingActionButtonStyle:I
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .registers 20
    move-object/from16 v0, p0
    move-object/from16 v7, p2
    move/from16 v8, p3
  .line 208
    sget v9, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->DEF_STYLE_RES:I
    move-object/from16 v1, p1
    invoke-static { v1, v7, v8, v9 }, Lcom/google/android/material/theme/overlay/MaterialThemeOverlay;->wrap(Landroid/content/Context;Landroid/util/AttributeSet;II)Landroid/content/Context;
    move-result-object v1
    invoke-direct { v0, v1, v7, v8 }, Lcom/google/android/material/button/MaterialButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    const/4 v10, 0
  .line 95
    iput v10, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->animState:I
    const/4 v11, 1
  .line 106
    iput-boolean v11, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->animationEnabled:Z
  .line 118
    new-instance v1, Lcom/google/android/material/floatingactionbutton/AnimatorTracker;
    invoke-direct { v1 }, Lcom/google/android/material/floatingactionbutton/AnimatorTracker;-><init>()V
    iput-object v1, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->changeVisibilityTracker:Lcom/google/android/material/floatingactionbutton/AnimatorTracker;
  .line 121
    new-instance v12, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ShowStrategy;
    invoke-direct { v12, v0, v1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ShowStrategy;-><init>(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;Lcom/google/android/material/floatingactionbutton/AnimatorTracker;)V
    iput-object v12, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->showStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
  .line 122
    new-instance v13, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$HideStrategy;
    invoke-direct { v13, v0, v1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$HideStrategy;-><init>(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;Lcom/google/android/material/floatingactionbutton/AnimatorTracker;)V
    iput-object v13, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->hideStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
  .line 130
    iput-boolean v11, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isExtended:Z
  .line 131
    iput-boolean v10, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isTransforming:Z
  .line 132
    iput-boolean v10, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->animateShowBeforeLayout:Z
  .line 210
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getContext()Landroid/content/Context;
    move-result-object v14
  .line 211
    new-instance v1, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior;
    invoke-direct { v1, v14, v7 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ExtendedFloatingActionButtonBehavior;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    iput-object v1, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->behavior:Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
  .line 212
    sget-object v3, Lcom/google/android/material/R$styleable;->ExtendedFloatingActionButton:[I
    new-array v6, v10, [I
    move-object v1, v14
    move-object/from16 v2, p2
    move/from16 v4, p3
    move v5, v9
  .line 213
    invoke-static/range { v1 .. v6 }, Lcom/google/android/material/internal/ThemeEnforcement;->obtainStyledAttributes(Landroid/content/Context;Landroid/util/AttributeSet;[III[I)Landroid/content/res/TypedArray;
    move-result-object v1
  .line 216
    sget v2, Lcom/google/android/material/R$styleable;->ExtendedFloatingActionButton_showMotionSpec:I
  .line 217
    invoke-static { v14, v1, v2 }, Lcom/google/android/material/animation/MotionSpec;->createFromAttribute(Landroid/content/Context;Landroid/content/res/TypedArray;I)Lcom/google/android/material/animation/MotionSpec;
    move-result-object v2
  .line 219
    sget v3, Lcom/google/android/material/R$styleable;->ExtendedFloatingActionButton_hideMotionSpec:I
  .line 220
    invoke-static { v14, v1, v3 }, Lcom/google/android/material/animation/MotionSpec;->createFromAttribute(Landroid/content/Context;Landroid/content/res/TypedArray;I)Lcom/google/android/material/animation/MotionSpec;
    move-result-object v3
  .line 222
    sget v4, Lcom/google/android/material/R$styleable;->ExtendedFloatingActionButton_extendMotionSpec:I
  .line 223
    invoke-static { v14, v1, v4 }, Lcom/google/android/material/animation/MotionSpec;->createFromAttribute(Landroid/content/Context;Landroid/content/res/TypedArray;I)Lcom/google/android/material/animation/MotionSpec;
    move-result-object v4
  .line 225
    sget v5, Lcom/google/android/material/R$styleable;->ExtendedFloatingActionButton_shrinkMotionSpec:I
  .line 226
    invoke-static { v14, v1, v5 }, Lcom/google/android/material/animation/MotionSpec;->createFromAttribute(Landroid/content/Context;Landroid/content/res/TypedArray;I)Lcom/google/android/material/animation/MotionSpec;
    move-result-object v5
  .line 229
    sget v6, Lcom/google/android/material/R$styleable;->ExtendedFloatingActionButton_collapsedSize:I
    const/4 v15, -1
  .line 230
    invoke-virtual { v1, v6, v15 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v6
    iput v6, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->collapsedSize:I
  .line 232
    sget v6, Lcom/google/android/material/R$styleable;->ExtendedFloatingActionButton_extendStrategy:I
  .line 233
    invoke-virtual { v1, v6, v11 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v6
    iput v6, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendStrategyType:I
  .line 235
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getPaddingStart()I
    move-result v15
    iput v15, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendedPaddingStart:I
  .line 236
    invoke-virtual/range { p0 .. p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getPaddingEnd()I
    move-result v15
    iput v15, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendedPaddingEnd:I
  .line 238
    new-instance v15, Lcom/google/android/material/floatingactionbutton/AnimatorTracker;
    invoke-direct { v15 }, Lcom/google/android/material/floatingactionbutton/AnimatorTracker;-><init>()V
  .line 239
    new-instance v10, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ChangeSizeStrategy;
  .line 242
    invoke-direct { v0, v6 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getSizeFromExtendStrategyType(I)Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$Size;
    move-result-object v6
    invoke-direct { v10, v0, v15, v6, v11 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ChangeSizeStrategy;-><init>(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;Lcom/google/android/material/floatingactionbutton/AnimatorTracker;Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$Size;Z)V
    iput-object v10, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
  .line 245
    new-instance v6, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ChangeSizeStrategy;
    new-instance v11, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$1;
    invoke-direct { v11, v0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$1;-><init>(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)V
    const/4 v7, 0
    invoke-direct { v6, v0, v15, v11, v7 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$ChangeSizeStrategy;-><init>(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;Lcom/google/android/material/floatingactionbutton/AnimatorTracker;Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$Size;Z)V
    iput-object v6, v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->shrinkStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
  .line 276
    invoke-interface { v12, v2 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->setMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
  .line 277
    invoke-interface { v13, v3 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->setMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
  .line 278
    invoke-interface { v10, v4 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->setMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
  .line 279
    invoke-interface { v6, v5 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->setMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
  .line 280
    invoke-virtual { v1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 282
    sget-object v1, Lcom/google/android/material/shape/ShapeAppearanceModel;->PILL:Lcom/google/android/material/shape/CornerSize;
    move-object/from16 v2, p2
  .line 283
    invoke-static { v14, v2, v8, v9, v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel;->builder(Landroid/content/Context;Landroid/util/AttributeSet;IILcom/google/android/material/shape/CornerSize;)Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;
    move-result-object v1
  .line 285
    invoke-virtual { v1 }, Lcom/google/android/material/shape/ShapeAppearanceModel$Builder;->build()Lcom/google/android/material/shape/ShapeAppearanceModel;
    move-result-object v1
  .line 286
    invoke-virtual { v0, v1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->setShapeAppearanceModel(Lcom/google/android/material/shape/ShapeAppearanceModel;)V
  .line 287
    invoke-direct/range { p0 .. p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->saveOriginalTextCsl()V
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)I
  .registers 1
  .line 86
    iget p0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendedPaddingStart:I
    return p0
.end method

.method static synthetic access$100(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)I
  .registers 1
  .line 86
    iget p0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendedPaddingEnd:I
    return p0
.end method

.method static synthetic access$200(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)I
  .registers 1
  .line 86
    iget p0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->originalHeight:I
    return p0
.end method

.method static synthetic access$202(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;I)I
  .registers 2
  .line 86
    iput p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->originalHeight:I
    return p1
.end method

.method static synthetic access$300(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)I
  .registers 1
  .line 86
    iget p0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->originalWidth:I
    return p0
.end method

.method static synthetic access$302(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;I)I
  .registers 2
  .line 86
    iput p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->originalWidth:I
    return p1
.end method

.method static synthetic access$400(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;ILcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
  .registers 3
  .line 86
    invoke-direct { p0, p1, p2 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->performMotion(ILcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
    return-void
.end method

.method static synthetic access$500(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)Z
  .registers 1
  .line 86
    iget-boolean p0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isExtended:Z
    return p0
.end method

.method static synthetic access$502(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;Z)Z
  .registers 2
  .line 86
    iput-boolean p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isExtended:Z
    return p1
.end method

.method static synthetic access$602(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;Z)Z
  .registers 2
  .line 86
    iput-boolean p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isTransforming:Z
    return p1
.end method

.method static synthetic access$702(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;I)I
  .registers 2
  .line 86
    iput p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->animState:I
    return p1
.end method

.method static synthetic access$800(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)Z
  .registers 1
  .line 86
    invoke-direct { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isOrWillBeShown()Z
    move-result p0
    return p0
.end method

.method static synthetic access$900(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)Z
  .registers 1
  .line 86
    invoke-direct { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isOrWillBeHidden()Z
    move-result p0
    return p0
.end method

.method private getSizeFromExtendStrategyType(I)Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$Size;
  .registers 6
  .line 291
    new-instance v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$2;
    invoke-direct { v0, p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$2;-><init>(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;)V
  .line 322
    new-instance v1, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$3;
    invoke-direct { v1, p0, v0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$3;-><init>(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$Size;)V
  .line 398
    new-instance v2, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$4;
    invoke-direct { v2, p0, v1, v0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$4;-><init>(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$Size;Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$Size;)V
    const/4 v3, 1
    if-eq p1, v3, :L1
    const/4 v0, 2
    if-eq p1, v0, :L0
    return-object v2
  :L0
    return-object v1
  :L1
    return-object v0
.end method

.method private isOrWillBeHidden()Z
  .registers 5
  .line 912
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getVisibility()I
    move-result v0
    const/4 v1, 0
    const/4 v2, 1
    if-nez v0, :L1
  .line 914
    iget v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->animState:I
    if-ne v0, v2, :L0
    move v1, v2
  :L0
    return v1
  :L1
  .line 917
    iget v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->animState:I
    const/4 v3, 2
    if-eq v0, v3, :L2
    move v1, v2
  :L2
    return v1
.end method

.method private isOrWillBeShown()Z
  .registers 5
  .line 902
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getVisibility()I
    move-result v0
    const/4 v1, 0
    const/4 v2, 1
    if-eqz v0, :L1
  .line 904
    iget v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->animState:I
    const/4 v3, 2
    if-ne v0, v3, :L0
    move v1, v2
  :L0
    return v1
  :L1
  .line 907
    iget v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->animState:I
    if-eq v0, v2, :L2
    move v1, v2
  :L2
    return v1
.end method

.method private performMotion(ILcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
  .registers 6
    const/4 v0, 2
    if-eqz p1, :L3
    const/4 v1, 1
    if-eq p1, v1, :L2
    if-eq p1, v0, :L1
    const/4 v1, 3
    if-ne p1, v1, :L0
  .line 838
    iget-object v1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    goto :L4
  :L0
  .line 841
    new-instance p2, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Unknown strategy type: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p2
  :L1
  .line 835
    iget-object v1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->shrinkStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    goto :L4
  :L2
  .line 832
    iget-object v1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->hideStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    goto :L4
  :L3
  .line 829
    iget-object v1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->showStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
  :L4
  .line 844
    invoke-interface { v1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->shouldCancel()Z
    move-result v2
    if-eqz v2, :L5
    return-void
  :L5
  .line 848
    invoke-direct { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->shouldAnimateVisibilityChange()Z
    move-result v2
    if-nez v2, :L6
  .line 850
    invoke-interface { v1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->performNow()V
  .line 851
    invoke-interface { v1, p2 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->onChange(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
    return-void
  :L6
    if-ne p1, v0, :L8
  .line 857
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object p1
    if-eqz p1, :L7
  .line 859
    iget v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I
    iput v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->originalWidth:I
  .line 860
    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I
    iput p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->originalHeight:I
    goto :L8
  :L7
  .line 862
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getWidth()I
    move-result p1
    iput p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->originalWidth:I
  .line 863
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getHeight()I
    move-result p1
    iput p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->originalHeight:I
  :L8
    const/4 p1, 0
  .line 867
    invoke-virtual { p0, p1, p1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->measure(II)V
  .line 868
    invoke-interface { v1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->createAnimator()Landroid/animation/AnimatorSet;
    move-result-object p1
  .line 869
    new-instance v0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$5;
    invoke-direct { v0, p0, v1, p2 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$5;-><init>(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;Lcom/google/android/material/floatingactionbutton/MotionStrategy;Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
    invoke-virtual { p1, v0 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
  .line 894
    invoke-interface { v1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->getListeners()Ljava/util/List;
    move-result-object p2
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L9
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L10
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/animation/Animator$AnimatorListener;
  .line 895
    invoke-virtual { p1, v0 }, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V
    goto :L9
  :L10
  .line 898
    invoke-virtual { p1 }, Landroid/animation/Animator;->start()V
    return-void
.end method

.method private saveOriginalTextCsl()V
  .registers 2
  .line 461
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getTextColors()Landroid/content/res/ColorStateList;
    move-result-object v0
    iput-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->originalTextCsl:Landroid/content/res/ColorStateList;
    return-void
.end method

.method private shouldAnimateVisibilityChange()Z
  .registers 2
  .line 934
    iget-boolean v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->animationEnabled:Z
    if-eqz v0, :L1
  .line 935
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isLaidOut()Z
    move-result v0
    if-nez v0, :L0
    invoke-direct { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isOrWillBeShown()Z
    move-result v0
    if-nez v0, :L1
    iget-boolean v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->animateShowBeforeLayout:Z
    if-eqz v0, :L1
  :L0
  .line 936
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isInEditMode()Z
    move-result v0
    if-nez v0, :L1
    const/4 v0, 1
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    return v0
.end method

.method public addOnExtendAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
  .registers 3
  .line 622
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0, p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->addAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
    return-void
.end method

.method public addOnHideAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
  .registers 3
  .line 576
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->hideStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0, p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->addAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
    return-void
.end method

.method public addOnShowAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
  .registers 3
  .line 553
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->showStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0, p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->addAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
    return-void
.end method

.method public addOnShrinkAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
  .registers 3
  .line 599
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->shrinkStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0, p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->addAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
    return-void
.end method

.method public extend()V
  .registers 3
    const/4 v0, 3
    const/4 v1, 0
  .line 686
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->performMotion(ILcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
    return-void
.end method

.method public extend(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
  .registers 3
    const/4 v0, 3
  .line 698
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->performMotion(ILcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
    return-void
.end method

.method public getAccessibilityClassName()Ljava/lang/CharSequence;
  .registers 2
  .line 540
    const-string v0, "com.google.android.material.floatingactionbutton.FloatingActionButton"
    return-object v0
.end method

.method public getBehavior()Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior<",
      "Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 485
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->behavior:Landroidx/coordinatorlayout/widget/CoordinatorLayout$Behavior;
    return-object v0
.end method

.method getCollapsedPadding()I
  .registers 3
  .line 1041
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getCollapsedSize()I
    move-result v0
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getIconSize()I
    move-result v1
    sub-int/2addr v0, v1
    div-int/lit8 v0, v0, 2
    return v0
.end method

.method getCollapsedSize()I
  .registers 3
  .line 1035
    iget v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->collapsedSize:I
    if-gez v0, :L0
  .line 1036
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getPaddingStart()I
    move-result v0
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getPaddingEnd()I
    move-result v1
    invoke-static { v0, v1 }, Ljava/lang/Math;->min(II)I
    move-result v0
    mul-int/lit8 v0, v0, 2
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getIconSize()I
    move-result v1
    add-int/2addr v0, v1
  :L0
    return v0
.end method

.method public getExtendMotionSpec()Lcom/google/android/material/animation/MotionSpec;
  .registers 2
  .line 777
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->getMotionSpec()Lcom/google/android/material/animation/MotionSpec;
    move-result-object v0
    return-object v0
.end method

.method public getHideMotionSpec()Lcom/google/android/material/animation/MotionSpec;
  .registers 2
  .line 753
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->hideStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->getMotionSpec()Lcom/google/android/material/animation/MotionSpec;
    move-result-object v0
    return-object v0
.end method

.method public getShowMotionSpec()Lcom/google/android/material/animation/MotionSpec;
  .registers 2
  .line 729
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->showStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->getMotionSpec()Lcom/google/android/material/animation/MotionSpec;
    move-result-object v0
    return-object v0
.end method

.method public getShrinkMotionSpec()Lcom/google/android/material/animation/MotionSpec;
  .registers 2
  .line 803
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->shrinkStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->getMotionSpec()Lcom/google/android/material/animation/MotionSpec;
    move-result-object v0
    return-object v0
.end method

.method public hide()V
  .registers 3
    const/4 v0, 1
    const/4 v1, 0
  .line 641
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->performMotion(ILcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
    return-void
.end method

.method public hide(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
  .registers 3
    const/4 v0, 1
  .line 652
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->performMotion(ILcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
    return-void
.end method

.method public isAnimationEnabled()Z
  .registers 2
  .line 930
    iget-boolean v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->animationEnabled:Z
    return v0
.end method

.method public final isExtended()Z
  .registers 2
  .line 506
    iget-boolean v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isExtended:Z
    return v0
.end method

.method protected onAttachedToWindow()V
  .registers 2
  .line 474
    invoke-super { p0 }, Lcom/google/android/material/button/MaterialButton;->onAttachedToWindow()V
  .line 476
    iget-boolean v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isExtended:Z
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getText()Ljava/lang/CharSequence;
    move-result-object v0
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getIcon()Landroid/graphics/drawable/Drawable;
    move-result-object v0
    if-eqz v0, :L0
    const/4 v0, 0
  .line 477
    iput-boolean v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isExtended:Z
  .line 478
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->shrinkStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->performNow()V
  :L0
    return-void
.end method

.method public removeOnExtendAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
  .registers 3
  .line 632
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0, p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->removeAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
    return-void
.end method

.method public removeOnHideAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
  .registers 3
  .line 586
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->hideStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0, p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->removeAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
    return-void
.end method

.method public removeOnShowAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
  .registers 3
  .line 563
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->showStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0, p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->removeAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
    return-void
.end method

.method public removeOnShrinkAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
  .registers 3
  .line 609
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->shrinkStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0, p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->removeAnimationListener(Landroid/animation/Animator$AnimatorListener;)V
    return-void
.end method

.method public setAnimateShowBeforeLayout(Z)V
  .registers 2
  .line 517
    iput-boolean p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->animateShowBeforeLayout:Z
    return-void
.end method

.method public setAnimationEnabled(Z)V
  .registers 2
  .line 925
    iput-boolean p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->animationEnabled:Z
    return-void
.end method

.method public setExtendMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
  .registers 3
  .line 786
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0, p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->setMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
    return-void
.end method

.method public setExtendMotionSpecResource(I)V
  .registers 3
  .line 795
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/google/android/material/animation/MotionSpec;->createFromResource(Landroid/content/Context;I)Lcom/google/android/material/animation/MotionSpec;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->setExtendMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
    return-void
.end method

.method public setExtended(Z)V
  .registers 3
  .line 493
    iget-boolean v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isExtended:Z
    if-ne v0, p1, :L0
    return-void
  :L0
    if-eqz p1, :L1
  .line 497
    iget-object p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    goto :L2
  :L1
    iget-object p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->shrinkStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
  :L2
  .line 498
    invoke-interface { p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->shouldCancel()Z
    move-result v0
    if-eqz v0, :L3
    return-void
  :L3
  .line 502
    invoke-interface { p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->performNow()V
    return-void
.end method

.method public setHideMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
  .registers 3
  .line 762
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->hideStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0, p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->setMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
    return-void
.end method

.method public setHideMotionSpecResource(I)V
  .registers 3
  .line 771
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/google/android/material/animation/MotionSpec;->createFromResource(Landroid/content/Context;I)Lcom/google/android/material/animation/MotionSpec;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->setHideMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
    return-void
.end method

.method public setPadding(IIII)V
  .registers 5
  .line 531
    invoke-super { p0, p1, p2, p3, p4 }, Lcom/google/android/material/button/MaterialButton;->setPadding(IIII)V
  .line 532
    iget-boolean p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isExtended:Z
    if-eqz p1, :L0
    iget-boolean p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isTransforming:Z
    if-nez p1, :L0
  .line 533
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getPaddingStart()I
    move-result p1
    iput p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendedPaddingStart:I
  .line 534
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getPaddingEnd()I
    move-result p1
    iput p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendedPaddingEnd:I
  :L0
    return-void
.end method

.method public setPaddingRelative(IIII)V
  .registers 5
  .line 522
    invoke-super { p0, p1, p2, p3, p4 }, Lcom/google/android/material/button/MaterialButton;->setPaddingRelative(IIII)V
  .line 523
    iget-boolean p2, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isExtended:Z
    if-eqz p2, :L0
    iget-boolean p2, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->isTransforming:Z
    if-nez p2, :L0
  .line 524
    iput p1, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendedPaddingStart:I
  .line 525
    iput p3, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->extendedPaddingEnd:I
  :L0
    return-void
.end method

.method public setShowMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
  .registers 3
  .line 738
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->showStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0, p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->setMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
    return-void
.end method

.method public setShowMotionSpecResource(I)V
  .registers 3
  .line 747
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/google/android/material/animation/MotionSpec;->createFromResource(Landroid/content/Context;I)Lcom/google/android/material/animation/MotionSpec;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->setShowMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
    return-void
.end method

.method public setShrinkMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
  .registers 3
  .line 812
    iget-object v0, p0, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->shrinkStrategy:Lcom/google/android/material/floatingactionbutton/MotionStrategy;
    invoke-interface { v0, p1 }, Lcom/google/android/material/floatingactionbutton/MotionStrategy;->setMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
    return-void
.end method

.method public setShrinkMotionSpecResource(I)V
  .registers 3
  .line 821
    invoke-virtual { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0, p1 }, Lcom/google/android/material/animation/MotionSpec;->createFromResource(Landroid/content/Context;I)Lcom/google/android/material/animation/MotionSpec;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->setShrinkMotionSpec(Lcom/google/android/material/animation/MotionSpec;)V
    return-void
.end method

.method public setTextColor(I)V
  .registers 2
  .line 450
    invoke-super { p0, p1 }, Lcom/google/android/material/button/MaterialButton;->setTextColor(I)V
  .line 451
    invoke-direct { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->saveOriginalTextCsl()V
    return-void
.end method

.method public setTextColor(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 456
    invoke-super { p0, p1 }, Lcom/google/android/material/button/MaterialButton;->setTextColor(Landroid/content/res/ColorStateList;)V
  .line 457
    invoke-direct { p0 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->saveOriginalTextCsl()V
    return-void
.end method

.method public show()V
  .registers 3
    const/4 v0, 0
    const/4 v1, 0
  .line 662
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->performMotion(ILcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
    return-void
.end method

.method public show(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
  .registers 3
    const/4 v0, 0
  .line 674
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->performMotion(ILcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
    return-void
.end method

.method public shrink()V
  .registers 3
    const/4 v0, 2
    const/4 v1, 0
  .line 711
    invoke-direct { p0, v0, v1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->performMotion(ILcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
    return-void
.end method

.method public shrink(Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
  .registers 3
    const/4 v0, 2
  .line 723
    invoke-direct { p0, v0, p1 }, Lcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton;->performMotion(ILcom/google/android/material/floatingactionbutton/ExtendedFloatingActionButton$OnChangedCallback;)V
    return-void
.end method

.method protected silentlyUpdateTextColor(Landroid/content/res/ColorStateList;)V
  .registers 2
  .line 469
    invoke-super { p0, p1 }, Lcom/google/android/material/button/MaterialButton;->setTextColor(Landroid/content/res/ColorStateList;)V
    return-void
.end method
