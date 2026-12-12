.class public final Lio/reactivex/rxjava3/disposables/CompositeDisposable;
.super Ljava/lang/Object;
.implements Lio/reactivex/rxjava3/disposables/Disposable;
.implements Lio/reactivex/rxjava3/disposables/DisposableContainer;
.source "CompositeDisposable.java"

.field volatile disposed:Z

.field resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lio/reactivex/rxjava3/internal/util/OpenHashSet<",
      "Lio/reactivex/rxjava3/disposables/Disposable;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/lang/Iterable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "disposables"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Iterable<",
      "+",
      "Lio/reactivex/rxjava3/disposables/Disposable;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 57
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 58
    const-string v0, "disposables is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 59
    new-instance v0, Lio/reactivex/rxjava3/internal/util/OpenHashSet;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/internal/util/OpenHashSet;-><init>()V
    iput-object v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
  .line 60
    invoke-interface { p1 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lio/reactivex/rxjava3/disposables/Disposable;
  .line 61
    const-string v1, "A Disposable item in the disposables sequence is null"
    invoke-static { v0, v1 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 62
    iget-object v1, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
    invoke-virtual { v1, v0 }, Lio/reactivex/rxjava3/internal/util/OpenHashSet;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
    return-void
.end method

.method public varargs constructor <init>([Lio/reactivex/rxjava3/disposables/Disposable;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "disposables"
    }
  .end annotation
  .registers 6
  .line 43
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 44
    const-string v0, "disposables is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 45
    new-instance v0, Lio/reactivex/rxjava3/internal/util/OpenHashSet;
    array-length v1, p1
    add-int/lit8 v1, v1, 1
    invoke-direct { v0, v1 }, Lio/reactivex/rxjava3/internal/util/OpenHashSet;-><init>(I)V
    iput-object v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
  .line 46
    array-length v0, p1
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
    aget-object v2, p1, v1
  .line 47
    const-string v3, "A Disposable in the disposables array is null"
    invoke-static { v2, v3 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 48
    iget-object v3, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
    invoke-virtual { v3, v2 }, Lio/reactivex/rxjava3/internal/util/OpenHashSet;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method public add(Lio/reactivex/rxjava3/disposables/Disposable;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "disposable"
    }
  .end annotation
  .catchall { :L0 .. :L4 } :L3
  .registers 3
  .line 98
    const-string v0, "disposable is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 99
    iget-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
    if-nez v0, :L5
  .line 100
    monitor-enter p0
  :L0
  .line 101
    iget-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
    if-nez v0, :L2
  .line 102
    iget-object v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
    if-nez v0, :L1
  .line 104
    new-instance v0, Lio/reactivex/rxjava3/internal/util/OpenHashSet;
    invoke-direct { v0 }, Lio/reactivex/rxjava3/internal/util/OpenHashSet;-><init>()V
  .line 105
    iput-object v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
  :L1
  .line 107
    invoke-virtual { v0, p1 }, Lio/reactivex/rxjava3/internal/util/OpenHashSet;->add(Ljava/lang/Object;)Z
  .line 108
    monitor-exit p0
    const/4 p1, 1
    return p1
  :L2
  .line 110
    monitor-exit p0
    goto :L5
  :L3
    move-exception p1
    monitor-exit p0
  :L4
    throw p1
  :L5
  .line 112
    invoke-interface { p1 }, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V
    const/4 p1, 0
    return p1
.end method

.method public varargs addAll([Lio/reactivex/rxjava3/disposables/Disposable;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "disposables"
    }
  .end annotation
  .catchall { :L0 .. :L6 } :L5
  .registers 8
  .line 124
    const-string v0, "disposables is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 125
    iget-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
    const/4 v1, 0
    if-nez v0, :L7
  .line 126
    monitor-enter p0
  :L0
  .line 127
    iget-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
    if-nez v0, :L4
  .line 128
    iget-object v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
    const/4 v2, 1
    if-nez v0, :L1
  .line 130
    new-instance v0, Lio/reactivex/rxjava3/internal/util/OpenHashSet;
    array-length v3, p1
    add-int/2addr v3, v2
    invoke-direct { v0, v3 }, Lio/reactivex/rxjava3/internal/util/OpenHashSet;-><init>(I)V
  .line 131
    iput-object v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
  :L1
  .line 133
    array-length v3, p1
  :L2
    if-ge v1, v3, :L3
    aget-object v4, p1, v1
  .line 134
    const-string v5, "A Disposable in the disposables array is null"
    invoke-static { v4, v5 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 135
    invoke-virtual { v0, v4 }, Lio/reactivex/rxjava3/internal/util/OpenHashSet;->add(Ljava/lang/Object;)Z
    add-int/lit8 v1, v1, 1
    goto :L2
  :L3
  .line 137
    monitor-exit p0
    return v2
  :L4
  .line 139
    monitor-exit p0
    goto :L7
  :L5
    move-exception p1
    monitor-exit p0
  :L6
    throw p1
  :L7
  .line 141
    array-length v0, p1
    move v2, v1
  :L8
    if-ge v2, v0, :L9
    aget-object v3, p1, v2
  .line 142
    invoke-interface { v3 }, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V
    add-int/lit8 v2, v2, 1
    goto :L8
  :L9
    return v1
.end method

.method public clear()V
  .catchall { :L1 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 3
  .line 193
    iget-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 197
    monitor-enter p0
  :L1
  .line 198
    iget-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
    if-eqz v0, :L2
  .line 199
    monitor-exit p0
    return-void
  :L2
  .line 202
    iget-object v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
    const/4 v1, 0
  .line 203
    iput-object v1, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
  .line 204
    monitor-exit p0
  :L3
  .line 206
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose(Lio/reactivex/rxjava3/internal/util/OpenHashSet;)V
    return-void
  :L4
    move-exception v0
  :L5
  .line 204
    monitor-exit p0
  :L6
    throw v0
.end method

.method public delete(Lio/reactivex/rxjava3/disposables/Disposable;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "disposable"
    }
  .end annotation
  .catchall { :L1 .. :L6 } :L5
  .registers 4
  .line 172
    const-string v0, "disposable is null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 173
    iget-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 176
    monitor-enter p0
  :L1
  .line 177
    iget-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
    if-eqz v0, :L2
  .line 178
    monitor-exit p0
    return v1
  :L2
  .line 181
    iget-object v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
    if-eqz v0, :L4
  .line 182
    invoke-virtual { v0, p1 }, Lio/reactivex/rxjava3/internal/util/OpenHashSet;->remove(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L3
    goto :L4
  :L3
  .line 185
    monitor-exit p0
    const/4 p1, 1
    return p1
  :L4
  .line 183
    monitor-exit p0
    return v1
  :L5
    move-exception p1
  .line 185
    monitor-exit p0
  :L6
    throw p1
.end method

.method public dispose()V
  .catchall { :L1 .. :L3 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 3
  .line 68
    iget-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
    if-eqz v0, :L0
    return-void
  :L0
  .line 72
    monitor-enter p0
  :L1
  .line 73
    iget-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
    if-eqz v0, :L2
  .line 74
    monitor-exit p0
    return-void
  :L2
    const/4 v0, 1
  .line 76
    iput-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
  .line 77
    iget-object v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
    const/4 v1, 0
  .line 78
    iput-object v1, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
  .line 79
    monitor-exit p0
  :L3
  .line 81
    invoke-virtual { p0, v0 }, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->dispose(Lio/reactivex/rxjava3/internal/util/OpenHashSet;)V
    return-void
  :L4
    move-exception v0
  :L5
  .line 79
    monitor-exit p0
  :L6
    throw v0
.end method

.method dispose(Lio/reactivex/rxjava3/internal/util/OpenHashSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "set"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lio/reactivex/rxjava3/internal/util/OpenHashSet<",
      "Lio/reactivex/rxjava3/disposables/Disposable;",
      ">;)V"
    }
  .end annotation
  .catchall { :L2 .. :L3 } :L4
  .registers 8
    if-nez p1, :L0
    return-void
  :L0
  .line 236
    invoke-virtual { p1 }, Lio/reactivex/rxjava3/internal/util/OpenHashSet;->keys()[Ljava/lang/Object;
    move-result-object p1
  .line 237
    array-length v0, p1
    const/4 v1, 0
    const/4 v2, 0
    move v3, v1
  :L1
    if-ge v3, v0, :L7
    aget-object v4, p1, v3
  .line 238
    instance-of v5, v4, Lio/reactivex/rxjava3/disposables/Disposable;
    if-eqz v5, :L6
  :L2
  .line 240
    check-cast v4, Lio/reactivex/rxjava3/disposables/Disposable;
    invoke-interface { v4 }, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V
  :L3
    goto :L6
  :L4
    move-exception v4
  .line 242
    invoke-static { v4 }, Lio/reactivex/rxjava3/exceptions/Exceptions;->throwIfFatal(Ljava/lang/Throwable;)V
    if-nez v2, :L5
  .line 244
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  :L5
  .line 246
    invoke-interface { v2, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L6
    add-int/lit8 v3, v3, 1
    goto :L1
  :L7
    if-eqz v2, :L9
  .line 251
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result p1
    const/4 v0, 1
    if-ne p1, v0, :L8
  .line 252
    invoke-interface { v2, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Throwable;
    invoke-static { p1 }, Lio/reactivex/rxjava3/internal/util/ExceptionHelper;->wrapOrThrow(Ljava/lang/Throwable;)Ljava/lang/RuntimeException;
    move-result-object p1
    throw p1
  :L8
  .line 254
    new-instance p1, Lio/reactivex/rxjava3/exceptions/CompositeException;
    invoke-direct { p1, v2 }, Lio/reactivex/rxjava3/exceptions/CompositeException;-><init>(Ljava/lang/Iterable;)V
    throw p1
  :L9
    return-void
.end method

.method public isDisposed()Z
  .registers 2
  .line 86
    iget-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
    return v0
.end method

.method public remove(Lio/reactivex/rxjava3/disposables/Disposable;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "disposable"
    }
  .end annotation
  .registers 3
  .line 156
    invoke-virtual { p0, p1 }, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->delete(Lio/reactivex/rxjava3/disposables/Disposable;)Z
    move-result v0
    if-eqz v0, :L0
  .line 157
    invoke-interface { p1 }, Lio/reactivex/rxjava3/disposables/Disposable;->dispose()V
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method

.method public size()I
  .catchall { :L1 .. :L5 } :L4
  .registers 3
  .line 214
    iget-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
    const/4 v1, 0
    if-eqz v0, :L0
    return v1
  :L0
  .line 217
    monitor-enter p0
  :L1
  .line 218
    iget-boolean v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->disposed:Z
    if-eqz v0, :L2
  .line 219
    monitor-exit p0
    return v1
  :L2
  .line 221
    iget-object v0, p0, Lio/reactivex/rxjava3/disposables/CompositeDisposable;->resources:Lio/reactivex/rxjava3/internal/util/OpenHashSet;
    if-eqz v0, :L3
  .line 222
    invoke-virtual { v0 }, Lio/reactivex/rxjava3/internal/util/OpenHashSet;->size()I
    move-result v1
  :L3
    monitor-exit p0
    return v1
  :L4
    move-exception v0
  .line 223
    monitor-exit p0
  :L5
    throw v0
.end method
