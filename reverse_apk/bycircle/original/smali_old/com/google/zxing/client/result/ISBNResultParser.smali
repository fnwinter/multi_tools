.class public final Lcom/google/zxing/client/result/ISBNResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "ISBNResultParser.java"

.method public constructor <init>()V
  .registers 1
  .line 27
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ISBNParsedResult;
  .registers 5
  .line 34
    invoke-virtual { p1 }, Lcom/google/zxing/Result;->getBarcodeFormat()Lcom/google/zxing/BarcodeFormat;
    move-result-object v0
  .line 35
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->EAN_13:Lcom/google/zxing/BarcodeFormat;
    const/4 v2, 0
    if-eq v0, v1, :L0
    return-object v2
  :L0
  .line 38
    invoke-static { p1 }, Lcom/google/zxing/client/result/ISBNResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object p1
  .line 39
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 13
    if-eq v0, v1, :L1
    return-object v2
  :L1
  .line 43
    const-string v0, "978"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L2
    const-string v0, "979"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L2
    return-object v2
  :L2
  .line 47
    new-instance v0, Lcom/google/zxing/client/result/ISBNParsedResult;
    invoke-direct { v0, p1 }, Lcom/google/zxing/client/result/ISBNParsedResult;-><init>(Ljava/lang/String;)V
    return-object v0
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 27
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/ISBNResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ISBNParsedResult;
    move-result-object p1
    return-object p1
.end method
