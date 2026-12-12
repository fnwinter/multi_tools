.class public final Lcom/chad/library/adapter4/loadState/LoadState$Error;
.super Lcom/chad/library/adapter4/loadState/LoadState;
.source "LoadState.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/chad/library/adapter4/loadState/LoadState;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Error"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000*\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0013\u0010\u0007\u001a\u00020\u00082\u0008\u0010\t\u001a\u0004\u0018\u00010\nH\u0096\u0002J\u0008\u0010\u000b\u001a\u00020\u000cH\u0016J\u0008\u0010\r\u001a\u00020\u000eH\u0016R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u00a8\u0006\u000f"
  }
  d2 = {
    "Lcom/chad/library/adapter4/loadState/LoadState$Error;",
    "Lcom/chad/library/adapter4/loadState/LoadState;",
    "error",
    "",
    "(Ljava/lang/Throwable;)V",
    "getError",
    "()Ljava/lang/Throwable;",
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

.field private final error:Ljava/lang/Throwable;

.method public constructor <init>(Ljava/lang/Throwable;)V
  .registers 4
    const-string v0, "error"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
    const/4 v1, 0
  .line 95
    invoke-direct { p0, v0, v1 }, Lcom/chad/library/adapter4/loadState/LoadState;-><init>(ZLkotlin/jvm/internal/DefaultConstructorMarker;)V
  .line 94
    iput-object p1, p0, Lcom/chad/library/adapter4/loadState/LoadState$Error;->error:Ljava/lang/Throwable;
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 4
  .line 97
    instance-of v0, p1, Lcom/chad/library/adapter4/loadState/LoadState$Error;
    if-eqz v0, :L0
  .line 98
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/LoadState$Error;->getEndOfPaginationReached()Z
    move-result v0
    check-cast p1, Lcom/chad/library/adapter4/loadState/LoadState$Error;
    invoke-virtual { p1 }, Lcom/chad/library/adapter4/loadState/LoadState$Error;->getEndOfPaginationReached()Z
    move-result v1
    if-ne v0, v1, :L0
  .line 99
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/LoadState$Error;->error:Ljava/lang/Throwable;
    iget-object p1, p1, Lcom/chad/library/adapter4/loadState/LoadState$Error;->error:Ljava/lang/Throwable;
    invoke-static { v0, p1 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public final getError()Ljava/lang/Throwable;
  .registers 2
  .line 94
    iget-object v0, p0, Lcom/chad/library/adapter4/loadState/LoadState$Error;->error:Ljava/lang/Throwable;
    return-object v0
.end method

.method public hashCode()I
  .registers 3
  .line 103
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/LoadState$Error;->getEndOfPaginationReached()Z
    move-result v0
    invoke-static { v0 }, Ljava/lang/Boolean;->hashCode(Z)I
    move-result v0
    iget-object v1, p0, Lcom/chad/library/adapter4/loadState/LoadState$Error;->error:Ljava/lang/Throwable;
    invoke-virtual { v1 }, Ljava/lang/Throwable;->hashCode()I
    move-result v1
    add-int/2addr v0, v1
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 107
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Error(endOfPaginationReached="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/chad/library/adapter4/loadState/LoadState$Error;->getEndOfPaginationReached()Z
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", error="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/chad/library/adapter4/loadState/LoadState$Error;->error:Ljava/lang/Throwable;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const/16 v1, 41
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
