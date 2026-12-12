.class Lcom/google/gson/internal/ConstructorConstructor$18;
.super Ljava/lang/Object;
.implements Lcom/google/gson/internal/ObjectConstructor;
.source "ConstructorConstructor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/gson/internal/ConstructorConstructor;->newDefaultImplementationConstructor(Ljava/lang/reflect/Type;Ljava/lang/Class;)Lcom/google/gson/internal/ObjectConstructor;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Lcom/google/gson/internal/ObjectConstructor<",
    "TT;>;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 400
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public construct()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 2
  .line 403
    new-instance v0, Lcom/google/gson/internal/LinkedTreeMap;
    invoke-direct { v0 }, Lcom/google/gson/internal/LinkedTreeMap;-><init>()V
    return-object v0
.end method
