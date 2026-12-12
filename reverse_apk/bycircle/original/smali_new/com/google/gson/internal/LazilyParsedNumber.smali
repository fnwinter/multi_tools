.class public final Lcom/google/gson/internal/LazilyParsedNumber;
.super Ljava/lang/Number;
.source "LazilyParsedNumber.java"

.field private final value:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 36
    invoke-direct { p0 }, Ljava/lang/Number;-><init>()V
  .line 37
    iput-object p1, p0, Lcom/google/gson/internal/LazilyParsedNumber;->value:Ljava/lang/String;
    return-void
.end method

.method private asBigDecimal()Ljava/math/BigDecimal;
  .registers 2
  .line 41
    iget-object v0, p0, Lcom/google/gson/internal/LazilyParsedNumber;->value:Ljava/lang/String;
    invoke-static { v0 }, Lcom/google/gson/internal/NumberLimits;->parseBigDecimal(Ljava/lang/String;)Ljava/math/BigDecimal;
    move-result-object v0
    return-object v0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 92
    new-instance p1, Ljava/io/InvalidObjectException;
    const-string v0, "Deserialization is unsupported"
    invoke-direct { p1, v0 }, Ljava/io/InvalidObjectException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method private writeReplace()Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/ObjectStreamException;
    }
  .end annotation
  .registers 2
  .line 86
    invoke-direct { p0 }, Lcom/google/gson/internal/LazilyParsedNumber;->asBigDecimal()Ljava/math/BigDecimal;
    move-result-object v0
    return-object v0
.end method

.method public doubleValue()D
  .registers 3
  .line 73
    iget-object v0, p0, Lcom/google/gson/internal/LazilyParsedNumber;->value:Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D
    move-result-wide v0
    return-wide v0
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 3
    if-ne p0, p1, :L0
    const/4 p1, 1
    return p1
  :L0
  .line 105
    instance-of v0, p1, Lcom/google/gson/internal/LazilyParsedNumber;
    if-eqz v0, :L1
  .line 106
    check-cast p1, Lcom/google/gson/internal/LazilyParsedNumber;
  .line 107
    iget-object v0, p0, Lcom/google/gson/internal/LazilyParsedNumber;->value:Ljava/lang/String;
    iget-object p1, p1, Lcom/google/gson/internal/LazilyParsedNumber;->value:Ljava/lang/String;
    invoke-virtual { v0, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method

.method public floatValue()F
  .registers 2
  .line 68
    iget-object v0, p0, Lcom/google/gson/internal/LazilyParsedNumber;->value:Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    move-result v0
    return v0
.end method

.method public hashCode()I
  .registers 2
  .line 97
    iget-object v0, p0, Lcom/google/gson/internal/LazilyParsedNumber;->value:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
    return v0
.end method

.method public intValue()I
  .catch Ljava/lang/NumberFormatException; { :L0 .. :L1 } :L2
  .catch Ljava/lang/NumberFormatException; { :L2 .. :L3 } :L4
  .registers 3
  :L0
  .line 47
    iget-object v0, p0, Lcom/google/gson/internal/LazilyParsedNumber;->value:Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  :L1
    return v0
  :L2
  .line 50
    iget-object v0, p0, Lcom/google/gson/internal/LazilyParsedNumber;->value:Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v0
  :L3
    long-to-int v0, v0
    return v0
  :L4
  .line 52
    invoke-direct { p0 }, Lcom/google/gson/internal/LazilyParsedNumber;->asBigDecimal()Ljava/math/BigDecimal;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/math/BigDecimal;->intValue()I
    move-result v0
    return v0
.end method

.method public longValue()J
  .catch Ljava/lang/NumberFormatException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 60
    iget-object v0, p0, Lcom/google/gson/internal/LazilyParsedNumber;->value:Ljava/lang/String;
    invoke-static { v0 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v0
  :L1
    return-wide v0
  :L2
  .line 62
    invoke-direct { p0 }, Lcom/google/gson/internal/LazilyParsedNumber;->asBigDecimal()Ljava/math/BigDecimal;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/math/BigDecimal;->longValue()J
    move-result-wide v0
    return-wide v0
.end method

.method public toString()Ljava/lang/String;
  .registers 2
  .line 78
    iget-object v0, p0, Lcom/google/gson/internal/LazilyParsedNumber;->value:Ljava/lang/String;
    return-object v0
.end method
