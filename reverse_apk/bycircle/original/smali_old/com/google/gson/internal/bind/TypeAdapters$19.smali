.class Lcom/google/gson/internal/bind/TypeAdapters$19;
.super Lcom/google/gson/TypeAdapter;
.source "TypeAdapters.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/internal/bind/TypeAdapters;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/gson/TypeAdapter<",
    "Ljava/lang/StringBuilder;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 549
    invoke-direct { p0 }, Lcom/google/gson/TypeAdapter;-><init>()V
    return-void
.end method

.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 549
    invoke-virtual { p0, p1 }, Lcom/google/gson/internal/bind/TypeAdapters$19;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/StringBuilder;
    move-result-object p1
    return-object p1
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/StringBuilder;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 552
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L0
  .line 553
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextNull()V
    const/4 p1, 0
    return-object p1
  :L0
  .line 556
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    return-object v0
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 549
    check-cast p2, Ljava/lang/StringBuilder;
    invoke-virtual { p0, p1, p2 }, Lcom/google/gson/internal/bind/TypeAdapters$19;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/StringBuilder;)V
    return-void
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/StringBuilder;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
    if-nez p2, :L0
    const/4 p2, 0
    goto :L1
  :L0
  .line 561
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
  :L1
    invoke-virtual { p1, p2 }, Lcom/google/gson/stream/JsonWriter;->value(Ljava/lang/String;)Lcom/google/gson/stream/JsonWriter;
    return-void
.end method
