.class public final Lcom/google/zxing/client/result/SMTPResultParser;
.super Lcom/google/zxing/client/result/ResultParser;
.source "SMTPResultParser.java"

.method public constructor <init>()V
  .registers 1
  .line 27
    invoke-direct { p0 }, Lcom/google/zxing/client/result/ResultParser;-><init>()V
    return-void
.end method

.method public parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/EmailAddressParsedResult;
  .registers 12
  .line 31
    invoke-static { p1 }, Lcom/google/zxing/client/result/SMTPResultParser;->getMassagedText(Lcom/google/zxing/Result;)Ljava/lang/String;
    move-result-object p1
  .line 32
    const-string v0, "smtp:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    const/4 v1, 0
    if-nez v0, :L0
    const-string v0, "SMTP:"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L0
    return-object v1
  :L0
    const/4 v0, 5
  .line 35
    invoke-virtual { p1, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
    const/16 v0, 58
  .line 38
    invoke-virtual { p1, v0 }, Ljava/lang/String;->indexOf(I)I
    move-result v2
    const/4 v3, 0
    if-ltz v2, :L2
    add-int/lit8 v4, v2, 1
  .line 40
    invoke-virtual { p1, v4 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v4
  .line 41
    invoke-virtual { p1, v3, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
  .line 42
    invoke-virtual { v4, v0 }, Ljava/lang/String;->indexOf(I)I
    move-result v0
    if-ltz v0, :L1
    add-int/lit8 v1, v0, 1
  .line 44
    invoke-virtual { v4, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
  .line 45
    invoke-virtual { v4, v3, v0 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    move-object v8, v0
    move-object v9, v1
    goto :L3
  :L1
    move-object v9, v1
    move-object v8, v4
    goto :L3
  :L2
    move-object v8, v1
    move-object v9, v8
  :L3
  .line 48
    new-instance v0, Lcom/google/zxing/client/result/EmailAddressParsedResult;
    const/4 v1, 1
    new-array v5, v1, [Ljava/lang/String;
    aput-object p1, v5, v3
    const/4 v6, 0
    const/4 v7, 0
    move-object v4, v0
    invoke-direct/range { v4 .. v9 }, Lcom/google/zxing/client/result/EmailAddressParsedResult;-><init>([Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    return-object v0
.end method

.method public bridge synthetic parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/ParsedResult;
  .registers 2
  .line 27
    invoke-virtual { p0, p1 }, Lcom/google/zxing/client/result/SMTPResultParser;->parse(Lcom/google/zxing/Result;)Lcom/google/zxing/client/result/EmailAddressParsedResult;
    move-result-object p1
    return-object p1
.end method
