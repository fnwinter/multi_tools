.class public final Lcom/google/zxing/client/result/SMSMMSResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "SMSMMSResultParser.java"

.method public constructor <init>()V
  .registers 1
  .line 41
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method private static addNumberVia(Ljava/util/Collection;Ljava/util/Collection;Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Collection<",
      "Ljava/lang/String;",
      ">;",
      "Ljava/util/Collection<",
      "Ljava/lang/String;",
      ">;",
      "Ljava/lang/String;",
      ")V"
    }
  .end annotation
  .registers 6
    const/16 v0, 59
  .line 92
    invoke-virtual { p2, v0 }, Ljava/lang/String;->indexOf(I)I
    move-result v0
    const/4 v1, 0
    if-gez v0, :L0
  .line 94
    invoke-interface { p0, p2 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
  .line 95
    invoke-interface { p1, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    return-void
  :L0
    const/4 v2, 0
  .line 97
    invoke-virtual { p2, v2, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-interface { p0, v2 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    add-int/lit8 v0, v0, 1
  .line 98
    invoke-virtual { p2, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p0
  .line 100
    const-string/jumbo p2, "via="
    invoke-virtual { p0, p2 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result p2
    if-eqz p2, :L1
    const/4 p2, 4
  .line 101
    invoke-virtual { p0, p2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
  :L1
  .line 105
    invoke-interface { p1, v1 }, Ljava/util/Collection;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 41
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/SMSMMSResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/SMSParsedResult;
    move-result-object p1
    return-object p1
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/SMSParsedResult;
  .registers 9
  .line 45
    invoke-static { p1 }, Lcom/google/zxing/client/result/SMSMMSResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object p1
  .line 46
    const-string v0, "sms:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    const-string v0, "SMS:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "mms:"
  .line 47
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "MMS:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 52
    invoke-static { p1 }, Lcom/google/zxing/client/result/SMSMMSResultParser;->parseNameValuePairs(Ljava/lang/String;)Ljava/util/Map;
    move-result-object v0
    const/4 v2, 1
    if-eqz v0, :L1
  .line 56
    invoke-interface { v0 }, Ljava/util/Map;->isEmpty()Z
    move-result v3
    if-nez v3, :L1
  .line 57
    const-string v1, "subject"
    invoke-interface { v0, v1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
  .line 58
    const-string v3, "body"
    invoke-interface { v0, v3 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    move-object v3, v0
    move v0, v2
    goto :L2
  :L1
    const/4 v0, 0
    move-object v3, v1
  :L2
    const/16 v4, 63
    const/4 v5, 4
  .line 63
    invoke-virtual { p1, v4, v5 }, Ljava/lang/String;->indexOf(II)I
    move-result v4
    if-ltz v4, :L4
    if-nez v0, :L3
    goto :L4
  :L3
  .line 69
    invoke-virtual { p1, v5, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    goto :L5
  :L4
  .line 67
    invoke-virtual { p1, v5 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
  :L5
  .line 74
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0, v2 }, Ljava/util/ArrayList;-><init>(I)V
  .line 75
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct { v4, v2 }, Ljava/util/ArrayList;-><init>(I)V
    const/4 v2, -1
  :L6
    add-int/lit8 v5, v2, 1
    const/16 v6, 44
  .line 76
    invoke-virtual { p1, v6, v5 }, Ljava/lang/String;->indexOf(II)I
    move-result v6
    if-le v6, v2, :L7
  .line 77
    invoke-virtual { p1, v5, v6 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
  .line 78
    invoke-static { v0, v4, v2 }, Lcom/google/zxing/client/result/SMSMMSResultParser;->addNumberVia(Ljava/util/Collection;Ljava/util/Collection;Ljava/lang/String;)V
    move v2, v6
    goto :L6
  :L7
  .line 81
    invoke-virtual { p1, v5 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, v4, p1 }, Lcom/google/zxing/client/result/SMSMMSResultParser;->addNumberVia(Ljava/util/Collection;Ljava/util/Collection;Ljava/lang/String;)V
  .line 83
    new-instance p1, Lcom/google/zxing/client/result/SMSParsedResult;
    sget-object v2, Lcom/google/zxing/client/result/SMSMMSResultParser;->EMPTY_STR_ARRAY:[Ljava/lang/String;
    invoke-interface { v0, v2 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Ljava/lang/String;
    sget-object v2, Lcom/google/zxing/client/result/SMSMMSResultParser;->EMPTY_STR_ARRAY:[Ljava/lang/String;
  .line 84
    invoke-interface { v4, v2 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v2
    check-cast v2, [Ljava/lang/String;
    invoke-direct { p1, v0, v2, v1, v3 }, Lcom/google/zxing/client/result/SMSParsedResult;-><init>([Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    return-object p1
.end method
