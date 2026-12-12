.class Landroidx/transition/Styleable;
.super Ljava/lang/Object;
.source "Styleable.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Landroidx/transition/Styleable$PatternPathMotion;,
    Landroidx/transition/Styleable$ArcMotion;,
    Landroidx/transition/Styleable$TransitionSet;,
    Landroidx/transition/Styleable$Slide;,
    Landroidx/transition/Styleable$ChangeTransform;,
    Landroidx/transition/Styleable$Fade;,
    Landroidx/transition/Styleable$VisibilityTransition;,
    Landroidx/transition/Styleable$ChangeBounds;,
    Landroidx/transition/Styleable$Transition;,
    Landroidx/transition/Styleable$TransitionManager;,
    Landroidx/transition/Styleable$TransitionTarget;
  }
.end annotation

.field final static ARC_MOTION:[I

.field final static CHANGE_BOUNDS:[I

.field final static CHANGE_TRANSFORM:[I

.field final static FADE:[I

.field final static PATTERN_PATH_MOTION:[I

.field final static SLIDE:[I

.field final static TRANSITION:[I

.field final static TRANSITION_MANAGER:[I

.field final static TRANSITION_SET:[I

.field final static TRANSITION_TARGET:[I

.field final static VISIBILITY_TRANSITION:[I

.method static constructor <clinit>()V
  .registers 4
    const/4 v0, 6
  .line 30
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Landroidx/transition/Styleable;->TRANSITION_TARGET:[I
    const v0, 16843742
    const v1, 16843743
    const v2, 16843741
  .line 55
    filled-new-array { v2, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Landroidx/transition/Styleable;->TRANSITION_MANAGER:[I
    const v0, 16843746
    const v1, 16843855
    const v2, 16843073
    const v3, 16843160
  .line 71
    filled-new-array { v2, v3, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Landroidx/transition/Styleable;->TRANSITION:[I
    const v0, 16843983
  .line 90
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Landroidx/transition/Styleable;->CHANGE_BOUNDS:[I
    const v0, 16843900
  .line 100
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Landroidx/transition/Styleable;->VISIBILITY_TRANSITION:[I
    const v0, 16843745
  .line 110
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Landroidx/transition/Styleable;->FADE:[I
    const v0, 16843964
    const v1, 16843965
  .line 120
    filled-new-array { v0, v1 }, [I
    move-result-object v0
    sput-object v0, Landroidx/transition/Styleable;->CHANGE_TRANSFORM:[I
    const v0, 16843824
  .line 133
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Landroidx/transition/Styleable;->SLIDE:[I
    const v0, 16843744
  .line 143
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Landroidx/transition/Styleable;->TRANSITION_SET:[I
    const v0, 16843902
    const v1, 16843903
    const v2, 16843901
  .line 153
    filled-new-array { v2, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Landroidx/transition/Styleable;->ARC_MOTION:[I
    const v0, 16843978
  .line 169
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Landroidx/transition/Styleable;->PATTERN_PATH_MOTION:[I
    return-void
  :L0
  .array-data 4
    47t 0t 1t 1t
    -36t 3t 1t 1t
    65t 4t 1t 1t
    66t 4t 1t 1t
    77t 4t 1t 1t
    78t 4t 1t 1t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
  .line 178
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
