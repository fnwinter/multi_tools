.class public Lcom/bumptech/glide/load/model/ModelLoaderRegistry;
.super Ljava/lang/Object;
.source "ModelLoaderRegistry.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;
  }
.end annotation

.field private final cache:Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;

.field private final multiModelLoaderFactory:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;

.method public constructor <init>(Landroidx/core/util/Pools$Pool;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/core/util/Pools$Pool<",
      "Ljava/util/List<",
      "Ljava/lang/Throwable;",
      ">;>;)V"
    }
  .end annotation
  .registers 3
  .line 26
    new-instance v0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;-><init>(Landroidx/core/util/Pools$Pool;)V
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;-><init>(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;)V
    return-void
.end method

.method private constructor <init>(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;)V
  .registers 3
  .line 29
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    new-instance v0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->cache:Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;
  .line 30
    iput-object p1, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->multiModelLoaderFactory:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;
    return-void
.end method

.method private static getClass(Ljava/lang/Object;)Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<A:",
      "Ljava/lang/Object;",
      ">(TA;)",
      "Ljava/lang/Class<",
      "TA;>;"
    }
  .end annotation
  .registers 1
  .line 123
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p0
    return-object p0
.end method

.method private declared-synchronized getModelLoadersForClass(Ljava/lang/Class;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<A:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TA;>;)",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "TA;*>;>;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
  :L0
  .line 112
    iget-object v0, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->cache:Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;->get(Ljava/lang/Class;)Ljava/util/List;
    move-result-object v0
    if-nez v0, :L1
  .line 114
    iget-object v0, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->multiModelLoaderFactory:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->build(Ljava/lang/Class;)Ljava/util/List;
    move-result-object v0
    invoke-static { v0 }, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;
    move-result-object v0
  .line 115
    iget-object v1, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->cache:Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;
    invoke-virtual { v1, p1, v0 }, Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;->put(Ljava/lang/Class;Ljava/util/List;)V
  :L1
  .line 117
    monitor-exit p0
    return-object v0
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method private tearDown(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Model:",
      "Ljava/lang/Object;",
      "Data:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
      "+TModel;+TData;>;>;)V"
    }
  .end annotation
  .registers 3
  .line 65
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/load/model/ModelLoaderFactory;
  .line 66
    invoke-interface { v0 }, Lcom/bumptech/glide/load/model/ModelLoaderFactory;->teardown()V
    goto :L0
  :L1
    return-void
.end method

.method public declared-synchronized append(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Model:",
      "Ljava/lang/Object;",
      "Data:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TModel;>;",
      "Ljava/lang/Class<",
      "TData;>;",
      "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
      "+TModel;+TData;>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    monitor-enter p0
  :L0
  .line 37
    iget-object v0, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->multiModelLoaderFactory:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;
    invoke-virtual { v0, p1, p2, p3 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->append(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;)V
  .line 38
    iget-object p1, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->cache:Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;->clear()V
  :L1
  .line 39
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized build(Ljava/lang/Class;Ljava/lang/Class;)Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Model:",
      "Ljava/lang/Object;",
      "Data:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TModel;>;",
      "Ljava/lang/Class<",
      "TData;>;)",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "TModel;TData;>;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
  :L0
  .line 101
    iget-object v0, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->multiModelLoaderFactory:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;
    invoke-virtual { v0, p1, p2 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->build(Ljava/lang/Class;Ljava/lang/Class;)Lcom/bumptech/glide/load/model/ModelLoader;
    move-result-object p1
  :L1
    monitor-exit p0
    return-object p1
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized getDataClasses(Ljava/lang/Class;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)",
      "Ljava/util/List<",
      "Ljava/lang/Class<",
      "*>;>;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 3
    monitor-enter p0
  :L0
  .line 106
    iget-object v0, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->multiModelLoaderFactory:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;
    invoke-virtual { v0, p1 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->getDataClasses(Ljava/lang/Class;)Ljava/util/List;
    move-result-object p1
  :L1
    monitor-exit p0
    return-object p1
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public getModelLoaders(Ljava/lang/Object;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<A:",
      "Ljava/lang/Object;",
      ">(TA;)",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "TA;*>;>;"
    }
  .end annotation
  .registers 10
  .line 75
    invoke-static { p1 }, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->getClass(Ljava/lang/Object;)Ljava/lang/Class;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->getModelLoadersForClass(Ljava/lang/Class;)Ljava/util/List;
    move-result-object v0
  .line 76
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-nez v1, :L5
  .line 79
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
  .line 81
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object v2
    const/4 v3, 0
    const/4 v4, 1
    move v5, v3
  :L0
    if-ge v5, v1, :L3
  .line 84
    invoke-interface { v0, v5 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Lcom/bumptech/glide/load/model/ModelLoader;
  .line 85
    invoke-interface { v6, p1 }, Lcom/bumptech/glide/load/model/ModelLoader;->handles(Ljava/lang/Object;)Z
    move-result v7
    if-eqz v7, :L2
    if-eqz v4, :L1
  .line 87
    new-instance v2, Ljava/util/ArrayList;
    sub-int v4, v1, v5
    invoke-direct { v2, v4 }, Ljava/util/ArrayList;-><init>(I)V
    move v4, v3
  :L1
  .line 90
    invoke-interface { v2, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    add-int/lit8 v5, v5, 1
    goto :L0
  :L3
  .line 93
    invoke-interface { v2 }, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-nez v1, :L4
    return-object v2
  :L4
  .line 94
    new-instance v1, Lcom/bumptech/glide/Registry$NoModelLoaderAvailableException;
    invoke-direct { v1, p1, v0 }, Lcom/bumptech/glide/Registry$NoModelLoaderAvailableException;-><init>(Ljava/lang/Object;Ljava/util/List;)V
    throw v1
  :L5
  .line 77
    new-instance v0, Lcom/bumptech/glide/Registry$NoModelLoaderAvailableException;
    invoke-direct { v0, p1 }, Lcom/bumptech/glide/Registry$NoModelLoaderAvailableException;-><init>(Ljava/lang/Object;)V
    throw v0
.end method

.method public declared-synchronized prepend(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Model:",
      "Ljava/lang/Object;",
      "Data:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TModel;>;",
      "Ljava/lang/Class<",
      "TData;>;",
      "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
      "+TModel;+TData;>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    monitor-enter p0
  :L0
  .line 45
    iget-object v0, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->multiModelLoaderFactory:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;
    invoke-virtual { v0, p1, p2, p3 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->prepend(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;)V
  .line 46
    iget-object p1, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->cache:Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;->clear()V
  :L1
  .line 47
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized remove(Ljava/lang/Class;Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Model:",
      "Ljava/lang/Object;",
      "Data:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TModel;>;",
      "Ljava/lang/Class<",
      "TData;>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 4
    monitor-enter p0
  :L0
  .line 51
    iget-object v0, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->multiModelLoaderFactory:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;
    invoke-virtual { v0, p1, p2 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->remove(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/List;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->tearDown(Ljava/util/List;)V
  .line 52
    iget-object p1, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->cache:Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;->clear()V
  :L1
  .line 53
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method public declared-synchronized replace(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Model:",
      "Ljava/lang/Object;",
      "Data:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TModel;>;",
      "Ljava/lang/Class<",
      "TData;>;",
      "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
      "+TModel;+TData;>;)V"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    monitor-enter p0
  :L0
  .line 59
    iget-object v0, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->multiModelLoaderFactory:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;
    invoke-virtual { v0, p1, p2, p3 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->replace(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;)Ljava/util/List;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->tearDown(Ljava/util/List;)V
  .line 60
    iget-object p1, p0, Lcom/bumptech/glide/load/model/ModelLoaderRegistry;->cache:Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;
    invoke-virtual { p1 }, Lcom/bumptech/glide/load/model/ModelLoaderRegistry$ModelLoaderCache;->clear()V
  :L1
  .line 61
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method
