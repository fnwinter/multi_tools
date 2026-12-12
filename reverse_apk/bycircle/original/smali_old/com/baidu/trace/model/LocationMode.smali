.class public final enum Lcom/baidu/trace/model/LocationMode;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/model/LocationMode;",
    ">;"
  }
.end annotation

.field public final static enum Battery_Saving:Lcom/baidu/trace/model/LocationMode;

.field public final static enum Device_Sensors:Lcom/baidu/trace/model/LocationMode;

.field public final static enum High_Accuracy:Lcom/baidu/trace/model/LocationMode;

.field private final static synthetic a:[Lcom/baidu/trace/model/LocationMode;

.method static constructor <clinit>()V
  .registers 5
    new-instance v0, Lcom/baidu/trace/model/LocationMode;
    const-string v1, "High_Accuracy"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/model/LocationMode;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidu/trace/model/LocationMode;->High_Accuracy:Lcom/baidu/trace/model/LocationMode;
    new-instance v1, Lcom/baidu/trace/model/LocationMode;
    const-string v2, "Battery_Saving"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/baidu/trace/model/LocationMode;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/baidu/trace/model/LocationMode;->Battery_Saving:Lcom/baidu/trace/model/LocationMode;
    new-instance v2, Lcom/baidu/trace/model/LocationMode;
    const-string v3, "Device_Sensors"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/baidu/trace/model/LocationMode;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/baidu/trace/model/LocationMode;->Device_Sensors:Lcom/baidu/trace/model/LocationMode;
    filled-new-array { v0, v1, v2 }, [Lcom/baidu/trace/model/LocationMode;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/model/LocationMode;->a:[Lcom/baidu/trace/model/LocationMode;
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

.method public static valueOf(Ljava/lang/String;)Lcom/baidu/trace/model/LocationMode;
  .registers 2
    const-class v0, Lcom/baidu/trace/model/LocationMode;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidu/trace/model/LocationMode;
    return-object p0
.end method

.method public static values()[Lcom/baidu/trace/model/LocationMode;
  .registers 1
    sget-object v0, Lcom/baidu/trace/model/LocationMode;->a:[Lcom/baidu/trace/model/LocationMode;
    invoke-virtual { v0 }, [Lcom/baidu/trace/model/LocationMode;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidu/trace/model/LocationMode;
    return-object v0
.end method
