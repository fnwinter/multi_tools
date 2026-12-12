.class public final enum Lcom/baidu/trace/api/track/SupplementMode;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/api/track/SupplementMode;",
    ">;"
  }
.end annotation

.field private final static synthetic a:[Lcom/baidu/trace/api/track/SupplementMode;

.field public final static enum driving:Lcom/baidu/trace/api/track/SupplementMode;

.field public final static enum no_supplement:Lcom/baidu/trace/api/track/SupplementMode;

.field public final static enum riding:Lcom/baidu/trace/api/track/SupplementMode;

.field public final static enum straight:Lcom/baidu/trace/api/track/SupplementMode;

.field public final static enum walking:Lcom/baidu/trace/api/track/SupplementMode;

.method static constructor <clinit>()V
  .registers 7
    new-instance v0, Lcom/baidu/trace/api/track/SupplementMode;
    const-string v1, "no_supplement"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/api/track/SupplementMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidu/trace/api/track/SupplementMode;->no_supplement:Lcom/baidu/trace/api/track/SupplementMode;
    new-instance v1, Lcom/baidu/trace/api/track/SupplementMode;
    const-string v2, "straight"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/baidu/trace/api/track/SupplementMode;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/baidu/trace/api/track/SupplementMode;->straight:Lcom/baidu/trace/api/track/SupplementMode;
    new-instance v2, Lcom/baidu/trace/api/track/SupplementMode;
    const-string v3, "driving"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/baidu/trace/api/track/SupplementMode;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/baidu/trace/api/track/SupplementMode;->driving:Lcom/baidu/trace/api/track/SupplementMode;
    new-instance v3, Lcom/baidu/trace/api/track/SupplementMode;
    const-string v4, "riding"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/baidu/trace/api/track/SupplementMode;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/baidu/trace/api/track/SupplementMode;->riding:Lcom/baidu/trace/api/track/SupplementMode;
    new-instance v4, Lcom/baidu/trace/api/track/SupplementMode;
    const-string/jumbo v5, "walking"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lcom/baidu/trace/api/track/SupplementMode;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lcom/baidu/trace/api/track/SupplementMode;->walking:Lcom/baidu/trace/api/track/SupplementMode;
    filled-new-array { v0, v1, v2, v3, v4 }, [Lcom/baidu/trace/api/track/SupplementMode;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/api/track/SupplementMode;->a:[Lcom/baidu/trace/api/track/SupplementMode;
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

.method public static valueOf(Ljava/lang/String;)Lcom/baidu/trace/api/track/SupplementMode;
  .registers 2
    const-class v0, Lcom/baidu/trace/api/track/SupplementMode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidu/trace/api/track/SupplementMode;
    return-object p0
.end method

.method public static values()[Lcom/baidu/trace/api/track/SupplementMode;
  .registers 1
    sget-object v0, Lcom/baidu/trace/api/track/SupplementMode;->a:[Lcom/baidu/trace/api/track/SupplementMode;
    invoke-virtual { v0 }, [Lcom/baidu/trace/api/track/SupplementMode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidu/trace/api/track/SupplementMode;
    return-object v0
.end method
