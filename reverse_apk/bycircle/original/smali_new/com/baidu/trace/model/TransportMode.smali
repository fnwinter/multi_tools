.class public final enum Lcom/baidu/trace/model/TransportMode;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/model/TransportMode;",
    ">;"
  }
.end annotation

.field private final static synthetic a:[Lcom/baidu/trace/model/TransportMode;

.field public final static enum auto:Lcom/baidu/trace/model/TransportMode;

.field public final static enum driving:Lcom/baidu/trace/model/TransportMode;

.field public final static enum riding:Lcom/baidu/trace/model/TransportMode;

.field public final static enum walking:Lcom/baidu/trace/model/TransportMode;

.method static constructor <clinit>()V
  .registers 6
    new-instance v0, Lcom/baidu/trace/model/TransportMode;
    const-string v1, "driving"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/model/TransportMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidu/trace/model/TransportMode;->driving:Lcom/baidu/trace/model/TransportMode;
    new-instance v1, Lcom/baidu/trace/model/TransportMode;
    const-string v2, "riding"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/baidu/trace/model/TransportMode;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/baidu/trace/model/TransportMode;->riding:Lcom/baidu/trace/model/TransportMode;
    new-instance v2, Lcom/baidu/trace/model/TransportMode;
    const-string/jumbo v3, "walking"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/baidu/trace/model/TransportMode;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/baidu/trace/model/TransportMode;->walking:Lcom/baidu/trace/model/TransportMode;
    new-instance v3, Lcom/baidu/trace/model/TransportMode;
    const-string v4, "auto"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/baidu/trace/model/TransportMode;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/baidu/trace/model/TransportMode;->auto:Lcom/baidu/trace/model/TransportMode;
    filled-new-array { v0, v1, v2, v3 }, [Lcom/baidu/trace/model/TransportMode;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/model/TransportMode;->a:[Lcom/baidu/trace/model/TransportMode;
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

.method public static valueOf(Ljava/lang/String;)Lcom/baidu/trace/model/TransportMode;
  .registers 2
    const-class v0, Lcom/baidu/trace/model/TransportMode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidu/trace/model/TransportMode;
    return-object p0
.end method

.method public static values()[Lcom/baidu/trace/model/TransportMode;
  .registers 1
    sget-object v0, Lcom/baidu/trace/model/TransportMode;->a:[Lcom/baidu/trace/model/TransportMode;
    invoke-virtual { v0 }, [Lcom/baidu/trace/model/TransportMode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidu/trace/model/TransportMode;
    return-object v0
.end method
