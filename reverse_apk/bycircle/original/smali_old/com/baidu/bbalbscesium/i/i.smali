.class public Lcom/baidu/bbalbscesium/i/i;
.super Ljava/lang/Object;
.source ""

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/bbalbscesium/i/i$a;
  }
.end annotation

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static a(Ljava/lang/Class;)Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
  .registers 3
    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L0
    const-class p0, Ljava/lang/Character;
    return-object p0
  :L0
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L1
    const-class p0, Ljava/lang/Boolean;
    return-object p0
  :L1
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L2
    const-class p0, Ljava/lang/Long;
    return-object p0
  :L2
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L3
    const-class p0, Ljava/lang/Integer;
    return-object p0
  :L3
    sget-object v0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L4
    const-class p0, Ljava/lang/Short;
    return-object p0
  :L4
    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L5
    const-class p0, Ljava/lang/Byte;
    return-object p0
  :L5
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L6
    const-class p0, Ljava/lang/Float;
    return-object p0
  :L6
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;
    if-ne p0, v0, :L7
    const-class p0, Ljava/lang/Double;
    return-object p0
  :L7
    new-instance v0, Ljava/lang/IllegalArgumentException;
    filled-new-array { p0 }, [Ljava/lang/Object;
    move-result-object p0
    const-string v1, "Don't know the wrapper type for primitive type %s."
    invoke-static { v1, p0 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p0
    invoke-direct { v0, p0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private static a(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;[",
      "Ljava/lang/Object;",
      ")",
      "Ljava/lang/Object;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 14
    invoke-virtual { p0 }, Ljava/lang/Class;->getConstructors()[Ljava/lang/reflect/Constructor;
    move-result-object p0
    array-length v0, p0
    const/4 v1, 0
    const/4 v2, 0
    move-object v4, v1
    move v3, v2
  :L0
    if-ge v3, v0, :L13
    aget-object v5, p0, v3
    invoke-virtual { v5 }, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;
    move-result-object v6
    array-length v7, v6
    array-length v8, p1
    if-ge v7, v8, :L1
    goto :L12
  :L1
    move v7, v2
    move v8, v7
  :L2
    array-length v9, p1
    if-ge v7, v9, :L8
    aget-object v9, p1, v7
  :L3
    if-eqz v9, :L6
    array-length v10, v6
    if-ge v8, v10, :L6
    aget-object v10, v6, v8
    invoke-virtual { v10 }, Ljava/lang/Class;->isPrimitive()Z
    move-result v11
    if-eqz v11, :L4
    invoke-static { v10 }, Lcom/baidu/bbalbscesium/i/i;->a(Ljava/lang/Class;)Ljava/lang/Class;
    move-result-object v10
  :L4
    invoke-virtual { v10, v9 }, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z
    move-result v10
    if-eqz v10, :L5
    goto :L6
  :L5
    add-int/lit8 v8, v8, 1
    goto :L3
  :L6
    array-length v9, v6
    if-ne v8, v9, :L7
    goto :L8
  :L7
    add-int/lit8 v8, v8, 1
    add-int/lit8 v7, v7, 1
    goto :L2
  :L8
    array-length v8, p1
    if-ne v7, v8, :L12
    if-eqz v4, :L11
    array-length v7, v6
    invoke-virtual { v4 }, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;
    move-result-object v8
    array-length v8, v8
    if-ge v7, v8, :L9
    goto :L11
  :L9
    array-length v5, v6
    invoke-virtual { v4 }, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;
    move-result-object v6
    array-length v6, v6
    if-eq v5, v6, :L10
    goto :L12
  :L10
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string p1, "Multiple consturctors match parameters"
    invoke-direct { p0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L11
    move-object v4, v5
  :L12
    add-int/lit8 v3, v3, 1
    goto :L0
  :L13
    if-eqz v4, :L14
    invoke-virtual { v4, p1 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    return-object p0
  :L14
    return-object v1
.end method

.method public static a([B)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 2
    invoke-static { }, Lcom/baidu/bbalbscesium/k/a/g;->a()[B
    move-result-object v0
    invoke-static { v0, v0, p0 }, Lcom/baidu/bbalbscesium/k/a/c;->a([B[B[B)[B
    move-result-object p0
    new-instance v0, Ljava/lang/String;
    invoke-direct { v0, p0 }, Ljava/lang/String;-><init>([B)V
    return-object v0
.end method

.method public static a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/String;",
      "[",
      "Ljava/lang/Class<",
      "*>;)",
      "Ljava/lang/reflect/Method;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/NoSuchMethodException;
    }
  .end annotation
  .registers 3
    invoke-virtual { p0, p1, p2 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object p0
    const/4 p1, 1
    invoke-virtual { p0, p1 }, Ljava/lang/reflect/Method;->setAccessible(Z)V
    return-object p0
.end method

.method public static b(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;[",
      "Ljava/lang/Object;",
      ")",
      "Ljava/lang/Object;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 3
    if-eqz p1, :L0
    array-length v0, p1
    if-lez v0, :L0
    invoke-static { p0, p1 }, Lcom/baidu/bbalbscesium/i/i;->a(Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    return-object p0
  :L0
    invoke-virtual { p0 }, Ljava/lang/Class;->newInstance()Ljava/lang/Object;
    move-result-object p0
    return-object p0
.end method
