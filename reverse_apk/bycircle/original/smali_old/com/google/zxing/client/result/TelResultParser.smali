.class public final Lcom/google/zxing/client/result/TelResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "TelResultParser.java"

.method public constructor <init>()V
  .registers 1
  .line 26
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 26
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/TelResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/TelParsedResult;
    move-result-object p1
    return-object p1
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/TelParsedResult;
  .registers 6
  .line 30
    invoke-static { p1 }, Lcom/google/zxing/client/result/TelResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object p1
  .line 31
    const-string v0, "tel:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    const/4 v2, 0
    const-string v3, "TEL:"
    if-nez v1, :L0
    invoke-virtual { p1, v3 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L0
    return-object v2
  :L0
  .line 35
    invoke-virtual { p1, v3 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    const/4 v3, 4
    if-eqz v1, :L1
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    goto :L2
  :L1
    move-object v0, p1
  :L2
    const/16 v1, 63
  .line 37
    invoke-virtual { p1, v1, v3 }, Ljava/lang/String;->indexOf(II)I
    move-result v1
    if-gez v1, :L3
  .line 38
    invoke-virtual { p1, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    goto :L4
  :L3
    invoke-virtual { p1, v3, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
  :L4
  .line 39
    new-instance v1, Lcom/google/zxing/client/result/TelParsedResult;
    invoke-direct { v1, p1, v0, v2 }, Lcom/google/zxing/client/result/TelParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    return-object v1
.end method
