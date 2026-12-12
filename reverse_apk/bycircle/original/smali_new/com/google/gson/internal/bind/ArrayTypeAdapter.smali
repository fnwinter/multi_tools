.class public final Lcom/google/gson/internal/bind/ArrayTypeAdapter;
.super Lcom/google/gson/TypeAdapter;
.source "ArrayTypeAdapter.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<E:",
    "Ljava/lang/Object;",
    ">",
    "Lcom/google/gson/TypeAdapter<",
    "Ljava/lang/Object;",
    ">;"
  }
.end annotation

.field public final static FACTORY:Lcom/google/gson/TypeAdapterFactory;

.field private final componentType:Ljava/lang/Class;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/lang/Class<",
      "TE;>;"
    }
  .end annotation
.end field

.field private final componentTypeAdapter:Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/TypeAdapter<",
      "TE;>;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 1
  .line 35
    new-instance v0, Lcom/google/gson/internal/bind/ArrayTypeAdapter$1;
    invoke-direct { v0 }, Lcom/google/gson/internal/bind/ArrayTypeAdapter$1;-><init>()V
    sput-object v0, Lcom/google/gson/internal/bind/ArrayTypeAdapter;->FACTORY:Lcom/google/gson/TypeAdapterFactory;
    return-void
.end method

.method public constructor <init>(Lcom/google/gson/Gson;Lcom/google/gson/TypeAdapter;Ljava/lang/Class;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/Gson;",
      "Lcom/google/gson/TypeAdapter<",
      "TE;>;",
      "Ljava/lang/Class<",
      "TE;>;)V"
    }
  .end annotation
  .registers 5
  .line 60
    invoke-direct { p0 }, Lcom/google/gson/TypeAdapter;-><init>()V
  .line 61
    new-instance v0, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;
    invoke-direct { v0, p1, p2, p3 }, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;-><init>(Lcom/google/gson/Gson;Lcom/google/gson/TypeAdapter;Ljava/lang/reflect/Type;)V
    iput-object v0, p0, Lcom/google/gson/internal/bind/ArrayTypeAdapter;->componentTypeAdapter:Lcom/google/gson/TypeAdapter;
  .line 63
    iput-object p3, p0, Lcom/google/gson/internal/bind/ArrayTypeAdapter;->componentType:Ljava/lang/Class;
    return-void
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 68
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L0
  .line 69
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextNull()V
    const/4 p1, 0
    return-object p1
  :L0
  .line 73
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 74
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->beginArray()V
  :L1
  .line 75
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
  .line 76
    iget-object v1, p0, Lcom/google/gson/internal/bind/ArrayTypeAdapter;->componentTypeAdapter:Lcom/google/gson/TypeAdapter;
    invoke-virtual { v1, p1 }, Lcom/google/gson/TypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    move-result-object v1
  .line 77
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    goto :L1
  :L2
  .line 79
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->endArray()V
  .line 81
    invoke-virtual { v0 }, Ljava/util/ArrayList;->size()I
    move-result p1
  .line 83
    iget-object v1, p0, Lcom/google/gson/internal/bind/ArrayTypeAdapter;->componentType:Ljava/lang/Class;
    invoke-virtual { v1 }, Ljava/lang/Class;->isPrimitive()Z
    move-result v1
    if-eqz v1, :L5
  .line 84
    iget-object v1, p0, Lcom/google/gson/internal/bind/ArrayTypeAdapter;->componentType:Ljava/lang/Class;
    invoke-static { v1, p1 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;
    move-result-object v1
    const/4 v2, 0
  :L3
    if-ge v2, p1, :L4
  .line 86
    invoke-virtual { v0, v2 }, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
    move-result-object v3
    invoke-static { v1, v2, v3 }, Ljava/lang/reflect/Array;->set(Ljava/lang/Object;ILjava/lang/Object;)V
    add-int/lit8 v2, v2, 1
    goto :L3
  :L4
    return-object v1
  :L5
  .line 93
    iget-object v1, p0, Lcom/google/gson/internal/bind/ArrayTypeAdapter;->componentType:Ljava/lang/Class;
    invoke-static { v1, p1 }, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, [Ljava/lang/Object;
  .line 94
    invoke-virtual { v0, p1 }, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
    if-nez p2, :L0
  .line 101
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->nullValue()Lcom/google/gson/stream/JsonWriter;
    return-void
  :L0
  .line 105
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->beginArray()Lcom/google/gson/stream/JsonWriter;
  .line 106
    invoke-static { p2 }, Ljava/lang/reflect/Array;->getLength(Ljava/lang/Object;)I
    move-result v0
    const/4 v1, 0
  :L1
    if-ge v1, v0, :L2
  .line 108
    invoke-static { p2, v1 }, Ljava/lang/reflect/Array;->get(Ljava/lang/Object;I)Ljava/lang/Object;
    move-result-object v2
  .line 109
    iget-object v3, p0, Lcom/google/gson/internal/bind/ArrayTypeAdapter;->componentTypeAdapter:Lcom/google/gson/TypeAdapter;
    invoke-virtual { v3, p1, v2 }, Lcom/google/gson/TypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
    add-int/lit8 v1, v1, 1
    goto :L1
  :L2
  .line 111
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->endArray()Lcom/google/gson/stream/JsonWriter;
    return-void
.end method
