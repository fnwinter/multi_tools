.class public final enum Lcom/baidu/trace/model/LocType;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/model/LocType;",
    ">;"
  }
.end annotation

.field public final static enum GPS:Lcom/baidu/trace/model/LocType;

.field public final static enum NET_WORK:Lcom/baidu/trace/model/LocType;

.field public final static enum NONE:Lcom/baidu/trace/model/LocType;

.field private final static synthetic a:[Lcom/baidu/trace/model/LocType;

.method static constructor <clinit>()V
  .registers 5
    new-instance v0, Lcom/baidu/trace/model/LocType;
    const-string v1, "GPS"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/model/LocType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidu/trace/model/LocType;->GPS:Lcom/baidu/trace/model/LocType;
    new-instance v1, Lcom/baidu/trace/model/LocType;
    const-string v2, "NET_WORK"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/baidu/trace/model/LocType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/baidu/trace/model/LocType;->NET_WORK:Lcom/baidu/trace/model/LocType;
    new-instance v2, Lcom/baidu/trace/model/LocType;
    const-string v3, "NONE"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/baidu/trace/model/LocType;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/baidu/trace/model/LocType;->NONE:Lcom/baidu/trace/model/LocType;
    filled-new-array { v0, v1, v2 }, [Lcom/baidu/trace/model/LocType;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/model/LocType;->a:[Lcom/baidu/trace/model/LocType;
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

.method public static valueOf(Ljava/lang/String;)Lcom/baidu/trace/model/LocType;
  .registers 2
    const-class v0, Lcom/baidu/trace/model/LocType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidu/trace/model/LocType;
    return-object p0
.end method

.method public static values()[Lcom/baidu/trace/model/LocType;
  .registers 1
    sget-object v0, Lcom/baidu/trace/model/LocType;->a:[Lcom/baidu/trace/model/LocType;
    invoke-virtual { v0 }, [Lcom/baidu/trace/model/LocType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidu/trace/model/LocType;
    return-object v0
.end method
