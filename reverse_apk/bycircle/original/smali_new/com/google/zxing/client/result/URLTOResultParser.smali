.class public final Lcom/google/zxing/client/result/URLTOResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "URLTOResultParser.java"

.method public constructor <init>()V
  .registers 1
  .line 28
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 28
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/URLTOResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/URIParsedResult;
    move-result-object p1
    return-object p1
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/URIParsedResult;
  .registers 5
  .line 32
    invoke-static { p1 }, Lcom/google/zxing/client/result/URLTOResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object p1
  .line 33
    const-string/jumbo v0, "urlto:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    const-string v0, "URLTO:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L0
    return-object v1
  :L0
    const/16 v0, 58
    const/4 v2, 6
  .line 36
    invoke-virtual { p1, v0, v2 }, Ljava/lang/String;->indexOf(II)I
    move-result v0
    if-gez v0, :L1
    return-object v1
  :L1
    if-gt v0, v2, :L2
    goto :L3
  :L2
  .line 40
    invoke-virtual { p1, v2, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
  :L3
    add-int/lit8 v0, v0, 1
  .line 41
    invoke-virtual { p1, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
  .line 42
    new-instance v0, Lcom/google/zxing/client/result/URIParsedResult;
    invoke-direct { v0, p1, v1 }, Lcom/google/zxing/client/result/URIParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
.end method
