.class public Lcom/baidubce/http/BceHttpResponse;
.super Ljava/lang/Object;
.source "BceHttpResponse.java"

.field private content:Ljava/io/InputStream;

.field private httpResponse:Lokhttp3/Response;

.method public constructor <init>(Lokhttp3/Response;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 37
    iput-object p1, p0, Lcom/baidubce/http/BceHttpResponse;->httpResponse:Lokhttp3/Response;
  :L0
  .line 40
    invoke-virtual { p1 }, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;
    move-result-object p1
    invoke-virtual { p1 }, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/http/BceHttpResponse;->content:Ljava/io/InputStream;
  :L1
    goto :L3
  :L2
    const/4 p1, 0
  .line 43
    iput-object p1, p0, Lcom/baidubce/http/BceHttpResponse;->content:Ljava/io/InputStream;
  :L3
    return-void
.end method

.method public getContent()Ljava/io/InputStream;
  .registers 2
  .line 79
    iget-object v0, p0, Lcom/baidubce/http/BceHttpResponse;->content:Ljava/io/InputStream;
    return-object v0
.end method

.method public getHeader(Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 49
    iget-object v0, p0, Lcom/baidubce/http/BceHttpResponse;->httpResponse:Lokhttp3/Response;
    const/4 v1, 0
    invoke-virtual { v0, p1, v1 }, Lokhttp3/Response;->header(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getHeaderAsLong(Ljava/lang/String;)J
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 8
  .line 53
    invoke-virtual { p0, p1 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const-wide/16 v1, -1
    if-nez v0, :L0
    return-wide v1
  :L0
  .line 58
    invoke-static { v0 }, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/Long;->longValue()J
    move-result-wide v0
  :L1
    return-wide v0
  :L2
    move-exception v3
  .line 60
    new-instance v4, Ljava/lang/StringBuilder;
    const-string v5, "Invalid "
    invoke-direct { v4, v5 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v4, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v4, ":"
    invoke-virtual { p1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
    return-wide v1
.end method

.method public getHeaderAsRfc822Date(Ljava/lang/String;)Ljava/util/Date;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 7
  .line 66
    invoke-virtual { p0, p1 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 0
    if-nez v0, :L0
    return-object v1
  :L0
  .line 71
    invoke-static { v0 }, Lcom/baidubce/util/DateUtils;->parseRfc822Date(Ljava/lang/String;)Ljava/util/Date;
    move-result-object p1
  :L1
    return-object p1
  :L2
    move-exception v2
  .line 73
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Invalid "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v3, ":"
    invoke-virtual { p1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v2 }, Lcom/baidubce/util/BLog;->error(Ljava/lang/String;Ljava/lang/Throwable;)V
    return-object v1
.end method

.method public getHeaders()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 6
  .line 95
    invoke-virtual { p0 }, Lcom/baidubce/http/BceHttpResponse;->getHttpResponse()Lokhttp3/Response;
    move-result-object v0
    invoke-virtual { v0 }, Lokhttp3/Response;->headers()Lokhttp3/Headers;
    move-result-object v0
  .line 96
    new-instance v1, Ljava/util/HashMap;
    invoke-direct { v1 }, Ljava/util/HashMap;-><init>()V
    const/4 v2, 0
  :L0
  .line 97
    invoke-virtual { v0 }, Lokhttp3/Headers;->size()I
    move-result v3
    if-ge v2, v3, :L1
  .line 98
    invoke-virtual { v0, v2 }, Lokhttp3/Headers;->name(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v2 }, Lokhttp3/Headers;->value(I)Ljava/lang/String;
    move-result-object v4
    invoke-interface { v1, v3, v4 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    add-int/lit8 v2, v2, 1
    goto :L0
  :L1
    return-object v1
.end method

.method public getHttpResponse()Lokhttp3/Response;
  .registers 2
  .line 91
    iget-object v0, p0, Lcom/baidubce/http/BceHttpResponse;->httpResponse:Lokhttp3/Response;
    return-object v0
.end method

.method public getStatusCode()I
  .registers 2
  .line 87
    iget-object v0, p0, Lcom/baidubce/http/BceHttpResponse;->httpResponse:Lokhttp3/Response;
    invoke-virtual { v0 }, Lokhttp3/Response;->code()I
    move-result v0
    return v0
.end method

.method public getStatusText()Ljava/lang/String;
  .registers 2
  .line 83
    iget-object v0, p0, Lcom/baidubce/http/BceHttpResponse;->httpResponse:Lokhttp3/Response;
    invoke-virtual { v0 }, Lokhttp3/Response;->message()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
