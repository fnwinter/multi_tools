.class public final enum Lcom/baidu/trace/b/j$b;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidu/trace/b/j;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "b"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/b/j$b;",
    ">;"
  }
.end annotation

.field public final static enum a:Lcom/baidu/trace/b/j$b;

.field public final static enum b:Lcom/baidu/trace/b/j$b;

.field public final static enum c:Lcom/baidu/trace/b/j$b;

.field public final static enum d:Lcom/baidu/trace/b/j$b;

.field private final static synthetic e:[Lcom/baidu/trace/b/j$b;

.method static constructor <clinit>()V
  .registers 6
    new-instance v0, Lcom/baidu/trace/b/j$b;
    const-string v1, "DEBUG"
    const/4 v2, 0
    invoke-direct { v0, v1, v2, v2 }, Lcom/baidu/trace/b/j$b;-><init>(Ljava/lang/String;II)V
    sput-object v0, Lcom/baidu/trace/b/j$b;->a:Lcom/baidu/trace/b/j$b;
    new-instance v1, Lcom/baidu/trace/b/j$b;
    const-string v2, "INFO"
    const/4 v3, 1
    invoke-direct { v1, v2, v3, v3 }, Lcom/baidu/trace/b/j$b;-><init>(Ljava/lang/String;II)V
    sput-object v1, Lcom/baidu/trace/b/j$b;->b:Lcom/baidu/trace/b/j$b;
    new-instance v2, Lcom/baidu/trace/b/j$b;
    const-string v3, "WARNING"
    const/4 v4, 2
    invoke-direct { v2, v3, v4, v4 }, Lcom/baidu/trace/b/j$b;-><init>(Ljava/lang/String;II)V
    sput-object v2, Lcom/baidu/trace/b/j$b;->c:Lcom/baidu/trace/b/j$b;
    new-instance v3, Lcom/baidu/trace/b/j$b;
    const-string v4, "ERROR"
    const/4 v5, 3
    invoke-direct { v3, v4, v5, v5 }, Lcom/baidu/trace/b/j$b;-><init>(Ljava/lang/String;II)V
    sput-object v3, Lcom/baidu/trace/b/j$b;->d:Lcom/baidu/trace/b/j$b;
    filled-new-array { v0, v1, v2, v3 }, [Lcom/baidu/trace/b/j$b;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/b/j$b;->e:[Lcom/baidu/trace/b/j$b;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)V"
    }
  .end annotation
  .registers 4
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static a()[Lcom/baidu/trace/b/j$b;
  .registers 1
    sget-object v0, Lcom/baidu/trace/b/j$b;->e:[Lcom/baidu/trace/b/j$b;
    invoke-virtual { v0 }, [Lcom/baidu/trace/b/j$b;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidu/trace/b/j$b;
    return-object v0
.end method
