.class Lcom/google/gson/internal/bind/TypeAdapters$34;
.super Ljava/lang/Object;
.implements Lcom/google/gson/TypeAdapterFactory;
.source "TypeAdapters.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/gson/internal/bind/TypeAdapters;->newTypeHierarchyFactory(Ljava/lang/Class;Lcom/google/gson/TypeAdapter;)Lcom/google/gson/TypeAdapterFactory;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$clazz:Ljava/lang/Class;

.field final synthetic val$typeAdapter:Lcom/google/gson/TypeAdapter;

.method constructor <init>(Ljava/lang/Class;Lcom/google/gson/TypeAdapter;)V
  .registers 3
  .line 1127
    iput-object p1, p0, Lcom/google/gson/internal/bind/TypeAdapters$34;->val$clazz:Ljava/lang/Class;
    iput-object p2, p0, Lcom/google/gson/internal/bind/TypeAdapters$34;->val$typeAdapter:Lcom/google/gson/TypeAdapter;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public create(Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T2:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/google/gson/Gson;",
      "Lcom/google/gson/reflect/TypeToken<",
      "TT2;>;)",
      "Lcom/google/gson/TypeAdapter<",
      "TT2;>;"
    }
  .end annotation
  .registers 3
  .line 1131
    invoke-virtual { p2 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object p1
  .line 1132
    iget-object p2, p0, Lcom/google/gson/internal/bind/TypeAdapters$34;->val$clazz:Ljava/lang/Class;
    invoke-virtual { p2, p1 }, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z
    move-result p2
    if-nez p2, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 1135
    new-instance p2, Lcom/google/gson/internal/bind/TypeAdapters$34$1;
    invoke-direct { p2, p0, p1 }, Lcom/google/gson/internal/bind/TypeAdapters$34$1;-><init>(Lcom/google/gson/internal/bind/TypeAdapters$34;Ljava/lang/Class;)V
    return-object p2
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 1161
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Factory[typeHierarchy="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/google/gson/internal/bind/TypeAdapters$34;->val$clazz:Ljava/lang/Class;
    invoke-virtual { v1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ",adapter="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/google/gson/internal/bind/TypeAdapters$34;->val$typeAdapter:Lcom/google/gson/TypeAdapter;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
