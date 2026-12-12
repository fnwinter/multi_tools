.class public final enum Lcom/baidu/trace/api/track/Extensions;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/api/track/Extensions;",
    ">;"
  }
.end annotation

.field private final static synthetic a:[Lcom/baidu/trace/api/track/Extensions;

.field public final static enum base:Lcom/baidu/trace/api/track/Extensions;

.field public final static enum road_info:Lcom/baidu/trace/api/track/Extensions;

.method static constructor <clinit>()V
  .registers 4
    new-instance v0, Lcom/baidu/trace/api/track/Extensions;
    const-string v1, "base"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/api/track/Extensions;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidu/trace/api/track/Extensions;->base:Lcom/baidu/trace/api/track/Extensions;
    new-instance v1, Lcom/baidu/trace/api/track/Extensions;
    const-string v2, "road_info"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/baidu/trace/api/track/Extensions;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/baidu/trace/api/track/Extensions;->road_info:Lcom/baidu/trace/api/track/Extensions;
    filled-new-array { v0, v1 }, [Lcom/baidu/trace/api/track/Extensions;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/api/track/Extensions;->a:[Lcom/baidu/trace/api/track/Extensions;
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

.method public static valueOf(Ljava/lang/String;)Lcom/baidu/trace/api/track/Extensions;
  .registers 2
    const-class v0, Lcom/baidu/trace/api/track/Extensions;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidu/trace/api/track/Extensions;
    return-object p0
.end method

.method public static values()[Lcom/baidu/trace/api/track/Extensions;
  .registers 1
    sget-object v0, Lcom/baidu/trace/api/track/Extensions;->a:[Lcom/baidu/trace/api/track/Extensions;
    invoke-virtual { v0 }, [Lcom/baidu/trace/api/track/Extensions;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidu/trace/api/track/Extensions;
    return-object v0
.end method
