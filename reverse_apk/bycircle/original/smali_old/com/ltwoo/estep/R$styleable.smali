.class public final Lcom/ltwoo/estep/R$styleable;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/R;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "styleable"
.end annotation

.field public static GearView:[I

.field public static GearView_baseDrawable:I = 0

.field public static GearView_baseViewWith:I = 1

.field public static GearView_horizontalSpace:I = 2

.field public static GearView_isReversal:I = 3

.field public static GearView_maxGear:I = 4

.field public static GearView_minGear:I = 5

.field public static GearView_minimumHeight:I = 6

.field public static GearView_selectDrawable:I = 7

.field public static GearView_selectIndex:I = 8

.field public static GearView_selectViewWith:I = 9

.field public static GearView_verticalSpace:I = 10

.field public static GearView_viewDisableSelectDrawable:I = 11

.field public static SwipeRevealLayout:[I

.field public static SwipeRevealLayout_dragEdge:I = 0

.field public static SwipeRevealLayout_flingVelocity:I = 1

.field public static SwipeRevealLayout_minDistRequestDisallowParent:I = 2

.field public static SwipeRevealLayout_mode:I = 3

.field public static WheelView:[I

.field public static WheelView_align:I = 0

.field public static WheelView_color:I = 1

.field public static WheelView_itemHeight:I = 2

.field public static WheelView_touchable:I = 3

.method public static constructor <clinit>()V
  .registers 4
    const/16 v0, 12
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/ltwoo/estep/R$styleable;->GearView:[I
    const v0, 2130969593
    const v1, 2130969609
    const v2, 2130969081
    const v3, 2130969188
    filled-new-array { v2, v3, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/R$styleable;->SwipeRevealLayout:[I
    const v0, 2130969328
    const v1, 2130970262
    const v2, 2130968621
    const v3, 2130968910
    filled-new-array { v2, v3, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/R$styleable;->WheelView:[I
    return-void
  :L0
  .array-data 4
    -127t 0t 4t 127t
    -125t 0t 4t 127t
    -61t 2t 4t 127t
    -21t 2t 4t 127t
    -27t 3t 4t 127t
    -6t 3t 4t 127t
    2t 4t 4t 127t
    -68t 4t 4t 127t
    -67t 4t 4t 127t
    -66t 4t 4t 127t
    -30t 6t 4t 127t
    -29t 6t 4t 127t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
