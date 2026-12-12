.class Lcom/google/gson/internal/bind/ObjectTypeAdapter$1;
.super Ljava/lang/Object;
.implements Lcom/google/gson/TypeAdapterFactory;
.source "ObjectTypeAdapter.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/gson/internal/bind/ObjectTypeAdapter;->newFactory(Lcom/google/gson/ToNumberStrategy;)Lcom/google/gson/TypeAdapterFactory;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic val$toNumberStrategy:Lcom/google/gson/ToNumberStrategy;

.method constructor <init>(Lcom/google/gson/ToNumberStrategy;)V
  .registers 2
  .line 53
    iput-object p1, p0, Lcom/google/gson/internal/bind/ObjectTypeAdapter$1;->val$toNumberStrategy:Lcom/google/gson/ToNumberStrategy;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public create(Lcom/google/gson/Gson;Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Ljava/lang/Object;",
      ">(",
      "Lcom/google/gson/Gson;",
      "Lcom/google/gson/reflect/TypeToken<",
      "TT;>;)",
      "Lcom/google/gson/TypeAdapter<",
      "TT;>;"
    }
  .end annotation
  .registers 5
  .line 57
    invoke-virtual { p2 }, Lcom/google/gson/reflect/TypeToken;->getRawType()Ljava/lang/Class;
    move-result-object p2
    const-class v0, Ljava/lang/Object;
    const/4 v1, 0
    if-ne p2, v0, :L0
  .line 58
    new-instance p2, Lcom/google/gson/internal/bind/ObjectTypeAdapter;
    iget-object v0, p0, Lcom/google/gson/internal/bind/ObjectTypeAdapter$1;->val$toNumberStrategy:Lcom/google/gson/ToNumberStrategy;
    invoke-direct { p2, p1, v0, v1 }, Lcom/google/gson/internal/bind/ObjectTypeAdapter;-><init>(Lcom/google/gson/Gson;Lcom/google/gson/ToNumberStrategy;Lcom/google/gson/internal/bind/ObjectTypeAdapter$1;)V
    return-object p2
  :L0
    return-object v1
.end method
