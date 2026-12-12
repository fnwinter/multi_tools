.class final enum Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
.super Ljava/lang/Enum;
.source "DecodeJob.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/load/engine/DecodeJob;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16410
  name = "Stage"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/bumptech/glide/load/engine/DecodeJob$Stage;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/bumptech/glide/load/engine/DecodeJob$Stage;

.field public final static enum DATA_CACHE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;

.field public final static enum ENCODE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;

.field public final static enum FINISHED:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;

.field public final static enum INITIALIZE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;

.field public final static enum RESOURCE_CACHE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;

.field public final static enum SOURCE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;

.method static constructor <clinit>()V
  .registers 8
  .line 746
    new-instance v0, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    const-string v1, "INITIALIZE"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->INITIALIZE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
  .line 748
    new-instance v1, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    const-string v2, "RESOURCE_CACHE"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->RESOURCE_CACHE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
  .line 750
    new-instance v2, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    const-string v3, "DATA_CACHE"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->DATA_CACHE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
  .line 752
    new-instance v3, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    const-string v4, "SOURCE"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->SOURCE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
  .line 754
    new-instance v4, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    const-string v5, "ENCODE"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->ENCODE:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
  .line 756
    new-instance v5, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    const-string v6, "FINISHED"
    const/4 v7, 5
    invoke-direct { v5, v6, v7 }, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;-><init>(Ljava/lang/String;I)V
    sput-object v5, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->FINISHED:Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
  .line 744
    filled-new-array/range { v0 .. v5 }, [Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->$VALUES:[Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 744
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
  .registers 2
  .line 744
    const-class v0, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    return-object p0
.end method

.method public static values()[Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
  .registers 1
  .line 744
    sget-object v0, Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->$VALUES:[Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    invoke-virtual { v0 }, [Lcom/bumptech/glide/load/engine/DecodeJob$Stage;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/bumptech/glide/load/engine/DecodeJob$Stage;
    return-object v0
.end method
