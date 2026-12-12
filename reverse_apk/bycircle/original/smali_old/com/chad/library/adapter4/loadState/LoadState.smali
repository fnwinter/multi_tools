.class public abstract Lcom/chad/library/adapter4/loadState/LoadState;
.super Ljava/lang/Object;
.source "LoadState.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/chad/library/adapter4/loadState/LoadState$Error;,
    Lcom/chad/library/adapter4/loadState/LoadState$Loading;,
    Lcom/chad/library/adapter4/loadState/LoadState$None;,
    Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u00086\u0018\u00002\u00020\u0001:\u0004\u0007\u0008\t\nB\u000f\u0008\u0004\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\u0082\u0001\u0004\u000b\u000c\r\u000e\u00a8\u0006\u000f"
  }
  d2 = {
    "Lcom/chad/library/adapter4/loadState/LoadState;",
    "",
    "endOfPaginationReached",
    "",
    "(Z)V",
    "getEndOfPaginationReached",
    "()Z",
    "Error",
    "Loading",
    "None",
    "NotLoading",
    "Lcom/chad/library/adapter4/loadState/LoadState$Error;",
    "Lcom/chad/library/adapter4/loadState/LoadState$Loading;",
    "Lcom/chad/library/adapter4/loadState/LoadState$None;",
    "Lcom/chad/library/adapter4/loadState/LoadState$NotLoading;",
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

.field private final endOfPaginationReached:Z

.method private constructor <init>(Z)V
  .registers 2
  .line 10
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 11
    iput-boolean p1, p0, Lcom/chad/library/adapter4/loadState/LoadState;->endOfPaginationReached:Z
    return-void
.end method

.method public synthetic constructor <init>(ZLkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 3
    invoke-direct { p0, p1 }, Lcom/chad/library/adapter4/loadState/LoadState;-><init>(Z)V
    return-void
.end method

.method public final getEndOfPaginationReached()Z
  .registers 2
  .line 11
    iget-boolean v0, p0, Lcom/chad/library/adapter4/loadState/LoadState;->endOfPaginationReached:Z
    return v0
.end method
