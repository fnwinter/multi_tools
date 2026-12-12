.class public final Lcom/google/gson/internal/bind/JsonTreeReader;
.super Lcom/google/gson/stream/JsonReader;
.source "JsonTreeReader.java"

.field private final static SENTINEL_CLOSED:Ljava/lang/Object;

.field private final static UNREADABLE_READER:Ljava/io/Reader;

.field private pathIndices:[I

.field private pathNames:[Ljava/lang/String;

.field private stack:[Ljava/lang/Object;

.field private stackSize:I

.method static constructor <clinit>()V
  .registers 1
  .line 40
    new-instance v0, Lcom/google/gson/internal/bind/JsonTreeReader$1;
    invoke-direct { v0 }, Lcom/google/gson/internal/bind/JsonTreeReader$1;-><init>()V
    sput-object v0, Lcom/google/gson/internal/bind/JsonTreeReader;->UNREADABLE_READER:Ljava/io/Reader;
  .line 52
    new-instance v0, Ljava/lang/Object;
    invoke-direct { v0 }, Ljava/lang/Object;-><init>()V
    sput-object v0, Lcom/google/gson/internal/bind/JsonTreeReader;->SENTINEL_CLOSED:Ljava/lang/Object;
    return-void
.end method

.method public constructor <init>(Lcom/google/gson/JsonElement;)V
  .registers 4
  .line 72
    sget-object v0, Lcom/google/gson/internal/bind/JsonTreeReader;->UNREADABLE_READER:Ljava/io/Reader;
    invoke-direct { p0, v0 }, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V
    const/16 v0, 32
  .line 57
    new-array v1, v0, [Ljava/lang/Object;
    iput-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stack:[Ljava/lang/Object;
    const/4 v1, 0
  .line 58
    iput v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
  .line 68
    new-array v1, v0, [Ljava/lang/String;
    iput-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathNames:[Ljava/lang/String;
  .line 69
    new-array v0, v0, [I
    iput-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
  .line 73
    invoke-direct { p0, p1 }, Lcom/google/gson/internal/bind/JsonTreeReader;->push(Ljava/lang/Object;)V
    return-void
.end method

.method private expect(Lcom/google/gson/stream/JsonToken;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 177
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
    if-ne v0, p1, :L0
    return-void
  :L0
  .line 178
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Expected "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, " but was "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 179
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->locationString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method private getPath(Z)Ljava/lang/String;
  .registers 8
  .line 348
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "$"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const/4 v1, 0
  :L0
  .line 349
    iget v2, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    if-ge v1, v2, :L5
  .line 350
    iget-object v3, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stack:[Ljava/lang/Object;
    aget-object v4, v3, v1
    instance-of v5, v4, Lcom/google/gson/JsonArray;
    if-eqz v5, :L3
    add-int/lit8 v1, v1, 1
    if-ge v1, v2, :L4
  .line 351
    aget-object v3, v3, v1
    instance-of v3, v3, Ljava/util/Iterator;
    if-eqz v3, :L4
  .line 352
    iget-object v3, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
    aget v3, v3, v1
    if-eqz p1, :L2
    if-lez v3, :L2
    add-int/lit8 v4, v2, -1
    if-eq v1, v4, :L1
    add-int/lit8 v2, v2, -2
    if-ne v1, v2, :L2
  :L1
    add-int/lit8 v3, v3, -1
  :L2
    const/16 v2, 91
  .line 359
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v2
    const/16 v3, 93
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    goto :L4
  :L3
  .line 361
    instance-of v4, v4, Lcom/google/gson/JsonObject;
    if-eqz v4, :L4
    add-int/lit8 v1, v1, 1
    if-ge v1, v2, :L4
  .line 362
    aget-object v2, v3, v1
    instance-of v2, v2, Ljava/util/Iterator;
    if-eqz v2, :L4
    const/16 v2, 46
  .line 363
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 364
    iget-object v2, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathNames:[Ljava/lang/String;
    aget-object v2, v2, v1
    if-eqz v2, :L4
  .line 365
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L4
    add-int/lit8 v1, v1, 1
    goto :L0
  :L5
  .line 370
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private locationString()Ljava/lang/String;
  .registers 3
  .line 384
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, " at path "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->getPath()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private nextName(Z)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 184
    sget-object v0, Lcom/google/gson/stream/JsonToken;->NAME:Lcom/google/gson/stream/JsonToken;
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->expect(Lcom/google/gson/stream/JsonToken;)V
  .line 185
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peekStack()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Iterator;
  .line 186
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 187
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 188
    iget-object v2, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathNames:[Ljava/lang/String;
    iget v3, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    add-int/lit8 v3, v3, -1
    if-eqz p1, :L0
    const-string p1, "<skipped>"
    goto :L1
  :L0
    move-object p1, v1
  :L1
    aput-object p1, v2, v3
  .line 189
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object p1
    invoke-direct { p0, p1 }, Lcom/google/gson/internal/bind/JsonTreeReader;->push(Ljava/lang/Object;)V
    return-object v1
.end method

.method private peekStack()Ljava/lang/Object;
  .registers 3
  .line 166
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stack:[Ljava/lang/Object;
    iget v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    add-int/lit8 v1, v1, -1
    aget-object v0, v0, v1
    return-object v0
.end method

.method private popStack()Ljava/lang/Object;
  .registers 5
  .line 171
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stack:[Ljava/lang/Object;
    iget v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    add-int/lit8 v1, v1, -1
    iput v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    aget-object v2, v0, v1
    const/4 v3, 0
  .line 172
    aput-object v3, v0, v1
    return-object v2
.end method

.method private push(Ljava/lang/Object;)V
  .registers 5
  .line 338
    iget v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    iget-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stack:[Ljava/lang/Object;
    array-length v2, v1
    if-ne v0, v2, :L0
    mul-int/lit8 v0, v0, 2
  .line 340
    invoke-static { v1, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object v1
    iput-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stack:[Ljava/lang/Object;
  .line 341
    iget-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
    invoke-static { v1, v0 }, Ljava/util/Arrays;->copyOf([II)[I
    move-result-object v1
    iput-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
  .line 342
    iget-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathNames:[Ljava/lang/String;
    invoke-static { v1, v0 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/String;
    iput-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathNames:[Ljava/lang/String;
  :L0
  .line 344
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stack:[Ljava/lang/Object;
    iget v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    add-int/lit8 v2, v1, 1
    iput v2, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    aput-object p1, v0, v1
    return-void
.end method

.method public beginArray()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 78
    sget-object v0, Lcom/google/gson/stream/JsonToken;->BEGIN_ARRAY:Lcom/google/gson/stream/JsonToken;
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->expect(Lcom/google/gson/stream/JsonToken;)V
  .line 79
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peekStack()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/JsonArray;
  .line 80
    invoke-virtual { v0 }, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->push(Ljava/lang/Object;)V
  .line 81
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
    iget v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    add-int/lit8 v1, v1, -1
    const/4 v2, 0
    aput v2, v0, v1
    return-void
.end method

.method public beginObject()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 96
    sget-object v0, Lcom/google/gson/stream/JsonToken;->BEGIN_OBJECT:Lcom/google/gson/stream/JsonToken;
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->expect(Lcom/google/gson/stream/JsonToken;)V
  .line 97
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peekStack()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/JsonObject;
  .line 98
    invoke-virtual { v0 }, Lcom/google/gson/JsonObject;->entrySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface { v0 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->push(Ljava/lang/Object;)V
    return-void
.end method

.method public close()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 294
    sget-object v0, Lcom/google/gson/internal/bind/JsonTreeReader;->SENTINEL_CLOSED:Ljava/lang/Object;
    filled-new-array { v0 }, [Ljava/lang/Object;
    move-result-object v0
    iput-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stack:[Ljava/lang/Object;
    const/4 v0, 1
  .line 295
    iput v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    return-void
.end method

.method public endArray()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 86
    sget-object v0, Lcom/google/gson/stream/JsonToken;->END_ARRAY:Lcom/google/gson/stream/JsonToken;
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->expect(Lcom/google/gson/stream/JsonToken;)V
  .line 87
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->popStack()Ljava/lang/Object;
  .line 88
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->popStack()Ljava/lang/Object;
  .line 89
    iget v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    if-lez v0, :L0
  .line 90
    iget-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
    add-int/lit8 v0, v0, -1
    aget v2, v1, v0
    add-int/lit8 v2, v2, 1
    aput v2, v1, v0
  :L0
    return-void
.end method

.method public endObject()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 103
    sget-object v0, Lcom/google/gson/stream/JsonToken;->END_OBJECT:Lcom/google/gson/stream/JsonToken;
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->expect(Lcom/google/gson/stream/JsonToken;)V
  .line 104
    iget-object v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathNames:[Ljava/lang/String;
    iget v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    add-int/lit8 v1, v1, -1
    const/4 v2, 0
    aput-object v2, v0, v1
  .line 105
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->popStack()Ljava/lang/Object;
  .line 106
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->popStack()Ljava/lang/Object;
  .line 107
    iget v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    if-lez v0, :L0
  .line 108
    iget-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
    add-int/lit8 v0, v0, -1
    aget v2, v1, v0
    add-int/lit8 v2, v2, 1
    aput v2, v1, v0
  :L0
    return-void
.end method

.method public getPath()Ljava/lang/String;
  .registers 2
    const/4 v0, 0
  .line 375
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->getPath(Z)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getPreviousPath()Ljava/lang/String;
  .registers 2
    const/4 v0, 1
  .line 380
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->getPath(Z)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public hasNext()Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 114
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
  .line 115
    sget-object v1, Lcom/google/gson/stream/JsonToken;->END_OBJECT:Lcom/google/gson/stream/JsonToken;
    if-eq v0, v1, :L0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->END_ARRAY:Lcom/google/gson/stream/JsonToken;
    if-eq v0, v1, :L0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->END_DOCUMENT:Lcom/google/gson/stream/JsonToken;
    if-eq v0, v1, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public nextBoolean()Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 214
    sget-object v0, Lcom/google/gson/stream/JsonToken;->BOOLEAN:Lcom/google/gson/stream/JsonToken;
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->expect(Lcom/google/gson/stream/JsonToken;)V
  .line 215
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->popStack()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/JsonPrimitive;
    invoke-virtual { v0 }, Lcom/google/gson/JsonPrimitive;->getAsBoolean()Z
    move-result v0
  .line 216
    iget v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    if-lez v1, :L0
  .line 217
    iget-object v2, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
    add-int/lit8 v1, v1, -1
    aget v3, v2, v1
    add-int/lit8 v3, v3, 1
    aput v3, v2, v1
  :L0
    return v0
.end method

.method public nextDouble()D
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 233
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
  .line 234
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NUMBER:Lcom/google/gson/stream/JsonToken;
    if-eq v0, v1, :L1
    sget-object v1, Lcom/google/gson/stream/JsonToken;->STRING:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L0
    goto :L1
  :L0
  .line 235
    new-instance v1, Ljava/lang/IllegalStateException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Expected "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v3, Lcom/google/gson/stream/JsonToken;->NUMBER:Lcom/google/gson/stream/JsonToken;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " but was "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 236
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->locationString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
  :L1
  .line 238
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peekStack()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/JsonPrimitive;
    invoke-virtual { v0 }, Lcom/google/gson/JsonPrimitive;->getAsDouble()D
    move-result-wide v0
  .line 239
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->isLenient()Z
    move-result v2
    if-nez v2, :L3
    invoke-static { v0, v1 }, Ljava/lang/Double;->isNaN(D)Z
    move-result v2
    if-nez v2, :L2
    invoke-static { v0, v1 }, Ljava/lang/Double;->isInfinite(D)Z
    move-result v2
    if-nez v2, :L2
    goto :L3
  :L2
  .line 240
    new-instance v2, Lcom/google/gson/stream/MalformedJsonException;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "JSON forbids NaN and infinities: "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0, v1 }, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v2, v0 }, Lcom/google/gson/stream/MalformedJsonException;-><init>(Ljava/lang/String;)V
    throw v2
  :L3
  .line 242
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->popStack()Ljava/lang/Object;
  .line 243
    iget v2, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    if-lez v2, :L4
  .line 244
    iget-object v3, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
    add-int/lit8 v2, v2, -1
    aget v4, v3, v2
    add-int/lit8 v4, v4, 1
    aput v4, v3, v2
  :L4
    return-wide v0
.end method

.method public nextInt()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 266
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
  .line 267
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NUMBER:Lcom/google/gson/stream/JsonToken;
    if-eq v0, v1, :L1
    sget-object v1, Lcom/google/gson/stream/JsonToken;->STRING:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L0
    goto :L1
  :L0
  .line 268
    new-instance v1, Ljava/lang/IllegalStateException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Expected "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v3, Lcom/google/gson/stream/JsonToken;->NUMBER:Lcom/google/gson/stream/JsonToken;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " but was "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 269
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->locationString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
  :L1
  .line 271
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peekStack()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/JsonPrimitive;
    invoke-virtual { v0 }, Lcom/google/gson/JsonPrimitive;->getAsInt()I
    move-result v0
  .line 272
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->popStack()Ljava/lang/Object;
  .line 273
    iget v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    if-lez v1, :L2
  .line 274
    iget-object v2, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
    add-int/lit8 v1, v1, -1
    aget v3, v2, v1
    add-int/lit8 v3, v3, 1
    aput v3, v2, v1
  :L2
    return v0
.end method

.method nextJsonElement()Lcom/google/gson/JsonElement;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 280
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
  .line 281
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NAME:Lcom/google/gson/stream/JsonToken;
    if-eq v0, v1, :L0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->END_ARRAY:Lcom/google/gson/stream/JsonToken;
    if-eq v0, v1, :L0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->END_OBJECT:Lcom/google/gson/stream/JsonToken;
    if-eq v0, v1, :L0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->END_DOCUMENT:Lcom/google/gson/stream/JsonToken;
    if-eq v0, v1, :L0
  .line 287
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peekStack()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/JsonElement;
  .line 288
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->skipValue()V
    return-object v0
  :L0
  .line 285
    new-instance v1, Ljava/lang/IllegalStateException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Unexpected "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " when reading a JsonElement."
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public nextLong()J
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 6
  .line 251
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
  .line 252
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NUMBER:Lcom/google/gson/stream/JsonToken;
    if-eq v0, v1, :L1
    sget-object v1, Lcom/google/gson/stream/JsonToken;->STRING:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L0
    goto :L1
  :L0
  .line 253
    new-instance v1, Ljava/lang/IllegalStateException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Expected "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v3, Lcom/google/gson/stream/JsonToken;->NUMBER:Lcom/google/gson/stream/JsonToken;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " but was "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 254
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->locationString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
  :L1
  .line 256
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peekStack()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/JsonPrimitive;
    invoke-virtual { v0 }, Lcom/google/gson/JsonPrimitive;->getAsLong()J
    move-result-wide v0
  .line 257
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->popStack()Ljava/lang/Object;
  .line 258
    iget v2, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    if-lez v2, :L2
  .line 259
    iget-object v3, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
    add-int/lit8 v2, v2, -1
    aget v4, v3, v2
    add-int/lit8 v4, v4, 1
    aput v4, v3, v2
  :L2
    return-wide v0
.end method

.method public nextName()Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
    const/4 v0, 0
  .line 195
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->nextName(Z)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public nextNull()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 224
    sget-object v0, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->expect(Lcom/google/gson/stream/JsonToken;)V
  .line 225
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->popStack()Ljava/lang/Object;
  .line 226
    iget v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    if-lez v0, :L0
  .line 227
    iget-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
    add-int/lit8 v0, v0, -1
    aget v2, v1, v0
    add-int/lit8 v2, v2, 1
    aput v2, v1, v0
  :L0
    return-void
.end method

.method public nextString()Ljava/lang/String;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 200
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
  .line 201
    sget-object v1, Lcom/google/gson/stream/JsonToken;->STRING:Lcom/google/gson/stream/JsonToken;
    if-eq v0, v1, :L1
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NUMBER:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L0
    goto :L1
  :L0
  .line 202
    new-instance v1, Ljava/lang/IllegalStateException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Expected "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    sget-object v3, Lcom/google/gson/stream/JsonToken;->STRING:Lcom/google/gson/stream/JsonToken;
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    const-string v3, " but was "
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 203
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->locationString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
  :L1
  .line 205
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->popStack()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/google/gson/JsonPrimitive;
    invoke-virtual { v0 }, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;
    move-result-object v0
  .line 206
    iget v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    if-lez v1, :L2
  .line 207
    iget-object v2, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
    add-int/lit8 v1, v1, -1
    aget v3, v2, v1
    add-int/lit8 v3, v3, 1
    aput v3, v2, v1
  :L2
    return-object v0
.end method

.method public peek()Lcom/google/gson/stream/JsonToken;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 122
    iget v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    if-nez v0, :L0
  .line 123
    sget-object v0, Lcom/google/gson/stream/JsonToken;->END_DOCUMENT:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L0
  .line 126
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peekStack()Ljava/lang/Object;
    move-result-object v0
  .line 127
    instance-of v1, v0, Ljava/util/Iterator;
    if-eqz v1, :L4
  .line 128
    iget-object v1, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stack:[Ljava/lang/Object;
    iget v2, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    add-int/lit8 v2, v2, -2
    aget-object v1, v1, v2
    instance-of v1, v1, Lcom/google/gson/JsonObject;
  .line 129
    check-cast v0, Ljava/util/Iterator;
  .line 130
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L2
    if-eqz v1, :L1
  .line 132
    sget-object v0, Lcom/google/gson/stream/JsonToken;->NAME:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L1
  .line 134
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->push(Ljava/lang/Object;)V
  .line 135
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
    return-object v0
  :L2
    if-eqz v1, :L3
  .line 138
    sget-object v0, Lcom/google/gson/stream/JsonToken;->END_OBJECT:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L3
    sget-object v0, Lcom/google/gson/stream/JsonToken;->END_ARRAY:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L4
  .line 140
    instance-of v1, v0, Lcom/google/gson/JsonObject;
    if-eqz v1, :L5
  .line 141
    sget-object v0, Lcom/google/gson/stream/JsonToken;->BEGIN_OBJECT:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L5
  .line 142
    instance-of v1, v0, Lcom/google/gson/JsonArray;
    if-eqz v1, :L6
  .line 143
    sget-object v0, Lcom/google/gson/stream/JsonToken;->BEGIN_ARRAY:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L6
  .line 144
    instance-of v1, v0, Lcom/google/gson/JsonPrimitive;
    if-eqz v1, :L10
  .line 145
    check-cast v0, Lcom/google/gson/JsonPrimitive;
  .line 146
    invoke-virtual { v0 }, Lcom/google/gson/JsonPrimitive;->isString()Z
    move-result v1
    if-eqz v1, :L7
  .line 147
    sget-object v0, Lcom/google/gson/stream/JsonToken;->STRING:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L7
  .line 148
    invoke-virtual { v0 }, Lcom/google/gson/JsonPrimitive;->isBoolean()Z
    move-result v1
    if-eqz v1, :L8
  .line 149
    sget-object v0, Lcom/google/gson/stream/JsonToken;->BOOLEAN:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L8
  .line 150
    invoke-virtual { v0 }, Lcom/google/gson/JsonPrimitive;->isNumber()Z
    move-result v0
    if-eqz v0, :L9
  .line 151
    sget-object v0, Lcom/google/gson/stream/JsonToken;->NUMBER:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L9
  .line 153
    new-instance v0, Ljava/lang/AssertionError;
    invoke-direct { v0 }, Ljava/lang/AssertionError;-><init>()V
    throw v0
  :L10
  .line 155
    instance-of v1, v0, Lcom/google/gson/JsonNull;
    if-eqz v1, :L11
  .line 156
    sget-object v0, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    return-object v0
  :L11
  .line 157
    sget-object v1, Lcom/google/gson/internal/bind/JsonTreeReader;->SENTINEL_CLOSED:Ljava/lang/Object;
    if-ne v0, v1, :L12
  .line 158
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "JsonReader is closed"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L12
  .line 160
    new-instance v1, Lcom/google/gson/stream/MalformedJsonException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "Custom JsonElement subclass "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 161
    invoke-virtual { v0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, " is not supported"
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Lcom/google/gson/stream/MalformedJsonException;-><init>(Ljava/lang/String;)V
    throw v1
.end method

.method public promoteNameToValue()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 330
    sget-object v0, Lcom/google/gson/stream/JsonToken;->NAME:Lcom/google/gson/stream/JsonToken;
    invoke-direct { p0, v0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->expect(Lcom/google/gson/stream/JsonToken;)V
  .line 331
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peekStack()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Iterator;
  .line 332
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/util/Map$Entry;
  .line 333
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/google/gson/internal/bind/JsonTreeReader;->push(Ljava/lang/Object;)V
  .line 334
    new-instance v1, Lcom/google/gson/JsonPrimitive;
    invoke-interface { v0 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    invoke-direct { v1, v0 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/String;)V
    invoke-direct { p0, v1 }, Lcom/google/gson/internal/bind/JsonTreeReader;->push(Ljava/lang/Object;)V
    return-void
.end method

.method public skipValue()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
  .line 300
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
  .line 301
    sget-object v1, Lcom/google/gson/internal/bind/JsonTreeReader$2;->$SwitchMap$com$google$gson$stream$JsonToken:[I
    invoke-virtual { v0 }, Lcom/google/gson/stream/JsonToken;->ordinal()I
    move-result v0
    aget v0, v1, v0
    const/4 v1, 1
    if-eq v0, v1, :L3
    const/4 v2, 2
    if-eq v0, v2, :L2
    const/4 v2, 3
    if-eq v0, v2, :L1
    const/4 v2, 4
    if-eq v0, v2, :L0
  .line 316
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->popStack()Ljava/lang/Object;
  .line 317
    iget v0, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->stackSize:I
    if-lez v0, :L0
  .line 318
    iget-object v2, p0, Lcom/google/gson/internal/bind/JsonTreeReader;->pathIndices:[I
    sub-int/2addr v0, v1
    aget v3, v2, v0
    add-int/2addr v3, v1
    aput v3, v2, v0
  :L0
    return-void
  :L1
  .line 310
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->endObject()V
    return-void
  :L2
  .line 307
    invoke-virtual { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->endArray()V
    return-void
  :L3
  .line 304
    invoke-direct { p0, v1 }, Lcom/google/gson/internal/bind/JsonTreeReader;->nextName(Z)Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 326
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/JsonTreeReader;->locationString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
