.class public final Lcom/blankj/utilcode/util/BusUtils;
.super Ljava/lang/Object;
.source "BusUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/BusUtils$LazyHolder;,
    Lcom/blankj/utilcode/util/BusUtils$Bus;,
    Lcom/blankj/utilcode/util/BusUtils$ThreadMode;,
    Lcom/blankj/utilcode/util/BusUtils$BusInfo;
  }
.end annotation

.field private final static NULL:Ljava/lang/Object;

.field private final static TAG:Ljava/lang/String; = "BusUtils"

.field private final mClassName_BusesMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/Set<",
      "Ljava/lang/Object;",
      ">;>;"
    }
  .end annotation
.end field

.field private final mClassName_Tag_Arg4StickyMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/Object;",
      ">;>;"
    }
  .end annotation
.end field

.field private final mClassName_TagsMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;"
    }
  .end annotation
.end field

.field private final mTag_BusInfoListMap:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/blankj/utilcode/util/BusUtils$BusInfo;",
      ">;>;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 32
    const-string v0, "nULl"
    sput-object v0, Lcom/blankj/utilcode/util/BusUtils;->NULL:Ljava/lang/Object;
    return-void
.end method

.method private constructor <init>()V
  .registers 2
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object v0, p0, Lcom/blankj/utilcode/util/BusUtils;->mTag_BusInfoListMap:Ljava/util/Map;
  .line 36
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object v0, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_BusesMap:Ljava/util/Map;
  .line 37
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object v0, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_TagsMap:Ljava/util/Map;
  .line 38
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v0 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    iput-object v0, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_Tag_Arg4StickyMap:Ljava/util/Map;
  .line 41
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/BusUtils;->init()V
    return-void
.end method

.method synthetic constructor <init>(Lcom/blankj/utilcode/util/BusUtils$1;)V
  .registers 2
  .line 30
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/BusUtils;-><init>()V
    return-void
.end method

.method static synthetic access$100(Lcom/blankj/utilcode/util/BusUtils;Ljava/lang/Object;Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
  .registers 5
  .line 30
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/blankj/utilcode/util/BusUtils;->realInvokeMethod(Ljava/lang/Object;Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
    return-void
.end method

.method private consumeSticky(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
  .catchall { :L4 .. :L8 } :L7
  .registers 9
  .line 169
    iget-object v0, p0, Lcom/blankj/utilcode/util/BusUtils;->mTag_BusInfoListMap:Ljava/util/Map;
    invoke-interface { v0, p2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
    if-nez v0, :L0
  .line 171
    const-string p1, "BusUtils"
    new-instance p3, Ljava/lang/StringBuilder;
    const-string v0, "The bus of tag <"
    invoke-direct { p3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p3, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    const-string p3, "> is not exists."
    invoke-virtual { p2, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-static { p1, p2 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 174
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L9
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;
  .line 175
    iget-object v2, v1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->subClassNames:Ljava/util/List;
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v3
    invoke-interface { v2, v3 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L2
    goto :L1
  :L2
  .line 178
    iget-boolean v2, v1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->sticky:Z
    if-nez v2, :L3
    goto :L1
  :L3
  .line 182
    iget-object v2, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_Tag_Arg4StickyMap:Ljava/util/Map;
    monitor-enter v2
  :L4
  .line 183
    iget-object v3, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_Tag_Arg4StickyMap:Ljava/util/Map;
    iget-object v4, v1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->className:Ljava/lang/String;
    invoke-interface { v3, v4 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map;
    if-eqz v3, :L6
  .line 184
    invoke-interface { v3, p2 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L5
    goto :L6
  :L5
    const/4 v3, 1
  .line 187
    invoke-direct { p0, p1, p3, v1, v3 }, Lcom/blankj/utilcode/util/BusUtils;->invokeBus(Ljava/lang/Object;Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
  .line 188
    monitor-exit v2
    goto :L1
  :L6
  .line 185
    monitor-exit v2
    goto :L1
  :L7
    move-exception p1
  .line 188
    monitor-exit v2
  :L8
    throw p1
  :L9
    return-void
.end method

.method private consumeStickyIfExist(Ljava/lang/Object;)V
  .catchall { :L1 .. :L5 } :L4
  .registers 6
  .line 159
    iget-object v0, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_Tag_Arg4StickyMap:Ljava/util/Map;
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map;
    if-nez v0, :L0
    return-void
  :L0
  .line 161
    iget-object v1, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_Tag_Arg4StickyMap:Ljava/util/Map;
    monitor-enter v1
  :L1
  .line 162
    invoke-interface { v0 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L3
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Map$Entry;
  .line 163
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    invoke-direct { p0, p1, v3, v2 }, Lcom/blankj/utilcode/util/BusUtils;->consumeSticky(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    goto :L2
  :L3
  .line 165
    monitor-exit v1
    return-void
  :L4
    move-exception p1
    monitor-exit v1
  :L5
    throw p1
.end method

.method private getClassName(Ljava/lang/String;)Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/ClassNotFoundException;
    }
  .end annotation
  .registers 4
  .line 254
    invoke-virtual { p1 }, Ljava/lang/String;->hashCode()I
    invoke-virtual { p1 }, Ljava/lang/String;->hashCode()I
    move-result v0
    const/4 v1, -1
    sparse-switch v0, :L25
    goto/16 :L16
  :L0
    const-string v0, "short"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
    goto :L16
  :L1
    const/4 v1, 7
    goto :L16
  :L2
    const-string v0, "float"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L3
    goto :L16
  :L3
    const/4 v1, 6
    goto :L16
  :L4
    const-string v0, "boolean"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L5
    goto :L16
  :L5
    const/4 v1, 5
    goto :L16
  :L6
    const-string v0, "long"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L7
    goto :L16
  :L7
    const/4 v1, 4
    goto :L16
  :L8
    const-string v0, "char"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L9
    goto :L16
  :L9
    const/4 v1, 3
    goto :L16
  :L10
    const-string v0, "byte"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L11
    goto :L16
  :L11
    const/4 v1, 2
    goto :L16
  :L12
    const-string v0, "int"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L13
    goto :L16
  :L13
    const/4 v1, 1
    goto :L16
  :L14
    const-string v0, "double"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L15
    goto :L16
  :L15
    const/4 v1, 0
  :L16
    packed-switch v1, :L26
  .line 272
    invoke-static { p1 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object p1
    return-object p1
  :L17
  .line 262
    sget-object p1, Ljava/lang/Short;->TYPE:Ljava/lang/Class;
    return-object p1
  :L18
  .line 268
    sget-object p1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;
    return-object p1
  :L19
  .line 256
    sget-object p1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    return-object p1
  :L20
  .line 260
    sget-object p1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;
    return-object p1
  :L21
  .line 270
    sget-object p1, Ljava/lang/Character;->TYPE:Ljava/lang/Class;
    return-object p1
  :L22
  .line 264
    sget-object p1, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;
    return-object p1
  :L23
  .line 258
    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    return-object p1
  :L24
  .line 266
    sget-object p1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;
    return-object p1
  :L25
  .sparse-switch
    -1325958191 -> :L14
    104431 -> :L12
    3039496 -> :L10
    3052374 -> :L8
    3327612 -> :L6
    64711720 -> :L4
    97526364 -> :L2
    109413500 -> :L0
  .end sparse-switch
  :L26
  .packed-switch 0
    :L24
    :L23
    :L22
    :L21
    :L20
    :L19
    :L18
    :L17
  .end packed-switch
.end method

.method private static getInstance()Lcom/blankj/utilcode/util/BusUtils;
  .registers 1
  .line 105
    invoke-static { }, Lcom/blankj/utilcode/util/BusUtils$LazyHolder;->access$000()Lcom/blankj/utilcode/util/BusUtils;
    move-result-object v0
    return-object v0
.end method

.method private getMethodByBusInfo(Lcom/blankj/utilcode/util/BusUtils$BusInfo;)Ljava/lang/reflect/Method;
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L2 } :L4
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L2 } :L3
  .registers 6
  :L0
  .line 240
    const-string v0, ""
    iget-object v1, p1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->paramType:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L1
  .line 241
    iget-object v0, p1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->className:Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v0
    iget-object p1, p1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->funName:Ljava/lang/String;
    new-array v1, v1, [Ljava/lang/Class;
    invoke-virtual { v0, p1, v1 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object p1
    return-object p1
  :L1
  .line 243
    iget-object v0, p1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->className:Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v0
    iget-object v2, p1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->funName:Ljava/lang/String;
    const/4 v3, 1
    new-array v3, v3, [Ljava/lang/Class;
    iget-object p1, p1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->paramType:Ljava/lang/String;
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/BusUtils;->getClassName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object p1
    aput-object p1, v3, v1
    invoke-virtual { v0, v2, v3 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object p1
  :L2
    return-object p1
  :L3
    move-exception p1
  .line 248
    invoke-virtual { p1 }, Ljava/lang/NoSuchMethodException;->printStackTrace()V
    goto :L5
  :L4
    move-exception p1
  .line 246
    invoke-virtual { p1 }, Ljava/lang/ClassNotFoundException;->printStackTrace()V
  :L5
    const/4 p1, 0
    return-object p1
.end method

.method private init()V
  .registers 1
    return-void
.end method

.method private invokeBus(Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
  .registers 5
    const/4 v0, 0
  .line 224
    invoke-direct { p0, v0, p1, p2, p3 }, Lcom/blankj/utilcode/util/BusUtils;->invokeBus(Ljava/lang/Object;Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
    return-void
.end method

.method private invokeBus(Ljava/lang/Object;Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
  .registers 6
  .line 228
    iget-object v0, p3, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->method:Ljava/lang/reflect/Method;
    if-nez v0, :L1
  .line 229
    invoke-direct { p0, p3 }, Lcom/blankj/utilcode/util/BusUtils;->getMethodByBusInfo(Lcom/blankj/utilcode/util/BusUtils$BusInfo;)Ljava/lang/reflect/Method;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 233
    iput-object v0, p3, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->method:Ljava/lang/reflect/Method;
  :L1
  .line 235
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/blankj/utilcode/util/BusUtils;->invokeMethod(Ljava/lang/Object;Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
    return-void
.end method

.method private invokeBuses(Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Ljava/util/Set;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Object;",
      "Lcom/blankj/utilcode/util/BusUtils$BusInfo;",
      "Ljava/util/Set<",
      "Ljava/lang/Object;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L4 } :L6
  .catch Ljava/lang/reflect/InvocationTargetException; { :L0 .. :L4 } :L5
  .registers 7
  :L0
  .line 331
    sget-object v0, Lcom/blankj/utilcode/util/BusUtils;->NULL:Ljava/lang/Object;
    if-ne p1, v0, :L2
  .line 332
    invoke-interface { p3 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result p3
    if-eqz p3, :L7
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p3
  .line 333
    iget-object v0, p2, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->method:Ljava/lang/reflect/Method;
    const/4 v1, 0
    new-array v1, v1, [Ljava/lang/Object;
    invoke-virtual { v0, p3, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    goto :L1
  :L2
  .line 336
    invoke-interface { p3 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p3
  :L3
    invoke-interface { p3 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L7
    invoke-interface { p3 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
  .line 337
    iget-object v1, p2, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->method:Ljava/lang/reflect/Method;
    filled-new-array { p1 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  :L4
    goto :L3
  :L5
    move-exception p1
  .line 343
    invoke-virtual { p1 }, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V
    goto :L7
  :L6
    move-exception p1
  .line 341
    invoke-virtual { p1 }, Ljava/lang/IllegalAccessException;->printStackTrace()V
  :L7
    return-void
.end method

.method private invokeMethod(Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
  .registers 5
    const/4 v0, 0
  .line 277
    invoke-direct { p0, v0, p1, p2, p3 }, Lcom/blankj/utilcode/util/BusUtils;->invokeMethod(Ljava/lang/Object;Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
    return-void
.end method

.method private invokeMethod(Ljava/lang/Object;Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
  .registers 12
  .line 281
    new-instance v6, Lcom/blankj/utilcode/util/BusUtils$1;
    move-object v0, v6
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    move-object v4, p3
    move v5, p4
    invoke-direct/range { v0 .. v5 }, Lcom/blankj/utilcode/util/BusUtils$1;-><init>(Lcom/blankj/utilcode/util/BusUtils;Ljava/lang/Object;Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
  .line 287
    iget-object p1, p3, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->threadMode:Ljava/lang/String;
    invoke-virtual { p1 }, Ljava/lang/String;->hashCode()I
    invoke-virtual { p1 }, Ljava/lang/String;->hashCode()I
    move-result p2
    const/4 p3, -1
    sparse-switch p2, :L16
    goto :L10
  :L0
    const-string p2, "CACHED"
    invoke-virtual { p1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L1
    goto :L10
  :L1
    const/4 p3, 4
    goto :L10
  :L2
    const-string p2, "MAIN"
    invoke-virtual { p1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L3
    goto :L10
  :L3
    const/4 p3, 3
    goto :L10
  :L4
    const-string p2, "CPU"
    invoke-virtual { p1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L5
    goto :L10
  :L5
    const/4 p3, 2
    goto :L10
  :L6
    const-string p2, "IO"
    invoke-virtual { p1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L7
    goto :L10
  :L7
    const/4 p3, 1
    goto :L10
  :L8
    const-string p2, "SINGLE"
    invoke-virtual { p1, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L9
    goto :L10
  :L9
    const/4 p3, 0
  :L10
    packed-switch p3, :L17
  .line 304
    invoke-interface { v6 }, Ljava/lang/Runnable;->run()V
    return-void
  :L11
  .line 298
    invoke-static { }, Lcom/blankj/utilcode/util/ThreadUtils;->getCachedPool()Ljava/util/concurrent/ExecutorService;
    move-result-object p1
    invoke-interface { p1, v6 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
  :L12
  .line 289
    invoke-static { v6 }, Lcom/blankj/utilcode/util/ThreadUtils;->runOnUiThread(Ljava/lang/Runnable;)V
    return-void
  :L13
  .line 295
    invoke-static { }, Lcom/blankj/utilcode/util/ThreadUtils;->getCpuPool()Ljava/util/concurrent/ExecutorService;
    move-result-object p1
    invoke-interface { p1, v6 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
  :L14
  .line 292
    invoke-static { }, Lcom/blankj/utilcode/util/ThreadUtils;->getIoPool()Ljava/util/concurrent/ExecutorService;
    move-result-object p1
    invoke-interface { p1, v6 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
  :L15
  .line 301
    invoke-static { }, Lcom/blankj/utilcode/util/ThreadUtils;->getSinglePool()Ljava/util/concurrent/ExecutorService;
    move-result-object p1
    invoke-interface { p1, v6 }, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
  :L16
  .sparse-switch
    -1848936376 -> :L8
    2342 -> :L6
    66952 -> :L4
    2358713 -> :L2
    1980249378 -> :L0
  .end sparse-switch
  :L17
  .packed-switch 0
    :L15
    :L14
    :L13
    :L12
    :L11
  .end packed-switch
.end method

.method public static post(Ljava/lang/String;)V
  .registers 2
  .line 76
    sget-object v0, Lcom/blankj/utilcode/util/BusUtils;->NULL:Ljava/lang/Object;
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/BusUtils;->post(Ljava/lang/String;Ljava/lang/Object;)V
    return-void
.end method

.method public static post(Ljava/lang/String;Ljava/lang/Object;)V
  .registers 3
  .line 80
    invoke-static { }, Lcom/blankj/utilcode/util/BusUtils;->getInstance()Lcom/blankj/utilcode/util/BusUtils;
    move-result-object v0
    invoke-direct { v0, p0, p1 }, Lcom/blankj/utilcode/util/BusUtils;->postInner(Ljava/lang/String;Ljava/lang/Object;)V
    return-void
.end method

.method private postInner(Ljava/lang/String;Ljava/lang/Object;)V
  .registers 4
    const/4 v0, 0
  .line 206
    invoke-direct { p0, p1, p2, v0 }, Lcom/blankj/utilcode/util/BusUtils;->postInner(Ljava/lang/String;Ljava/lang/Object;Z)V
    return-void
.end method

.method private postInner(Ljava/lang/String;Ljava/lang/Object;Z)V
  .registers 5
  .line 210
    iget-object v0, p0, Lcom/blankj/utilcode/util/BusUtils;->mTag_BusInfoListMap:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
    if-nez v0, :L1
  .line 212
    new-instance p2, Ljava/lang/StringBuilder;
    const-string p3, "The bus of tag <"
    invoke-direct { p2, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, "> is not exists."
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string p2, "BusUtils"
    invoke-static { p2, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 213
    iget-object p1, p0, Lcom/blankj/utilcode/util/BusUtils;->mTag_BusInfoListMap:Ljava/util/Map;
    invoke-interface { p1 }, Ljava/util/Map;->isEmpty()Z
    move-result p1
    if-eqz p1, :L0
  .line 214
    const-string p1, "Please check whether the bus plugin is applied."
    invoke-static { p2, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L0
    return-void
  :L1
  .line 218
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/blankj/utilcode/util/BusUtils$BusInfo;
  .line 219
    invoke-direct { p0, p2, v0, p3 }, Lcom/blankj/utilcode/util/BusUtils;->invokeBus(Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
    goto :L2
  :L3
    return-void
.end method

.method public static postSticky(Ljava/lang/String;)V
  .registers 2
  .line 84
    sget-object v0, Lcom/blankj/utilcode/util/BusUtils;->NULL:Ljava/lang/Object;
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/BusUtils;->postSticky(Ljava/lang/String;Ljava/lang/Object;)V
    return-void
.end method

.method public static postSticky(Ljava/lang/String;Ljava/lang/Object;)V
  .registers 3
  .line 88
    invoke-static { }, Lcom/blankj/utilcode/util/BusUtils;->getInstance()Lcom/blankj/utilcode/util/BusUtils;
    move-result-object v0
    invoke-direct { v0, p0, p1 }, Lcom/blankj/utilcode/util/BusUtils;->postStickyInner(Ljava/lang/String;Ljava/lang/Object;)V
    return-void
.end method

.method private postStickyInner(Ljava/lang/String;Ljava/lang/Object;)V
  .catchall { :L3 .. :L5 } :L6
  .catchall { :L7 .. :L8 } :L6
  .registers 9
  .line 348
    iget-object v0, p0, Lcom/blankj/utilcode/util/BusUtils;->mTag_BusInfoListMap:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
    if-nez v0, :L0
  .line 350
    const-string p2, "BusUtils"
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "The bus of tag <"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "> is not exists."
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p2, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 354
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L9
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;
  .line 355
    iget-boolean v2, v1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->sticky:Z
    if-nez v2, :L2
    const/4 v2, 0
  .line 356
    invoke-direct { p0, p2, v1, v2 }, Lcom/blankj/utilcode/util/BusUtils;->invokeBus(Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
    goto :L1
  :L2
  .line 359
    iget-object v2, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_Tag_Arg4StickyMap:Ljava/util/Map;
    monitor-enter v2
  :L3
  .line 360
    iget-object v3, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_Tag_Arg4StickyMap:Ljava/util/Map;
    iget-object v4, v1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->className:Ljava/lang/String;
    invoke-interface { v3, v4 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map;
    if-nez v3, :L4
  .line 362
    new-instance v3, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct { v3 }, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
  .line 363
    iget-object v4, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_Tag_Arg4StickyMap:Ljava/util/Map;
    iget-object v5, v1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->className:Ljava/lang/String;
    invoke-interface { v4, v5, v3 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L4
  .line 365
    invoke-interface { v3, p1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 366
    monitor-exit v2
  :L5
    const/4 v2, 1
  .line 367
    invoke-direct { p0, p2, v1, v2 }, Lcom/blankj/utilcode/util/BusUtils;->invokeBus(Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
    goto :L1
  :L6
    move-exception p1
  :L7
  .line 366
    monitor-exit v2
  :L8
    throw p1
  :L9
    return-void
.end method

.method private realInvokeMethod(Ljava/lang/Object;Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Z)V
  .registers 8
  .line 309
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    if-nez p1, :L3
  .line 311
    iget-object p1, p3, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->subClassNames:Ljava/util/List;
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L0
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 312
    iget-object v2, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_BusesMap:Ljava/util/Map;
    invoke-interface { v2, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Set;
    if-eqz v1, :L0
  .line 313
    invoke-interface { v1 }, Ljava/util/Set;->isEmpty()Z
    move-result v2
    if-nez v2, :L0
  .line 314
    invoke-interface { v0, v1 }, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z
    goto :L0
  :L1
  .line 317
    invoke-interface { v0 }, Ljava/util/Set;->size()I
    move-result p1
    if-nez p1, :L4
    if-nez p4, :L2
  .line 319
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p2, "The "
    invoke-direct { p1, p2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, " was not registered before."
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string p2, "BusUtils"
    invoke-static { p2, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L2
    return-void
  :L3
  .line 324
    invoke-interface { v0, p1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  :L4
  .line 326
    invoke-direct { p0, p2, p3, v0 }, Lcom/blankj/utilcode/util/BusUtils;->invokeBuses(Ljava/lang/Object;Lcom/blankj/utilcode/util/BusUtils$BusInfo;Ljava/util/Set;)V
    return-void
.end method

.method private recordTags(Ljava/lang/Class;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L9
  .catch Ljava/lang/ClassNotFoundException; { :L3 .. :L4 } :L5
  .catchall { :L3 .. :L4 } :L9
  .catchall { :L6 .. :L10 } :L9
  .registers 10
  .line 134
    iget-object v0, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_TagsMap:Ljava/util/Map;
    invoke-interface { v0, p2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
    if-nez v0, :L11
  .line 136
    iget-object v0, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_TagsMap:Ljava/util/Map;
    monitor-enter v0
  :L0
  .line 137
    iget-object v1, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_TagsMap:Ljava/util/Map;
    invoke-interface { v1, p2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/List;
    if-nez v1, :L8
  .line 139
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;
    invoke-direct { v1 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V
  .line 140
    iget-object v2, p0, Lcom/blankj/utilcode/util/BusUtils;->mTag_BusInfoListMap:Ljava/util/Map;
    invoke-interface { v2 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v2
    invoke-interface { v2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L1
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L7
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map$Entry;
  .line 141
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/util/List;
    invoke-interface { v4 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v4
  :L2
    invoke-interface { v4 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L1
    invoke-interface { v4 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lcom/blankj/utilcode/util/BusUtils$BusInfo;
  :L3
  .line 143
    iget-object v6, v5, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->className:Ljava/lang/String;
    invoke-static { v6 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v6
    invoke-virtual { v6, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v6
    if-eqz v6, :L2
  .line 144
    invoke-interface { v3 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v6
    check-cast v6, Ljava/lang/String;
    invoke-interface { v1, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 145
    iget-object v5, v5, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->subClassNames:Ljava/util/List;
    invoke-interface { v5, p2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L4
    goto :L2
  :L5
    move-exception v5
  :L6
  .line 148
    invoke-virtual { v5 }, Ljava/lang/ClassNotFoundException;->printStackTrace()V
    goto :L2
  :L7
  .line 152
    iget-object p1, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_TagsMap:Ljava/util/Map;
    invoke-interface { p1, p2, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L8
  .line 154
    monitor-exit v0
    goto :L11
  :L9
    move-exception p1
    monitor-exit v0
  :L10
    throw p1
  :L11
    return-void
.end method

.method public static register(Ljava/lang/Object;)V
  .registers 2
  .line 68
    invoke-static { }, Lcom/blankj/utilcode/util/BusUtils;->getInstance()Lcom/blankj/utilcode/util/BusUtils;
    move-result-object v0
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/BusUtils;->registerInner(Ljava/lang/Object;)V
    return-void
.end method

.method private registerBus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V
  .registers 17
    const/4 v8, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move-object v4, p4
    move-object v5, p5
    move v6, p6
    move-object/from16 v7, p7
  .line 53
    invoke-direct/range { v0 .. v8 }, Lcom/blankj/utilcode/util/BusUtils;->registerBus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;I)V
    return-void
.end method

.method private registerBus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;I)V
  .registers 21
    move-object v0, p0
    move-object v2, p1
  .line 59
    iget-object v1, v0, Lcom/blankj/utilcode/util/BusUtils;->mTag_BusInfoListMap:Ljava/util/Map;
    invoke-interface { v1, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/List;
    if-nez v1, :L0
  .line 61
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;
    invoke-direct { v1 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V
  .line 62
    iget-object v3, v0, Lcom/blankj/utilcode/util/BusUtils;->mTag_BusInfoListMap:Ljava/util/Map;
    invoke-interface { v3, p1, v1 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
    move-object v10, v1
  .line 64
    new-instance v11, Lcom/blankj/utilcode/util/BusUtils$BusInfo;
    move-object v1, v11
    move-object v2, p1
    move-object v3, p2
    move-object v4, p3
    move-object/from16 v5, p4
    move-object/from16 v6, p5
    move/from16 v7, p6
    move-object/from16 v8, p7
    move/from16 v9, p8
    invoke-direct/range { v1 .. v9 }, Lcom/blankj/utilcode/util/BusUtils$BusInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;I)V
    invoke-interface { v10, v11 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method static registerBus4Test(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;I)V
  .registers 17
  .line 394
    invoke-static { }, Lcom/blankj/utilcode/util/BusUtils;->getInstance()Lcom/blankj/utilcode/util/BusUtils;
    move-result-object v0
    move-object v1, p0
    move-object v2, p1
    move-object v3, p2
    move-object v4, p3
    move-object v5, p4
    move v6, p5
    move-object v7, p6
    move/from16 v8, p7
    invoke-direct/range { v0 .. v8 }, Lcom/blankj/utilcode/util/BusUtils;->registerBus(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;I)V
    return-void
.end method

.method private registerInner(Ljava/lang/Object;)V
  .catchall { :L1 .. :L5 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 9
    const-string v0, "The bus of <"
    if-nez p1, :L0
    return-void
  :L0
  .line 110
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
  .line 111
    invoke-virtual { v1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v2
  .line 113
    iget-object v3, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_BusesMap:Ljava/util/Map;
    monitor-enter v3
  :L1
  .line 114
    iget-object v4, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_BusesMap:Ljava/util/Map;
    invoke-interface { v4, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/util/Set;
    if-nez v4, :L2
  .line 116
    new-instance v4, Ljava/util/concurrent/CopyOnWriteArraySet;
    invoke-direct { v4 }, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V
  .line 117
    iget-object v5, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_BusesMap:Ljava/util/Map;
    invoke-interface { v5, v2, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    const/4 v5, 1
    goto :L3
  :L2
    const/4 v5, 0
  :L3
  .line 120
    invoke-interface { v4, p1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L4
  .line 121
    const-string v1, "BusUtils"
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "> already registered."
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v1, p1 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
  .line 122
    monitor-exit v3
    return-void
  :L4
  .line 124
    invoke-interface { v4, p1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  .line 126
    monitor-exit v3
  :L5
    if-eqz v5, :L6
  .line 128
    invoke-direct { p0, v1, v2 }, Lcom/blankj/utilcode/util/BusUtils;->recordTags(Ljava/lang/Class;Ljava/lang/String;)V
  :L6
  .line 130
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/BusUtils;->consumeStickyIfExist(Ljava/lang/Object;)V
    return-void
  :L7
    move-exception p1
  :L8
  .line 126
    monitor-exit v3
  :L9
    throw p1
.end method

.method public static removeSticky(Ljava/lang/String;)V
  .registers 2
  .line 92
    invoke-static { }, Lcom/blankj/utilcode/util/BusUtils;->getInstance()Lcom/blankj/utilcode/util/BusUtils;
    move-result-object v0
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/BusUtils;->removeStickyInner(Ljava/lang/String;)V
    return-void
.end method

.method private removeStickyInner(Ljava/lang/String;)V
  .catchall { :L3 .. :L7 } :L6
  .registers 6
  .line 372
    iget-object v0, p0, Lcom/blankj/utilcode/util/BusUtils;->mTag_BusInfoListMap:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/List;
    if-nez v0, :L0
  .line 374
    const-string v0, "BusUtils"
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "The bus of tag <"
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, "> is not exists."
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L0
  .line 377
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L8
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;
  .line 378
    iget-boolean v2, v1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->sticky:Z
    if-nez v2, :L2
    goto :L1
  :L2
  .line 381
    iget-object v2, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_Tag_Arg4StickyMap:Ljava/util/Map;
    monitor-enter v2
  :L3
  .line 382
    iget-object v3, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_Tag_Arg4StickyMap:Ljava/util/Map;
    iget-object v1, v1, Lcom/blankj/utilcode/util/BusUtils$BusInfo;->className:Ljava/lang/String;
    invoke-interface { v3, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map;
    if-eqz v1, :L5
  .line 383
    invoke-interface { v1, p1 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L4
    goto :L5
  :L4
  .line 386
    invoke-interface { v1, p1 }, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  .line 387
    monitor-exit v2
    goto :L1
  :L5
  .line 384
    monitor-exit v2
    return-void
  :L6
    move-exception p1
  .line 387
    monitor-exit v2
  :L7
    throw p1
  :L8
    return-void
.end method

.method public static toString_()Ljava/lang/String;
  .registers 1
  .line 96
    invoke-static { }, Lcom/blankj/utilcode/util/BusUtils;->getInstance()Lcom/blankj/utilcode/util/BusUtils;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/blankj/utilcode/util/BusUtils;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static unregister(Ljava/lang/Object;)V
  .registers 2
  .line 72
    invoke-static { }, Lcom/blankj/utilcode/util/BusUtils;->getInstance()Lcom/blankj/utilcode/util/BusUtils;
    move-result-object v0
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/BusUtils;->unregisterInner(Ljava/lang/Object;)V
    return-void
.end method

.method private unregisterInner(Ljava/lang/Object;)V
  .catchall { :L1 .. :L5 } :L4
  .registers 6
    const-string v0, "The bus of <"
    if-nez p1, :L0
    return-void
  :L0
  .line 194
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
  .line 195
    iget-object v2, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_BusesMap:Ljava/util/Map;
    monitor-enter v2
  :L1
  .line 196
    iget-object v3, p0, Lcom/blankj/utilcode/util/BusUtils;->mClassName_BusesMap:Ljava/util/Map;
    invoke-interface { v3, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Set;
    if-eqz v1, :L3
  .line 197
    invoke-interface { v1, p1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L2
    goto :L3
  :L2
  .line 201
    invoke-interface { v1, p1 }, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
  .line 202
    monitor-exit v2
    return-void
  :L3
  .line 198
    const-string v1, "BusUtils"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "> was not registered before."
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v1, p1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 199
    monitor-exit v2
    return-void
  :L4
    move-exception p1
  .line 202
    monitor-exit v2
  :L5
    throw p1
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 101
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "BusUtils: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/blankj/utilcode/util/BusUtils;->mTag_BusInfoListMap:Ljava/util/Map;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
