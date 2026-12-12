.class Lcom/google/gson/internal/bind/TypeAdapters$9;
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
    "Ljava/util/concurrent/atomic/AtomicBoolean;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 313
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
  .line 313
    invoke-virtual { p0, p1 }, Lcom/google/gson/internal/bind/TypeAdapters$9;->read(Lcom/google/gson/stream/JsonReader;)Ljava/util/concurrent/atomic/AtomicBoolean;
    move-result-object p1
    return-object p1
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/util/concurrent/atomic/AtomicBoolean;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 316
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextBoolean()Z
    move-result p1
    invoke-direct { v0, p1 }, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V
    return-object v0
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 313
    check-cast p2, Ljava/util/concurrent/atomic/AtomicBoolean;
    invoke-virtual { p0, p1, p2 }, Lcom/google/gson/internal/bind/TypeAdapters$9;->write(Lcom/google/gson/stream/JsonWriter;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    return-void
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/util/concurrent/atomic/AtomicBoolean;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 321
    invoke-virtual { p2 }, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z
    move-result p2
    invoke-virtual { p1, p2 }, Lcom/google/gson/stream/JsonWriter;->value(Z)Lcom/google/gson/stream/JsonWriter;
    return-void
.end method
