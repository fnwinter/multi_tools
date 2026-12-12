.class public final Lcom/scwang/smart/refresh/header/material/R$styleable;
.super Ljava/lang/Object;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/scwang/smart/refresh/header/material/R;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "styleable"
.end annotation

.field public static MaterialHeader:[I

.field public static MaterialHeader_mhPrimaryColor:I = 0

.field public static MaterialHeader_mhScrollableWhenRefreshing:I = 1

.field public static MaterialHeader_mhShadowColor:I = 2

.field public static MaterialHeader_mhShadowRadius:I = 3

.field public static MaterialHeader_mhShowBezierWave:I = 4

.field public static MaterialHeader_srlPrimaryColor:I = 5

.field public static MaterialHeader_srlScrollableWhenRefreshing:I = 6

.field public static MaterialHeader_srlShadowColor:I = 7

.field public static MaterialHeader_srlShadowRadius:I = 8

.field public static MaterialHeader_srlShowBezierWave:I = 9

.method public static constructor <clinit>()V
  .registers 1
    const/16 v0, 10
    new-array v0, v0, [I
    fill-array-data v0, :L0
    sput-object v0, Lcom/scwang/smart/refresh/header/material/R$styleable;->MaterialHeader:[I
    return-void
  :L0
  .array-data 4
    -12t 3t 4t 127t
    -11t 3t 4t 127t
    -10t 3t 4t 127t
    -9t 3t 4t 127t
    -8t 3t 4t 127t
    47t 5t 4t 127t
    49t 5t 4t 127t
    50t 5t 4t 127t
    51t 5t 4t 127t
    52t 5t 4t 127t
  .end array-data
.end method

.method private constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
