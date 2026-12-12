.class Lcom/google/gson/internal/ConstructorConstructor$8;
.super Ljava/lang/Object;
.implements Lcom/google/gson/internal/ObjectConstructor;
.source "ConstructorConstructor.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/gson/internal/ConstructorConstructor;->newDefaultConstructor(Ljava/lang/Class;Lcom/google/gson/ReflectionAccessFilter$FilterResult;)Lcom/google/gson/internal/ObjectConstructor;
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

.field final synthetic val$exceptionMessage:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 280
    iput-object p1, p0, Lcom/google/gson/internal/ConstructorConstructor$8;->val$exceptionMessage:Ljava/lang/String;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public construct()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TT;"
    }
  .end annotation
  .registers 3
  .line 286
    new-instance v0, Lcom/google/gson/JsonIOException;
    iget-object v1, p0, Lcom/google/gson/internal/ConstructorConstructor$8;->val$exceptionMessage:Ljava/lang/String;
    invoke-direct { v0, v1 }, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/String;)V
    throw v0
.end method
