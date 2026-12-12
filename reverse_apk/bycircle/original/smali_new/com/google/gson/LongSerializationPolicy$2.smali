.class final enum Lcom/google/gson/LongSerializationPolicy$2;
.super Lcom/google/gson/LongSerializationPolicy;
.source "LongSerializationPolicy.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/gson/LongSerializationPolicy;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16400
  name = null
.end annotation

.method constructor <init>(Ljava/lang/String;I)V
  .registers 4
    const/4 v0, 0
  .line 50
    invoke-direct { p0, p1, p2, v0 }, Lcom/google/gson/LongSerializationPolicy;-><init>(Ljava/lang/String;ILcom/google/gson/LongSerializationPolicy$1;)V
    return-void
.end method

.method public serialize(Ljava/lang/Long;)Lcom/google/gson/JsonElement;
  .registers 3
    if-nez p1, :L0
  .line 54
    sget-object p1, Lcom/google/gson/JsonNull;->INSTANCE:Lcom/google/gson/JsonNull;
    return-object p1
  :L0
  .line 56
    new-instance v0, Lcom/google/gson/JsonPrimitive;
    invoke-virtual { p1 }, Ljava/lang/Long;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v0, p1 }, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/String;)V
    return-object v0
.end method
