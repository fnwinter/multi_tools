.class final enum Lcom/google/gson/ToNumberPolicy$2;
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
  .line 51
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/gson/ToNumberPolicy;-><init>(Ljava/lang/String;ILcom/google/gson/ToNumberPolicy$1;)V
    return-void
.end method

.method public readNumber(Lcom/google/gson/stream/JsonReader;)Ljava/lang/Number;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 54
    new-instance v0, Lcom/google/gson/internal/LazilyParsedNumber;
    invoke-virtual { p1 }, Lcom/google/gson/stream/JsonReader;->nextString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Lcom/google/gson/internal/LazilyParsedNumber;-><init>(Ljava/lang/String;)V
    return-object v0
.end method
