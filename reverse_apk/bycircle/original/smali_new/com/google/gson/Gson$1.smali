.class Lcom/google/gson/Gson$1;
.super Lcom/google/gson/TypeAdapter;
.source "Gson.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/google/gson/Gson;->doubleAdapter(Z)Lcom/google/gson/TypeAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Lcom/google/gson/TypeAdapter<",
    "Ljava/lang/Number;",
    ">;"
  }
.end annotation

.field final synthetic this$0:Lcom/google/gson/Gson;

.method constructor <init>(Lcom/google/gson/Gson;)V
  .registers 2
  .line 454
    iput-object p1, p0, Lcom/google/gson/Gson$1;->this$0:Lcom/google/gson/Gson;
    invoke-direct { p0 }, Lcom/google/gson/TypeAdapter;-><init>()V
    return-void
.end method

.method public read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Double;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 457
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->peek()Lcom/google/gson/stream/JsonToken;
    move-result-object v0
    sget-object v1, Lcom/google/gson/stream/JsonToken;->NULL:Lcom/google/gson/stream/JsonToken;
    if-ne v0, v1, :L0
  .line 458
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextNull()V
    const/4 p1, 0
    return-object p1
  :L0
  .line 461
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextDouble()D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Object;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 454
    invoke-virtual { p0, p1 }, Lcom/google/gson/Gson$1;->read(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Double;
    move-result-object p1
    return-object p1
.end method

.method public write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Number;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
    if-nez p2, :L0
  .line 467
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonWriter;->nullValue()Lcom/google/gson/stream/JsonWriter;
    return-void
  :L0
  .line 470
    invoke-virtual { p2 }, Ljava/lang/Number;->doubleValue()D
    move-result-wide v0
  .line 471
    invoke-static { v0, v1 }, Lcom/google/gson/Gson;->checkValidFloatingPoint(D)V
  .line 472
    invoke-virtual { p1, v0, v1 }, Lcom/google/gson/stream/JsonWriter;->value(D)Lcom/google/gson/stream/JsonWriter;
    return-void
.end method

.method public bridge synthetic write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Object;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 454
    check-cast p2, Ljava/lang/Number;
    invoke-virtual { p0, p1, p2 }, Lcom/google/gson/Gson$1;->write(Lcom/google/gson/stream/JsonWriter;Ljava/lang/Number;)V
    return-void
.end method
