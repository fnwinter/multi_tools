.class public final enum Lcom/baidu/trace/api/analysis/TurnType;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/api/analysis/TurnType;",
    ">;"
  }
.end annotation

.field private final static synthetic a:[Lcom/baidu/trace/api/analysis/TurnType;

.field public final static enum left:Lcom/baidu/trace/api/analysis/TurnType;

.field public final static enum right:Lcom/baidu/trace/api/analysis/TurnType;

.field public final static enum unknown:Lcom/baidu/trace/api/analysis/TurnType;

.method static constructor <clinit>()V
  .registers 5
    new-instance v0, Lcom/baidu/trace/api/analysis/TurnType;
    const-string/jumbo v1, "unknown"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/api/analysis/TurnType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidu/trace/api/analysis/TurnType;->unknown:Lcom/baidu/trace/api/analysis/TurnType;
    new-instance v1, Lcom/baidu/trace/api/analysis/TurnType;
    const-string v2, "left"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/baidu/trace/api/analysis/TurnType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/baidu/trace/api/analysis/TurnType;->left:Lcom/baidu/trace/api/analysis/TurnType;
    new-instance v2, Lcom/baidu/trace/api/analysis/TurnType;
    const-string v3, "right"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/baidu/trace/api/analysis/TurnType;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/baidu/trace/api/analysis/TurnType;->right:Lcom/baidu/trace/api/analysis/TurnType;
    filled-new-array { v0, v1, v2 }, [Lcom/baidu/trace/api/analysis/TurnType;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/api/analysis/TurnType;->a:[Lcom/baidu/trace/api/analysis/TurnType;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/baidu/trace/api/analysis/TurnType;
  .registers 2
    const-class v0, Lcom/baidu/trace/api/analysis/TurnType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidu/trace/api/analysis/TurnType;
    return-object p0
.end method

.method public static values()[Lcom/baidu/trace/api/analysis/TurnType;
  .registers 1
    sget-object v0, Lcom/baidu/trace/api/analysis/TurnType;->a:[Lcom/baidu/trace/api/analysis/TurnType;
    invoke-virtual { v0 }, [Lcom/baidu/trace/api/analysis/TurnType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidu/trace/api/analysis/TurnType;
    return-object v0
.end method
