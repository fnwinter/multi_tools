.class Lcom/google/gson/internal/reflect/ReflectionHelper$RecordNotSupportedHelper;
.super Lcom/google/gson/internal/reflect/ReflectionHelper$RecordHelper;
.source "ReflectionHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/reflect/ReflectionHelper;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "RecordNotSupportedHelper"
.end annotation

.method private constructor <init>()V
  .registers 2
    const/4 v0, 0
  .line 299
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/reflect/ReflectionHelper$RecordHelper;-><init>(Lcom/google/gson/internal/reflect/ReflectionHelper$1;)V
    return-void
.end method

.method synthetic constructor <init>(Lcom/google/gson/internal/reflect/ReflectionHelper$1;)V
  .registers 2
  .line 299
    invoke-direct { p0 }, Lcom/google/gson/internal/reflect/ReflectionHelper$RecordNotSupportedHelper;-><init>()V
    return-void
.end method

.method public getAccessor(Ljava/lang/Class;Ljava/lang/reflect/Field;)Ljava/lang/reflect/Method;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;",
      "Ljava/lang/reflect/Field;",
      ")",
      "Ljava/lang/reflect/Method;"
    }
  .end annotation
  .registers 3
  .line 320
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string p2, "Records are not supported on this JVM, this method should not be called"
    invoke-direct { p1, p2 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method getCanonicalRecordConstructor(Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Ljava/lang/Class<",
      "TT;>;)",
      "Ljava/lang/reflect/Constructor<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 314
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Records are not supported on this JVM, this method should not be called"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method getRecordComponentNames(Ljava/lang/Class;)[Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)[",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 3
  .line 308
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    const-string v0, "Records are not supported on this JVM, this method should not be called"
    invoke-direct { p1, v0 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method isRecord(Ljava/lang/Class;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)Z"
    }
  .end annotation
  .registers 2
    const/4 p1, 0
    return p1
.end method
