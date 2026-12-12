.class public final Lcom/google/zxing/client/result/BookmarkDoCoMoResultParser;
.super Lcom/google/zxing/client/result/AbstractDoCoMoResultParser;
.source "BookmarkDoCoMoResultParser.java"

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Lcom/google/zxing/client/result/AbstractDoCoMoResultParser;-><init>()V
    return-void
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/BookmarkDoCoMoResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/URIParsedResult;
    move-result-object p1
    return-object p1
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/URIParsedResult;
  .registers 5
  .line 28
    invoke-virtual { p1 }, Lcom/google/zxing/Result;->getText()Ljava/lang/String;
    move-result-object p1
  .line 29
    const-string v0, "MEBKM:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 32
    const-string v0, "TITLE:"
    const/4 v2, 1
    invoke-static { v0, p1, v2 }, Lcom/google/zxing/client/result/BookmarkDoCoMoResultParser;->matchSingleDoCoMoPrefixedField(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    move-result-object v0
  .line 33
    const-string v2, "URL:"
    invoke-static { v2, p1 }, Lcom/google/zxing/client/result/BookmarkDoCoMoResultParser;->matchDoCoMoPrefixedField(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    move-result-object p1
    if-nez p1, :L1
    return-object v1
  :L1
    const/4 v2, 0
  .line 37
    aget-object p1, p1, v2
  .line 38
    invoke-static { p1 }, Lcom/google/zxing/client/result/URIResultParser;->isBasicallyValidURI(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L2
    new-instance v1, Lcom/google/zxing/client/result/URIParsedResult;
    invoke-direct { v1, p1, v0 }, Lcom/google/zxing/client/result/URIParsedResult;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  :L2
    return-object v1
.end method
