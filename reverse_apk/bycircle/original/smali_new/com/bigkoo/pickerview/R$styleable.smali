.class public final Lcom/bigkoo/pickerview/R$styleable;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bigkoo/pickerview/R;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "styleable"
.end annotation

.field public static pickerview:[I

.field public static pickerview_wheelview_dividerColor:I = 0

.field public static pickerview_wheelview_dividerWidth:I = 1

.field public static pickerview_wheelview_gravity:I = 2

.field public static pickerview_wheelview_lineSpacingMultiplier:I = 3

.field public static pickerview_wheelview_textColorCenter:I = 4

.field public static pickerview_wheelview_textColorOut:I = 5

.field public static pickerview_wheelview_textSize:I = 6

.method public static constructor <clinit>()V
  .registers 1
    const/4 v0, 7
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/bigkoo/pickerview/R$styleable;->pickerview:[I
    return-void
  :L0
  .array-data 4
    -42t 7t 4t 127t
    -41t 7t 4t 127t
    -40t 7t 4t 127t
    -39t 7t 4t 127t
    -38t 7t 4t 127t
    -37t 7t 4t 127t
    -36t 7t 4t 127t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
