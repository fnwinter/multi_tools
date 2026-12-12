.class public final Lcom/google/zxing/client/result/URIParsedResult;
.super Lcom/google/zxing/client/result/ParsedResult;
.source "URIParsedResult.java"

.field private final title:Ljava/lang/String;

.field private final uri:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 30
    sget-object v0, Lcom/google/zxing/client/result/ParsedResultType;->URI:Lcom/google/zxing/client/result/ParsedResultType;
    invoke-direct { p0, v0 }, Lcom/google/zxing/client/result/ParsedResult;-><init>(Lcom/google/zxing/client/result/ParsedResultType;)V
  .line 31
    invoke-static { p1 }, Lcom/google/zxing/client/result/URIParsedResult;->massageURI(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/google/zxing/client/result/URIParsedResult;->uri:Ljava/lang/String;
  .line 32
    iput-object p2, p0, Lcom/google/zxing/client/result/URIParsedResult;->title:Ljava/lang/String;
    return-void
.end method

.method private static isColonFollowedByPortNumber(Ljava/lang/String;I)Z
  .registers 3
    add-int/lit8 p1, p1, 1
    const/16 v0, 47
  .line 78
    invoke-virtual { p0, v0, p1 }, Ljava/lang/String;->indexOf(II)I
    move-result v0
    if-gez v0, :L0
  .line 80
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
  :L0
    sub-int/2addr v0, p1
  .line 82
    invoke-static { p0, p1, v0 }, Lcom/google/zxing/client/result/ResultParser;->isSubstringOfDigits(Ljava/lang/CharSequence;II)Z
    move-result p0
    return p0
.end method

.method private static massageURI(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 66
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p0
    const/16 v0, 58
  .line 67
    invoke-virtual { p0, v0 }, Ljava/lang/String;->indexOf(I)I
    move-result v0
    if-ltz v0, :L1
  .line 68
    invoke-static { p0, v0 }, Lcom/google/zxing/client/result/URIParsedResult;->isColonFollowedByPortNumber(Ljava/lang/String;I)Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    return-object p0
  :L1
  .line 71
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "http://"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public getDisplayResult()Ljava/lang/String;
  .registers 3
  .line 55
    new-instance v0, Ljava/lang/StringBuilder;
    const/16 v1, 30
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(I)V
  .line 56
    iget-object v1, p0, Lcom/google/zxing/client/result/URIParsedResult;->title:Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/URIParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 57
    iget-object v1, p0, Lcom/google/zxing/client/result/URIParsedResult;->uri:Ljava/lang/String;
    invoke-static { v1, v0 }, Lcom/google/zxing/client/result/URIParsedResult;->maybeAppend(Ljava/lang/String;Ljava/lang/StringBuilder;)V
  .line 58
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
  .registers 2
  .line 40
    iget-object v0, p0, Lcom/google/zxing/client/result/URIParsedResult;->title:Ljava/lang/String;
    return-object v0
.end method

.method public getURI()Ljava/lang/String;
  .registers 2
  .line 36
    iget-object v0, p0, Lcom/google/zxing/client/result/URIParsedResult;->uri:Ljava/lang/String;
    return-object v0
.end method

.method public isPossiblyMaliciousURI()Z
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 2
  .line 50
    iget-object v0, p0, Lcom/google/zxing/client/result/URIParsedResult;->uri:Ljava/lang/String;
    invoke-static { v0 }, Lcom/google/zxing/client/result/URIResultParser;->isPossiblyMaliciousURI(Ljava/lang/String;)Z
    move-result v0
    return v0
.end method
