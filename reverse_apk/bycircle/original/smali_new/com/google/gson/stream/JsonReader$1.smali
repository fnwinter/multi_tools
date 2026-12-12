.class Lcom/google/gson/stream/JsonReader$1;
.super Lcom/google/gson/internal/JsonReaderInternalAccess;
.source "JsonReader.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/stream/JsonReader;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.method constructor <init>()V
  .registers 1
  .line 1797
    invoke-direct { p0 }, Lcom/google/gson/internal/JsonReaderInternalAccess;-><init>()V
    return-void
.end method

.method public promoteNameToValue(Lcom/google/gson/stream/JsonReader;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 1800
    instance-of v0, p1, Lcom/google/gson/internal/bind/JsonTreeReader;
    if-eqz v0, :L0
  .line 1801
    check-cast p1, Lcom/google/gson/internal/bind/JsonTreeReader;
    invoke-virtual { p1 }, Lcom/google/gson/internal/bind/JsonTreeReader;->promoteNameToValue()V
    return-void
  :L0
  .line 1804
    iget v0, p1, Lcom/google/gson/stream/JsonReader;->peeked:I
    if-nez v0, :L1
  .line 1806
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->doPeek()I
    move-result v0
  :L1
    const/16 v1, 13
    if-ne v0, v1, :L2
    const/16 v0, 9
  .line 1809
    iput v0, p1, Lcom/google/gson/stream/JsonReader;->peeked:I
    return-void
  :L2
    const/16 v1, 12
    if-ne v0, v1, :L3
    const/16 v0, 8
  .line 1811
    iput v0, p1, Lcom/google/gson/stream/JsonReader;->peeked:I
    return-void
  :L3
    const/16 v1, 14
    if-ne v0, v1, :L4
    const/16 v0, 10
  .line 1813
    iput v0, p1, Lcom/google/gson/stream/JsonReader;->peeked:I
    return-void
  :L4
  .line 1815
    const-string v0, "a name"
    invoke-static { p1, v0 }, Lcom/google/gson/stream/JsonReader;->access$000(Lcom/google/gson/stream/JsonReader;Ljava/lang/String;)Ljava/lang/IllegalStateException;
    move-result-object p1
    throw p1
.end method
