.class final enum Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
.super Ljava/lang/Enum;
.source "DecodeJob.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/DecodeJob;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16410
  name = "RunReason"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;

.field public final static enum DECODE_DATA:Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;

.field public final static enum INITIALIZE:Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;

.field public final static enum SWITCH_TO_SOURCE_SERVICE:Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;

.method static constructor <clinit>()V
  .registers 5
  .line 733
    new-instance v0, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
    const-string v1, "INITIALIZE"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;->INITIALIZE:Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
  .line 735
    new-instance v1, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
    const-string v2, "SWITCH_TO_SOURCE_SERVICE"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;->SWITCH_TO_SOURCE_SERVICE:Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
  .line 740
    new-instance v2, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
    const-string v3, "DECODE_DATA"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;->DECODE_DATA:Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
  .line 731
    filled-new-array { v0, v1, v2 }, [Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;->$VALUES:[Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 731
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
  .registers 2
  .line 731
    const-class v0, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
    return-object p0
.end method

.method public static values()[Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
  .registers 1
  .line 731
    sget-object v0, Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;->$VALUES:[Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
    invoke-virtual { v0 }, [Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/bumptech/glide/load/engine/DecodeJob$RunReason;
    return-object v0
.end method
