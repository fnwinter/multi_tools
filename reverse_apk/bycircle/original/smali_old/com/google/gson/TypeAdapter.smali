.class public abstract Lcom/google/gson/TypeAdapter;
.super Ljava/lang/Object;
.source "TypeAdapter.java"

.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Ljava/lang/Object;"
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 123
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final fromJson(Ljava/io/Reader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/Reader;",
      ")TT;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 211
    new-instance v0, Lcom/google/gson/stream/JsonReader;
    invoke-direct { v0, p1 }, Lcom/google/gson/stream/JsonReader;-><init>(Ljava/io/Reader;)V
  .line 212
    invoke-virtual { p0, v0 }, Lcom/google/gson/TypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final fromJson(Ljava/lang/String;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")TT;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 230
    new-instance v0, Ljava/io/StringReader;
    invoke-direct { v0, p1 }, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0, v0 }, Lcom/google/gson/TypeAdapter;->fromJson(Ljava/io/Reader;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public final fromJsonTree(Lcom/google/gson/JsonElement;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/JsonElement;",
      ")TT;"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 243
    new-instance v0, Lcom/google/gson/internal/bind/JsonTreeReader;
    invoke-direct { v0, p1 }, Lcom/google/gson/internal/bind/JsonTreeReader;-><init>(Lcom/google/gson/JsonElement;)V
  .line 244
    invoke-virtual { p0, v0 }, Lcom/google/gson/TypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception p1
  .line 246
    new-instance v0, Lcom/google/gson/JsonIOException;
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public final nullSafe()Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/gson/TypeAdapter<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 292
    new-instance v0, Lcom/google/gson/TypeAdapter$1;
    invoke-direct { v0, p0 }, Lcom/google/gson/TypeAdapter$1;-><init>(Lcom/google/gson/TypeAdapter;)V
    return-object v0
.end method

.method public abstract read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/stream/JsonReader;",
      ")TT;"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
.end method

.method public final toJson(Ljava/lang/Object;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  .line 160
    new-instance v0, Ljava/io/StringWriter;
    invoke-direct { v0 }, Ljava/io/StringWriter;-><init>()V
  :L0
  .line 162
    invoke-virtual { p0, v0, p1 }, Lcom/google/gson/TypeAdapter;->toJson(Ljava/io/Writer;Ljava/lang/Object;)V
  :L1
  .line 166
    invoke-virtual { v0 }, Ljava/io/StringWriter;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L2
    move-exception p1
  .line 164
    new-instance v0, Lcom/google/gson/JsonIOException;
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public final toJson(Ljava/io/Writer;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/io/Writer;",
      "TT;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 143
    new-instance v0, Lcom/google/gson/stream/JsonWriter;
    invoke-direct { v0, p1 }, Lcom/google/gson/stream/JsonWriter;-><init>(Ljava/io/Writer;)V
  .line 144
    invoke-virtual { p0, v0, p2 }, Lcom/google/gson/TypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
    return-void
.end method

.method public final toJsonTree(Ljava/lang/Object;)Lcom/google/gson/JsonElement;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TT;)",
      "Lcom/google/gson/JsonElement;"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 180
    new-instance v0, Lcom/google/gson/internal/bind/JsonTreeWriter;
    invoke-direct { v0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;-><init>()V
  .line 181
    invoke-virtual { p0, v0, p1 }, Lcom/google/gson/TypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .line 182
    invoke-virtual { v0 }, Lcom/google/gson/internal/bind/JsonTreeWriter;->get()Lcom/google/gson/JsonElement;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception p1
  .line 184
    new-instance v0, Lcom/google/gson/JsonIOException;
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonIOException;-><init>(Ljava/lang/Throwable;)V
    throw v0
.end method

.method public abstract write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/stream/JsonWriter;",
      "TT;)V"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
.end method
