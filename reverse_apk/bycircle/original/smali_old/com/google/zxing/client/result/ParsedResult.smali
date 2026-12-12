.class public abstract Lcom/google/zxing/client/result/ParsedResult;
.super Ljava/lang/Object;
.source "ParsedResult.java"

.field private final type:Lcom/google/zxing/client/result/ParsedResultType;

.method protected constructor <init>(Lcom/google/zxing/client/result/ParsedResultType;)V
  .registers 2
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    iput-object p1, p0, Lcom/google/zxing/client/result/ParsedResult;->type:Lcom/google/zxing/client/result/ParsedResultType;
    return-void
.end method

.method public static maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .registers 3
    if-eqz p0, :L1
  .line 50
    invoke-virtual { p0 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-nez v0, :L1
  .line 52
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->length()I
    move-result v0
    if-lez v0, :L0
    const/16 v0, 10
  .line 53
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  :L0
  .line 55
    invoke-virtual { p1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
    return-void
.end method

.method public static maybeAppend([Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .registers 5
    if-eqz p0, :L1
  .line 61
    array-length v0, p0
    const/4 v1, 0
  :L0
    if-ge v1, v0, :L1
    aget-object v2, p0, v1
  .line 62
    invoke-static { v2, p1 }, Lcom/google/zxing/client/result/ParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
    return-void
.end method

.method public abstract getDisplayResult()Ljava/lang/String;
.end method

.method public final getType()Lcom/google/zxing/client/result/ParsedResultType;
  .registers 2
  .line 39
    iget-object v0, p0, Lcom/google/zxing/client/result/ParsedResult;->type:Lcom/google/zxing/client/result/ParsedResultType;
    return-object v0
.end method

.method public final toString()Ljava/lang/String;
  .registers 2
  .line 46
    invoke-virtual { p0 }, Lcom/google/zxing/client/result/ParsedResult;->getDisplayResult()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
