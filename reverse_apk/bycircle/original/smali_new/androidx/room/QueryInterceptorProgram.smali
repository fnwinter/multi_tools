.class final Landroidx/room/QueryInterceptorProgram;
.super Ljava/lang/Object;
.implements Landroidx/sqlite/db/SupportSQLiteProgram;
.source "QueryInterceptorProgram.java"

.field private mBindArgsCache:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>()V
  .registers 2
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Landroidx/room/QueryInterceptorProgram;->mBindArgsCache:Ljava/util/List;
    return-void
.end method

.method private saveArgsToCache(ILjava/lang/Object;)V
  .registers 6
    add-int/lit8 p1, p1, -1
  .line 66
    iget-object v0, p0, Landroidx/room/QueryInterceptorProgram;->mBindArgsCache:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
    if-lt p1, v0, :L1
  .line 67
    iget-object v0, p0, Landroidx/room/QueryInterceptorProgram;->mBindArgsCache:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v0
  :L0
    if-gt v0, p1, :L1
  .line 68
    iget-object v1, p0, Landroidx/room/QueryInterceptorProgram;->mBindArgsCache:Ljava/util/List;
    const/4 v2, 0
    invoke-interface { v1, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
    goto :L0
  :L1
  .line 71
    iget-object v0, p0, Landroidx/room/QueryInterceptorProgram;->mBindArgsCache:Ljava/util/List;
    invoke-interface { v0, p1, p2 }, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public bindBlob(I[B)V
  .registers 3
  .line 52
    invoke-direct { p0, p1, p2 }, Landroidx/room/QueryInterceptorProgram;->saveArgsToCache(ILjava/lang/Object;)V
    return-void
.end method

.method public bindDouble(ID)V
  .registers 4
  .line 42
    invoke-static { p2, p3 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p2
    invoke-direct { p0, p1, p2 }, Landroidx/room/QueryInterceptorProgram;->saveArgsToCache(ILjava/lang/Object;)V
    return-void
.end method

.method public bindLong(IJ)V
  .registers 4
  .line 37
    invoke-static { p2, p3 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p2
    invoke-direct { p0, p1, p2 }, Landroidx/room/QueryInterceptorProgram;->saveArgsToCache(ILjava/lang/Object;)V
    return-void
.end method

.method public bindNull(I)V
  .registers 3
    const/4 v0, 0
  .line 32
    invoke-direct { p0, p1, v0 }, Landroidx/room/QueryInterceptorProgram;->saveArgsToCache(ILjava/lang/Object;)V
    return-void
.end method

.method public bindString(ILjava/lang/String;)V
  .registers 3
  .line 47
    invoke-direct { p0, p1, p2 }, Landroidx/room/QueryInterceptorProgram;->saveArgsToCache(ILjava/lang/Object;)V
    return-void
.end method

.method public clearBindings()V
  .registers 2
  .line 57
    iget-object v0, p0, Landroidx/room/QueryInterceptorProgram;->mBindArgsCache:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    return-void
.end method

.method public close()V
  .registers 1
    return-void
.end method

.method getBindArgs()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 80
    iget-object v0, p0, Landroidx/room/QueryInterceptorProgram;->mBindArgsCache:Ljava/util/List;
    return-object v0
.end method
