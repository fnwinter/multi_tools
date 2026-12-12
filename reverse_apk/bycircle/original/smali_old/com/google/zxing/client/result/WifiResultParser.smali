.class public final Lcom/google/zxing/client/result/WifiResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "WifiResultParser.java"

.method public constructor <init>()V
  .registers 1
  .line 39
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 21
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/WifiResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/WifiParsedResult;
    move-result-object p1
    return-object p1
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/WifiParsedResult;
  .registers 15
  .line 43
    invoke-static { p1 }, Lcom/google/zxing/client/result/WifiResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object p1
  .line 44
    const-string v0, "WIFI:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    const/4 v2, 0
    if-nez v1, :L0
    return-object v2
  :L0
  .line 47
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    invoke-virtual { p1, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
  .line 48
    const-string v0, "S:"
    const/16 v1, 59
    const/4 v3, 0
    invoke-static { v0, p1, v1, v3 }, Lcom/google/zxing/client/result/WifiResultParser;->matchSinglePrefixedField(Ljava/lang/String;Ljava/lang/String;CZ)Ljava/lang/String;
    move-result-object v6
    if-eqz v6, :L8
  .line 49
    invoke-virtual { v6 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L1
    goto :L8
  :L1
  .line 52
    const-string v0, "P:"
    invoke-static { v0, p1, v1, v3 }, Lcom/google/zxing/client/result/WifiResultParser;->matchSinglePrefixedField(Ljava/lang/String;Ljava/lang/String;CZ)Ljava/lang/String;
    move-result-object v7
  .line 53
    const-string v0, "T:"
    invoke-static { v0, p1, v1, v3 }, Lcom/google/zxing/client/result/WifiResultParser;->matchSinglePrefixedField(Ljava/lang/String;Ljava/lang/String;CZ)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L2
  .line 55
    const-string v0, "nopass"
  :L2
    move-object v5, v0
  .line 62
    const-string v0, "PH2:"
    invoke-static { v0, p1, v1, v3 }, Lcom/google/zxing/client/result/WifiResultParser;->matchSinglePrefixedField(Ljava/lang/String;Ljava/lang/String;CZ)Ljava/lang/String;
    move-result-object v0
  .line 63
    const-string v2, "H:"
    invoke-static { v2, p1, v1, v3 }, Lcom/google/zxing/client/result/WifiResultParser;->matchSinglePrefixedField(Ljava/lang/String;Ljava/lang/String;CZ)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L5
    if-nez v0, :L4
  .line 66
    const-string v4, "true"
    invoke-virtual { v4, v2 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :L4
    const-string v4, "false"
    invoke-virtual { v4, v2 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L3
    goto :L4
  :L3
    move-object v12, v2
    goto :L6
  :L4
  .line 67
    invoke-static { v2 }, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z
    move-result v2
    move-object v12, v0
    move v8, v2
    goto :L7
  :L5
    move-object v12, v0
  :L6
    move v8, v3
  :L7
  .line 73
    const-string v0, "I:"
    invoke-static { v0, p1, v1, v3 }, Lcom/google/zxing/client/result/WifiResultParser;->matchSinglePrefixedField(Ljava/lang/String;Ljava/lang/String;CZ)Ljava/lang/String;
    move-result-object v9
  .line 74
    const-string v0, "A:"
    invoke-static { v0, p1, v1, v3 }, Lcom/google/zxing/client/result/WifiResultParser;->matchSinglePrefixedField(Ljava/lang/String;Ljava/lang/String;CZ)Ljava/lang/String;
    move-result-object v10
  .line 75
    const-string v0, "E:"
    invoke-static { v0, p1, v1, v3 }, Lcom/google/zxing/client/result/WifiResultParser;->matchSinglePrefixedField(Ljava/lang/String;Ljava/lang/String;CZ)Ljava/lang/String;
    move-result-object v11
  .line 77
    new-instance p1, Lcom/google/zxing/client/result/WifiParsedResult;
    move-object v4, p1
    invoke-direct/range { v4 .. v12 }, Lcom/google/zxing/client/result/WifiParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    return-object p1
  :L8
    return-object v2
.end method
