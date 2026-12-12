.class public final Lcom/google/gson/JsonParser;
.super Ljava/lang/Object;
.source "JsonParser.java"

.method public constructor <init>()V
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 1
  .line 78
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static parseReader(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/gson/JsonIOException;,
      Lcom/google/gson/JsonSyntaxException;
    }
  .end annotation
  .catch Ljava/lang/StackOverflowError; { :L0 .. :L1 } :L5
  .catch Ljava/lang/OutOfMemoryError; { :L0 .. :L1 } :L3
  .catchall { :L0 .. :L1 } :L2
  .catchall { :L4 .. :L6 } :L2
  .registers 7
  .line 140
    const-string v0, " to Json"
  .line 0
    const-string v1, "Failed parsing JSON source: "
  .line 140
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->getStrictness()Lcom/google/gson/Strictness;
    move-result-object v2
  .line 141
    sget-object v3, Lcom/google/gson/Strictness;->LEGACY_STRICT:Lcom/google/gson/Strictness;
    if-ne v2, v3, :L0
  .line 143
    sget-object v3, Lcom/google/gson/Strictness;->LENIENT:Lcom/google/gson/Strictness;
    invoke-virtual { p0, v3 }, Lcom/google/gson/stream/JsonReader;->setStrictness(Lcom/google/gson/Strictness;)V
  :L0
  .line 146
    invoke-static { p0 }, Lcom/google/gson/internal/Streams;->parse(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;
    move-result-object v0
  :L1
  .line 152
    invoke-virtual { p0, v2 }, Lcom/google/gson/stream/JsonReader;->setStrictness(Lcom/google/gson/Strictness;)V
    return-object v0
  :L2
    move-exception v0
    goto :L6
  :L3
    move-exception v3
  :L4
  .line 150
    new-instance v4, Lcom/google/gson/JsonParseException;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v4, v0, v3 }, Lcom/google/gson/JsonParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v4
  :L5
    move-exception v3
  .line 148
    new-instance v4, Lcom/google/gson/JsonParseException;
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct { v5, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v4, v0, v3 }, Lcom/google/gson/JsonParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v4
  :L6
  .line 152
    invoke-virtual { p0, v2 }, Lcom/google/gson/stream/JsonReader;->setStrictness(Lcom/google/gson/Strictness;)V
  .line 153
    throw v0
.end method

.method public static parseReader(Ljava/io/Reader;)Lcom/google/gson/JsonElement;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/gson/JsonIOException;,
      Lcom/google/gson/JsonSyntaxException;
    }
  .end annotation
  .catch Lcom/google/gson/stream/MalformedJsonException; { :L0 .. :L2 } :L5
  .catch Ljava/io/IOException; { :L0 .. :L2 } :L4
  .catch Ljava/lang/NumberFormatException; { :L0 .. :L2 } :L3
  .registers 3
  :L0
  .line 109
    new-instance v0, Lcom/google/gson/stream/JsonReader;
    invoke-direct { v0, p0 }, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V
  .line 110
    invoke-static { v0 }, Lcom/google/gson/JsonParser;->parseReader(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;
    move-result-object p0
  .line 111
    invoke-virtual { p0 }, Lcom/google/gson/JsonElement;->isJsonNull()Z
    move-result v1
    if-nez v1, :L2
    invoke-virtual { v0 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->END_DOCUMENT:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L1
    goto :L2
  :L1
  .line 112
    new-instance p0, Lcom/google/gson/JsonSyntaxException;
    const-string v0, "Did not consume the entire document."
    invoke-direct { p0, v0 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/String;)V
    throw p0
  :L2
    return-object p0
  :L3
    move-exception p0
  .line 120
    new-instance v0, Lcom/google/gson/JsonSyntaxException;
    invoke-direct { v0, p0 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/Throwable;)V
    throw v0
  :L4
    move-exception p0
  .line 118
    new-instance v0, Lcom/google/gson/JsonIOException;
    invoke-direct { v0, p0 }, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/Throwable;)V
    throw v0
  :L5
    move-exception p0
  .line 116
    new-instance v0, Lcom/google/gson/JsonSyntaxException;
    invoke-direct { v0, p0 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public static parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/gson/JsonSyntaxException;
    }
  .end annotation
  .registers 2
  .line 92
    new-instance v0, Ljava/io/StringReader;
    invoke-direct { v0, p0 }, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V
    invoke-static { v0 }, Lcom/google/gson/JsonParser;->parseReader(Ljava/io/Reader;)Lcom/google/gson/JsonElement;
    move-result-object p0
    return-object p0
.end method

.method public parse(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/gson/JsonIOException;,
      Lcom/google/gson/JsonSyntaxException;
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 180
    invoke-static { p1 }, Lcom/google/gson/JsonParser;->parseReader(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;
    move-result-object p1
    return-object p1
.end method

.method public parse(Ljava/io/Reader;)Lcom/google/gson/JsonElement;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/gson/JsonIOException;,
      Lcom/google/gson/JsonSyntaxException;
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 171
    invoke-static { p1 }, Lcom/google/gson/JsonParser;->parseReader(Ljava/io/Reader;)Lcom/google/gson/JsonElement;
    move-result-object p1
    return-object p1
.end method

.method public parse(Ljava/lang/String;)Lcom/google/gson/JsonElement;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/gson/JsonSyntaxException;
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 162
    invoke-static { p1 }, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;
    move-result-object p1
    return-object p1
.end method
