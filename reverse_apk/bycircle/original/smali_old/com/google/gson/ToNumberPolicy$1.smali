.class final enum Lcom/google/gson/ToNumberPolicy$1;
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
  .line 40
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/gson/ToNumberPolicy;-><init>(Ljava/lang/String;ILcom/google/gson/ToNumberPolicy$1;)V
    return-void
.end method

.method public readNumber(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Double;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 43
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextDouble()D
    move-result-wide v0
    invoke-static { v0, v1 }, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;
    move-result-object p1
    return-object p1
.end method

.method public bridge synthetic readNumber(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Number;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 40
    invoke-virtual { p0, p1 }, Lcom/google/gson/ToNumberPolicy$1;->readNumber(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Double;
    move-result-object p1
    return-object p1
.end method
