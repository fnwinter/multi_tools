.class public final enum Lcom/baidu/trace/api/bos/BosObjectType;
.super Ljava/lang/Enum;

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/baidu/trace/api/bos/BosObjectType;",
    ">;"
  }
.end annotation

.field private final static synthetic a:[Lcom/baidu/trace/api/bos/BosObjectType;

.field public final static enum data:Lcom/baidu/trace/api/bos/BosObjectType;

.field public final static enum image:Lcom/baidu/trace/api/bos/BosObjectType;

.field public final static enum video:Lcom/baidu/trace/api/bos/BosObjectType;

.method static constructor <clinit>()V
  .registers 5
    new-instance v0, Lcom/baidu/trace/api/bos/BosObjectType;
    const-string v1, "data"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/baidu/trace/api/bos/BosObjectType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/baidu/trace/api/bos/BosObjectType;->data:Lcom/baidu/trace/api/bos/BosObjectType;
    new-instance v1, Lcom/baidu/trace/api/bos/BosObjectType;
    const-string v2, "image"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/baidu/trace/api/bos/BosObjectType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/baidu/trace/api/bos/BosObjectType;->image:Lcom/baidu/trace/api/bos/BosObjectType;
    new-instance v2, Lcom/baidu/trace/api/bos/BosObjectType;
    const-string/jumbo v3, "video"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/baidu/trace/api/bos/BosObjectType;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/baidu/trace/api/bos/BosObjectType;->video:Lcom/baidu/trace/api/bos/BosObjectType;
    filled-new-array { v0, v1, v2 }, [Lcom/baidu/trace/api/bos/BosObjectType;
    move-result-object v0
    sput-object v0, Lcom/baidu/trace/api/bos/BosObjectType;->a:[Lcom/baidu/trace/api/bos/BosObjectType;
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

.method public static valueOf(Ljava/lang/String;)Lcom/baidu/trace/api/bos/BosObjectType;
  .registers 2
    const-class v0, Lcom/baidu/trace/api/bos/BosObjectType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/baidu/trace/api/bos/BosObjectType;
    return-object p0
.end method

.method public static values()[Lcom/baidu/trace/api/bos/BosObjectType;
  .registers 1
    sget-object v0, Lcom/baidu/trace/api/bos/BosObjectType;->a:[Lcom/baidu/trace/api/bos/BosObjectType;
    invoke-virtual { v0 }, [Lcom/baidu/trace/api/bos/BosObjectType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/baidu/trace/api/bos/BosObjectType;
    return-object v0
.end method
