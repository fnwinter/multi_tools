.class final enum Lcom/google/gson/ToNumberPolicy$3;
.super Lcom/google/gson/ToNumberPolicy;
.source "ToNumberPolicy.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/ToNumberPolicy;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16400
  name = null
.end annotation

.method constructor <init>(Ljava/lang/String;I)V
  .registers 4
    const/4 v0, 0
  .line 67
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/gson/ToNumberPolicy;-><init>(Ljava/lang/String;ILcom/google/gson/ToNumberPolicy$1;)V
    return-void
.end method

.method private parseAsDouble(Ljava/lang/String;Lcom/google/gson/stream/JsonReader;)Ljava/lang/Number;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/lang/NumberFormatException; { :L0 .. :L4 } :L4
  .registers 8
  .line 84
    const-string v0, "; at path "
  .line 0
    const-string v1, "JSON forbids NaN and infinities: "
  :L0
  .line 84
    invoke-static { p1 }, Ljava/lang/Double;->valueOf(Ljava/lang/String;)Ljava/lang/Double;
    move-result-object v2
  .line 85
    invoke-virtual { v2 }, Ljava/lang/Double;->isInfinite()Z
    move-result v3
    if-nez v3, :L1
    invoke-virtual { v2 }, Ljava/lang/Double;->isNaN()Z
    move-result v3
    if-eqz v3, :L2
  :L1
    invoke-virtual { p2 }, Lcom/google/gson/stream/JsonReader;->isLenient()Z
    move-result v3
    if-eqz v3, :L3
  :L2
    return-object v2
  :L3
  .line 86
    new-instance v3, Lcom/google/gson/stream/MalformedJsonException;
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  .line 87
    invoke-virtual { p2 }, Lcom/google/gson/stream/JsonReader;->getPreviousPath()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v3, v1 }, Lcom/google/gson/stream/MalformedJsonException;-><init>(Ljava/lang/String;)V
    throw v3
  :L4
    move-exception v1
  .line 91
    new-instance v2, Lcom/google/gson/JsonParseException;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Cannot parse "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
  .line 92
    invoke-virtual { p2 }, Lcom/google/gson/stream/JsonReader;->getPreviousPath()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v2, p1, v1 }, Lcom/google/gson/JsonParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v2
.end method

.method public readNumber(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Number;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;,
      Lcom/google/gson/JsonParseException;
    }
  .end annotation
  .catch Ljava/lang/NumberFormatException; { :L0 .. :L1 } :L2
  .registers 5
  .line 70
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;
    move-result-object v0
    const/16 v1, 46
  .line 71
    invoke-virtual { v0, v1 }, Ljava/lang/String;->indexOf(I)I
    move-result v1
    if-ltz v1, :L0
  .line 72
    invoke-direct { p0, v0, p1 }, Lcom/google/gson/ToNumberPolicy$3;->parseAsDouble(Ljava/lang/String;Lcom/google/gson/stream/JsonReader;)Ljava/lang/Number;
    move-result-object p1
    return-object p1
  :L0
  .line 75
    invoke-static { v0 }, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v1
    invoke-static { v1, v2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object p1
  :L1
    return-object p1
  :L2
  .line 77
    invoke-direct { p0, v0, p1 }, Lcom/google/gson/ToNumberPolicy$3;->parseAsDouble(Ljava/lang/String;Lcom/google/gson/stream/JsonReader;)Ljava/lang/Number;
    move-result-object p1
    return-object p1
.end method
