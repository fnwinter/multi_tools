.class public final Lcom/google/gson/internal/ConstructorConstructor;
.super Ljava/lang/Object;
.source "ConstructorConstructor.java"

.field private final instanceCreators:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/reflect/Type;",
      "Lcom/google/gson/InstanceCreator<",
      "*>;>;"
    }
  .end annotation
.end field

.field private final reflectionFilters:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/gson/ReflectionAccessFilter;",
      ">;"
    }
  .end annotation
.end field

.field private final useJdkUnsafe:Z

.method public constructor <init>(Ljava/util/Map;ZLjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/reflect/Type;",
      "Lcom/google/gson/InstanceCreator<",
      "*>;>;Z",
      "Ljava/util/List<",
      "Lcom/google/gson/ReflectionAccessFilter;",
      ">;)V"
    }
  .end annotation
  .registers 4
  .line 59
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 60
    iput-object p1, p0, Lcom/google/gson/internal/ConstructorConstructor;->instanceCreators:Ljava/util/Map;
  .line 61
    iput-boolean p2, p0, Lcom/google/gson/internal/ConstructorConstructor;->useJdkUnsafe:Z
  .line 62
    iput-object p3, p0, Lcom/google/gson/internal/ConstructorConstructor;->reflectionFilters:Ljava/util/List;
    return-void
.end method

.method static checkInstantiable(Ljava/lang/Class;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 3
  .line 73
    invoke-virtual { p0 }, Ljava/lang/Class;->getModifiers()I
    move-result v0
  .line 74
    invoke-static { v0 }, Ljava/lang/reflect/Modifier;->isInterface(I)Z
    move-result v1
    if-eqz v1, :L0
  .line 75
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Interfaces can't be instantiated! Register an InstanceCreator or a TypeAdapter for this type. Interface name: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 77
    invoke-virtual { p0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L0
  .line 79
    invoke-static { v0 }, Ljava/lang/reflect/Modifier;->isAbstract(I)Z
    move-result v0
    if-eqz v0, :L1
  .line 88
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Abstract classes can't be instantiated! Adjust the R8 configuration or register an InstanceCreator or a TypeAdapter for this type. Class name: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 90
    invoke-virtual { p0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, "\nSee "
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v0, "r8-abstract-class"
  .line 92
    invoke-static { v0 }, Lcom/google/gson/internal/TroubleshootingGuide;->createUrl(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method private static newDefaultConstructor(Ljava/lang/Class;Lcom/google/gson/ReflectionAccessFilter$FilterResult;)Lcom/google/gson/internal/ObjectConstructor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "-TT;>;",
      "Lcom/google/gson/ReflectionAccessFilter$FilterResult;",
      ")",
      "Lcom/google/gson/internal/ObjectConstructor<",
      "TT;>;"
    }
  .end annotation
  .catch Ljava/lang/NoSuchMethodException; { :L1 .. :L2 } :L6
  .registers 5
  .line 232
    invoke-virtual { p0 }, Ljava/lang/Class;->getModifiers()I
    move-result v0
    invoke-static { v0 }, Ljava/lang/reflect/Modifier;->isAbstract(I)Z
    move-result v0
    const/4 v1, 0
    if-eqz v0, :L0
    return-object v1
  :L0
    const/4 v0, 0
  :L1
  .line 238
    new-array v0, v0, [Ljava/lang/Class;
    invoke-virtual { p0, v0 }, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v0
  :L2
  .line 243
    sget-object v2, Lcom/google/gson/ReflectionAccessFilter$FilterResult;->ALLOW:Lcom/google/gson/ReflectionAccessFilter$FilterResult;
    if-eq p1, v2, :L4
  .line 245
    invoke-static { v0, v1 }, Lcom/google/gson/internal/ReflectionAccessFilterHelper;->canAccess(Ljava/lang/reflect/AccessibleObject;Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L3
    sget-object v1, Lcom/google/gson/ReflectionAccessFilter$FilterResult;->BLOCK_ALL:Lcom/google/gson/ReflectionAccessFilter$FilterResult;
    if-ne p1, v1, :L4
  .line 249
    invoke-virtual { v0 }, Ljava/lang/reflect/Constructor;->getModifiers()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/reflect/Modifier;->isPublic(I)Z
    move-result v1
    if-eqz v1, :L3
    goto :L4
  :L3
  .line 252
    new-instance p1, Ljava/lang/StringBuilder;
    const-string v0, "Unable to invoke no-args constructor of "
    invoke-direct { p1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string p1, "; constructor is not accessible and ReflectionAccessFilter does not permit making it accessible. Register an InstanceCreator or a TypeAdapter for this type, change the visibility of the constructor or adjust the access filter."
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
  .line 259
    new-instance p1, Lcom/google/gson/internal/ConstructorConstructor$7;
    invoke-direct { p1, p0 }, Lcom/google/gson/internal/ConstructorConstructor$7;-><init>(Ljava/lang/String;)V
    return-object p1
  :L4
  .line 269
    sget-object p0, Lcom/google/gson/ReflectionAccessFilter$FilterResult;->ALLOW:Lcom/google/gson/ReflectionAccessFilter$FilterResult;
    if-ne p1, p0, :L5
  .line 270
    invoke-static { v0 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->tryMakeAccessible(Ljava/lang/reflect/Constructor;)Ljava/lang/String;
    move-result-object p0
    if-eqz p0, :L5
  .line 280
    new-instance p1, Lcom/google/gson/internal/ConstructorConstructor$8;
    invoke-direct { p1, p0 }, Lcom/google/gson/internal/ConstructorConstructor$8;-><init>(Ljava/lang/String;)V
    return-object p1
  :L5
  .line 292
    new-instance p0, Lcom/google/gson/internal/ConstructorConstructor$9;
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/ConstructorConstructor$9;-><init>(Ljava/lang/reflect/Constructor;)V
    return-object p0
  :L6
    return-object v1
.end method

.method private static newDefaultImplementationConstructor(Ljava/lang/reflect/Type;Ljava/lang/Class;)Lcom/google/gson/internal/ObjectConstructor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/reflect/Type;",
      "Ljava/lang/Class<",
      "-TT;>;)",
      "Lcom/google/gson/internal/ObjectConstructor<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 336
    const-class v0, Ljava/util/Collection;
    invoke-virtual { v0, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L3
  .line 337
    const-class p0, Ljava/util/SortedSet;
    invoke-virtual { p0, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result p0
    if-eqz p0, :L0
  .line 338
    new-instance p0, Lcom/google/gson/internal/ConstructorConstructor$10;
    invoke-direct { p0 }, Lcom/google/gson/internal/ConstructorConstructor$10;-><init>()V
    return-object p0
  :L0
  .line 344
    const-class p0, Ljava/util/Set;
    invoke-virtual { p0, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result p0
    if-eqz p0, :L1
  .line 345
    new-instance p0, Lcom/google/gson/internal/ConstructorConstructor$11;
    invoke-direct { p0 }, Lcom/google/gson/internal/ConstructorConstructor$11;-><init>()V
    return-object p0
  :L1
  .line 351
    const-class p0, Ljava/util/Queue;
    invoke-virtual { p0, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result p0
    if-eqz p0, :L2
  .line 352
    new-instance p0, Lcom/google/gson/internal/ConstructorConstructor$12;
    invoke-direct { p0 }, Lcom/google/gson/internal/ConstructorConstructor$12;-><init>()V
    return-object p0
  :L2
  .line 359
    new-instance p0, Lcom/google/gson/internal/ConstructorConstructor$13;
    invoke-direct { p0 }, Lcom/google/gson/internal/ConstructorConstructor$13;-><init>()V
    return-object p0
  :L3
  .line 368
    const-class v0, Ljava/util/Map;
    invoke-virtual { v0, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L8
  .line 369
    const-class v0, Ljava/util/concurrent/ConcurrentNavigableMap;
    invoke-virtual { v0, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L4
  .line 370
    new-instance p0, Lcom/google/gson/internal/ConstructorConstructor$14;
    invoke-direct { p0 }, Lcom/google/gson/internal/ConstructorConstructor$14;-><init>()V
    return-object p0
  :L4
  .line 376
    const-class v0, Ljava/util/concurrent/ConcurrentMap;
    invoke-virtual { v0, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L5
  .line 377
    new-instance p0, Lcom/google/gson/internal/ConstructorConstructor$15;
    invoke-direct { p0 }, Lcom/google/gson/internal/ConstructorConstructor$15;-><init>()V
    return-object p0
  :L5
  .line 383
    const-class v0, Ljava/util/SortedMap;
    invoke-virtual { v0, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result p1
    if-eqz p1, :L6
  .line 384
    new-instance p0, Lcom/google/gson/internal/ConstructorConstructor$16;
    invoke-direct { p0 }, Lcom/google/gson/internal/ConstructorConstructor$16;-><init>()V
    return-object p0
  :L6
  .line 390
    instance-of p1, p0, Ljava/lang/reflect/ParameterizedType;
    if-eqz p1, :L7
    const-class p1, Ljava/lang/String;
    check-cast p0, Ljava/lang/reflect/ParameterizedType;
  .line 392
    invoke-interface { p0 }, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;
    move-result-object p0
    const/4 v0, 0
    aget-object p0, p0, v0
    invoke-static { p0 }, Lcom/google/gson/reflect/TypeToken;->get(Ljava/lang/reflect/Type;)Lcom/google/gson/reflect/TypeToken;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object p0
  .line 391
    invoke-virtual { p1, p0 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result p0
    if-nez p0, :L7
  .line 393
    new-instance p0, Lcom/google/gson/internal/ConstructorConstructor$17;
    invoke-direct { p0 }, Lcom/google/gson/internal/ConstructorConstructor$17;-><init>()V
    return-object p0
  :L7
  .line 400
    new-instance p0, Lcom/google/gson/internal/ConstructorConstructor$18;
    invoke-direct { p0 }, Lcom/google/gson/internal/ConstructorConstructor$18;-><init>()V
    return-object p0
  :L8
    const/4 p0, 0
    return-object p0
.end method

.method private static newSpecialCollectionConstructor(Ljava/lang/reflect/Type;Ljava/lang/Class;)Lcom/google/gson/internal/ObjectConstructor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/reflect/Type;",
      "Ljava/lang/Class<",
      "-TT;>;)",
      "Lcom/google/gson/internal/ObjectConstructor<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 185
    const-class v0, Ljava/util/EnumSet;
    invoke-virtual { v0, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v0
    if-eqz v0, :L0
  .line 186
    new-instance p1, Lcom/google/gson/internal/ConstructorConstructor$5;
    invoke-direct { p1, p0 }, Lcom/google/gson/internal/ConstructorConstructor$5;-><init>(Ljava/lang/reflect/Type;)V
    return-object p1
  :L0
  .line 206
    const-class v0, Ljava/util/EnumMap;
    if-ne p1, v0, :L1
  .line 207
    new-instance p1, Lcom/google/gson/internal/ConstructorConstructor$6;
    invoke-direct { p1, p0 }, Lcom/google/gson/internal/ConstructorConstructor$6;-><init>(Ljava/lang/reflect/Type;)V
    return-object p1
  :L1
    const/4 p0, 0
    return-object p0
.end method

.method private newUnsafeAllocator(Ljava/lang/Class;)Lcom/google/gson/internal/ObjectConstructor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "-TT;>;)",
      "Lcom/google/gson/internal/ObjectConstructor<",
      "TT;>;"
    }
  .end annotation
  .registers 4
  .line 413
    iget-boolean v0, p0, Lcom/google/gson/internal/ConstructorConstructor;->useJdkUnsafe:Z
    if-eqz v0, :L0
  .line 414
    new-instance v0, Lcom/google/gson/internal/ConstructorConstructor$19;
    invoke-direct { v0, p0, p1 }, Lcom/google/gson/internal/ConstructorConstructor$19;-><init>(Lcom/google/gson/internal/ConstructorConstructor;Ljava/lang/Class;)V
    return-object v0
  :L0
  .line 432
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Unable to create instance of "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "; usage of JDK Unsafe is disabled. Registering an InstanceCreator or a TypeAdapter for this type, adding a no-args constructor, or enabling usage of JDK Unsafe may fix this problem."
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 440
    invoke-virtual { p1 }, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;
    move-result-object p1
    array-length p1, p1
    if-nez p1, :L1
  .line 443
    new-instance p1, Ljava/lang/StringBuilder;
    invoke-direct { p1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, " Or adjust your R8 configuration to keep the no-args constructor of the class."
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
  .line 450
    new-instance p1, Lcom/google/gson/internal/ConstructorConstructor$20;
    invoke-direct { p1, p0, v0 }, Lcom/google/gson/internal/ConstructorConstructor$20;-><init>(Lcom/google/gson/internal/ConstructorConstructor;Ljava/lang/String;)V
    return-object p1
.end method

.method public get(Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/internal/ObjectConstructor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/google/gson/reflect/TypeToken<",
      "TT;>;)",
      "Lcom/google/gson/internal/ObjectConstructor<",
      "TT;>;"
    }
  .end annotation
  .registers 5
  .line 98
    invoke-virtual { p1 }, Lcom/google/gson/reflect/TypeToken;->getType()Ljava/lang/reflect/Type;
    move-result-object v0
  .line 99
    invoke-virtual { p1 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object p1
  .line 104
    iget-object v1, p0, Lcom/google/gson/internal/ConstructorConstructor;->instanceCreators:Ljava/util/Map;
    invoke-interface { v1, v0 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/gson/InstanceCreator;
    if-eqz v1, :L0
  .line 106
    new-instance p1, Lcom/google/gson/internal/ConstructorConstructor$1;
    invoke-direct { p1, p0, v1, v0 }, Lcom/google/gson/internal/ConstructorConstructor$1;-><init>(Lcom/google/gson/internal/ConstructorConstructor;Lcom/google/gson/InstanceCreator;Ljava/lang/reflect/Type;)V
    return-object p1
  :L0
  .line 116
    iget-object v1, p0, Lcom/google/gson/internal/ConstructorConstructor;->instanceCreators:Ljava/util/Map;
    invoke-interface { v1, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/gson/InstanceCreator;
    if-eqz v1, :L1
  .line 118
    new-instance p1, Lcom/google/gson/internal/ConstructorConstructor$2;
    invoke-direct { p1, p0, v1, v0 }, Lcom/google/gson/internal/ConstructorConstructor$2;-><init>(Lcom/google/gson/internal/ConstructorConstructor;Lcom/google/gson/InstanceCreator;Ljava/lang/reflect/Type;)V
    return-object p1
  :L1
  .line 129
    invoke-static { v0, p1 }, Lcom/google/gson/internal/ConstructorConstructor;->newSpecialCollectionConstructor(Ljava/lang/reflect/Type;Ljava/lang/Class;)Lcom/google/gson/internal/ObjectConstructor;
    move-result-object v1
    if-eqz v1, :L2
    return-object v1
  :L2
  .line 134
    iget-object v1, p0, Lcom/google/gson/internal/ConstructorConstructor;->reflectionFilters:Ljava/util/List;
  .line 135
    invoke-static { v1, p1 }, Lcom/google/gson/internal/ReflectionAccessFilterHelper;->getFilterResult(Ljava/util/List;Ljava/lang/Class;)Lcom/google/gson/ReflectionAccessFilter$FilterResult;
    move-result-object v1
  .line 136
    invoke-static { p1, v1 }, Lcom/google/gson/internal/ConstructorConstructor;->newDefaultConstructor(Ljava/lang/Class;Lcom/google/gson/ReflectionAccessFilter$FilterResult;)Lcom/google/gson/internal/ObjectConstructor;
    move-result-object v2
    if-eqz v2, :L3
    return-object v2
  :L3
  .line 141
    invoke-static { v0, p1 }, Lcom/google/gson/internal/ConstructorConstructor;->newDefaultImplementationConstructor(Ljava/lang/reflect/Type;Ljava/lang/Class;)Lcom/google/gson/internal/ObjectConstructor;
    move-result-object v0
    if-eqz v0, :L4
    return-object v0
  :L4
  .line 148
    invoke-static { p1 }, Lcom/google/gson/internal/ConstructorConstructor;->checkInstantiable(Ljava/lang/Class;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L5
  .line 150
    new-instance p1, Lcom/google/gson/internal/ConstructorConstructor$3;
    invoke-direct { p1, p0, v0 }, Lcom/google/gson/internal/ConstructorConstructor$3;-><init>(Lcom/google/gson/internal/ConstructorConstructor;Ljava/lang/String;)V
    return-object p1
  :L5
  .line 160
    sget-object v0, Lcom/google/gson/ReflectionAccessFilter$FilterResult;->ALLOW:Lcom/google/gson/ReflectionAccessFilter$FilterResult;
    if-ne v1, v0, :L6
  .line 162
    invoke-direct { p0, p1 }, Lcom/google/gson/internal/ConstructorConstructor;->newUnsafeAllocator(Ljava/lang/Class;)Lcom/google/gson/internal/ObjectConstructor;
    move-result-object p1
    return-object p1
  :L6
  .line 164
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Unable to create instance of "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v0, "; ReflectionAccessFilter does not permit using reflection or Unsafe. Register an InstanceCreator or a TypeAdapter for this type or adjust the access filter to allow using reflection."
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
  .line 170
    new-instance v0, Lcom/google/gson/internal/ConstructorConstructor$4;
    invoke-direct { v0, p0, p1 }, Lcom/google/gson/internal/ConstructorConstructor$4;-><init>(Lcom/google/gson/internal/ConstructorConstructor;Ljava/lang/String;)V
    return-object v0
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 461
    iget-object v0, p0, Lcom/google/gson/internal/ConstructorConstructor;->instanceCreators:Ljava/util/Map;
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
