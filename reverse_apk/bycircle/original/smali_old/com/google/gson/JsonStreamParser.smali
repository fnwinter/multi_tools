.class public final Lcom/google/gson/JsonStreamParser;
.super Ljava/lang/Object;
.implements Ljava/util/Iterator;
.source "JsonStreamParser.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Object;",
    "Ljava/util/Iterator<",
    "Lcom/google/gson/JsonElement;",
    ">;"
  }
.end annotation

.field private final lock:Ljava/lang/Object;

.field private final parser:Lcom/google/gson/stream/JsonReader;

.method public constructor <init>(Ljava/io/Reader;)V
  .registers 3
  .line 67
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 68
    new-instance v0, Lcom/google/gson/stream/JsonReader;
    invoke-direct { v0, p1 }, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V
    iput-object v0, p0, Lcom/google/gson/JsonStreamParser;->parser:Lcom/google/gson/stream/JsonReader;
  .line 69
    sget-object p1, Lcom/google/gson/Strictness;->LENIENT:Lcom/google/gson/Strictness;
    invoke-virtual { v0, p1 }, Lcom/google/gson/stream/JsonReader;->setStrictness(Lcom/google/gson/Strictness;)V
  .line 70
    new-instance p1, Ljava/lang/Object;
    invoke-direct { p1 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/gson/JsonStreamParser;->lock:Ljava/lang/Object;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
  .registers 3
  .line 60
    new-instance v0, Ljava/io/StringReader;
    invoke-direct { v0, p1 }, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V
    invoke-direct { p0, v0 }, Lcom/google/gson/JsonStreamParser;-><init>(Ljava/io/Reader;)V
    return-void
.end method

.method public hasNext()Z
  .catch Lcom/google/gson/stream/MalformedJsonException; { :L0 .. :L1 } :L6
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L5
  .catchall { :L0 .. :L1 } :L4
  .catchall { :L3 .. :L8 } :L4
  .registers 4
  .line 106
    iget-object v0, p0, Lcom/google/gson/JsonStreamParser;->lock:Ljava/lang/Object;
    monitor-enter v0
  :L0
  .line 108
    iget-object v1, p0, Lcom/google/gson/JsonStreamParser;->parser:Lcom/google/gson/stream/JsonReader;
    invoke-virtual { v1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v1
    sget-object v2, Lcom/google/gson/stream/JsonToken;->END_DOCUMENT:Lcom/google/gson/stream/JsonToken;
  :L1
    if-eq v1, v2, :L2
    const/4 v1, 1
    goto :L3
  :L2
    const/4 v1, 0
  :L3
    monitor-exit v0
    return v1
  :L4
    move-exception v1
    goto :L7
  :L5
    move-exception v1
  .line 112
    new-instance v2, Lcom/google/gson/JsonIOException;
    invoke-direct { v2, v1 }, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/Throwable;)V
    throw v2
  :L6
    move-exception v1
  .line 110
    new-instance v2, Lcom/google/gson/JsonSyntaxException;
    invoke-direct { v2, v1 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/Throwable;)V
    throw v2
  :L7
  .line 114
    monitor-exit v0
  :L8
    throw v1
.end method

.method public next()Lcom/google/gson/JsonElement;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/gson/JsonParseException;
    }
  .end annotation
  .catch Ljava/lang/StackOverflowError; { :L0 .. :L1 } :L3
  .catch Ljava/lang/OutOfMemoryError; { :L0 .. :L1 } :L2
  .registers 4
  .line 84
    const-string v0, "Failed parsing JSON source to Json"
    invoke-virtual { p0 }, Lcom/google/gson/JsonStreamParser;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
  :L0
  .line 89
    iget-object v1, p0, Lcom/google/gson/JsonStreamParser;->parser:Lcom/google/gson/stream/JsonReader;
    invoke-static { v1 }, Lcom/google/gson/internal/Streams;->parse(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;
    move-result-object v0
  :L1
    return-object v0
  :L2
    move-exception v1
  .line 93
    new-instance v2, Lcom/google/gson/JsonParseException;
    invoke-direct { v2, v0, v1 }, Lcom/google/gson/JsonParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v2
  :L3
    move-exception v1
  .line 91
    new-instance v2, Lcom/google/gson/JsonParseException;
    invoke-direct { v2, v0, v1 }, Lcom/google/gson/JsonParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v2
  :L4
  .line 85
    new-instance v0, Ljava/util/NoSuchElementException;
    invoke-direct { v0 }, Ljava/util/NoSuchElementException;-><init>()V
    throw v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
  .registers 2
  .line 51
    invoke-virtual { p0 }, Lcom/google/gson/JsonStreamParser;->next()Lcom/google/gson/JsonElement;
    move-result-object v0
    return-object v0
.end method

.method public remove()V
  .registers 2
  .line 125
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-direct { v0 }, Ljava/lang/UnsupportedOperationException;-><init>()V
    throw v0
.end method
