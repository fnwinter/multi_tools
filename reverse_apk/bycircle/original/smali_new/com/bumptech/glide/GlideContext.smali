.class public Lcom/bumptech/glide/GlideContext;
.super Landroid/content/ContextWrapper;
.source "GlideContext.java"

.field final static DEFAULT_TRANSITION_OPTIONS:Lcom/bumptech/glide/TransitionOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/bumptech/glide/TransitionOptions<",
      "**>;"
    }
  .end annotation
.end field

.field private final arrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;

.field private final defaultRequestListeners:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/bumptech/glide/request/RequestListener<",
      "Ljava/lang/Object;",
      ">;>;"
    }
  .end annotation
.end field

.field private defaultRequestOptions:Lcom/bumptech/glide/request/RequestOptions;

.field private final defaultRequestOptionsFactory:Lcom/bumptech/glide/Glide$RequestOptionsFactory;

.field private final defaultTransitionOptions:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Class<",
      "*>;",
      "Lcom/bumptech/glide/TransitionOptions<",
      "**>;>;"
    }
  .end annotation
.end field

.field private final engine:Lcom/bumptech/glide/load/engine/Engine;

.field private final experiments:Lcom/bumptech/glide/GlideExperiments;

.field private final imageViewTargetFactory:Lcom/bumptech/glide/request/target/ImageViewTargetFactory;

.field private final logLevel:I

.field private final registry:Lcom/bumptech/glide/Registry;

.method static constructor <clinit>()V
  .registers 1
  .line 28
    new-instance v0, Lcom/bumptech/glide/GenericTransitionOptions;
    invoke-direct { v0 }, Lcom/bumptech/glide/GenericTransitionOptions;-><init>()V
    sput-object v0, Lcom/bumptech/glide/GlideContext;->DEFAULT_TRANSITION_OPTIONS:Lcom/bumptech/glide/TransitionOptions;
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;Lcom/bumptech/glide/Registry;Lcom/bumptech/glide/request/target/ImageViewTargetFactory;Lcom/bumptech/glide/Glide$RequestOptionsFactory;Ljava/util/Map;Ljava/util/List;Lcom/bumptech/glide/load/engine/Engine;Lcom/bumptech/glide/GlideExperiments;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/content/Context;",
      "Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;",
      "Lcom/bumptech/glide/Registry;",
      "Lcom/bumptech/glide/request/target/ImageViewTargetFactory;",
      "Lcom/bumptech/glide/Glide$RequestOptionsFactory;",
      "Ljava/util/Map<",
      "Ljava/lang/Class<",
      "*>;",
      "Lcom/bumptech/glide/TransitionOptions<",
      "**>;>;",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/request/RequestListener<",
      "Ljava/lang/Object;",
      ">;>;",
      "Lcom/bumptech/glide/load/engine/Engine;",
      "Lcom/bumptech/glide/GlideExperiments;",
      "I)V"
    }
  .end annotation
  .registers 11
  .line 56
    invoke-virtual { p1 }, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object p1
    invoke-direct { p0, p1 }, Landroid/content/ContextWrapper;-><init>(Landroid/content/Context;)V
  .line 57
    iput-object p2, p0, Lcom/bumptech/glide/GlideContext;->arrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
  .line 58
    iput-object p3, p0, Lcom/bumptech/glide/GlideContext;->registry:Lcom/bumptech/glide/Registry;
  .line 59
    iput-object p4, p0, Lcom/bumptech/glide/GlideContext;->imageViewTargetFactory:Lcom/bumptech/glide/request/target/ImageViewTargetFactory;
  .line 60
    iput-object p5, p0, Lcom/bumptech/glide/GlideContext;->defaultRequestOptionsFactory:Lcom/bumptech/glide/Glide$RequestOptionsFactory;
  .line 61
    iput-object p7, p0, Lcom/bumptech/glide/GlideContext;->defaultRequestListeners:Ljava/util/List;
  .line 62
    iput-object p6, p0, Lcom/bumptech/glide/GlideContext;->defaultTransitionOptions:Ljava/util/Map;
  .line 63
    iput-object p8, p0, Lcom/bumptech/glide/GlideContext;->engine:Lcom/bumptech/glide/load/engine/Engine;
  .line 64
    iput-object p9, p0, Lcom/bumptech/glide/GlideContext;->experiments:Lcom/bumptech/glide/GlideExperiments;
  .line 65
    iput p10, p0, Lcom/bumptech/glide/GlideContext;->logLevel:I
    return-void
.end method

.method public buildImageViewTarget(Landroid/widget/ImageView;Ljava/lang/Class;)Lcom/bumptech/glide/request/target/ViewTarget;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<X:",
      "Ljava/lang/Object;",
      ">(",
      "Landroid/widget/ImageView;",
      "Ljava/lang/Class<",
      "TX;>;)",
      "Lcom/bumptech/glide/request/target/ViewTarget<",
      "Landroid/widget/ImageView;",
      "TX;>;"
    }
  .end annotation
  .registers 4
  .line 100
    iget-object v0, p0, Lcom/bumptech/glide/GlideContext;->imageViewTargetFactory:Lcom/bumptech/glide/request/target/ImageViewTargetFactory;
    invoke-virtual { v0, p1, p2 }, Lcom/bumptech/glide/request/target/ImageViewTargetFactory;->buildTarget(Landroid/widget/ImageView;Ljava/lang/Class;)Lcom/bumptech/glide/request/target/ViewTarget;
    move-result-object p1
    return-object p1
.end method

.method public getArrayPool()Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
  .registers 2
  .line 119
    iget-object v0, p0, Lcom/bumptech/glide/GlideContext;->arrayPool:Lcom/bumptech/glide/load/engine/bitmap_recycle/ArrayPool;
    return-object v0
.end method

.method public getDefaultRequestListeners()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/bumptech/glide/request/RequestListener<",
      "Ljava/lang/Object;",
      ">;>;"
    }
  .end annotation
  .registers 2
  .line 69
    iget-object v0, p0, Lcom/bumptech/glide/GlideContext;->defaultRequestListeners:Ljava/util/List;
    return-object v0
.end method

.method public declared-synchronized getDefaultRequestOptions()Lcom/bumptech/glide/request/RequestOptions;
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 2
    monitor-enter p0
  :L0
  .line 73
    iget-object v0, p0, Lcom/bumptech/glide/GlideContext;->defaultRequestOptions:Lcom/bumptech/glide/request/RequestOptions;
    if-nez v0, :L1
  .line 74
    iget-object v0, p0, Lcom/bumptech/glide/GlideContext;->defaultRequestOptionsFactory:Lcom/bumptech/glide/Glide$RequestOptionsFactory;
    invoke-interface { v0 }, Lcom/bumptech/glide/Glide$RequestOptionsFactory;->build()Lcom/bumptech/glide/request/RequestOptions;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/bumptech/glide/request/RequestOptions;->lock()Lcom/bumptech/glide/request/BaseRequestOptions;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/request/RequestOptions;
    iput-object v0, p0, Lcom/bumptech/glide/GlideContext;->defaultRequestOptions:Lcom/bumptech/glide/request/RequestOptions;
  :L1
  .line 77
    iget-object v0, p0, Lcom/bumptech/glide/GlideContext;->defaultRequestOptions:Lcom/bumptech/glide/request/RequestOptions;
  :L2
    monitor-exit p0
    return-object v0
  :L3
    move-exception v0
  :L4
    monitor-exit p0
  :L5
    throw v0
.end method

.method public getDefaultTransitionOptions(Ljava/lang/Class;)Lcom/bumptech/glide/TransitionOptions;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TT;>;)",
      "Lcom/bumptech/glide/TransitionOptions<",
      "*TT;>;"
    }
  .end annotation
  .registers 6
  .line 83
    iget-object v0, p0, Lcom/bumptech/glide/GlideContext;->defaultTransitionOptions:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/TransitionOptions;
    if-nez v0, :L1
  .line 85
    iget-object v1, p0, Lcom/bumptech/glide/GlideContext;->defaultTransitionOptions:Ljava/util/Map;
    invoke-interface { v1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v1
    invoke-interface { v1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L0
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Map$Entry;
  .line 86
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Class;
    invoke-virtual { v3, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v3
    if-eqz v3, :L0
  .line 87
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/bumptech/glide/TransitionOptions;
    goto :L0
  :L1
    if-nez v0, :L2
  .line 92
    sget-object p1, Lcom/bumptech/glide/GlideContext;->DEFAULT_TRANSITION_OPTIONS:Lcom/bumptech/glide/TransitionOptions;
    return-object p1
  :L2
    return-object v0
.end method

.method public getEngine()Lcom/bumptech/glide/load/engine/Engine;
  .registers 2
  .line 105
    iget-object v0, p0, Lcom/bumptech/glide/GlideContext;->engine:Lcom/bumptech/glide/load/engine/Engine;
    return-object v0
.end method

.method public getExperiments()Lcom/bumptech/glide/GlideExperiments;
  .registers 2
  .line 123
    iget-object v0, p0, Lcom/bumptech/glide/GlideContext;->experiments:Lcom/bumptech/glide/GlideExperiments;
    return-object v0
.end method

.method public getLogLevel()I
  .registers 2
  .line 114
    iget v0, p0, Lcom/bumptech/glide/GlideContext;->logLevel:I
    return v0
.end method

.method public getRegistry()Lcom/bumptech/glide/Registry;
  .registers 2
  .line 110
    iget-object v0, p0, Lcom/bumptech/glide/GlideContext;->registry:Lcom/bumptech/glide/Registry;
    return-object v0
.end method
