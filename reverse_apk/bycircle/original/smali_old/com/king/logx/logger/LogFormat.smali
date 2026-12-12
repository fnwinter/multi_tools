.class public final enum Lcom/king/logx/logger/LogFormat;
.super Ljava/lang/Enum;
.source "ILogger.kt"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/king/logx/logger/LogFormat;",
    ">;"
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0004\u0008\u0086\u0001\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002j\u0002\u0008\u0003j\u0002\u0008\u0004\u00a8\u0006\u0005"
  }
  d2 = {
    "Lcom/king/logx/logger/LogFormat;",
    "",
    "(Ljava/lang/String;I)V",
    "PRETTY",
    "PLAIN",
    "logx_release"
  }
  k = 1
  mv = {
    1,
    8,
    0
  }
  xi = 48
.end annotation

.field private final static synthetic $VALUES:[Lcom/king/logx/logger/LogFormat;

.field public final static enum PLAIN:Lcom/king/logx/logger/LogFormat;

.field public final static enum PRETTY:Lcom/king/logx/logger/LogFormat;

.method private final static synthetic $values()[Lcom/king/logx/logger/LogFormat;
  .registers 2
    sget-object v0, Lcom/king/logx/logger/LogFormat;->PRETTY:Lcom/king/logx/logger/LogFormat;
    sget-object v1, Lcom/king/logx/logger/LogFormat;->PLAIN:Lcom/king/logx/logger/LogFormat;
    filled-new-array { v0, v1 }, [Lcom/king/logx/logger/LogFormat;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 211
    new-instance v0, Lcom/king/logx/logger/LogFormat;
    const-string v1, "PRETTY"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/king/logx/logger/LogFormat;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/king/logx/logger/LogFormat;->PRETTY:Lcom/king/logx/logger/LogFormat;
  .line 224
    new-instance v0, Lcom/king/logx/logger/LogFormat;
    const-string v1, "PLAIN"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/king/logx/logger/LogFormat;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/king/logx/logger/LogFormat;->PLAIN:Lcom/king/logx/logger/LogFormat;
    invoke-static { }, Lcom/king/logx/logger/LogFormat;->$values()[Lcom/king/logx/logger/LogFormat;
    move-result-object v0
    sput-object v0, Lcom/king/logx/logger/LogFormat;->$VALUES:[Lcom/king/logx/logger/LogFormat;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 192
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/king/logx/logger/LogFormat;
  .registers 2
    const-class v0, Lcom/king/logx/logger/LogFormat;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/king/logx/logger/LogFormat;
    return-object p0
.end method

.method public static values()[Lcom/king/logx/logger/LogFormat;
  .registers 1
    sget-object v0, Lcom/king/logx/logger/LogFormat;->$VALUES:[Lcom/king/logx/logger/LogFormat;
    invoke-virtual { v0 }, [Ljava/lang/Object;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/king/logx/logger/LogFormat;
    return-object v0
.end method
