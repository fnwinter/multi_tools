.class public abstract Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$Adapter;
.super Lcom/google/gson/TypeAdapter;
.source "ReflectiveTypeAdapterFactory.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "Adapter"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    "A:",
    "Ljava/lang/Object;",
    ">",
    "Lcom/google/gson/TypeAdapter<",
    "TT;>;"
  }
.end annotation

.field private final fieldsData:Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;

.method constructor <init>(Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;)V
  .registers 2
  .line 476
    invoke-direct { p0 }, Lcom/google/gson/TypeAdapter;-><init>()V
  .line 477
    iput-object p1, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$Adapter;->fieldsData:Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;
    return-void
.end method

.method abstract createAccumulator()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()TA;"
    }
  .end annotation
.end method

.method abstract finalize(Ljava/lang/Object;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TA;)TT;"
    }
  .end annotation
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
  .catch Ljava/lang/IllegalStateException; { :L1 .. :L4 } :L7
  .catch Ljava/lang/IllegalAccessException; { :L1 .. :L4 } :L6
  .registers 5
  .line 500
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L0
  .line 501
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextNull()V
    const/4 p1, 0
    return-object p1
  :L0
  .line 505
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$Adapter;->createAccumulator()Ljava/lang/Object;
    move-result-object v0
  .line 506
    iget-object v1, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$Adapter;->fieldsData:Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;
    iget-object v1, v1, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;->deserializedFields:Ljava/util/Map;
  :L1
  .line 509
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->beginObject()V
  :L2
  .line 510
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->hasNext()Z
    move-result v2
    if-eqz v2, :L5
  .line 511
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextName()Ljava/lang/String;
    move-result-object v2
  .line 512
    invoke-interface { v1, v2 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;
    if-nez v2, :L3
  .line 514
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->skipValue()V
    goto :L2
  :L3
  .line 516
    invoke-virtual { p0, v0, p1, v2 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$Adapter;->readField(Ljava/lang/Object;Lcom/google/gson/stream/JsonReader;Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;)V
  :L4
    goto :L2
  :L5
  .line 524
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->endObject()V
  .line 525
    invoke-virtual { p0, v0 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$Adapter;->finalize(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
  :L6
    move-exception p1
  .line 522
    invoke-static { p1 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->createExceptionForUnexpectedIllegalAccess(Ljava/lang/IllegalAccessException;)Ljava/lang/RuntimeException;
    move-result-object p1
    throw p1
  :L7
    move-exception p1
  .line 520
    new-instance v0, Lcom/google/gson/JsonSyntaxException;
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method abstract readField(Ljava/lang/Object;Lcom/google/gson/stream/JsonReader;Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TA;",
      "Lcom/google/gson/stream/JsonReader;",
      "Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;",
      ")V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/IllegalAccessException;,
      Ljava/io/IOException;
    }
  .end annotation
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
  .catch Ljava/lang/IllegalAccessException; { :L1 .. :L3 } :L5
  .registers 5
    if-nez p2, :L0
  .line 483
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->nullValue()Lcom/google/gson/stream/JsonWriter;
    return-void
  :L0
  .line 487
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->beginObject()Lcom/google/gson/stream/JsonWriter;
  :L1
  .line 489
    iget-object v0, p0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$Adapter;->fieldsData:Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;
    iget-object v0, v0, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$FieldsData;->serializedFields:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;
  .line 490
    invoke-virtual { v1, p1, p2 }, Lcom/google/gson/internal/bind/ReflectiveTypeAdapterFactory$BoundField;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  :L3
    goto :L2
  :L4
  .line 495
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->endObject()Lcom/google/gson/stream/JsonWriter;
    return-void
  :L5
    move-exception p1
  .line 493
    invoke-static { p1 }, Lcom/google/gson/internal/reflect/ReflectionHelper;->createExceptionForUnexpectedIllegalAccess(Ljava/lang/IllegalAccessException;)Ljava/lang/RuntimeException;
    move-result-object p1
    throw p1
.end method
