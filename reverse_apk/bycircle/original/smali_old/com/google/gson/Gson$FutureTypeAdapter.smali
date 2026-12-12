.class Lcom/google/gson/Gson$FutureTypeAdapter;
.super Lcom/google/gson/internal/bind/SerializationDelegatingTypeAdapter;
.source "Gson.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/Gson;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 8
  name = "FutureTypeAdapter"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T:",
    "Ljava/lang/Object;",
    ">",
    "Lcom/google/gson/internal/bind/SerializationDelegatingTypeAdapter<",
    "TT;>;"
  }
.end annotation

.field private delegate:Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/google/gson/TypeAdapter<",
      "TT;>;"
    }
  .end annotation
.end field

.method constructor <init>()V
  .registers 2
  .line 1486
    invoke-direct { p0 }, Lcom/google/gson/internal/bind/SerializationDelegatingTypeAdapter;-><init>()V
    const/4 v0, 0
  .line 1487
    iput-object v0, p0, Lcom/google/gson/Gson$FutureTypeAdapter;->delegate:Lcom/google/gson/TypeAdapter;
    return-void
.end method

.method private delegate()Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/gson/TypeAdapter<",
      "TT;>;"
    }
  .end annotation
  .registers 3
  .line 1497
    iget-object v0, p0, Lcom/google/gson/Gson$FutureTypeAdapter;->delegate:Lcom/google/gson/TypeAdapter;
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 1502
    new-instance v0, Ljava/lang/IllegalStateException;
    const-string v1, "Adapter for type with cyclic dependency has been used before dependency has been resolved"
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public getSerializationDelegate()Lcom/google/gson/TypeAdapter;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/google/gson/TypeAdapter<",
      "TT;>;"
    }
  .end annotation
  .registers 2
  .line 1511
    invoke-direct { p0 }, Lcom/google/gson/Gson$FutureTypeAdapter;->delegate()Lcom/google/gson/TypeAdapter;
    move-result-object v0
    return-object v0
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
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
  .registers 3
  .line 1516
    invoke-direct { p0 }, Lcom/google/gson/Gson$FutureTypeAdapter;->delegate()Lcom/google/gson/TypeAdapter;
    move-result-object v0
    invoke-virtual { v0, p1 }, Lcom/google/gson/TypeAdapter;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
    move-result-object p1
    return-object p1
.end method

.method public setDelegate(Lcom/google/gson/TypeAdapter;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/google/gson/TypeAdapter<",
      "TT;>;)V"
    }
  .end annotation
  .registers 3
  .line 1490
    iget-object v0, p0, Lcom/google/gson/Gson$FutureTypeAdapter;->delegate:Lcom/google/gson/TypeAdapter;
    if-nez v0, :L0
  .line 1493
    iput-object p1, p0, Lcom/google/gson/Gson$FutureTypeAdapter;->delegate:Lcom/google/gson/TypeAdapter;
    return-void
  :L0
  .line 1491
    new-instance p1, Ljava/lang/AssertionError;
    const-string v0, "Delegate is already set"
    invoke-direct { p1, v0 }, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V
    throw p1
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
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
  .registers 4
  .line 1521
    invoke-direct { p0 }, Lcom/google/gson/Gson$FutureTypeAdapter;->delegate()Lcom/google/gson/TypeAdapter;
    move-result-object v0
    invoke-virtual { v0, p1, p2 }, Lcom/google/gson/TypeAdapter;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
    return-void
.end method
