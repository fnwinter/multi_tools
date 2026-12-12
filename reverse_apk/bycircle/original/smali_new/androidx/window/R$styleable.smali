.class public final Landroidx/window/R$styleable;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Landroidx/window/R;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "styleable"
.end annotation

.field public static ActivityFilter:[I

.field public static ActivityFilter_activityAction:I = 0

.field public static ActivityFilter_activityName:I = 1

.field public static ActivityRule:[I

.field public static ActivityRule_alwaysExpand:I = 0

.field public static SplitPairFilter:[I

.field public static SplitPairFilter_primaryActivityName:I = 0

.field public static SplitPairFilter_secondaryActivityAction:I = 1

.field public static SplitPairFilter_secondaryActivityName:I = 2

.field public static SplitPairRule:[I

.field public static SplitPairRule_clearTop:I = 0

.field public static SplitPairRule_finishPrimaryWithSecondary:I = 1

.field public static SplitPairRule_finishSecondaryWithPrimary:I = 2

.field public static SplitPairRule_splitLayoutDirection:I = 3

.field public static SplitPairRule_splitMinSmallestWidth:I = 4

.field public static SplitPairRule_splitMinWidth:I = 5

.field public static SplitPairRule_splitRatio:I = 6

.field public static SplitPlaceholderRule:[I

.field public static SplitPlaceholderRule_placeholderActivityName:I = 0

.field public static SplitPlaceholderRule_splitLayoutDirection:I = 1

.field public static SplitPlaceholderRule_splitMinSmallestWidth:I = 2

.field public static SplitPlaceholderRule_splitMinWidth:I = 3

.field public static SplitPlaceholderRule_splitRatio:I = 4

.method public static constructor <clinit>()V
  .registers 5
    const v0, 2130968615
    const v1, 2130968617
    filled-new-array { v0, v1 }, [I
    move-result-object v0
    sput-object v0, Landroidx/window/R$styleable;->ActivityFilter:[I
    const v0, 2130968632
    filled-new-array { v0 }, [I
    move-result-object v0
    sput-object v0, Landroidx/window/R$styleable;->ActivityRule:[I
    const v0, 2130969864
    const v1, 2130969865
    const v2, 2130969781
    filled-new-array { v2, v0, v1 }, [I
    move-result-object v0
    sput-object v0, Landroidx/window/R$styleable;->SplitPairFilter:[I
    const/4 v0, 7
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Landroidx/window/R$styleable;->SplitPairRule:[I
    const v0, 2130969755
    const v1, 2130969966
    const v2, 2130969967
    const v3, 2130969968
    const v4, 2130969969
    filled-new-array { v0, v1, v2, v3, v4 }, [I
    move-result-object v0
    sput-object v0, Landroidx/window/R$styleable;->SplitPlaceholderRule:[I
    return-void
  :L0
  .array-data 4
    57t 1t 4t 127t
    122t 2t 4t 127t
    123t 2t 4t 127t
    110t 5t 4t 127t
    111t 5t 4t 127t
    112t 5t 4t 127t
    113t 5t 4t 127t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
