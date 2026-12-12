.class final Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;
.super Lcom/google/gson/TypeAdapter;
.source "TypeAdapterRuntimeTypeWrapper.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Lcom/google/gson/TypeAdapter<",
    "TT;>;"
  }
.end annotation

.field private final context:Lcom/google/gson/Gson;

.field private final delegate:Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/TypeAdapter<",
      "TT;>;"
    }
  .end annotation
.end field

.field private final type:Ljava/lang/reflect/Type;

.method constructor <init>(Lcom/google/gson/Gson;Lcom/google/gson/TypeAdapter;Ljava/lang/reflect/Type;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/Gson;",
      "Lcom/google/gson/TypeAdapter<",
      "TT;>;",
      "Ljava/lang/reflect/Type;",
      ")V"
    }
  .end annotation
  .registers 4
  .line 32
    invoke-direct { p0 }, Lcom/google/gson/TypeAdapter;-><init>()V
  .line 33
    iput-object p1, p0, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;->context:Lcom/google/gson/Gson;
  .line 34
    iput-object p2, p0, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;->delegate:Lcom/google/gson/TypeAdapter;
  .line 35
    iput-object p3, p0, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;->type:Ljava/lang/reflect/Type;
    return-void
.end method

.method private static getRuntimeTypeIfMoreSpecific(Ljava/lang/reflect/Type;Ljava/lang/Object;)Ljava/lang/reflect/Type;
  .registers 3
    if-eqz p1, :L1
  .line 98
    instance-of v0, p0, Ljava/lang/Class;
    if-nez v0, :L0
    instance-of v0, p0, Ljava/lang/reflect/TypeVariable;
    if-eqz v0, :L1
  :L0
  .line 99
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p0
  :L1
    return-object p0
.end method

.method private static isReflective(Lcom/google/gson/TypeAdapter;)Z
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/TypeAdapter<",
      "*>;)Z"
    }
  .end annotation
  .registers 2
  :L0
  .line 83
    instance-of v0, p0, Lcom/google/gson/internal/bind/SerializationDelegatingTypeAdapter;
    if-eqz v0, :L2
  .line 84
    move-object v0, p0
    check-cast v0, Lcom/google/gson/internal/bind/SerializationDelegatingTypeAdapter;
  .line 85
    invoke-virtual { v0 }, Lcom/google/gson/internal/bind/SerializationDelegatingTypeAdapter;->getSerializationDelegate()Lcom/google/gson/TypeAdapter;
    move-result-object v0
    if-ne v0, p0, :L1
    goto :L2
  :L1
    move-object p0, v0
    goto :L0
  :L2
  .line 93
    instance-of p0, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$Adapter;
    return p0
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/stream/JsonReader;",
      ")TT;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 40
    iget-object v0, p0, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;->delegate:Lcom/google/gson/TypeAdapter;
    invoke-virtual { v0, p1 }, Lcom/google/gson/TypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/stream/JsonWriter;",
      "TT;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 52
    iget-object v0, p0, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;->delegate:Lcom/google/gson/TypeAdapter;
  .line 53
    iget-object v1, p0, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;->type:Ljava/lang/reflect/Type;
    invoke-static { v1, p2 }, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;->getRuntimeTypeIfMoreSpecific(Ljava/lang/reflect/Type;Ljava/lang/Object;)Ljava/lang/reflect/Type;
    move-result-object v1
  .line 54
    iget-object v2, p0, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;->type:Ljava/lang/reflect/Type;
    if-eq v1, v2, :L1
  .line 56
    iget-object v0, p0, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;->context:Lcom/google/gson/Gson;
  .line 57
    invoke-static { v1 }, Lcom/google/gson/reflect/TypeToken;->get(Ljava/lang/reflect/Type;)Lcom/google/gson/reflect/TypeToken;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/google/gson/Gson;->getAdapter(Lcom/google/gson/reflect/TypeToken;)Lcom/google/gson/TypeAdapter;
    move-result-object v0
  .line 61
    instance-of v1, v0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$Adapter;
    if-nez v1, :L0
    goto :L1
  :L0
  .line 64
    iget-object v1, p0, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;->delegate:Lcom/google/gson/TypeAdapter;
    invoke-static { v1 }, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;->isReflective(Lcom/google/gson/TypeAdapter;)Z
    move-result v1
    if-nez v1, :L1
  .line 67
    iget-object v0, p0, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;->delegate:Lcom/google/gson/TypeAdapter;
  :L1
  .line 73
    invoke-virtual { v0, p1, p2 }, Lcom/google/gson/TypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
    return-void
.end method
