.class public abstract Lcom/google/gson/JsonElement;
.super Ljava/lang/Object;
.source "JsonElement.java"

.method public constructor <init>()V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 1
  .line 105
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public abstract deepCopy()Lcom/google/gson/JsonElement;
.end method

.method public getAsBigDecimal()Ljava/math/BigDecimal;
  .registers 3
  .line 355
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsBigInteger()Ljava/math/BigInteger;
  .registers 3
  .line 370
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsBoolean()Z
  .registers 3
  .line 226
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsByte()B
  .registers 3
  .line 323
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsCharacter()C
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 340
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsDouble()D
  .registers 3
  .line 266
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsFloat()F
  .registers 3
  .line 280
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsInt()I
  .registers 3
  .line 308
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsJsonArray()Lcom/google/gson/JsonArray;
  .registers 4
  .line 177
    invoke-virtual { p0 }, Lcom/google/gson/JsonElement;->isJsonArray()Z
    move-result v0
    if-eqz v0, :L0
  .line 178
    move-object v0, p0
    check-cast v0, Lcom/google/gson/JsonArray;
    return-object v0
  :L0
  .line 180
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Not a JSON Array: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsJsonNull()Lcom/google/gson/JsonNull;
  .registers 4
  .line 210
    invoke-virtual { p0 }, Lcom/google/gson/JsonElement;->isJsonNull()Z
    move-result v0
    if-eqz v0, :L0
  .line 211
    move-object v0, p0
    check-cast v0, Lcom/google/gson/JsonNull;
    return-object v0
  :L0
  .line 213
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Not a JSON Null: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsJsonObject()Lcom/google/gson/JsonObject;
  .registers 4
  .line 162
    invoke-virtual { p0 }, Lcom/google/gson/JsonElement;->isJsonObject()Z
    move-result v0
    if-eqz v0, :L0
  .line 163
    move-object v0, p0
    check-cast v0, Lcom/google/gson/JsonObject;
    return-object v0
  :L0
  .line 165
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Not a JSON Object: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsJsonPrimitive()Lcom/google/gson/JsonPrimitive;
  .registers 4
  .line 193
    invoke-virtual { p0 }, Lcom/google/gson/JsonElement;->isJsonPrimitive()Z
    move-result v0
    if-eqz v0, :L0
  .line 194
    move-object v0, p0
    check-cast v0, Lcom/google/gson/JsonPrimitive;
    return-object v0
  :L0
  .line 196
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Not a JSON Primitive: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsLong()J
  .registers 3
  .line 294
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsNumber()Ljava/lang/Number;
  .registers 3
  .line 239
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsShort()S
  .registers 3
  .line 384
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsString()Ljava/lang/String;
  .registers 3
  .line 252
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public isJsonArray()Z
  .registers 2
  .line 121
    instance-of v0, p0, Lcom/google/gson/JsonArray;
    return v0
.end method

.method public isJsonNull()Z
  .registers 2
  .line 149
    instance-of v0, p0, Lcom/google/gson/JsonNull;
    return v0
.end method

.method public isJsonObject()Z
  .registers 2
  .line 130
    instance-of v0, p0, Lcom/google/gson/JsonObject;
    return v0
.end method

.method public isJsonPrimitive()Z
  .registers 2
  .line 139
    instance-of v0, p0, Lcom/google/gson/JsonPrimitive;
    return v0
.end method

.method public toString()Ljava/lang/String;
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 425
    new-instance v0, Ljava/io/StringWriter;
    invoke-direct { v0 }, Ljava/io/StringWriter;-><init>()V
  .line 426
    new-instance v1, Lcom/google/gson/stream/JsonWriter;
    invoke-direct { v1, v0 }, Lcom/google/gson/stream/JsonWriter;-><init>(Ljava/io/Writer;)V
  .line 429
    sget-object v2, Lcom/google/gson/Strictness;->LENIENT:Lcom/google/gson/Strictness;
    invoke-virtual { v1, v2 }, Lcom/google/gson/stream/JsonWriter;->setStrictness(Lcom/google/gson/Strictness;)V
  .line 430
    invoke-static { p0, v1 }, Lcom/google/gson/internal/Streams;->write(Lcom/google/gson/JsonElement;Lcom/google/gson/stream/JsonWriter;)V
  .line 431
    invoke-virtual { v0 }, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
    move-exception v0
  .line 433
    new-instance v1, Ljava/lang/AssertionError;
    invoke-direct { v1, v0 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v1
.end method
