.class Lcom/google/gson/internal/bind/TypeAdapters$10;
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
    "Ljava/util/concurrent/atomic/AtomicIntegerArray;",
    ">;"
  }
.end annotation

.method constructor <init>()V
  .registers 1
  .line 328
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
  .line 328
    invoke-virtual { p0, p1 }, Lcom/google/gson/internal/bind/TypeAdapters$10;->read(Lcom/google/gson/stream/JsonReader;)Ljava/util/concurrent/atomic/AtomicIntegerArray;
    move-result-object p1
    return-object p1
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/util/concurrent/atomic/AtomicIntegerArray;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/lang/NumberFormatException; { :L1 .. :L2 } :L3
  .registers 6
  .line 331
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 332
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->beginArray()V
  :L0
  .line 333
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->hasNext()Z
    move-result v1
    if-eqz v1, :L4
  :L1
  .line 335
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextInt()I
    move-result v1
  .line 336
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    goto :L0
  :L3
    move-exception p1
  .line 338
    new-instance v0, Lcom/google/gson/JsonSyntaxException;
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/Throwable;)V
    throw v0
  :L4
  .line 341
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->endArray()V
  .line 342
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result p1
  .line 343
    new-instance v1, Ljava/util/concurrent/atomic/AtomicIntegerArray;
    invoke-direct { v1, p1 }, Ljava/util/concurrent/atomic/AtomicIntegerArray;-><init>(I)V
    const/4 v2, 0
  :L5
    if-ge v2, p1, :L6
  .line 345
    invoke-interface { v0, v2 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    invoke-virtual { v1, v2, v3 }, Ljava/util/concurrent/atomic/AtomicIntegerArray;->set(II)V
    add-int/lit8 v2, v2, 1
    goto :L5
  :L6
    return-object v1
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 328
    check-cast p2, Ljava/util/concurrent/atomic/AtomicIntegerArray;
    invoke-virtual { p0, p1, p2 }, Lcom/google/gson/internal/bind/TypeAdapters$10;->write(Lcom/google/gson/stream/JsonWriter;Ljava/util/concurrent/atomic/AtomicIntegerArray;)V
    return-void
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/util/concurrent/atomic/AtomicIntegerArray;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
  .line 352
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->beginArray()Lcom/google/gson/stream/JsonWriter;
  .line 353
    invoke-virtual { p2 }, Ljava/util/concurrent/atomic/AtomicIntegerArray;->length()I
    move-result v0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
  .line 354
    invoke-virtual { p2, v1 }, Ljava/util/concurrent/atomic/AtomicIntegerArray;->get(I)I
    move-result v2
    int-to-long v2, v2
    invoke-virtual { p1, v2, v3 }, Lcom/google/gson/stream/JsonWriter;->value(J)Lcom/google/gson/stream/JsonWriter;
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 356
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->endArray()Lcom/google/gson/stream/JsonWriter;
    return-void
.end method
