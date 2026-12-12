.class public Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;
.super Ljava/lang/Object;
.source "MultiModelLoaderFactory.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$EmptyModelLoader;,
    Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Factory;,
    Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;
  }
.end annotation

.field private final static DEFAULT_FACTORY:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Factory;

.field private final static EMPTY_MODEL_LOADER:Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "Ljava/lang/Object;",
      "Ljava/lang/Object;",
      ">;"
    }
  .end annotation
.end field

.field private final alreadyUsedEntries:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry<",
      "**>;>;"
    }
  .end annotation
.end field

.field private final entries:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry<",
      "**>;>;"
    }
  .end annotation
.end field

.field private final factory:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Factory;

.field private final throwableListPool:Landroidx/core/util/Pools$Pool;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroidx/core/util/Pools$Pool<",
      "Ljava/util/List<",
      "Ljava/lang/Throwable;",
      ">;>;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 24
    new-instance v0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Factory;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Factory;-><init>()V
    sput-object v0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->DEFAULT_FACTORY:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Factory;
  .line 25
    new-instance v0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$EmptyModelLoader;
    invoke-direct { v0 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$EmptyModelLoader;-><init>()V
    sput-object v0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->EMPTY_MODEL_LOADER:Lcom/bumptech/glide/load/model/ModelLoader;
    return-void
.end method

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
  .line 32
    sget-object v0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->DEFAULT_FACTORY:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Factory;
    invoke-direct { p0, p1, v0 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;-><init>(Landroidx/core/util/Pools$Pool;Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Factory;)V
    return-void
.end method

.method constructor <init>(Landroidx/core/util/Pools$Pool;Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Factory;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroidx/core/util/Pools$Pool<",
      "Ljava/util/List<",
      "Ljava/lang/Throwable;",
      ">;>;",
      "Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Factory;",
      ")V"
    }
  .end annotation
  .registers 4
  .line 37
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 26
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->entries:Ljava/util/List;
  .line 28
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    iput-object v0, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->alreadyUsedEntries:Ljava/util/Set;
  .line 38
    iput-object p1, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->throwableListPool:Landroidx/core/util/Pools$Pool;
  .line 39
    iput-object p2, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->factory:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Factory;
    return-void
.end method

.method private add(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;Z)V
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
      "+TModel;+TData;>;Z)V"
    }
  .end annotation
  .registers 6
  .line 61
    new-instance v0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;
    invoke-direct { v0, p1, p2, p3 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;-><init>(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;)V
  .line 62
    iget-object p1, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->entries:Ljava/util/List;
    if-eqz p4, :L0
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result p2
    goto :L1
  :L0
    const/4 p2, 0
  :L1
    invoke-interface { p1, p2, v0 }, Ljava/util/List;->add(ILjava/lang/Object;)V
    return-void
.end method

.method private build(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;)Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Model:",
      "Ljava/lang/Object;",
      "Data:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry<",
      "**>;)",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "TModel;TData;>;"
    }
  .end annotation
  .registers 2
  .line 178
    iget-object p1, p1, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;->factory:Lcom/bumptech/glide/load/model/ModelLoaderFactory;
    invoke-interface { p1, p0 }, Lcom/bumptech/glide/load/model/ModelLoaderFactory;->build(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;)Lcom/bumptech/glide/load/model/ModelLoader;
    move-result-object p1
    invoke-static { p1 }, Lcom/bumptech/glide/util/Preconditions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/model/ModelLoader;
    return-object p1
.end method

.method private static emptyModelLoader()Lcom/bumptech/glide/load/model/ModelLoader;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Model:",
      "Ljava/lang/Object;",
      "Data:",
      "Ljava/lang/Object;",
      ">()",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "TModel;TData;>;"
    }
  .end annotation
  .registers 1
  .line 184
    sget-object v0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->EMPTY_MODEL_LOADER:Lcom/bumptech/glide/load/model/ModelLoader;
    return-object v0
.end method

.method private getFactory(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;)Lcom/bumptech/glide/load/model/ModelLoaderFactory;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Model:",
      "Ljava/lang/Object;",
      "Data:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry<",
      "**>;)",
      "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
      "TModel;TData;>;"
    }
  .end annotation
  .registers 2
  .line 172
    iget-object p1, p1, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;->factory:Lcom/bumptech/glide/load/model/ModelLoaderFactory;
    return-object p1
.end method

.method declared-synchronized append(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;)V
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
    const/4 v0, 1
  :L0
  .line 46
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->add(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;Z)V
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
  .catchall { :L0 .. :L4 } :L11
  .catchall { :L5 .. :L6 } :L11
  .catchall { :L8 .. :L9 } :L11
  .catchall { :L10 .. :L11 } :L11
  .catchall { :L12 .. :L14 } :L13
  .registers 10
    monitor-enter p0
  :L0
  .line 131
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 133
    iget-object v1, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->entries:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
    const/4 v2, 0
    move v3, v2
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    const/4 v5, 1
    if-eqz v4, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;
  .line 139
    iget-object v6, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->alreadyUsedEntries:Ljava/util/Set;
    invoke-interface { v6, v4 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L2
    move v3, v5
    goto :L1
  :L2
  .line 143
    invoke-virtual { v4, p1, p2 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;->handles(Ljava/lang/Class;Ljava/lang/Class;)Z
    move-result v5
    if-eqz v5, :L1
  .line 144
    iget-object v5, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->alreadyUsedEntries:Ljava/util/Set;
    invoke-interface { v5, v4 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  .line 145
    invoke-direct { p0, v4 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->build(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;)Lcom/bumptech/glide/load/model/ModelLoader;
    move-result-object v5
    invoke-interface { v0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 146
    iget-object v5, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->alreadyUsedEntries:Ljava/util/Set;
    invoke-interface { v5, v4 }, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    goto :L1
  :L3
  .line 149
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    if-le v1, v5, :L5
  .line 150
    iget-object p1, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->factory:Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Factory;
    iget-object p2, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->throwableListPool:Landroidx/core/util/Pools$Pool;
    invoke-virtual { p1, v0, p2 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Factory;->build(Ljava/util/List;Landroidx/core/util/Pools$Pool;)Lcom/bumptech/glide/load/model/MultiModelLoader;
    move-result-object p1
  :L4
    monitor-exit p0
    return-object p1
  :L5
  .line 151
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    if-ne v1, v5, :L7
  .line 152
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/bumptech/glide/load/model/ModelLoader;
  :L6
    monitor-exit p0
    return-object p1
  :L7
    if-eqz v3, :L10
  :L8
  .line 158
    invoke-static { }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->emptyModelLoader()Lcom/bumptech/glide/load/model/ModelLoader;
    move-result-object p1
  :L9
    monitor-exit p0
    return-object p1
  :L10
  .line 160
    new-instance v0, Lcom/bumptech/glide/Registry$NoModelLoaderAvailableException;
    invoke-direct { v0, p1, p2 }, Lcom/bumptech/glide/Registry$NoModelLoaderAvailableException;-><init>(Ljava/lang/Class;Ljava/lang/Class;)V
    throw v0
  :L11
    move-exception p1
  :L12
  .line 164
    iget-object p2, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->alreadyUsedEntries:Ljava/util/Set;
    invoke-interface { p2 }, Ljava/util/Set;->clear()V
  .line 165
    throw p1
  :L13
    move-exception p1
    monitor-exit p0
  :L14
    throw p1
.end method

.method declared-synchronized build(Ljava/lang/Class;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Model:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TModel;>;)",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/model/ModelLoader<",
      "TModel;*>;>;"
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L5
  .catchall { :L6 .. :L8 } :L7
  .registers 6
    monitor-enter p0
  :L0
  .line 93
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 94
    iget-object v1, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->entries:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;
  .line 100
    iget-object v3, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->alreadyUsedEntries:Ljava/util/Set;
    invoke-interface { v3, v2 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L2
    goto :L1
  :L2
  .line 103
    invoke-virtual { v2, p1 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;->handles(Ljava/lang/Class;)Z
    move-result v3
    if-eqz v3, :L1
  .line 104
    iget-object v3, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->alreadyUsedEntries:Ljava/util/Set;
    invoke-interface { v3, v2 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  .line 105
    invoke-direct { p0, v2 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->build(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;)Lcom/bumptech/glide/load/model/ModelLoader;
    move-result-object v3
    invoke-interface { v0, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 106
    iget-object v3, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->alreadyUsedEntries:Ljava/util/Set;
    invoke-interface { v3, v2 }, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
  :L3
    goto :L1
  :L4
  .line 109
    monitor-exit p0
    return-object v0
  :L5
    move-exception p1
  :L6
  .line 111
    iget-object v0, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->alreadyUsedEntries:Ljava/util/Set;
    invoke-interface { v0 }, Ljava/util/Set;->clear()V
  .line 112
    throw p1
  :L7
    move-exception p1
    monitor-exit p0
  :L8
    throw p1
.end method

.method declared-synchronized getDataClasses(Ljava/lang/Class;)Ljava/util/List;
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
  .catchall { :L0 .. :L2 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 6
    monitor-enter p0
  :L0
  .line 118
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 119
    iget-object v1, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->entries:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L3
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;
  .line 120
    iget-object v3, v2, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;->dataClass:Ljava/lang/Class;
    invoke-interface { v0, v3 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L1
    invoke-virtual { v2, p1 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;->handles(Ljava/lang/Class;)Z
    move-result v3
    if-eqz v3, :L1
  .line 121
    iget-object v2, v2, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;->dataClass:Ljava/lang/Class;
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    goto :L1
  :L3
  .line 124
    monitor-exit p0
    return-object v0
  :L4
    move-exception p1
  :L5
    monitor-exit p0
  :L6
    throw p1
.end method

.method declared-synchronized prepend(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;)V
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
    const/4 v0, 0
  :L0
  .line 53
    invoke-direct { p0, p1, p2, p3, v0 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->add(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;Z)V
  :L1
  .line 54
    monitor-exit p0
    return-void
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method

.method declared-synchronized remove(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/List;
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
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
      "+TModel;+TData;>;>;"
    }
  .end annotation
  .catchall { :L0 .. :L2 } :L4
  .catchall { :L5 .. :L6 } :L4
  .registers 7
    monitor-enter p0
  :L0
  .line 79
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 80
    iget-object v1, p0, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->entries:Ljava/util/List;
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L3
  .line 81
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;
  .line 82
    invoke-virtual { v2, p1, p2 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;->handles(Ljava/lang/Class;Ljava/lang/Class;)Z
    move-result v3
    if-eqz v3, :L1
  .line 83
    invoke-interface { v1 }, Ljava/util/Iterator;->remove()V
  .line 84
    invoke-direct { p0, v2 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->getFactory(Lcom/bumptech/glide/load/model/MultiModelLoaderFactory$Entry;)Lcom/bumptech/glide/load/model/ModelLoaderFactory;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    goto :L1
  :L3
  .line 87
    monitor-exit p0
    return-object v0
  :L4
    move-exception p1
  :L5
    monitor-exit p0
  :L6
    throw p1
.end method

.method declared-synchronized replace(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;)Ljava/util/List;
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
      "+TModel;+TData;>;)",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/load/model/ModelLoaderFactory<",
      "+TModel;+TData;>;>;"
    }
  .end annotation
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L3 .. :L4 } :L2
  .registers 5
    monitor-enter p0
  :L0
  .line 71
    invoke-virtual { p0, p1, p2 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->remove(Ljava/lang/Class;Ljava/lang/Class;)Ljava/util/List;
    move-result-object v0
  .line 72
    invoke-virtual { p0, p1, p2, p3 }, Lcom/bumptech/glide/load/model/MultiModelLoaderFactory;->append(Ljava/lang/Class;Ljava/lang/Class;Lcom/bumptech/glide/load/model/ModelLoaderFactory;)V
  :L1
  .line 73
    monitor-exit p0
    return-object v0
  :L2
    move-exception p1
  :L3
    monitor-exit p0
  :L4
    throw p1
.end method
