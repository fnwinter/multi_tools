.class public final Lcom/google/gson/internal/Streams;
.super Ljava/lang/Object;
.source "Streams.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/gson/internal/Streams$AppendableWriter;
  }
.end annotation

.method private constructor <init>()V
  .registers 2
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 37
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    invoke-direct { v0 }, Ljava/lang/UnsupportedOperationException;-><init>()V
    throw v0
.end method

.method public static parse(Lcom/google/gson/stream/JsonReader;)Lcom/google/gson/JsonElement;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lcom/google/gson/JsonParseException;
    }
  .end annotation
  .catch Ljava/io/EOFException; { :L0 .. :L1 } :L8
  .catch Lcom/google/gson/stream/MalformedJsonException; { :L0 .. :L1 } :L7
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L6
  .catch Ljava/lang/NumberFormatException; { :L0 .. :L1 } :L5
  .catch Ljava/io/EOFException; { :L2 .. :L3 } :L4
  .catch Lcom/google/gson/stream/MalformedJsonException; { :L2 .. :L3 } :L7
  .catch Ljava/io/IOException; { :L2 .. :L3 } :L6
  .catch Ljava/lang/NumberFormatException; { :L2 .. :L3 } :L5
  .registers 3
  :L0
  .line 44
    invoke-virtual { p0 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
  :L1
    const/4 v0, 0
  :L2
  .line 46
    sget-object v1, Lcom/google/gson/internal/bind/TypeAdapters;->JSON_ELEMENT:Lcom/google/gson/TypeAdapter;
    invoke-virtual { v1, p0 }, Lcom/google/gson/TypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Lcom/google/gson/JsonElement;
  :L3
    return-object p0
  :L4
    move-exception p0
    goto :L9
  :L5
    move-exception p0
  .line 62
    new-instance v0, Lcom/google/gson/JsonSyntaxException;
    invoke-direct { v0, p0 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/Throwable;)V
    throw v0
  :L6
    move-exception p0
  .line 60
    new-instance v0, Lcom/google/gson/JsonIOException;
    invoke-direct { v0, p0 }, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/Throwable;)V
    throw v0
  :L7
    move-exception p0
  .line 58
    new-instance v0, Lcom/google/gson/JsonSyntaxException;
    invoke-direct { v0, p0 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/Throwable;)V
    throw v0
  :L8
    move-exception p0
    const/4 v0, 1
  :L9
    if-eqz v0, :L10
  .line 53
    sget-object p0, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;
    return-object p0
  :L10
  .line 56
    new-instance v0, Lcom/google/gson/JsonSyntaxException;
    invoke-direct { v0, p0 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public static write(Lcom/google/gson/JsonElement;Lcom/google/gson/stream/JsonWriter;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 68
    sget-object v0, Lcom/google/gson/internal/bind/TypeAdapters;->JSON_ELEMENT:Lcom/google/gson/TypeAdapter;
    invoke-virtual { v0, p1, p0 }, Lcom/google/gson/TypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
    return-void
.end method

.method public static writerForAppendable(Ljava/lang/Appendable;)Ljava/io/Writer;
  .registers 2
  .line 72
    instance-of v0, p0, Ljava/io/Writer;
    if-eqz v0, :L0
    check-cast p0, Ljava/io/Writer;
    goto :L1
  :L0
    new-instance v0, Lcom/google/gson/internal/Streams$AppendableWriter;
    invoke-direct { v0, p0 }, Lcom/google/gson/internal/Streams$AppendableWriter;-><init>(Ljava/lang/Appendable;)V
    move-object p0, v0
  :L1
    return-object p0
.end method
