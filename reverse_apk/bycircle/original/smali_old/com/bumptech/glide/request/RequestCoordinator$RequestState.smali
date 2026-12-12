.class public final enum Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
.super Ljava/lang/Enum;
.source "RequestCoordinator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/bumptech/glide/request/RequestCoordinator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "RequestState"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/bumptech/glide/request/RequestCoordinator$RequestState;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/bumptech/glide/request/RequestCoordinator$RequestState;

.field public final static enum CLEARED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;

.field public final static enum FAILED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;

.field public final static enum PAUSED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;

.field public final static enum RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;

.field public final static enum SUCCESS:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;

.field private final isComplete:Z

.method static constructor <clinit>()V
  .registers 8
  .line 52
    new-instance v0, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    const-string v1, "RUNNING"
    const/4 v2, 0
    invoke-direct { v0, v1, v2, v2 }, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;-><init>(Ljava/lang/String;IZ)V
    sput-object v0, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->RUNNING:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 53
    new-instance v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    const-string v3, "PAUSED"
    const/4 v4, 1
    invoke-direct { v1, v3, v4, v2 }, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;-><init>(Ljava/lang/String;IZ)V
    sput-object v1, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->PAUSED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 54
    new-instance v3, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    const-string v5, "CLEARED"
    const/4 v6, 2
    invoke-direct { v3, v5, v6, v2 }, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;-><init>(Ljava/lang/String;IZ)V
    sput-object v3, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->CLEARED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 55
    new-instance v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    const-string v5, "SUCCESS"
    const/4 v6, 3
    invoke-direct { v2, v5, v6, v4 }, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;-><init>(Ljava/lang/String;IZ)V
    sput-object v2, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->SUCCESS:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 56
    new-instance v5, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    const-string v6, "FAILED"
    const/4 v7, 4
    invoke-direct { v5, v6, v7, v4 }, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;-><init>(Ljava/lang/String;IZ)V
    sput-object v5, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->FAILED:Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .line 51
    filled-new-array { v0, v1, v3, v2, v5 }, [Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    move-result-object v0
    sput-object v0, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->$VALUES:[Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IZ)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(Z)V"
    }
  .end annotation
  .registers 4
  .line 60
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 62
    iput-boolean p3, p0, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->isComplete:Z
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .registers 2
  .line 51
    const-class v0, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    return-object p0
.end method

.method public static values()[Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
  .registers 1
  .line 51
    sget-object v0, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->$VALUES:[Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    invoke-virtual { v0 }, [Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/bumptech/glide/request/RequestCoordinator$RequestState;
    return-object v0
.end method

.method isComplete()Z
  .registers 2
  .line 66
    iget-boolean v0, p0, Lcom/bumptech/glide/request/RequestCoordinator$RequestState;->isComplete:Z
    return v0
.end method
