.class public final Lcom/blankj/utilcode/util/ReflectUtils;
.super Ljava/lang/Object;
.source "ReflectUtils.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;,
    Lcom/blankj/utilcode/util/ReflectUtils$NULL;
  }
.end annotation

.field private final object:Ljava/lang/Object;

.field private final type:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
.end field

.method private constructor <init>(Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)V"
    }
  .end annotation
  .registers 2
  .line 33
    invoke-direct { p0, p1, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V
    return-void
.end method

.method private constructor <init>(Ljava/lang/Class;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/Object;",
      ")V"
    }
  .end annotation
  .registers 3
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 37
    iput-object p1, p0, Lcom/blankj/utilcode/util/ReflectUtils;->type:Ljava/lang/Class;
  .line 38
    iput-object p2, p0, Lcom/blankj/utilcode/util/ReflectUtils;->object:Ljava/lang/Object;
    return-void
.end method

.method static synthetic access$000(Lcom/blankj/utilcode/util/ReflectUtils;Ljava/lang/Class;)Ljava/lang/Class;
  .registers 2
  .line 26
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->wrapper(Ljava/lang/Class;)Ljava/lang/Class;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$100(Lcom/blankj/utilcode/util/ReflectUtils;)Ljava/lang/Object;
  .registers 1
  .line 26
    iget-object p0, p0, Lcom/blankj/utilcode/util/ReflectUtils;->object:Ljava/lang/Object;
    return-object p0
.end method

.method static synthetic access$200(Ljava/lang/String;)Ljava/lang/String;
  .registers 1
  .line 26
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ReflectUtils;->property(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method private accessible(Ljava/lang/reflect/AccessibleObject;)Ljava/lang/reflect/AccessibleObject;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/reflect/AccessibleObject;",
      ">(TT;)TT;"
    }
  .end annotation
  .registers 4
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 410
    instance-of v0, p1, Ljava/lang/reflect/Member;
    if-eqz v0, :L1
  .line 411
    move-object v0, p1
    check-cast v0, Ljava/lang/reflect/Member;
  .line 412
    invoke-interface { v0 }, Ljava/lang/reflect/Member;->getModifiers()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/reflect/Modifier;->isPublic(I)Z
    move-result v1
    if-eqz v1, :L1
  .line 413
    invoke-interface { v0 }, Ljava/lang/reflect/Member;->getDeclaringClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getModifiers()I
    move-result v0
    invoke-static { v0 }, Ljava/lang/reflect/Modifier;->isPublic(I)Z
    move-result v0
    if-eqz v0, :L1
    return-object p1
  :L1
  .line 417
    invoke-virtual { p1 }, Ljava/lang/reflect/AccessibleObject;->isAccessible()Z
    move-result v0
    if-nez v0, :L2
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
  :L2
    return-object p1
.end method

.method private exactMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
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
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/NoSuchMethodException; { :L2 .. :L3 } :L4
  .registers 4
  .line 320
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ReflectUtils;->type()Ljava/lang/Class;
    move-result-object v0
  :L0
  .line 322
    invoke-virtual { v0, p1, p2 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object p1
  :L1
    return-object p1
  :L2
  .line 326
    invoke-virtual { v0, p1, p2 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object p1
  :L3
    return-object p1
  :L4
  .line 329
    invoke-virtual { v0 }, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;
    move-result-object v0
    if-eqz v0, :L5
    goto :L2
  :L5
  .line 331
    new-instance p1, Ljava/lang/NoSuchMethodException;
    invoke-direct { p1 }, Ljava/lang/NoSuchMethodException;-><init>()V
    throw p1
.end method

.method private static forName(Ljava/lang/String;)Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 96
    invoke-static { p0 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 98
    new-instance v0, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method private static forName(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/ClassLoader;",
      ")",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
  .catch Ljava/lang/ClassNotFoundException; { :L0 .. :L1 } :L2
  .registers 3
    const/4 v0, 1
  :L0
  .line 104
    invoke-static { p0, v0, p1 }, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 106
    new-instance p1, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    invoke-direct { p1, p0 }, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;-><init>(Ljava/lang/Throwable;)V
    throw p1
.end method

.method private getAccessibleField(Ljava/lang/String;)Ljava/lang/reflect/Field;
  .catch Ljava/lang/NoSuchFieldException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/NoSuchFieldException; { :L3 .. :L4 } :L5
  .registers 5
  .line 244
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ReflectUtils;->type()Ljava/lang/Class;
    move-result-object v0
  :L0
  .line 246
    invoke-virtual { v0, p1 }, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/blankj/utilcode/util/ReflectUtils;->accessible(Ljava/lang/reflect/AccessibleObject;)Ljava/lang/reflect/AccessibleObject;
    move-result-object v1
    check-cast v1, Ljava/lang/reflect/Field;
  :L1
    return-object v1
  :L2
    move-exception v1
  :L3
  .line 250
    invoke-virtual { v0, p1 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v2
    invoke-direct { p0, v2 }, Lcom/blankj/utilcode/util/ReflectUtils;->accessible(Ljava/lang/reflect/AccessibleObject;)Ljava/lang/reflect/AccessibleObject;
    move-result-object v2
    check-cast v2, Ljava/lang/reflect/Field;
  :L4
    return-object v2
  :L5
  .line 253
    invoke-virtual { v0 }, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;
    move-result-object v0
    if-eqz v0, :L6
    goto :L3
  :L6
  .line 255
    new-instance p1, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    invoke-direct { p1, v1 }, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;-><init>(Ljava/lang/Throwable;)V
    throw p1
.end method

.method private varargs getArgsType([Ljava/lang/Object;)[Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([",
      "Ljava/lang/Object;",
      ")[",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
  .registers 5
    const/4 v0, 0
    if-nez p1, :L0
  .line 151
    new-array p1, v0, [Ljava/lang/Class;
    return-object p1
  :L0
  .line 152
    array-length v1, p1
    new-array v1, v1, [Ljava/lang/Class;
  :L1
  .line 153
    array-length v2, p1
    if-ge v0, v2, :L4
  .line 154
    aget-object v2, p1, v0
    if-nez v2, :L2
  .line 155
    const-class v2, Lcom/blankj/utilcode/util/ReflectUtils$NULL;
    goto :L3
  :L2
    invoke-virtual { v2 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
  :L3
    aput-object v2, v1, v0
    add-int/lit8 v0, v0, 1
    goto :L1
  :L4
    return-object v1
.end method

.method private getField(Ljava/lang/String;)Ljava/lang/reflect/Field;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/IllegalAccessException;
    }
  .end annotation
  .catch Ljava/lang/NoSuchFieldException; { :L0 .. :L1 } :L2
  .registers 5
  .line 229
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->getAccessibleField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object p1
  .line 230
    invoke-virtual { p1 }, Ljava/lang/reflect/Field;->getModifiers()I
    move-result v0
    const/16 v1, 16
    and-int/2addr v0, v1
    if-ne v0, v1, :L3
    const/4 v0, 1
  :L0
  .line 232
    const-class v1, Ljava/lang/reflect/Field;
    const-string v2, "modifiers"
    invoke-virtual { v1, v2 }, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object v1
  .line 233
    invoke-virtual { v1, v0 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  .line 234
    invoke-virtual { p1 }, Ljava/lang/reflect/Field;->getModifiers()I
    move-result v2
    and-int/lit8 v2, v2, -17
    invoke-virtual { v1, p1, v2 }, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V
  :L1
    goto :L3
  :L2
  .line 237
    invoke-virtual { p1, v0 }, Ljava/lang/reflect/Field;->setAccessible(Z)V
  :L3
    return-object p1
.end method

.method private isSimilarSignature(Ljava/lang/reflect/Method;Ljava/lang/String;[Ljava/lang/Class;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/reflect/Method;",
      "Ljava/lang/String;",
      "[",
      "Ljava/lang/Class<",
      "*>;)Z"
    }
  .end annotation
  .registers 5
  .line 389
    invoke-virtual { p1 }, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0, p2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L0
  .line 390
    invoke-virtual { p1 }, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;
    move-result-object p1
    invoke-direct { p0, p1, p3 }, Lcom/blankj/utilcode/util/ReflectUtils;->match([Ljava/lang/Class;[Ljava/lang/Class;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method private match([Ljava/lang/Class;[Ljava/lang/Class;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "([",
      "Ljava/lang/Class<",
      "*>;[",
      "Ljava/lang/Class<",
      "*>;)Z"
    }
  .end annotation
  .registers 7
  .line 394
    array-length v0, p1
    array-length v1, p2
    const/4 v2, 0
    if-ne v0, v1, :L4
    move v0, v2
  :L0
  .line 395
    array-length v1, p2
    if-ge v0, v1, :L3
  .line 396
    aget-object v1, p2, v0
    const-class v3, Lcom/blankj/utilcode/util/ReflectUtils$NULL;
    if-eq v1, v3, :L2
    aget-object v1, p1, v0
  .line 397
    invoke-direct { p0, v1 }, Lcom/blankj/utilcode/util/ReflectUtils;->wrapper(Ljava/lang/Class;)Ljava/lang/Class;
    move-result-object v1
    aget-object v3, p2, v0
    invoke-direct { p0, v3 }, Lcom/blankj/utilcode/util/ReflectUtils;->wrapper(Ljava/lang/Class;)Ljava/lang/Class;
    move-result-object v3
    invoke-virtual { v1, v3 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result v1
    if-eqz v1, :L1
    goto :L2
  :L1
    return v2
  :L2
    add-int/lit8 v0, v0, 1
    goto :L0
  :L3
    const/4 p1, 1
    return p1
  :L4
    return v2
.end method

.method private varargs method(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
  .catch Ljava/lang/Exception; { :L0 .. :L2 } :L3
  .registers 6
  :L0
  .line 306
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->accessible(Ljava/lang/reflect/AccessibleObject;)Ljava/lang/reflect/AccessibleObject;
  .line 307
    invoke-virtual { p1 }, Ljava/lang/reflect/Method;->getReturnType()Ljava/lang/Class;
    move-result-object v0
    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    if-ne v0, v1, :L1
  .line 308
    invoke-virtual { p1, p2, p3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 309
    invoke-static { p2 }, Lcom/blankj/utilcode/util/ReflectUtils;->reflect(Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
    move-result-object p1
    return-object p1
  :L1
  .line 311
    invoke-virtual { p1, p2, p3 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    invoke-static { p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->reflect(Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
    move-result-object p1
  :L2
    return-object p1
  :L3
    move-exception p1
  .line 314
    new-instance p2, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    invoke-direct { p2, p1 }, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;-><init>(Ljava/lang/Throwable;)V
    throw p2
.end method

.method private varargs newInstance(Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/reflect/Constructor<",
      "*>;[",
      "Ljava/lang/Object;",
      ")",
      "Lcom/blankj/utilcode/util/ReflectUtils;"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 183
    new-instance v0, Lcom/blankj/utilcode/util/ReflectUtils;
  .line 184
    invoke-virtual { p1 }, Ljava/lang/reflect/Constructor;->getDeclaringClass()Ljava/lang/Class;
    move-result-object v1
  .line 185
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->accessible(Ljava/lang/reflect/AccessibleObject;)Ljava/lang/reflect/AccessibleObject;
    move-result-object p1
    check-cast p1, Ljava/lang/reflect/Constructor;
    invoke-virtual { p1, p2 }, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    invoke-direct { v0, v1, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V
  :L1
    return-object v0
  :L2
    move-exception p1
  .line 188
    new-instance p2, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    invoke-direct { p2, p1 }, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;-><init>(Ljava/lang/Throwable;)V
    throw p2
.end method

.method private static property(Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 469
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
  .line 472
    const-string p0, ""
    return-object p0
  :L0
    const/4 v1, 1
    if-ne v0, v1, :L1
  .line 474
    invoke-virtual { p0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
  .line 476
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const/4 v2, 0
    invoke-virtual { p0, v2, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static reflect(Ljava/lang/Class;)Lcom/blankj/utilcode/util/ReflectUtils;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)",
      "Lcom/blankj/utilcode/util/ReflectUtils;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    }
  .end annotation
  .registers 2
  .line 79
    new-instance v0, Lcom/blankj/utilcode/util/ReflectUtils;
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/ReflectUtils;-><init>(Ljava/lang/Class;)V
    return-object v0
.end method

.method public static reflect(Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    }
  .end annotation
  .registers 3
  .line 91
    new-instance v0, Lcom/blankj/utilcode/util/ReflectUtils;
    if-nez p0, :L0
    const-class v1, Ljava/lang/Object;
    goto :L1
  :L0
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
  :L1
    invoke-direct { v0, v1, p0 }, Lcom/blankj/utilcode/util/ReflectUtils;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V
    return-object v0
.end method

.method public static reflect(Ljava/lang/String;)Lcom/blankj/utilcode/util/ReflectUtils;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    }
  .end annotation
  .registers 1
  .line 54
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ReflectUtils;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ReflectUtils;->reflect(Ljava/lang/Class;)Lcom/blankj/utilcode/util/ReflectUtils;
    move-result-object p0
    return-object p0
.end method

.method public static reflect(Ljava/lang/String;Ljava/lang/ClassLoader;)Lcom/blankj/utilcode/util/ReflectUtils;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    }
  .end annotation
  .registers 2
  .line 67
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->forName(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;
    move-result-object p0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/ReflectUtils;->reflect(Ljava/lang/Class;)Lcom/blankj/utilcode/util/ReflectUtils;
    move-result-object p0
    return-object p0
.end method

.method private similarMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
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
  .registers 11
  .line 337
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ReflectUtils;->type()Ljava/lang/Class;
    move-result-object v0
  .line 338
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
  .line 339
    invoke-virtual { v0 }, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;
    move-result-object v2
    array-length v3, v2
    const/4 v4, 0
    move v5, v4
  :L0
    if-ge v5, v3, :L2
    aget-object v6, v2, v5
  .line 340
    invoke-direct { p0, v6, p1, p2 }, Lcom/blankj/utilcode/util/ReflectUtils;->isSimilarSignature(Ljava/lang/reflect/Method;Ljava/lang/String;[Ljava/lang/Class;)Z
    move-result v7
    if-eqz v7, :L1
  .line 341
    invoke-interface { v1, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L1
    add-int/lit8 v5, v5, 1
    goto :L0
  :L2
  .line 344
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-nez v2, :L3
  .line 345
    invoke-direct { p0, v1 }, Lcom/blankj/utilcode/util/ReflectUtils;->sortMethods(Ljava/util/List;)V
  .line 346
    invoke-interface { v1, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/reflect/Method;
    return-object p1
  :L3
  .line 349
    invoke-virtual { v0 }, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;
    move-result-object v2
    array-length v3, v2
    move v5, v4
  :L4
    if-ge v5, v3, :L6
    aget-object v6, v2, v5
  .line 350
    invoke-direct { p0, v6, p1, p2 }, Lcom/blankj/utilcode/util/ReflectUtils;->isSimilarSignature(Ljava/lang/reflect/Method;Ljava/lang/String;[Ljava/lang/Class;)Z
    move-result v7
    if-eqz v7, :L5
  .line 351
    invoke-interface { v1, v6 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L5
    add-int/lit8 v5, v5, 1
    goto :L4
  :L6
  .line 354
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-nez v2, :L7
  .line 355
    invoke-direct { p0, v1 }, Lcom/blankj/utilcode/util/ReflectUtils;->sortMethods(Ljava/util/List;)V
  .line 356
    invoke-interface { v1, v4 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/reflect/Method;
    return-object p1
  :L7
  .line 358
    invoke-virtual { v0 }, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;
    move-result-object v0
    if-eqz v0, :L8
    goto :L3
  :L8
  .line 361
    new-instance v0, Ljava/lang/NoSuchMethodException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "No similar method "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " with params "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 362
    invoke-static { p2 }, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, " could be found on type "
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ReflectUtils;->type()Ljava/lang/Class;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string p2, "."
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/NoSuchMethodException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private sortConstructors(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/reflect/Constructor<",
      "*>;>;)V"
    }
  .end annotation
  .registers 3
  .line 161
    new-instance v0, Lcom/blankj/utilcode/util/ReflectUtils$1;
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/ReflectUtils$1;-><init>(Lcom/blankj/utilcode/util/ReflectUtils;)V
    invoke-static { p1, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    return-void
.end method

.method private sortMethods(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/reflect/Method;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 366
    new-instance v0, Lcom/blankj/utilcode/util/ReflectUtils$2;
    invoke-direct { v0, p0 }, Lcom/blankj/utilcode/util/ReflectUtils$2;-><init>(Lcom/blankj/utilcode/util/ReflectUtils;)V
    invoke-static { p1, v0 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    return-void
.end method

.method private type()Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/lang/Class<",
      "*>;"
    }
  .end annotation
  .registers 2
  .line 481
    iget-object v0, p0, Lcom/blankj/utilcode/util/ReflectUtils;->type:Ljava/lang/Class;
    return-object v0
.end method

.method private unwrap(Ljava/lang/Object;)Ljava/lang/Object;
  .registers 3
  .line 260
    instance-of v0, p1, Lcom/blankj/utilcode/util/ReflectUtils;
    if-eqz v0, :L0
  .line 261
    check-cast p1, Lcom/blankj/utilcode/util/ReflectUtils;
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->get()Ljava/lang/Object;
    move-result-object p1
  :L0
    return-object p1
.end method

.method private wrapper(Ljava/lang/Class;)Ljava/lang/Class;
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
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 487
    invoke-virtual { p1 }, Ljava/lang/Class;->isPrimitive()Z
    move-result v0
    if-eqz v0, :L9
  .line 488
    sget-object v0, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;
    if-ne v0, p1, :L1
  .line 489
    const-class p1, Ljava/lang/Boolean;
    return-object p1
  :L1
  .line 490
    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;
    if-ne v0, p1, :L2
  .line 491
    const-class p1, Ljava/lang/Integer;
    return-object p1
  :L2
  .line 492
    sget-object v0, Ljava/lang/Long;->TYPE:Ljava/lang/Class;
    if-ne v0, p1, :L3
  .line 493
    const-class p1, Ljava/lang/Long;
    return-object p1
  :L3
  .line 494
    sget-object v0, Ljava/lang/Short;->TYPE:Ljava/lang/Class;
    if-ne v0, p1, :L4
  .line 495
    const-class p1, Ljava/lang/Short;
    return-object p1
  :L4
  .line 496
    sget-object v0, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;
    if-ne v0, p1, :L5
  .line 497
    const-class p1, Ljava/lang/Byte;
    return-object p1
  :L5
  .line 498
    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;
    if-ne v0, p1, :L6
  .line 499
    const-class p1, Ljava/lang/Double;
    return-object p1
  :L6
  .line 500
    sget-object v0, Ljava/lang/Float;->TYPE:Ljava/lang/Class;
    if-ne v0, p1, :L7
  .line 501
    const-class p1, Ljava/lang/Float;
    return-object p1
  :L7
  .line 502
    sget-object v0, Ljava/lang/Character;->TYPE:Ljava/lang/Class;
    if-ne v0, p1, :L8
  .line 503
    const-class p1, Ljava/lang/Character;
    return-object p1
  :L8
  .line 504
    sget-object v0, Ljava/lang/Void;->TYPE:Ljava/lang/Class;
    if-ne v0, p1, :L9
  .line 505
    const-class p1, Ljava/lang/Void;
  :L9
    return-object p1
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 3
  .line 529
    instance-of v0, p1, Lcom/blankj/utilcode/util/ReflectUtils;
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/blankj/utilcode/util/ReflectUtils;->object:Ljava/lang/Object;
    check-cast p1, Lcom/blankj/utilcode/util/ReflectUtils;
    invoke-virtual { p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->get()Ljava/lang/Object;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method public field(Ljava/lang/String;)Lcom/blankj/utilcode/util/ReflectUtils;
  .catch Ljava/lang/IllegalAccessException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 204
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object p1
  .line 205
    new-instance v0, Lcom/blankj/utilcode/util/ReflectUtils;
    invoke-virtual { p1 }, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;
    move-result-object v1
    iget-object v2, p0, Lcom/blankj/utilcode/util/ReflectUtils;->object:Ljava/lang/Object;
    invoke-virtual { p1, v2 }, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    invoke-direct { v0, v1, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V
  :L1
    return-object v0
  :L2
    move-exception p1
  .line 207
    new-instance v0, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    invoke-direct { v0, p1 }, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public field(Ljava/lang/String;Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 220
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;
    move-result-object p1
  .line 221
    iget-object v0, p0, Lcom/blankj/utilcode/util/ReflectUtils;->object:Ljava/lang/Object;
    invoke-direct { p0, p2 }, Lcom/blankj/utilcode/util/ReflectUtils;->unwrap(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p2
    invoke-virtual { p1, v0, p2 }, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
  :L1
    return-object p0
  :L2
    move-exception p1
  .line 224
    new-instance p2, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    invoke-direct { p2, p1 }, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;-><init>(Ljava/lang/Throwable;)V
    throw p2
.end method

.method public get()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">()TT;"
    }
  .end annotation
  .registers 2
  .line 519
    iget-object v0, p0, Lcom/blankj/utilcode/util/ReflectUtils;->object:Ljava/lang/Object;
    return-object v0
.end method

.method public hashCode()I
  .registers 2
  .line 524
    iget-object v0, p0, Lcom/blankj/utilcode/util/ReflectUtils;->object:Ljava/lang/Object;
    invoke-virtual { v0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    return v0
.end method

.method public method(Ljava/lang/String;)Lcom/blankj/utilcode/util/ReflectUtils;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 278
    new-array v0, v0, [Ljava/lang/Object;
    invoke-virtual { p0, p1, v0 }, Lcom/blankj/utilcode/util/ReflectUtils;->method(Ljava/lang/String;[Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
    move-result-object p1
    return-object p1
.end method

.method public varargs method(Ljava/lang/String;[Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    }
  .end annotation
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/NoSuchMethodException; { :L2 .. :L3 } :L4
  .registers 6
  .line 290
    invoke-direct { p0, p2 }, Lcom/blankj/utilcode/util/ReflectUtils;->getArgsType([Ljava/lang/Object;)[Ljava/lang/Class;
    move-result-object v0
  :L0
  .line 292
    invoke-direct { p0, p1, v0 }, Lcom/blankj/utilcode/util/ReflectUtils;->exactMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v1
  .line 293
    iget-object v2, p0, Lcom/blankj/utilcode/util/ReflectUtils;->object:Ljava/lang/Object;
    invoke-direct { p0, v1, v2, p2 }, Lcom/blankj/utilcode/util/ReflectUtils;->method(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
    move-result-object p1
  :L1
    return-object p1
  :L2
  .line 296
    invoke-direct { p0, p1, v0 }, Lcom/blankj/utilcode/util/ReflectUtils;->similarMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object p1
  .line 297
    iget-object v0, p0, Lcom/blankj/utilcode/util/ReflectUtils;->object:Ljava/lang/Object;
    invoke-direct { p0, p1, v0, p2 }, Lcom/blankj/utilcode/util/ReflectUtils;->method(Ljava/lang/reflect/Method;Ljava/lang/Object;[Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
    move-result-object p1
  :L3
    return-object p1
  :L4
    move-exception p1
  .line 299
    new-instance p2, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    invoke-direct { p2, p1 }, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;-><init>(Ljava/lang/Throwable;)V
    throw p2
.end method

.method public newInstance()Lcom/blankj/utilcode/util/ReflectUtils;
  .registers 2
    const/4 v0, 0
  .line 120
    new-array v0, v0, [Ljava/lang/Object;
    invoke-virtual { p0, v0 }, Lcom/blankj/utilcode/util/ReflectUtils;->newInstance([Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
    move-result-object v0
    return-object v0
.end method

.method public varargs newInstance([Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
  .catch Ljava/lang/NoSuchMethodException; { :L0 .. :L1 } :L2
  .registers 11
  .line 130
    invoke-direct { p0, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->getArgsType([Ljava/lang/Object;)[Ljava/lang/Class;
    move-result-object v0
  :L0
  .line 132
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ReflectUtils;->type()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    move-result-object v1
  .line 133
    invoke-direct { p0, v1, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->newInstance(Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception v1
  .line 135
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 136
    invoke-direct { p0 }, Lcom/blankj/utilcode/util/ReflectUtils;->type()Ljava/lang/Class;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;
    move-result-object v3
    array-length v4, v3
    const/4 v5, 0
    move v6, v5
  :L3
    if-ge v6, v4, :L5
    aget-object v7, v3, v6
  .line 137
    invoke-virtual { v7 }, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;
    move-result-object v8
    invoke-direct { p0, v8, v0 }, Lcom/blankj/utilcode/util/ReflectUtils;->match([Ljava/lang/Class;[Ljava/lang/Class;)Z
    move-result v8
    if-eqz v8, :L4
  .line 138
    invoke-interface { v2, v7 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L4
    add-int/lit8 v6, v6, 1
    goto :L3
  :L5
  .line 141
    invoke-interface { v2 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L6
  .line 144
    invoke-direct { p0, v2 }, Lcom/blankj/utilcode/util/ReflectUtils;->sortConstructors(Ljava/util/List;)V
  .line 145
    invoke-interface { v2, v5 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/reflect/Constructor;
    invoke-direct { p0, v0, p1 }, Lcom/blankj/utilcode/util/ReflectUtils;->newInstance(Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Lcom/blankj/utilcode/util/ReflectUtils;
    move-result-object p1
    return-object p1
  :L6
  .line 142
    new-instance p1, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;
    invoke-direct { p1, v1 }, Lcom/blankj/utilcode/util/ReflectUtils$ReflectException;-><init>(Ljava/lang/Throwable;)V
    throw p1
.end method

.method public proxy(Ljava/lang/Class;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<P:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TP;>;)TP;"
    }
  .end annotation
  .registers 6
  .line 434
    iget-object v0, p0, Lcom/blankj/utilcode/util/ReflectUtils;->object:Ljava/lang/Object;
    instance-of v0, v0, Ljava/util/Map;
  .line 435
    new-instance v1, Lcom/blankj/utilcode/util/ReflectUtils$3;
    invoke-direct { v1, p0, v0 }, Lcom/blankj/utilcode/util/ReflectUtils$3;-><init>(Lcom/blankj/utilcode/util/ReflectUtils;Z)V
  .line 460
    invoke-virtual { p1 }, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;
    move-result-object v0
    const/4 v2, 1
    new-array v2, v2, [Ljava/lang/Class;
    const/4 v3, 0
    aput-object p1, v2, v3
    invoke-static { v0, v2, v1 }, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 534
    iget-object v0, p0, Lcom/blankj/utilcode/util/ReflectUtils;->object:Ljava/lang/Object;
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
