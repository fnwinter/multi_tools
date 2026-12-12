.class public final Lio/reactivex/rxjava3/exceptions/Exceptions;
.super Ljava/lang/Object;
.source "Exceptions.java"

.method private constructor <init>()V
  .registers 3
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 27
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "No instances!"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static propagate(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "t"
    }
  .end annotation
  .registers 1
  .line 46
    invoke-static { p0 }, Lio/reactivex/rxjava3/internal/util/ExceptionHelper;->wrapOrThrow(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;
    move-result-object p0
    throw p0
.end method

.method public static throwIfFatal(Ljava/lang/Throwable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "t"
    }
  .end annotation
  .registers 2
  .line 68
    instance-of v0, p0, Ljava/lang/VirtualMachineError;
    if-nez v0, :L2
  .line 70
    instance-of v0, p0, Ljava/lang/ThreadDeath;
    if-nez v0, :L1
  .line 72
    instance-of v0, p0, Ljava/lang/LinkageError;
    if-nez v0, :L0
    return-void
  :L0
  .line 73
    check-cast p0, Ljava/lang/LinkageError;
    throw p0
  :L1
  .line 71
    check-cast p0, Ljava/lang/ThreadDeath;
    throw p0
  :L2
  .line 69
    check-cast p0, Ljava/lang/VirtualMachineError;
    throw p0
.end method
