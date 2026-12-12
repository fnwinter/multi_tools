.class Lcom/google/gson/internal/bind/TypeAdapters$28;
.super Lcom/google/gson/TypeAdapter;
.source "TypeAdapters.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/bind/TypeAdapters;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/gson/TypeAdapter<",
    "Lcom/google/gson/JsonElement;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 820
    invoke-direct { p0 }, Lcom/google/gson/TypeAdapter;-><init>()V
    return-void
.end method

.method private readTerminal(Lcom/google/gson/stream/JsonReader;Lcom/google/gson/stream/JsonToken;)Lcom/google/gson/JsonElement;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 840
    sget-object v0, Lcom/google/gson/internal/bind/TypeAdapters$42;->$SwitchMap$com$google$gson$stream$JsonToken:[I
    invoke-virtual { p2 }, Lcom/google/gson/stream/JsonToken;->ordinal()I
    move-result v1
    aget v0, v0, v1
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v1, 2
    if-eq v0, v1, :L2
    const/4 v1, 3
    if-eq v0, v1, :L1
    const/4 v1, 6
    if-ne v0, v1, :L0
  .line 849
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextNull()V
  .line 850
    sget-object p1, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;
    return-object p1
  :L0
  .line 853
    new-instance p1, Ljava/lang/IllegalStateException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Unexpected token: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 847
    new-instance p2, Lcom/google/gson/JsonPrimitive;
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextBoolean()Z
    move-result p1
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    invoke-direct { p2, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/Boolean;)V
    return-object p2
  :L2
  .line 842
    new-instance p2, Lcom/google/gson/JsonPrimitive;
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/String;)V
    return-object p2
  :L3
  .line 844
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;
    move-result-object p1
  .line 845
    new-instance p2, Lcom/google/gson/JsonPrimitive;
    new-instance v0, Lcom/google/gson/internal/LazilyParsedNumber;
    invoke-direct { v0, p1 }, Lcom/google/gson/internal/LazilyParsedNumber;-><init>(Ljava/lang/String;)V
    invoke-direct { p2, v0 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/Number;)V
    return-object p2
.end method

.method private tryBeginNesting(Lcom/google/gson/stream/JsonReader;Lcom/google/gson/stream/JsonToken;)Lcom/google/gson/JsonElement;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 826
    sget-object v0, Lcom/google/gson/internal/bind/TypeAdapters$42;->$SwitchMap$com$google$gson$stream$JsonToken:[I
    invoke-virtual { p2 }, Lcom/google/gson/stream/JsonToken;->ordinal()I
    move-result p2
    aget p2, v0, p2
    const/4 v0, 4
    if-eq p2, v0, :L1
    const/4 v0, 5
    if-eq p2, v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 831
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->beginObject()V
  .line 832
    new-instance p1, Lcom/google/gson/JsonObject;
    invoke-direct { p1 }, Lcom/google/gson/JsonObject;-><init>()V
    return-object p1
  :L1
  .line 828
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->beginArray()V
  .line 829
    new-instance p1, Lcom/google/gson/JsonArray;
    invoke-direct { p1 }, Lcom/google/gson/JsonArray;-><init>()V
    return-object p1
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 8
  .line 859
    instance-of v0, p1, Lcom/google/gson/internal/bind/JsonTreeReader;
    if-eqz v0, :L0
  .line 860
    check-cast p1, Lcom/google/gson/internal/bind/JsonTreeReader;
    invoke-virtual { p1 }, Lcom/google/gson/internal/bind/JsonTreeReader;->nextJsonElement()Lcom/google/gson/JsonElement;
    move-result-object p1
    return-object p1
  :L0
  .line 865
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
  .line 867
    invoke-direct { p0, p1, v0 }, Lcom/google/gson/internal/bind/TypeAdapters$28;->tryBeginNesting(Lcom/google/gson/stream/JsonReader;Lcom/google/gson/stream/JsonToken;)Lcom/google/gson/JsonElement;
    move-result-object v1
    if-nez v1, :L1
  .line 869
    invoke-direct { p0, p1, v0 }, Lcom/google/gson/internal/bind/TypeAdapters$28;->readTerminal(Lcom/google/gson/stream/JsonReader;Lcom/google/gson/stream/JsonToken;)Lcom/google/gson/JsonElement;
    move-result-object p1
    return-object p1
  :L1
  .line 872
    new-instance v0, Ljava/util/ArrayDeque;
    invoke-direct { v0 }, Ljava/util/ArrayDeque;-><init>()V
  :L2
  .line 875
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->hasNext()Z
    move-result v2
    if-eqz v2, :L10
  .line 878
    instance-of v2, v1, Lcom/google/gson/JsonObject;
    if-eqz v2, :L3
  .line 879
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextName()Ljava/lang/String;
    move-result-object v2
    goto :L4
  :L3
    const/4 v2, 0
  :L4
  .line 882
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v3
  .line 883
    invoke-direct { p0, p1, v3 }, Lcom/google/gson/internal/bind/TypeAdapters$28;->tryBeginNesting(Lcom/google/gson/stream/JsonReader;Lcom/google/gson/stream/JsonToken;)Lcom/google/gson/JsonElement;
    move-result-object v4
    if-eqz v4, :L5
    const/4 v5, 1
    goto :L6
  :L5
    const/4 v5, 0
  :L6
    if-nez v4, :L7
  .line 887
    invoke-direct { p0, p1, v3 }, Lcom/google/gson/internal/bind/TypeAdapters$28;->readTerminal(Lcom/google/gson/stream/JsonReader;Lcom/google/gson/stream/JsonToken;)Lcom/google/gson/JsonElement;
    move-result-object v4
  :L7
  .line 890
    instance-of v3, v1, Lcom/google/gson/JsonArray;
    if-eqz v3, :L8
  .line 891
    move-object v2, v1
    check-cast v2, Lcom/google/gson/JsonArray;
    invoke-virtual { v2, v4 }, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V
    goto :L9
  :L8
  .line 893
    move-object v3, v1
    check-cast v3, Lcom/google/gson/JsonObject;
    invoke-virtual { v3, v2, v4 }, Lcom/google/gson/JsonObject;->add(Ljava/lang/String;Lcom/google/gson/JsonElement;)V
  :L9
    if-eqz v5, :L2
  .line 897
    invoke-interface { v0, v1 }, Ljava/util/Deque;->addLast(Ljava/lang/Object;)V
    move-object v1, v4
    goto :L2
  :L10
  .line 903
    instance-of v2, v1, Lcom/google/gson/JsonArray;
    if-eqz v2, :L11
  .line 904
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->endArray()V
    goto :L12
  :L11
  .line 906
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->endObject()V
  :L12
  .line 909
    invoke-interface { v0 }, Ljava/util/Deque;->isEmpty()Z
    move-result v2
    if-eqz v2, :L13
    return-object v1
  :L13
  .line 913
    invoke-interface { v0 }, Ljava/util/Deque;->removeLast()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/google/gson/JsonElement;
    goto :L2
.end method

.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 820
    invoke-virtual { p0, p1 }, Lcom/google/gson/internal/bind/TypeAdapters$28;->read(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;
    move-result-object p1
    return-object p1
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Lcom/google/gson/JsonElement;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
    if-eqz p2, :L10
  .line 920
    invoke-virtual { p2 }, Lcom/google/gson/JsonElement;->isJsonNull()Z
    move-result v0
    if-eqz v0, :L0
    goto/16 :L10
  :L0
  .line 922
    invoke-virtual { p2 }, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z
    move-result v0
    if-eqz v0, :L3
  .line 923
    invoke-virtual { p2 }, Lcom/google/gson/JsonElement;->getAsJsonPrimitive()Lcom/google/gson/JsonPrimitive;
    move-result-object p2
  .line 924
    invoke-virtual { p2 }, Lcom/google/gson/JsonPrimitive;->isNumber()Z
    move-result v0
    if-eqz v0, :L1
  .line 925
    invoke-virtual { p2 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/Number;)Lcom/google/gson/stream/JsonWriter;
    goto/16 :L11
  :L1
  .line 926
    invoke-virtual { p2 }, Lcom/google/gson/JsonPrimitive;->isBoolean()Z
    move-result v0
    if-eqz v0, :L2
  .line 927
    invoke-virtual { p2 }, Lcom/google/gson/JsonPrimitive;->getAsBoolean()Z
    move-result p2
    invoke-virtual { p1, p2 }, Lcom/google/gson/stream/JsonWriter;->value(Z)Lcom/google/gson/stream/JsonWriter;
    goto/16 :L11
  :L2
  .line 929
    invoke-virtual { p2 }, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
    goto/16 :L11
  :L3
  .line 932
    invoke-virtual { p2 }, Lcom/google/gson/JsonElement;->isJsonArray()Z
    move-result v0
    if-eqz v0, :L6
  .line 933
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->beginArray()Lcom/google/gson/stream/JsonWriter;
  .line 934
    invoke-virtual { p2 }, Lcom/google/gson/JsonElement;->getAsJsonArray()Lcom/google/gson/JsonArray;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L4
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L5
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/JsonElement;
  .line 935
    invoke-virtual { p0, p1, v0 }, Lcom/google/gson/internal/bind/TypeAdapters$28;->write(Lcom/google/gson/stream/JsonWriter;Lcom/google/gson/JsonElement;)V
    goto :L4
  :L5
  .line 937
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->endArray()Lcom/google/gson/stream/JsonWriter;
    goto :L11
  :L6
  .line 939
    invoke-virtual { p2 }, Lcom/google/gson/JsonElement;->isJsonObject()Z
    move-result v0
    if-eqz v0, :L9
  .line 940
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->beginObject()Lcom/google/gson/stream/JsonWriter;
  .line 941
    invoke-virtual { p2 }, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/google/gson/JsonObject;->entrySet()Ljava/util/Set;
    move-result-object p2
    invoke-interface { p2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L7
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L8
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 942
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-virtual { p1, v1 }, Lcom/google/gson/stream/JsonWriter;->name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
  .line 943
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/JsonElement;
    invoke-virtual { p0, p1, v0 }, Lcom/google/gson/internal/bind/TypeAdapters$28;->write(Lcom/google/gson/stream/JsonWriter;Lcom/google/gson/JsonElement;)V
    goto :L7
  :L8
  .line 945
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->endObject()Lcom/google/gson/stream/JsonWriter;
    goto :L11
  :L9
  .line 948
    new-instance p1, Ljava/lang/IllegalArgumentException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Couldn't write "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p2 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object p2
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-direct { p1, p2 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p1
  :L10
  .line 921
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->nullValue()Lcom/google/gson/stream/JsonWriter;
  :L11
    return-void
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 820
    check-cast p2, Lcom/google/gson/JsonElement;
    invoke-virtual { p0, p1, p2 }, Lcom/google/gson/internal/bind/TypeAdapters$28;->write(Lcom/google/gson/stream/JsonWriter;Lcom/google/gson/JsonElement;)V
    return-void
.end method
