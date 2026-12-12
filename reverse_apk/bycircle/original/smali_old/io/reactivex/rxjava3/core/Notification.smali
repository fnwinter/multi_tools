.class public final Lio/reactivex/rxjava3/core/Notification;
.super Ljava/lang/Object;
.source "Notification.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.field final static COMPLETE:Lio/reactivex/rxjava3/core/Notification;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lio/reactivex/rxjava3/core/Notification<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field final value:Ljava/lang/Object;

.method static constructor <clinit>()V
  .registers 2
  .line 160
    new-instance v0, Lio/reactivex/rxjava3/core/Notification;
    const/4 v1, 0
    invoke-direct { v0, v1 }, Lio/reactivex/rxjava3/core/Notification;-><init>(Ljava/lang/Object;)V
    sput-object v0, Lio/reactivex/rxjava3/core/Notification;->COMPLETE:Lio/reactivex/rxjava3/core/Notification;
    return-void
.end method

.method private constructor <init>(Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .registers 2
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 31
    iput-object p1, p0, Lio/reactivex/rxjava3/core/Notification;->value:Ljava/lang/Object;
    return-void
.end method

.method public static createOnComplete()Lio/reactivex/rxjava3/core/Notification;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">()",
      "Lio/reactivex/rxjava3/core/Notification<",
      "TT;>;"
    }
  .end annotation
  .registers 1
  .line 156
    sget-object v0, Lio/reactivex/rxjava3/core/Notification;->COMPLETE:Lio/reactivex/rxjava3/core/Notification;
    return-object v0
.end method

.method public static createOnError(Ljava/lang/Throwable;)Lio/reactivex/rxjava3/core/Notification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "error"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Throwable;",
      ")",
      "Lio/reactivex/rxjava3/core/Notification<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 143
    const-string v0, "error is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 144
    new-instance v0, Lio/reactivex/rxjava3/core/Notification;
    invoke-static { p0 }, Lio/reactivex/rxjava3/internal/util/NotificationLite;->error(Ljava/lang/Throwable;)Ljava/lang/Object;
    move-result-object p0
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/core/Notification;-><init>(Ljava/lang/Object;)V
    return-object v0
.end method

.method public static createOnNext(Ljava/lang/Object;)Lio/reactivex/rxjava3/core/Notification;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "value"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(TT;)",
      "Lio/reactivex/rxjava3/core/Notification<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 130
    const-string v0, "value is null"
    invoke-static { p0, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 131
    new-instance v0, Lio/reactivex/rxjava3/core/Notification;
    invoke-direct { v0, p0 }, Lio/reactivex/rxjava3/core/Notification;-><init>(Ljava/lang/Object;)V
    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "obj"
    }
  .end annotation
  .registers 3
  .line 96
    instance-of v0, p1, Lio/reactivex/rxjava3/core/Notification;
    if-eqz v0, :L0
  .line 97
    check-cast p1, Lio/reactivex/rxjava3/core/Notification;
  .line 98
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Notification;->value:Ljava/lang/Object;
    iget-object p1, p1, Lio/reactivex/rxjava3/core/Notification;->value:Ljava/lang/Object;
    invoke-static { v0, p1 }, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result p1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public getError()Ljava/lang/Throwable;
  .registers 3
  .line 87
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Notification;->value:Ljava/lang/Object;
  .line 88
    invoke-static { v0 }, Lio/reactivex/rxjava3/internal/util/NotificationLite;->isError(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 89
    invoke-static { v0 }, Lio/reactivex/rxjava3/internal/util/NotificationLite;->getError(Ljava/lang/Object;)Ljava/lang/Throwable;
    move-result-object v0
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 2
  .line 72
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Notification;->value:Ljava/lang/Object;
    if-eqz v0, :L0
  .line 73
    invoke-static { v0 }, Lio/reactivex/rxjava3/internal/util/NotificationLite;->isError(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 74
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Notification;->value:Ljava/lang/Object;
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method public hashCode()I
  .registers 2
  .line 105
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Notification;->value:Ljava/lang/Object;
    if-eqz v0, :L0
  .line 106
    invoke-virtual { v0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isOnComplete()Z
  .registers 2
  .line 39
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Notification;->value:Ljava/lang/Object;
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public isOnError()Z
  .registers 2
  .line 49
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Notification;->value:Ljava/lang/Object;
    invoke-static { v0 }, Lio/reactivex/rxjava3/internal/util/NotificationLite;->isError(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public isOnNext()Z
  .registers 2
  .line 59
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Notification;->value:Ljava/lang/Object;
    if-eqz v0, :L0
  .line 60
    invoke-static { v0 }, Lio/reactivex/rxjava3/internal/util/NotificationLite;->isError(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public toString()Ljava/lang/String;
  .registers 5
  .line 111
    iget-object v0, p0, Lio/reactivex/rxjava3/core/Notification;->value:Ljava/lang/Object;
    if-nez v0, :L0
  .line 113
    const-string v0, "OnCompleteNotification"
    return-object v0
  :L0
  .line 115
    invoke-static { v0 }, Lio/reactivex/rxjava3/internal/util/NotificationLite;->isError(Ljava/lang/Object;)Z
    move-result v1
    const-string v2, "]"
    if-eqz v1, :L1
  .line 116
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v3, "OnErrorNotification["
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { v0 }, Lio/reactivex/rxjava3/internal/util/NotificationLite;->getError(Ljava/lang/Object;)Ljava/lang/Throwable;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L1
  .line 118
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "OnNextNotification["
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lio/reactivex/rxjava3/core/Notification;->value:Ljava/lang/Object;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
