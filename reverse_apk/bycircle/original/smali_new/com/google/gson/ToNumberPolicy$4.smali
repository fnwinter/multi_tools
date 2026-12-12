.class final enum Lcom/google/gson/ToNumberPolicy$4;
.super Lcom/google/gson/ToNumberPolicy;
.source "ToNumberPolicy.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/ToNumberPolicy;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16400
  name = null
.end annotation

.method constructor <init>(Ljava/lang/String;I)V
  .registers 4
    const/4 v0, 0
  .line 101
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/gson/ToNumberPolicy;-><init>(Ljava/lang/String;ILcom/google/gson/ToNumberPolicy$1;)V
    return-void
.end method

.method public bridge synthetic readNumber(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Number;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 101
    invoke-virtual { p0, p1 }, Lcom/google/gson/ToNumberPolicy$4;->readNumber(Lcom/google/gson/stream/JsonReader;)Ljava/math/BigDecimal;
    move-result-object p1
    return-object p1
.end method

.method public readNumber(Lcom/google/gson/stream/JsonReader;)Ljava/math/BigDecimal;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/lang/NumberFormatException; { :L0 .. :L1 } :L2
  .registers 7
  .line 104
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;
    move-result-object v0
  :L0
  .line 106
    invoke-static { v0 }, Lcom/google/gson/internal/NumberLimits;->parseBigDecimal(Ljava/lang/String;)Ljava/math/BigDecimal;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception v1
  .line 108
    new-instance v2, Lcom/google/gson/JsonParseException;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Cannot parse "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, "; at path "
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 109
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->getPreviousPath()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v2, p1, v1 }, Lcom/google/gson/JsonParseException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v2
.end method
