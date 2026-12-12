.class public final Lcom/blankj/utilcode/util/ApiUtils;
.super Ljava/lang/Object;
.source "ApiUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/ApiUtils$BaseApi;,
    Lcom/blankj/utilcode/util/ApiUtils$Api;,
    Lcom/blankj/utilcode/util/ApiUtils$LazyHolder;
  }
.end annotation

.field private final static TAG:Ljava/lang/String; = "ApiUtils"

.field private mApiMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Class;",
      "Lcom/blankj/utilcode/util/ApiUtils$BaseApi;",
      ">;"
    }
  .end annotation
.end field

.field private mInjectApiImplMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/Class;",
      "Ljava/lang/Class;",
      ">;"
    }
  .end annotation
.end field

.method private constructor <init>()V
  .registers 2
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object v0, p0, Lcom/blankj/utilcode/util/ApiUtils;->mApiMap:Ljava/util/Map;
  .line 29
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/blankj/utilcode/util/ApiUtils;->mInjectApiImplMap:Ljava/util/Map;
  .line 32
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ApiUtils;->init()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/blankj/utilcode/util/ApiUtils$1;)V
  .registers 2
  .line 24
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ApiUtils;-><init>()V
    return-void
.end method

.method public static getApi(Ljava/lang/Class;)Lcom/blankj/utilcode/util/ApiUtils$BaseApi;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Lcom/blankj/utilcode/util/ApiUtils$BaseApi;",
      ">(",
      "Ljava/lang/Class<",
      "TT;>;)TT;"
    }
  .end annotation
  .registers 2
  .line 54
    invoke-static { }, Lcom/blankj/utilcode/util/ApiUtils;->getInstance()Lcom/blankj/utilcode/util/ApiUtils;
    move-result-object v0
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/ApiUtils;->getApiInner(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/blankj/utilcode/util/ApiUtils$BaseApi;
    return-object p0
.end method

.method private getApiInner(Ljava/lang/Class;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<Result:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class;",
      ")TResult;"
    }
  .end annotation
  .catchall { :L1 .. :L3 } :L8
  .catch Ljava/lang/Exception; { :L4 .. :L5 } :L6
  .catchall { :L4 .. :L5 } :L8
  .catchall { :L5 .. :L9 } :L8
  .registers 7
    const-string v0, "The <"
    const-string v1, "The <"
  .line 77
    iget-object v2, p0, Lcom/blankj/utilcode/util/ApiUtils;->mApiMap:Ljava/util/Map;
    invoke-interface { v2, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/blankj/utilcode/util/ApiUtils$BaseApi;
    if-eqz v2, :L0
    return-object v2
  :L0
  .line 81
    monitor-enter p1
  :L1
  .line 82
    iget-object v2, p0, Lcom/blankj/utilcode/util/ApiUtils;->mApiMap:Ljava/util/Map;
    invoke-interface { v2, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/blankj/utilcode/util/ApiUtils$BaseApi;
    if-eqz v2, :L2
  .line 84
    monitor-exit p1
    return-object v2
  :L2
  .line 86
    iget-object v2, p0, Lcom/blankj/utilcode/util/ApiUtils;->mInjectApiImplMap:Ljava/util/Map;
    invoke-interface { v2, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/Class;
  :L3
    const/4 v3, 0
    if-eqz v2, :L7
  :L4
  .line 89
    invoke-virtual { v2 }, Ljava/lang/Class;->newInstance()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/blankj/utilcode/util/ApiUtils$BaseApi;
  .line 90
    iget-object v4, p0, Lcom/blankj/utilcode/util/ApiUtils;->mApiMap:Ljava/util/Map;
    invoke-interface { v4, p1, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L5
  .line 91
    monitor-exit p1
    return-object v1
  :L6
  .line 93
    const-string v1, "ApiUtils"
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, "> has no parameterless constructor."
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 94
    monitor-exit p1
    return-object v3
  :L7
  .line 97
    const-string v0, "ApiUtils"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "> doesn't implement."
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 98
    monitor-exit p1
    return-object v3
  :L8
    move-exception v0
  .line 100
    monitor-exit p1
  :L9
    throw v0
.end method

.method private static getInstance()Lcom/blankj/utilcode/util/ApiUtils;
  .registers 1
  .line 73
    invoke-static { }, Lcom/blankj/utilcode/util/ApiUtils$LazyHolder;->access$000()Lcom/blankj/utilcode/util/ApiUtils;
    move-result-object v0
    return-object v0
.end method

.method private init()V
  .registers 1
    return-void
.end method

.method public static register(Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "+",
      "Lcom/blankj/utilcode/util/ApiUtils$BaseApi;",
      ">;)V"
    }
  .end annotation
  .registers 2
    if-nez p0, :L0
    return-void
  :L0
  .line 59
    invoke-static { }, Lcom/blankj/utilcode/util/ApiUtils;->getInstance()Lcom/blankj/utilcode/util/ApiUtils;
    move-result-object v0
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/ApiUtils;->registerImpl(Ljava/lang/Class;)V
    return-void
.end method

.method private registerImpl(Ljava/lang/Class;)V
  .registers 4
  .line 42
    iget-object v0, p0, Lcom/blankj/utilcode/util/ApiUtils;->mInjectApiImplMap:Ljava/util/Map;
    invoke-virtual { p1 }, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;
    move-result-object v1
    invoke-interface { v0, v1, p1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public static toString_()Ljava/lang/String;
  .registers 1
  .line 64
    invoke-static { }, Lcom/blankj/utilcode/util/ApiUtils;->getInstance()Lcom/blankj/utilcode/util/ApiUtils;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/ApiUtils;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 69
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "ApiUtils: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/blankj/utilcode/util/ApiUtils;->mInjectApiImplMap:Ljava/util/Map;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
