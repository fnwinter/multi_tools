.class public final Lcom/google/gson/internal/bind/JsonTreeWriter;
.super Lcom/google/gson/stream/JsonWriter;
.source "JsonTreeWriter.java"

.field private final static SENTINEL_CLOSED:Lcom/google/gson/JsonPrimitive;

.field private final static UNWRITABLE_WRITER:Ljava/io/Writer;

.field private pendingName:Ljava/lang/String;

.field private product:Lcom/google/gson/JsonElement;

.field private final stack:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/google/gson/JsonElement;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 2
  .line 34
    new-instance v0, Lcom/google/gson/internal/bind/JsonTreeWriter$1;
    invoke-direct { v0 }, Lcom/google/gson/internal/bind/JsonTreeWriter$1;-><init>()V
    sput-object v0, Lcom/google/gson/internal/bind/JsonTreeWriter;->UNWRITABLE_WRITER:Ljava/io/Writer;
  .line 53
    new-instance v0, Lcom/google/gson/JsonPrimitive;
    const-string v1, "closed"
    invoke-direct { v0, v1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/String;)V
    sput-object v0, Lcom/google/gson/internal/bind/JsonTreeWriter;->SENTINEL_CLOSED:Lcom/google/gson/JsonPrimitive;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 65
    sget-object v0, Lcom/google/gson/internal/bind/JsonTreeWriter;->UNWRITABLE_WRITER:Ljava/io/Writer;
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonWriter;-><init>(Ljava/io/Writer;)V
  .line 56
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
  .line 62
    sget-object v0, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;
    iput-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->product:Lcom/google/gson/JsonElement;
    return-void
.end method

.method private peek()Lcom/google/gson/JsonElement;
  .registers 3
  .line 77
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/JsonElement;
    return-object v0
.end method

.method private put(Lcom/google/gson/JsonElement;)V
  .registers 4
  .line 81
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->pendingName:Ljava/lang/String;
    if-eqz v0, :L2
  .line 82
    invoke-virtual { p1 }, Lcom/google/gson/JsonElement;->isJsonNull()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->getSerializeNulls()Z
    move-result v0
    if-eqz v0, :L1
  :L0
  .line 83
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->peek()Lcom/google/gson/JsonElement;
    move-result-object v0
    check-cast v0, Lcom/google/gson/JsonObject;
  .line 84
    iget-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->pendingName:Ljava/lang/String;
    invoke-virtual { v0, v1, p1 }, Lcom/google/gson/JsonObject;->add(Ljava/lang/String;Lcom/google/gson/JsonElement;)V
  :L1
    const/4 p1, 0
  .line 86
    iput-object p1, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->pendingName:Ljava/lang/String;
    goto :L4
  :L2
  .line 87
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L3
  .line 88
    iput-object p1, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->product:Lcom/google/gson/JsonElement;
    goto :L4
  :L3
  .line 90
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->peek()Lcom/google/gson/JsonElement;
    move-result-object v0
  .line 91
    instance-of v1, v0, Lcom/google/gson/JsonArray;
    if-eqz v1, :L5
  .line 92
    check-cast v0, Lcom/google/gson/JsonArray;
    invoke-virtual { v0, p1 }, Lcom/google/gson/JsonArray;->add(Lcom/google/gson/JsonElement;)V
  :L4
    return-void
  :L5
  .line 94
    new-instance p1, Ljava/lang/IllegalStateException;
    invoke-direct { p1 }, Ljava/lang/IllegalStateException;-><init>()V
    throw p1
.end method

.method public beginArray()Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 102
    new-instance v0, Lcom/google/gson/JsonArray;
    invoke-direct { v0 }, Lcom/google/gson/JsonArray;-><init>()V
  .line 103
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->put(Lcom/google/gson/JsonElement;)V
  .line 104
    iget-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object p0
.end method

.method public beginObject()Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 125
    new-instance v0, Lcom/google/gson/JsonObject;
    invoke-direct { v0 }, Lcom/google/gson/JsonObject;-><init>()V
  .line 126
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->put(Lcom/google/gson/JsonElement;)V
  .line 127
    iget-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
    invoke-interface { v1, v0 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-object p0
.end method

.method public close()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 249
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
  .line 252
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
    sget-object v1, Lcom/google/gson/internal/bind/JsonTreeWriter;->SENTINEL_CLOSED:Lcom/google/gson/JsonPrimitive;
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
  :L0
  .line 250
    new-instance v0, Ljava/io/IOException;
    const-string v1, "Incomplete document"
    invoke-direct { v0, v1 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public endArray()Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 111
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->pendingName:Ljava/lang/String;
    if-nez v0, :L1
  .line 114
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->peek()Lcom/google/gson/JsonElement;
    move-result-object v0
  .line 115
    instance-of v0, v0, Lcom/google/gson/JsonArray;
    if-eqz v0, :L0
  .line 116
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-interface { v0, v1 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
    return-object p0
  :L0
  .line 119
    new-instance v0, Ljava/lang/IllegalStateException;
    invoke-direct { v0 }, Ljava/lang/IllegalStateException;-><init>()V
    throw v0
  :L1
  .line 112
    new-instance v0, Ljava/lang/IllegalStateException;
    invoke-direct { v0 }, Ljava/lang/IllegalStateException;-><init>()V
    throw v0
.end method

.method public endObject()Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 134
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->pendingName:Ljava/lang/String;
    if-nez v0, :L1
  .line 137
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->peek()Lcom/google/gson/JsonElement;
    move-result-object v0
  .line 138
    instance-of v0, v0, Lcom/google/gson/JsonObject;
    if-eqz v0, :L0
  .line 139
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    add-int/lit8 v1, v1, -1
    invoke-interface { v0, v1 }, Ljava/util/List;->remove(I)Ljava/lang/Object;
    return-object p0
  :L0
  .line 142
    new-instance v0, Ljava/lang/IllegalStateException;
    invoke-direct { v0 }, Ljava/lang/IllegalStateException;-><init>()V
    throw v0
  :L1
  .line 135
    new-instance v0, Ljava/lang/IllegalStateException;
    invoke-direct { v0 }, Ljava/lang/IllegalStateException;-><init>()V
    throw v0
.end method

.method public flush()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 1
    return-void
.end method

.method public get()Lcom/google/gson/JsonElement;
  .registers 4
  .line 70
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
  .line 73
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->product:Lcom/google/gson/JsonElement;
    return-object v0
  :L0
  .line 71
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Expected one JSON element but was "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public jsonValue(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 241
    new-instance p1, Ljava/lang/UnsupportedOperationException;
    invoke-direct { p1 }, Ljava/lang/UnsupportedOperationException;-><init>()V
    throw p1
.end method

.method public name(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 148
    const-string v0, "name == null"
    invoke-static { p1, v0 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
  .line 149
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->stack:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->pendingName:Ljava/lang/String;
    if-nez v0, :L1
  .line 152
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->peek()Lcom/google/gson/JsonElement;
    move-result-object v0
  .line 153
    instance-of v0, v0, Lcom/google/gson/JsonObject;
    if-eqz v0, :L0
  .line 154
    iput-object p1, p0, Lcom/google/gson/internal/bind/JsonTreeWriter;->pendingName:Ljava/lang/String;
    return-object p0
  :L0
  .line 157
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "Please begin an object before writing a name."
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
  :L1
  .line 150
    new-instance p1, Ljava/lang/IllegalStateException;
    const-string v0, "Did not expect a name"
    invoke-direct { p1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public nullValue()Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 235
    sget-object v0, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->put(Lcom/google/gson/JsonElement;)V
    return-object p0
.end method

.method public value(D)Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 200
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->isLenient()Z
    move-result v0
    if-nez v0, :L1
    invoke-static { p1, p2 }, Ljava/lang/Double;->isNaN(D)Z
    move-result v0
    if-nez v0, :L0
    invoke-static { p1, p2 }, Ljava/lang/Double;->isInfinite(D)Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 201
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "JSON forbids NaN and infinities: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1, p2 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 203
    new-instance v0, Lcom/google/gson/JsonPrimitive;
    invoke-static { p1, p2 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p1
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/Number;)V
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->put(Lcom/google/gson/JsonElement;)V
    return-object p0
.end method

.method public value(F)Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 190
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->isLenient()Z
    move-result v0
    if-nez v0, :L1
    invoke-static { p1 }, Ljava/lang/Float;->isNaN(F)Z
    move-result v0
    if-nez v0, :L0
    invoke-static { p1 }, Ljava/lang/Float;->isInfinite(F)Z
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
  .line 191
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "JSON forbids NaN and infinities: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L1
  .line 193
    new-instance v0, Lcom/google/gson/JsonPrimitive;
    invoke-static { p1 }, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;
    move-result-object p1
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/Number;)V
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->put(Lcom/google/gson/JsonElement;)V
    return-object p0
.end method

.method public value(J)Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 210
    new-instance v0, Lcom/google/gson/JsonPrimitive;
    invoke-static { p1, p2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/Number;)V
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->put(Lcom/google/gson/JsonElement;)V
    return-object p0
.end method

.method public value(Ljava/lang/Boolean;)Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
    if-nez p1, :L0
  .line 181
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->nullValue()Lcom/google/gson/stream/JsonWriter;
    move-result-object p1
    return-object p1
  :L0
  .line 183
    new-instance v0, Lcom/google/gson/JsonPrimitive;
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/Boolean;)V
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->put(Lcom/google/gson/JsonElement;)V
    return-object p0
.end method

.method public value(Ljava/lang/Number;)Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
    if-nez p1, :L0
  .line 218
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->nullValue()Lcom/google/gson/stream/JsonWriter;
    move-result-object p1
    return-object p1
  :L0
  .line 221
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->isLenient()Z
    move-result v0
    if-nez v0, :L2
  .line 222
    invoke-virtual { p1 }, Ljava/lang/Number;->doubleValue()D
    move-result-wide v0
  .line 223
    invoke-static { v0, v1 }, Ljava/lang/Double;->isNaN(D)Z
    move-result v2
    if-nez v2, :L1
    invoke-static { v0, v1 }, Ljava/lang/Double;->isInfinite(D)Z
    move-result v0
    if-nez v0, :L1
    goto :L2
  :L1
  .line 224
    new-instance v0, Ljava/lang/IllegalArgumentException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "JSON forbids NaN and infinities: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
  .line 228
    new-instance v0, Lcom/google/gson/JsonPrimitive;
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/Number;)V
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->put(Lcom/google/gson/JsonElement;)V
    return-object p0
.end method

.method public value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
    if-nez p1, :L0
  .line 164
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->nullValue()Lcom/google/gson/stream/JsonWriter;
    move-result-object p1
    return-object p1
  :L0
  .line 166
    new-instance v0, Lcom/google/gson/JsonPrimitive;
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/String;)V
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->put(Lcom/google/gson/JsonElement;)V
    return-object p0
.end method

.method public value(Z)Lcom/google/gson/stream/JsonWriter;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 173
    new-instance v0, Lcom/google/gson/JsonPrimitive;
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/Boolean;)V
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->put(Lcom/google/gson/JsonElement;)V
    return-object p0
.end method
