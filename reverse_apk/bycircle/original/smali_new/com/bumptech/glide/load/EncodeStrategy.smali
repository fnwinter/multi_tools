.class public final enum Lcom/bumptech/glide/load/EncodeStrategy;
.super Ljava/lang/Enum;
.source "EncodeStrategy.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/bumptech/glide/load/EncodeStrategy;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/bumptech/glide/load/EncodeStrategy;

.field public final static enum NONE:Lcom/bumptech/glide/load/EncodeStrategy;

.field public final static enum SOURCE:Lcom/bumptech/glide/load/EncodeStrategy;

.field public final static enum TRANSFORMED:Lcom/bumptech/glide/load/EncodeStrategy;

.method static constructor <clinit>()V
  .registers 5
  .line 11
    new-instance v0, Lcom/bumptech/glide/load/EncodeStrategy;
    const-string v1, "SOURCE"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/bumptech/glide/load/EncodeStrategy;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/bumptech/glide/load/EncodeStrategy;->SOURCE:Lcom/bumptech/glide/load/EncodeStrategy;
  .line 14
    new-instance v1, Lcom/bumptech/glide/load/EncodeStrategy;
    const-string v2, "TRANSFORMED"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/bumptech/glide/load/EncodeStrategy;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/bumptech/glide/load/EncodeStrategy;->TRANSFORMED:Lcom/bumptech/glide/load/EncodeStrategy;
  .line 17
    new-instance v2, Lcom/bumptech/glide/load/EncodeStrategy;
    const-string v3, "NONE"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/bumptech/glide/load/EncodeStrategy;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/bumptech/glide/load/EncodeStrategy;->NONE:Lcom/bumptech/glide/load/EncodeStrategy;
  .line 6
    filled-new-array { v0, v1, v2 }, [Lcom/bumptech/glide/load/EncodeStrategy;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/load/EncodeStrategy;->$VALUES:[Lcom/bumptech/glide/load/EncodeStrategy;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 6
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bumptech/glide/load/EncodeStrategy;
  .registers 2
  .line 6
    const-class v0, Lcom/bumptech/glide/load/EncodeStrategy;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/bumptech/glide/load/EncodeStrategy;
    return-object p0
.end method

.method public static values()[Lcom/bumptech/glide/load/EncodeStrategy;
  .registers 1
  .line 6
    sget-object v0, Lcom/bumptech/glide/load/EncodeStrategy;->$VALUES:[Lcom/bumptech/glide/load/EncodeStrategy;
    invoke-virtual { v0 }, [Lcom/bumptech/glide/load/EncodeStrategy;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/bumptech/glide/load/EncodeStrategy;
    return-object v0
.end method
