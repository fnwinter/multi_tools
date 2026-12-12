.class public final Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
.super Lcom/chad/library/adapter4/loadState/LoadState;
.source "LoadState.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/chad/library/adapter4/loadState/LoadState;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "NotLoading"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/chad/library/adapter4/loadState/LoadState$NotLoading$Companion;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000&\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0018\u0000 \u000c2\u00020\u0001:\u0001\u000cB\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0013\u0010\u0005\u001a\u00020\u00032\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0007H\u0096\u0002J\u0008\u0010\u0008\u001a\u00020\tH\u0016J\u0008\u0010\n\u001a\u00020\u000bH\u0016\u00a8\u0006\r"
  }
  d2 = {
    "Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;",
    "Lcom/chad/library/adapter4/loadState/LoadState;",
    "endOfPaginationReached",
    "",
    "(Z)V",
    "equals",
    "other",
    "",
    "hashCode",
    "",
    "toString",
    "",
    "Companion",
    "com.github.CymChad.brvah"
  }
  k = 1
  mv = {
    1,
    9,
    0
  }
  xi = 48
.end annotation

.field public final static Companion:Lcom/chad/library/adapter4/loadState/LoadState$NotLoading$Companion;

.field private final static Complete:Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;

.field private final static Incomplete:Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading$Companion;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    sput-object v0, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;->Companion:Lcom/chad/library/adapter4/loadState/LoadState$NotLoading$Companion;
  .line 59
    new-instance v0, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
    const/4 v1, 1
    invoke-direct { v0, v1 }, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;-><init>(Z)V
    sput-object v0, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;->Complete:Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
  .line 62
    new-instance v0, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;-><init>(Z)V
    sput-object v0, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;->Incomplete:Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
    return-void
.end method

.method public constructor <init>(Z)V
  .registers 3
    const/4 v0, 0
  .line 43
    invoke-direct { p0, p1, v0 }, Lcom/chad/library/adapter4/loadState/LoadState;-><init>(ZLkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public final static synthetic access$getComplete$cp()Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
  .registers 1
  .line 41
    sget-object v0, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;->Complete:Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
    return-object v0
.end method

.method public final static synthetic access$getIncomplete$cp()Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
  .registers 1
  .line 41
    sget-object v0, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;->Incomplete:Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
    return-object v0
.end method

.method public final static getComplete()Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
  .registers 1
    sget-object v0, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;->Companion:Lcom/chad/library/adapter4/loadState/LoadState$NotLoading$Companion;
    invoke-virtual { v0 }, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading$Companion;->getComplete()Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
    move-result-object v0
    return-object v0
.end method

.method public final static getIncomplete()Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
  .registers 1
    sget-object v0, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;->Companion:Lcom/chad/library/adapter4/loadState/LoadState$NotLoading$Companion;
    invoke-virtual { v0 }, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading$Companion;->getIncomplete()Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
    move-result-object v0
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 3
  .line 49
    instance-of v0, p1, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
    if-eqz v0, :L0
  .line 50
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;->getEndOfPaginationReached()Z
    move-result v0
    check-cast p1, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;->getEndOfPaginationReached()Z
    move-result p1
    if-ne v0, p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public hashCode()I
  .registers 2
  .line 54
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;->getEndOfPaginationReached()Z
    move-result v0
    invoke-static { v0 }, Ljava/lang/Boolean;->hashCode(Z)I
    move-result v0
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 45
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "NotLoading(endOfPaginationReached="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;->getEndOfPaginationReached()Z
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 41
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
