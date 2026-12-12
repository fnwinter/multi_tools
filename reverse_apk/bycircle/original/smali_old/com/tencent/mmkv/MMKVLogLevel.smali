.class public final enum Lcom/tencent/mmkv/MMKVLogLevel;
.super Ljava/lang/Enum;
.source "MMKVLogLevel.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/tencent/mmkv/MMKVLogLevel;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/tencent/mmkv/MMKVLogLevel;

.field public final static enum LevelDebug:Lcom/tencent/mmkv/MMKVLogLevel;

.field public final static enum LevelError:Lcom/tencent/mmkv/MMKVLogLevel;

.field public final static enum LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;

.field public final static enum LevelNone:Lcom/tencent/mmkv/MMKVLogLevel;

.field public final static enum LevelWarning:Lcom/tencent/mmkv/MMKVLogLevel;

.method private static synthetic $values()[Lcom/tencent/mmkv/MMKVLogLevel;
  .registers 5
  .line 26
    sget-object v0, Lcom/tencent/mmkv/MMKVLogLevel;->LevelDebug:Lcom/tencent/mmkv/MMKVLogLevel;
    sget-object v1, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
    sget-object v2, Lcom/tencent/mmkv/MMKVLogLevel;->LevelWarning:Lcom/tencent/mmkv/MMKVLogLevel;
    sget-object v3, Lcom/tencent/mmkv/MMKVLogLevel;->LevelError:Lcom/tencent/mmkv/MMKVLogLevel;
    sget-object v4, Lcom/tencent/mmkv/MMKVLogLevel;->LevelNone:Lcom/tencent/mmkv/MMKVLogLevel;
    filled-new-array { v0, v1, v2, v3, v4 }, [Lcom/tencent/mmkv/MMKVLogLevel;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 3
  .line 30
    new-instance v0, Lcom/tencent/mmkv/MMKVLogLevel;
    const-string v1, "LevelDebug"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/tencent/mmkv/MMKVLogLevel;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/tencent/mmkv/MMKVLogLevel;->LevelDebug:Lcom/tencent/mmkv/MMKVLogLevel;
  .line 35
    new-instance v0, Lcom/tencent/mmkv/MMKVLogLevel;
    const-string v1, "LevelInfo"
    const/4 v2, 1
    invoke-direct { v0, v1, v2 }, Lcom/tencent/mmkv/MMKVLogLevel;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/tencent/mmkv/MMKVLogLevel;->LevelInfo:Lcom/tencent/mmkv/MMKVLogLevel;
  .line 40
    new-instance v0, Lcom/tencent/mmkv/MMKVLogLevel;
    const-string v1, "LevelWarning"
    const/4 v2, 2
    invoke-direct { v0, v1, v2 }, Lcom/tencent/mmkv/MMKVLogLevel;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/tencent/mmkv/MMKVLogLevel;->LevelWarning:Lcom/tencent/mmkv/MMKVLogLevel;
  .line 45
    new-instance v0, Lcom/tencent/mmkv/MMKVLogLevel;
    const-string v1, "LevelError"
    const/4 v2, 3
    invoke-direct { v0, v1, v2 }, Lcom/tencent/mmkv/MMKVLogLevel;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/tencent/mmkv/MMKVLogLevel;->LevelError:Lcom/tencent/mmkv/MMKVLogLevel;
  .line 51
    new-instance v0, Lcom/tencent/mmkv/MMKVLogLevel;
    const-string v1, "LevelNone"
    const/4 v2, 4
    invoke-direct { v0, v1, v2 }, Lcom/tencent/mmkv/MMKVLogLevel;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/tencent/mmkv/MMKVLogLevel;->LevelNone:Lcom/tencent/mmkv/MMKVLogLevel;
  .line 26
    invoke-static { }, Lcom/tencent/mmkv/MMKVLogLevel;->$values()[Lcom/tencent/mmkv/MMKVLogLevel;
    move-result-object v0
    sput-object v0, Lcom/tencent/mmkv/MMKVLogLevel;->$VALUES:[Lcom/tencent/mmkv/MMKVLogLevel;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      null,
      null
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 26
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/tencent/mmkv/MMKVLogLevel;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      null
    }
  .end annotation
  .registers 2
  .line 26
    const-class v0, Lcom/tencent/mmkv/MMKVLogLevel;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/tencent/mmkv/MMKVLogLevel;
    return-object p0
.end method

.method public static values()[Lcom/tencent/mmkv/MMKVLogLevel;
  .registers 1
  .line 26
    sget-object v0, Lcom/tencent/mmkv/MMKVLogLevel;->$VALUES:[Lcom/tencent/mmkv/MMKVLogLevel;
    invoke-virtual { v0 }, [Lcom/tencent/mmkv/MMKVLogLevel;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/tencent/mmkv/MMKVLogLevel;
    return-object v0
.end method
