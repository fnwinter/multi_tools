.class public final Lcom/chad/library/adapter4/loadState/LoadState$Loading;
.super Lcom/chad/library/adapter4/loadState/LoadState;
.source "LoadState.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/chad/library/adapter4/loadState/LoadState;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Loading"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0013\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0096\u0002J\u0008\u0010\u0007\u001a\u00020\u0008H\u0016J\u0008\u0010\t\u001a\u00020\nH\u0016\u00a8\u0006\u000b"
  }
  d2 = {
    "Lcom/chad/library/adapter4/loadState/LoadState$Loading;",
    "Lcom/chad/library/adapter4/loadState/LoadState;",
    "()V",
    "equals",
    "",
    "other",
    "",
    "hashCode",
    "",
    "toString",
    "",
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

.field public final static INSTANCE:Lcom/chad/library/adapter4/loadState/LoadState$Loading;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/chad/library/adapter4/loadState/LoadState$Loading;
    invoke-direct { v0 }, Lcom/chad/library/adapter4/loadState/LoadState$Loading;-><init>()V
    sput-object v0, Lcom/chad/library/adapter4/loadState/LoadState$Loading;->INSTANCE:Lcom/chad/library/adapter4/loadState/LoadState$Loading;
    return-void
.end method

.method private constructor <init>()V
  .registers 3
    const/4 v0, 0
    const/4 v1, 0
  .line 71
    invoke-direct { p0, v0, v1 }, Lcom/chad/library/adapter4/loadState/LoadState;-><init>(ZLkotlin/jvm/internal/DefaultConstructorMarker;)V
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 3
  .line 77
    instance-of v0, p1, Lcom/chad/library/adapter4/loadState/LoadState$Loading;
    if-eqz v0, :L0
  .line 78
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/LoadState$Loading;->getEndOfPaginationReached()Z
    move-result v0
    check-cast p1, Lcom/chad/library/adapter4/loadState/LoadState$Loading;
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/LoadState$Loading;->getEndOfPaginationReached()Z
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
  .line 82
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/LoadState$Loading;->getEndOfPaginationReached()Z
    move-result v0
    invoke-static { v0 }, Ljava/lang/Boolean;->hashCode(Z)I
    move-result v0
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 73
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Loading(endOfPaginationReached="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/LoadState$Loading;->getEndOfPaginationReached()Z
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
