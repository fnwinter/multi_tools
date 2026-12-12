.class public final Lcom/google/gson/JsonPrimitive;
.super Lcom/google/gson/JsonElement;
.source "JsonPrimitive.java"

.field private final value:Ljava/lang/Object;

.method public constructor <init>(Ljava/lang/Boolean;)V
  .registers 2
  .line 48
    invoke-direct { p0 }, Lcom/google/gson/JsonElement;-><init>()V
  .line 49
    invoke-static { p1 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    iput-object p1, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    return-void
.end method

.method public constructor <init>(Ljava/lang/Character;)V
  .registers 2
  .line 82
    invoke-direct { p0 }, Lcom/google/gson/JsonElement;-><init>()V
  .line 85
    invoke-static { p1 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Character;
    invoke-virtual { p1 }, Ljava/lang/Character;->toString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    return-void
.end method

.method public constructor <init>(Ljava/lang/Number;)V
  .registers 2
  .line 58
    invoke-direct { p0 }, Lcom/google/gson/JsonElement;-><init>()V
  .line 59
    invoke-static { p1 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    iput-object p1, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 68
    invoke-direct { p0 }, Lcom/google/gson/JsonElement;-><init>()V
  .line 69
    invoke-static { p1 }, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    iput-object p1, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    return-void
.end method

.method private static isIntegral(Lcom/google/gson/JsonPrimitive;)Z
  .registers 3
  .line 318
    iget-object p0, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    instance-of v0, p0, Ljava/lang/Number;
    const/4 v1, 0
    if-eqz v0, :L1
  .line 319
    check-cast p0, Ljava/lang/Number;
  .line 320
    instance-of v0, p0, Ljava/math/BigInteger;
    if-nez v0, :L0
    instance-of v0, p0, Ljava/lang/Long;
    if-nez v0, :L0
    instance-of v0, p0, Ljava/lang/Integer;
    if-nez v0, :L0
    instance-of v0, p0, Ljava/lang/Short;
    if-nez v0, :L0
    instance-of p0, p0, Ljava/lang/Byte;
    if-eqz p0, :L1
  :L0
    const/4 v1, 1
  :L1
    return v1
.end method

.method public bridge synthetic deepCopy()Lcom/google/gson/JsonElement;
  .registers 2
  .line 35
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->deepCopy()Lcom/google/gson/JsonPrimitive;
    move-result-object v0
    return-object v0
.end method

.method public deepCopy()Lcom/google/gson/JsonPrimitive;
  .registers 1
    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 8
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
    const/4 v1, 0
    if-eqz p1, :L16
  .line 286
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    if-eq v2, v3, :L1
    goto/16 :L16
  :L1
  .line 289
    check-cast p1, Lcom/google/gson/JsonPrimitive;
  .line 290
    iget-object v2, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    if-nez v2, :L4
  .line 291
    iget-object p1, p1, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    if-nez p1, :L2
    goto :L3
  :L2
    move v0, v1
  :L3
    return v0
  :L4
  .line 293
    invoke-static { p0 }, Lcom/google/gson/JsonPrimitive;->isIntegral(Lcom/google/gson/JsonPrimitive;)Z
    move-result v2
    if-eqz v2, :L9
    invoke-static { p1 }, Lcom/google/gson/JsonPrimitive;->isIntegral(Lcom/google/gson/JsonPrimitive;)Z
    move-result v2
    if-eqz v2, :L9
  .line 294
    iget-object v2, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    instance-of v2, v2, Ljava/math/BigInteger;
    if-nez v2, :L7
    iget-object v2, p1, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    instance-of v2, v2, Ljava/math/BigInteger;
    if-eqz v2, :L5
    goto :L7
  :L5
  .line 296
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Number;->longValue()J
    move-result-wide v2
    invoke-virtual { p1 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Number;->longValue()J
    move-result-wide v4
    cmp-long p1, v2, v4
    if-nez p1, :L6
    goto :L8
  :L6
    move v0, v1
    goto :L8
  :L7
  .line 295
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsBigInteger()Ljava/math/BigInteger;
    move-result-object v0
    invoke-virtual { p1 }, Lcom/google/gson/JsonPrimitive;->getAsBigInteger()Ljava/math/BigInteger;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z
    move-result v0
  :L8
    return v0
  :L9
  .line 298
    iget-object v2, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    instance-of v3, v2, Ljava/lang/Number;
    if-eqz v3, :L15
    iget-object v3, p1, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    instance-of v4, v3, Ljava/lang/Number;
    if-eqz v4, :L15
  .line 299
    instance-of v2, v2, Ljava/math/BigDecimal;
    if-eqz v2, :L12
    instance-of v2, v3, Ljava/math/BigDecimal;
    if-eqz v2, :L12
  .line 301
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsBigDecimal()Ljava/math/BigDecimal;
    move-result-object v2
    invoke-virtual { p1 }, Lcom/google/gson/JsonPrimitive;->getAsBigDecimal()Ljava/math/BigDecimal;
    move-result-object p1
    invoke-virtual { v2, p1 }, Ljava/math/BigDecimal;->compareTo(Ljava/math/BigDecimal;)I
    move-result p1
    if-nez p1, :L10
    goto :L11
  :L10
    move v0, v1
  :L11
    return v0
  :L12
  .line 304
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsDouble()D
    move-result-wide v2
  .line 305
    invoke-virtual { p1 }, Lcom/google/gson/JsonPrimitive;->getAsDouble()D
    move-result-wide v4
    cmpl-double p1, v2, v4
    if-eqz p1, :L14
  .line 308
    invoke-static { v2, v3 }, Ljava/lang/Double;->isNaN(D)Z
    move-result p1
    if-eqz p1, :L13
    invoke-static { v4, v5 }, Ljava/lang/Double;->isNaN(D)Z
    move-result p1
    if-eqz p1, :L13
    goto :L14
  :L13
    move v0, v1
  :L14
    return v0
  :L15
  .line 310
    iget-object p1, p1, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    invoke-virtual { v2, p1 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result p1
    return p1
  :L16
    return v1
.end method

.method public getAsBigDecimal()Ljava/math/BigDecimal;
  .registers 3
  .line 183
    iget-object v0, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    instance-of v1, v0, Ljava/math/BigDecimal;
    if-eqz v1, :L0
  .line 184
    check-cast v0, Ljava/math/BigDecimal;
    goto :L1
  :L0
  .line 185
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/gson/internal/NumberLimits;->parseBigDecimal(Ljava/lang/String;)Ljava/math/BigDecimal;
    move-result-object v0
  :L1
    return-object v0
.end method

.method public getAsBigInteger()Ljava/math/BigInteger;
  .registers 3
  .line 193
    iget-object v0, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    instance-of v1, v0, Ljava/math/BigInteger;
    if-eqz v1, :L0
  .line 194
    check-cast v0, Ljava/math/BigInteger;
    goto :L2
  :L0
  .line 195
    invoke-static { p0 }, Lcom/google/gson/JsonPrimitive;->isIntegral(Lcom/google/gson/JsonPrimitive;)Z
    move-result v0
    if-eqz v0, :L1
  .line 196
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Number;->longValue()J
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;
    move-result-object v0
    goto :L2
  :L1
  .line 197
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/google/gson/internal/NumberLimits;->parseBigInteger(Ljava/lang/String;)Ljava/math/BigInteger;
    move-result-object v0
  :L2
    return-object v0
.end method

.method public getAsBoolean()Z
  .registers 2
  .line 115
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->isBoolean()Z
    move-result v0
    if-eqz v0, :L0
  .line 116
    iget-object v0, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    check-cast v0, Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    return v0
  :L0
  .line 119
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public getAsByte()B
  .registers 2
  .line 240
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->isNumber()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Number;->byteValue()B
    move-result v0
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Byte;->parseByte(Ljava/lang/String;)B
    move-result v0
  :L1
    return v0
.end method

.method public getAsCharacter()C
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 3
  .line 251
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;
    move-result-object v0
  .line 252
    invoke-virtual { v0 }, Ljava/lang/String;->isEmpty()Z
    move-result v1
    if-nez v1, :L0
    const/4 v1, 0
  .line 255
    invoke-virtual { v0, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v0
    return v0
  :L0
  .line 253
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "String value is empty"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsDouble()D
  .registers 3
  .line 175
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->isNumber()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Number;->doubleValue()D
    move-result-wide v0
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v0
  :L1
    return-wide v0
.end method

.method public getAsFloat()F
  .registers 2
  .line 205
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->isNumber()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Number;->floatValue()F
    move-result v0
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    move-result v0
  :L1
    return v0
.end method

.method public getAsInt()I
  .registers 2
  .line 232
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->isNumber()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Number;->intValue()I
    move-result v0
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  :L1
    return v0
.end method

.method public getAsLong()J
  .registers 3
  .line 216
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->isNumber()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Number;->longValue()J
    move-result-wide v0
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v0
  :L1
    return-wide v0
.end method

.method public getAsNumber()Ljava/lang/Number;
  .registers 3
  .line 140
    iget-object v0, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    instance-of v1, v0, Ljava/lang/Number;
    if-eqz v1, :L0
  .line 141
    check-cast v0, Ljava/lang/Number;
    return-object v0
  :L0
  .line 142
    instance-of v0, v0, Ljava/lang/String;
    if-eqz v0, :L1
  .line 143
    new-instance v0, Lcom/google/gson/internal/LazilyParsedNumber;
    iget-object v1, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    check-cast v1, Ljava/lang/String;
    invoke-direct { v0, v1 }, Lcom/google/gson/internal/LazilyParsedNumber;-><init>(Ljava/lang/String;)V
    return-object v0
  :L1
  .line 145
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "Primitive is neither a number nor a string"
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getAsShort()S
  .registers 2
  .line 224
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->isNumber()Z
    move-result v0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Number;->shortValue()S
    move-result v0
    goto :L1
  :L0
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Short;->parseShort(Ljava/lang/String;)S
    move-result v0
  :L1
    return v0
.end method

.method public getAsString()Ljava/lang/String;
  .registers 4
  .line 160
    iget-object v0, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    instance-of v1, v0, Ljava/lang/String;
    if-eqz v1, :L0
  .line 161
    check-cast v0, Ljava/lang/String;
    return-object v0
  :L0
  .line 162
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->isNumber()Z
    move-result v0
    if-eqz v0, :L1
  .line 163
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L1
  .line 164
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->isBoolean()Z
    move-result v0
    if-eqz v0, :L2
  .line 165
    iget-object v0, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    check-cast v0, Ljava/lang/Boolean;
    invoke-virtual { v0 }, Ljava/lang/Boolean;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L2
  .line 167
    new-instance v0, Ljava/lang/AssertionError;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "Unexpected value type: "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    invoke-virtual { v2 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw v0
.end method

.method public hashCode()I
  .registers 5
  .line 262
    iget-object v0, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    if-nez v0, :L0
    const/16 v0, 31
    return v0
  :L0
  .line 266
    invoke-static { p0 }, Lcom/google/gson/JsonPrimitive;->isIntegral(Lcom/google/gson/JsonPrimitive;)Z
    move-result v0
    const/16 v1, 32
    if-eqz v0, :L2
  .line 267
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Number;->longValue()J
    move-result-wide v2
  :L1
    ushr-long v0, v2, v1
    xor-long/2addr v0, v2
    long-to-int v0, v0
    return v0
  :L2
  .line 270
    iget-object v0, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    instance-of v2, v0, Ljava/lang/Number;
    if-eqz v2, :L3
  .line 271
    invoke-virtual { p0 }, Lcom/google/gson/JsonPrimitive;->getAsNumber()Ljava/lang/Number;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Number;->doubleValue()D
    move-result-wide v2
    invoke-static { v2, v3 }, Ljava/lang/Double;->doubleToLongBits(D)J
    move-result-wide v2
    goto :L1
  :L3
  .line 274
    invoke-virtual { v0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
    return v0
.end method

.method public isBoolean()Z
  .registers 2
  .line 104
    iget-object v0, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    instance-of v0, v0, Ljava/lang/Boolean;
    return v0
.end method

.method public isNumber()Z
  .registers 2
  .line 128
    iget-object v0, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    instance-of v0, v0, Ljava/lang/Number;
    return v0
.end method

.method public isString()Z
  .registers 2
  .line 154
    iget-object v0, p0, Lcom/google/gson/JsonPrimitive;->value:Ljava/lang/Object;
    instance-of v0, v0, Ljava/lang/String;
    return v0
.end method
