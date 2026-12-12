.class public final Lcom/google/zxing/client/result/ProductResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "ProductResultParser.java"

.method public constructor <init>()V
  .registers 1
  .line 28
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 28
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/ProductResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ProductParsedResult;
    move-result-object p1
    return-object p1
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ProductParsedResult;
  .registers 5
  .line 33
    invoke-virtual { p1 }, Lcom/google/zxing/Result;->getBarcodeFormat()Lcom/google/zxing/BarcodeFormat;
    move-result-object v0
  .line 34
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->UPC_A:Lcom/google/zxing/BarcodeFormat;
    const/4 v2, 0
    if-eq v0, v1, :L0
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->UPC_E:Lcom/google/zxing/BarcodeFormat;
    if-eq v0, v1, :L0
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->EAN_8:Lcom/google/zxing/BarcodeFormat;
    if-eq v0, v1, :L0
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->EAN_13:Lcom/google/zxing/BarcodeFormat;
    if-eq v0, v1, :L0
    return-object v2
  :L0
  .line 38
    invoke-static { p1 }, Lcom/google/zxing/client/result/ProductResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object p1
  .line 39
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v1
    invoke-static { p1, v1 }, Lcom/google/zxing/client/result/ProductResultParser;->isStringOfDigits(Ljava/lang/CharSequence;I)Z
    move-result v1
    if-nez v1, :L1
    return-object v2
  :L1
  .line 46
    sget-object v1, Lcom/google/zxing/BarcodeFormat;->UPC_E:Lcom/google/zxing/BarcodeFormat;
    if-ne v0, v1, :L2
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/16 v1, 8
    if-ne v0, v1, :L2
  .line 47
    invoke-static { p1 }, Lcom/google/zxing/oned/UPCEReader;->convertUPCEtoUPCA(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    goto :L3
  :L2
    move-object v0, p1
  :L3
  .line 52
    new-instance v1, Lcom/google/zxing/client/result/ProductParsedResult;
    invoke-direct { v1, p1, v0 }, Lcom/google/zxing/client/result/ProductParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-object v1
.end method
