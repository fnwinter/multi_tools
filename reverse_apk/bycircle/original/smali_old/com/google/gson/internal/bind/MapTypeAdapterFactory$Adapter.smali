.class final Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;
.super Lcom/google/gson/TypeAdapter;
.source "MapTypeAdapterFactory.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/bind/MapTypeAdapterFactory;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 18
  name = "Adapter"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<K:",
    "Ljava/lang/Object;",
    "V:",
    "Ljava/lang/Object;",
    ">",
    "Lcom/google/gson/TypeAdapter<",
    "Ljava/util/Map<",
    "TK;TV;>;>;"
  }
.end annotation

.field private final constructor:Lcom/google/gson/internal/ObjectConstructor;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/internal/ObjectConstructor<",
      "+",
      "Ljava/util/Map<",
      "TK;TV;>;>;"
    }
  .end annotation
.end field

.field private final keyTypeAdapter:Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/TypeAdapter<",
      "TK;>;"
    }
  .end annotation
.end field

.field final synthetic this$0:Lcom/google/gson/internal/bind/MapTypeAdapterFactory;

.field private final valueTypeAdapter:Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/TypeAdapter<",
      "TV;>;"
    }
  .end annotation
.end field

.method public constructor <init>(Lcom/google/gson/internal/bind/MapTypeAdapterFactory;Lcom/google/gson/Gson;Ljava/lang/reflect/Type;Lcom/google/gson/TypeAdapter;Ljava/lang/reflect/Type;Lcom/google/gson/TypeAdapter;Lcom/google/gson/internal/ObjectConstructor;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/Gson;",
      "Ljava/lang/reflect/Type;",
      "Lcom/google/gson/TypeAdapter<",
      "TK;>;",
      "Ljava/lang/reflect/Type;",
      "Lcom/google/gson/TypeAdapter<",
      "TV;>;",
      "Lcom/google/gson/internal/ObjectConstructor<",
      "+",
      "Ljava/util/Map<",
      "TK;TV;>;>;)V"
    }
  .end annotation
  .registers 8
  .line 165
    iput-object p1, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->this$0:Lcom/google/gson/internal/bind/MapTypeAdapterFactory;
    invoke-direct { p0 }, Lcom/google/gson/TypeAdapter;-><init>()V
  .line 166
    new-instance p1, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;
    invoke-direct { p1, p2, p4, p3 }, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;-><init>(Lcom/google/gson/Gson;Lcom/google/gson/TypeAdapter;Ljava/lang/reflect/Type;)V
    iput-object p1, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->keyTypeAdapter:Lcom/google/gson/TypeAdapter;
  .line 167
    new-instance p1, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;
    invoke-direct { p1, p2, p6, p5 }, Lcom/google/gson/internal/bind/TypeAdapterRuntimeTypeWrapper;-><init>(Lcom/google/gson/Gson;Lcom/google/gson/TypeAdapter;Ljava/lang/reflect/Type;)V
    iput-object p1, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->valueTypeAdapter:Lcom/google/gson/TypeAdapter;
  .line 169
    iput-object p7, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->constructor:Lcom/google/gson/internal/ObjectConstructor;
    return-void
.end method

.method private keyToString(Lcom/google/gson/JsonElement;)Ljava/lang/String;
  .registers 3
  .line 260
    invoke-virtual { p1 }, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z
    move-result v0
    if-eqz v0, :L3
  .line 261
    invoke-virtual { p1 }, Lcom/google/gson/JsonElement;->getAsJsonPrimitive()Lcom/google/gson/JsonPrimitive;
    move-result-object p1
  .line 262
    invoke-virtual { p1 }, Lcom/google/gson/JsonPrimitive;->isNumber()Z
    move-result v0
    if-eqz v0, :L0
  .line 263
    invoke-virtual { p1 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L0
  .line 264
    invoke-virtual { p1 }, Lcom/google/gson/JsonPrimitive;->isBoolean()Z
    move-result v0
    if-eqz v0, :L1
  .line 265
    invoke-virtual { p1 }, Lcom/google/gson/JsonPrimitive;->getAsBoolean()Z
    move-result p1
    invoke-static { p1 }, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L1
  .line 266
    invoke-virtual { p1 }, Lcom/google/gson/JsonPrimitive;->isString()Z
    move-result v0
    if-eqz v0, :L2
  .line 267
    invoke-virtual { p1 }, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L2
  .line 269
    new-instance p1, Ljava/lang/AssertionError;
    invoke-direct { p1 }, Ljava/lang/AssertionError;-><init>()V
    throw p1
  :L3
  .line 271
    invoke-virtual { p1 }, Lcom/google/gson/JsonElement;->isJsonNull()Z
    move-result p1
    if-eqz p1, :L4
  .line 272
    const-string p1, "null"
    return-object p1
  :L4
  .line 274
    new-instance p1, Ljava/lang/AssertionError;
    invoke-direct { p1 }, Ljava/lang/AssertionError;-><init>()V
    throw p1
.end method

.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 154
    invoke-virtual { p0, p1 }, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/util/Map;
    move-result-object p1
    return-object p1
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/stream/JsonReader;",
      ")",
      "Ljava/util/Map<",
      "TK;TV;>;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 174
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
  .line 175
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L0
  .line 176
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextNull()V
    const/4 p1, 0
    return-object p1
  :L0
  .line 180
    iget-object v1, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->constructor:Lcom/google/gson/internal/ObjectConstructor;
    invoke-interface { v1 }, Lcom/google/gson/internal/ObjectConstructor;->construct()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map;
  .line 182
    sget-object v2, Lcom/google/gson/stream/JsonToken;->BEGIN_ARRAY:Lcom/google/gson/stream/JsonToken;
    const-string v3, "duplicate key: "
    if-ne v0, v2, :L4
  .line 183
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->beginArray()V
  :L1
  .line 184
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->hasNext()Z
    move-result v0
    if-eqz v0, :L3
  .line 185
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->beginArray()V
  .line 186
    iget-object v0, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->keyTypeAdapter:Lcom/google/gson/TypeAdapter;
    invoke-virtual { v0, p1 }, Lcom/google/gson/TypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    move-result-object v0
  .line 187
    iget-object v2, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->valueTypeAdapter:Lcom/google/gson/TypeAdapter;
    invoke-virtual { v2, p1 }, Lcom/google/gson/TypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    move-result-object v2
  .line 188
    invoke-interface { v1, v0, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    if-nez v2, :L2
  .line 192
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->endArray()V
    goto :L1
  :L2
  .line 190
    new-instance p1, Lcom/google/gson/JsonSyntaxException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/String;)V
    throw p1
  :L3
  .line 194
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->endArray()V
    goto :L8
  :L4
  .line 196
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->beginObject()V
  :L5
  .line 197
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->hasNext()Z
    move-result v0
    if-eqz v0, :L7
  .line 198
    sget-object v0, Lcom/google/gson/internal/JsonReaderInternalAccess;->INSTANCE:Lcom/google/gson/internal/JsonReaderInternalAccess;
    invoke-virtual { v0, p1 }, Lcom/google/gson/internal/JsonReaderInternalAccess;->promoteNameToValue(Lcom/google/gson/stream/JsonReader;)V
  .line 199
    iget-object v0, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->keyTypeAdapter:Lcom/google/gson/TypeAdapter;
    invoke-virtual { v0, p1 }, Lcom/google/gson/TypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    move-result-object v0
  .line 200
    iget-object v2, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->valueTypeAdapter:Lcom/google/gson/TypeAdapter;
    invoke-virtual { v2, p1 }, Lcom/google/gson/TypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    move-result-object v2
  .line 201
    invoke-interface { v1, v0, v2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v2
    if-nez v2, :L6
    goto :L5
  :L6
  .line 203
    new-instance p1, Lcom/google/gson/JsonSyntaxException;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/String;)V
    throw p1
  :L7
  .line 206
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->endObject()V
  :L8
    return-object v1
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 154
    check-cast p2, Ljava/util/Map;
    invoke-virtual { p0, p1, p2 }, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/util/Map;)V
    return-void
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/stream/JsonWriter;",
      "Ljava/util/Map<",
      "TK;TV;>;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 10
    if-nez p2, :L0
  .line 214
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->nullValue()Lcom/google/gson/stream/JsonWriter;
    return-void
  :L0
  .line 218
    iget-object v0, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->this$0:Lcom/google/gson/internal/bind/MapTypeAdapterFactory;
    iget-boolean v0, v0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory;->complexMapKeySerialization:Z
    if-nez v0, :L3
  .line 219
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->beginObject()Lcom/google/gson/stream/JsonWriter;
  .line 220
    invoke-interface { p2 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p2
    invoke-interface { p2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L1
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 221
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
  .line 222
    iget-object v1, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->valueTypeAdapter:Lcom/google/gson/TypeAdapter;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    invoke-virtual { v1, p1, v0 }, Lcom/google/gson/TypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
    goto :L1
  :L2
  .line 224
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->endObject()Lcom/google/gson/stream/JsonWriter;
    return-void
  :L3
  .line 229
    new-instance v0, Ljava/util/ArrayList;
    invoke-interface { p2 }, Ljava/util/Map;->size()I
    move-result v1
    invoke-direct { v0, v1 }, Ljava/util/ArrayList;-><init>(I)V
  .line 231
    new-instance v1, Ljava/util/ArrayList;
    invoke-interface { p2 }, Ljava/util/Map;->size()I
    move-result v2
    invoke-direct { v1, v2 }, Ljava/util/ArrayList;-><init>(I)V
  .line 232
    invoke-interface { p2 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p2
    invoke-interface { p2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p2
    const/4 v2, 0
    move v3, v2
  :L4
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :L8
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/util/Map$Entry;
  .line 233
    iget-object v5, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->keyTypeAdapter:Lcom/google/gson/TypeAdapter;
    invoke-interface { v4 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v6
    invoke-virtual { v5, v6 }, Lcom/google/gson/TypeAdapter;->toJsonTree(Ljava/lang/Object;)Lcom/google/gson/JsonElement;
    move-result-object v5
  .line 234
    invoke-interface { v0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 235
    invoke-interface { v4 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v4
    invoke-interface { v1, v4 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  .line 236
    invoke-virtual { v5 }, Lcom/google/gson/JsonElement;->isJsonArray()Z
    move-result v4
    if-nez v4, :L6
    invoke-virtual { v5 }, Lcom/google/gson/JsonElement;->isJsonObject()Z
    move-result v4
    if-eqz v4, :L5
    goto :L6
  :L5
    move v4, v2
    goto :L7
  :L6
    const/4 v4, 1
  :L7
    or-int/2addr v3, v4
    goto :L4
  :L8
    if-eqz v3, :L11
  .line 240
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->beginArray()Lcom/google/gson/stream/JsonWriter;
  .line 241
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result p2
  :L9
    if-ge v2, p2, :L10
  .line 242
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->beginArray()Lcom/google/gson/stream/JsonWriter;
  .line 243
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/gson/JsonElement;
    invoke-static { v3, p1 }, Lcom/google/gson/internal/Streams;->write(Lcom/google/gson/JsonElement;Lcom/google/gson/stream/JsonWriter;)V
  .line 244
    iget-object v3, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->valueTypeAdapter:Lcom/google/gson/TypeAdapter;
    invoke-interface { v1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v3, p1, v4 }, Lcom/google/gson/TypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .line 245
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->endArray()Lcom/google/gson/stream/JsonWriter;
    add-int/lit8 v2, v2, 1
    goto :L9
  :L10
  .line 247
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->endArray()Lcom/google/gson/stream/JsonWriter;
    goto :L14
  :L11
  .line 249
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->beginObject()Lcom/google/gson/stream/JsonWriter;
  .line 250
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result p2
  :L12
    if-ge v2, p2, :L13
  .line 251
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/google/gson/JsonElement;
  .line 252
    invoke-direct { p0, v3 }, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->keyToString(Lcom/google/gson/JsonElement;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { p1, v3 }, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
  .line 253
    iget-object v3, p0, Lcom/google/gson/internal/bind/MapTypeAdapterFactory$Adapter;->valueTypeAdapter:Lcom/google/gson/TypeAdapter;
    invoke-interface { v1, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    invoke-virtual { v3, p1, v4 }, Lcom/google/gson/TypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
    add-int/lit8 v2, v2, 1
    goto :L12
  :L13
  .line 255
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->endObject()Lcom/google/gson/stream/JsonWriter;
  :L14
    return-void
.end method
