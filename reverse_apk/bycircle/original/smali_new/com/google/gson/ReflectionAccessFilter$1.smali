.class Lcom/google/gson/ReflectionAccessFilter$1;
.super Ljava/lang/Object;
.implements Lcom/google/gson/ReflectionAccessFilter;
.source "ReflectionAccessFilter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/ReflectionAccessFilter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 113
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public check(Ljava/lang/Class;)Lcom/google/gson/ReflectionAccessFilter$FilterResult;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/Class<",
      "*>;)",
      "Lcom/google/gson/ReflectionAccessFilter$FilterResult;"
    }
  .end annotation
  .registers 2
  .line 116
    invoke-static { p1 }, Lcom/google/gson/internal/ReflectionAccessFilterHelper;->isJavaType(Ljava/lang/Class;)Z
    move-result p1
    if-eqz p1, :L0
  .line 117
    sget-object p1, Lcom/google/gson/ReflectionAccessFilter$FilterResult;->BLOCK_INACCESSIBLE:Lcom/google/gson/ReflectionAccessFilter$FilterResult;
    return-object p1
  :L0
  .line 118
    sget-object p1, Lcom/google/gson/ReflectionAccessFilter$FilterResult;->INDECISIVE:Lcom/google/gson/ReflectionAccessFilter$FilterResult;
    return-object p1
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 123
    const-string v0, "ReflectionAccessFilter#BLOCK_INACCESSIBLE_JAVA"
    return-object v0
.end method
