.class Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker$1;
.super Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker;
.source "ReflectionAccessFilterHelper.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$canAccessMethod:Ljava/lang/reflect/Method;

.method constructor <init>(Ljava/lang/reflect/Method;)V
  .registers 2
  .line 91
    iput-object p1, p0, Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker$1;->val$canAccessMethod:Ljava/lang/reflect/Method;
    const/4 p1, 0
    invoke-direct { p0, p1 }, Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker;-><init>(Lcom/google/gson/internal/ReflectionAccessFilterHelper$1;)V
    return-void
.end method

.method public canAccess(Ljava/lang/reflect/AccessibleObject;Ljava/lang/Object;)Z
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 95
    iget-object v0, p0, Lcom/google/gson/internal/ReflectionAccessFilterHelper$AccessChecker$1;->val$canAccessMethod:Ljava/lang/reflect/Method;
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-virtual { v0, p1, p2 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Boolean;
    invoke-virtual { p1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result p1
  :L1
    return p1
  :L2
    move-exception p1
  .line 97
    new-instance p2, Ljava/lang/RuntimeException;
    const-string v0, "Failed invoking canAccess"
    invoke-direct { p2, v0, p1 }, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw p2
.end method
