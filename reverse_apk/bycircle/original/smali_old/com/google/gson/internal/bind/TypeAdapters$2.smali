.class Lcom/google/gson/internal/bind/TypeAdapters$2;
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
    "Ljava/util/BitSet;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 96
    invoke-direct { p0 }, Lcom/google/gson/TypeAdapter;-><init>()V
    return-void
.end method

.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 96
    invoke-virtual { p0, p1 }, Lcom/google/gson/internal/bind/TypeAdapters$2;->read(Lcom/google/gson/stream/JsonReader;)Ljava/util/BitSet;
    move-result-object p1
    return-object p1
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/util/BitSet;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 9
  .line 99
    new-instance v0, Ljava/util/BitSet;
    invoke-direct { v0 }, Ljava/util/BitSet;-><init>()V
  .line 100
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->beginArray()V
  .line 102
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v1
    const/4 v2, 0
    move v3, v2
  :L0
  .line 103
    sget-object v4, Lcom/google/gson/stream/JsonToken;->END_ARRAY:Lcom/google/gson/stream/JsonToken;
    if-eq v1, v4, :L7
  .line 105
    sget-object v4, Lcom/google/gson/internal/bind/TypeAdapters$42;->$SwitchMap$com$google$gson$stream$JsonToken:[I
    invoke-virtual { v1 }, Lcom/google/gson/stream/JsonToken;->ordinal()I
    move-result v5
    aget v4, v4, v5
    const/4 v5, 1
    if-eq v4, v5, :L2
    const/4 v6, 2
    if-eq v4, v6, :L2
    const/4 v5, 3
    if-ne v4, v5, :L1
  .line 122
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextBoolean()Z
    move-result v5
    goto :L4
  :L1
  .line 125
    new-instance v0, Lcom/google/gson/JsonSyntaxException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Invalid bitset value type: "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "; at path "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  .line 126
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->getPath()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
  .line 108
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextInt()I
    move-result v1
    if-nez v1, :L3
    move v5, v2
    goto :L4
  :L3
    if-ne v1, v5, :L6
  :L4
    if-eqz v5, :L5
  .line 129
    invoke-virtual { v0, v3 }, Ljava/util/BitSet;->set(I)V
  :L5
    add-int/lit8 v3, v3, 1
  .line 132
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v1
    goto :L0
  :L6
  .line 114
    new-instance v0, Lcom/google/gson/JsonSyntaxException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Invalid bitset value "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ", expected 0 or 1; at path "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  .line 118
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->getPreviousPath()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/String;)V
    throw v0
  :L7
  .line 134
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->endArray()V
    return-object v0
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 96
    check-cast p2, Ljava/util/BitSet;
    invoke-virtual { p0, p1, p2 }, Lcom/google/gson/internal/bind/TypeAdapters$2;->write(Lcom/google/gson/stream/JsonWriter;Ljava/util/BitSet;)V
    return-void
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/util/BitSet;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
  .line 140
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->beginArray()Lcom/google/gson/stream/JsonWriter;
  .line 141
    invoke-virtual { p2 }, Ljava/util/BitSet;->length()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 142
    invoke-virtual { p2, v1 }, Ljava/util/BitSet;->get(I)Z
    move-result v2
    int-to-long v2, v2
  .line 143
    invoke-virtual { p1, v2, v3 }, Lcom/google/gson/stream/JsonWriter;->value(J)Lcom/google/gson/stream/JsonWriter;
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 145
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->endArray()Lcom/google/gson/stream/JsonWriter;
    return-void
.end method
