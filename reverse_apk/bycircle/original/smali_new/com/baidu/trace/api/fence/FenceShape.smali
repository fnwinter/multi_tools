.class public final enum Lcom/baidu/trace/api/fence/FenceShape;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/api/fence/FenceShape;",
    ">;"
  }
.end annotation

.field private final static synthetic a:[Lcom/baidu/trace/api/fence/FenceShape;

.field public final static enum circle:Lcom/baidu/trace/api/fence/FenceShape;

.field public final static enum district:Lcom/baidu/trace/api/fence/FenceShape;

.field public final static enum polygon:Lcom/baidu/trace/api/fence/FenceShape;

.field public final static enum polyline:Lcom/baidu/trace/api/fence/FenceShape;

.method static constructor <clinit>()V
  .registers 6
    new-instance v0, Lcom/baidu/trace/api/fence/FenceShape;
    const-string v1, "circle"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/api/fence/FenceShape;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    new-instance v1, Lcom/baidu/trace/api/fence/FenceShape;
    const-string v2, "polygon"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/baidu/trace/api/fence/FenceShape;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/baidu/trace/api/fence/FenceShape;->polygon:Lcom/baidu/trace/api/fence/FenceShape;
    new-instance v2, Lcom/baidu/trace/api/fence/FenceShape;
    const-string v3, "polyline"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/baidu/trace/api/fence/FenceShape;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/baidu/trace/api/fence/FenceShape;->polyline:Lcom/baidu/trace/api/fence/FenceShape;
    new-instance v3, Lcom/baidu/trace/api/fence/FenceShape;
    const-string v4, "district"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/baidu/trace/api/fence/FenceShape;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/baidu/trace/api/fence/FenceShape;->district:Lcom/baidu/trace/api/fence/FenceShape;
    filled-new-array { v0, v1, v2, v3 }, [Lcom/baidu/trace/api/fence/FenceShape;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/api/fence/FenceShape;->a:[Lcom/baidu/trace/api/fence/FenceShape;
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

.method public static valueOf(Ljava/lang/String;)Lcom/baidu/trace/api/fence/FenceShape;
  .registers 2
    const-class v0, Lcom/baidu/trace/api/fence/FenceShape;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidu/trace/api/fence/FenceShape;
    return-object p0
.end method

.method public static values()[Lcom/baidu/trace/api/fence/FenceShape;
  .registers 1
    sget-object v0, Lcom/baidu/trace/api/fence/FenceShape;->a:[Lcom/baidu/trace/api/fence/FenceShape;
    invoke-virtual { v0 }, [Lcom/baidu/trace/api/fence/FenceShape;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidu/trace/api/fence/FenceShape;
    return-object v0
.end method
