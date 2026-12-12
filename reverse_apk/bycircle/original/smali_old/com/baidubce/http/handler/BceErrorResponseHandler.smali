.class public Lcom/baidubce/http/handler/BceErrorResponseHandler;
.super Ljava/lang/Object;
.implements Lcom/baidubce/http/handler/HttpResponseHandler;
.source "BceErrorResponseHandler.java"

.method public constructor <init>()V
  .registers 1
  .line 29
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public handle(Lcom/baidubce/http/BceHttpResponse;Lcom/baidubce/model/AbstractBceResponse;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 7
  .line 34
    invoke-virtual { p1 }, Lcom/baidubce/http/BceHttpResponse;->getStatusCode()I
    move-result v0
    div-int/lit8 v0, v0, 100
    const/4 v1, 2
    if-ne v0, v1, :L0
    const/4 p1, 0
    return p1
  :L0
  .line 40
    invoke-virtual { p1 }, Lcom/baidubce/http/BceHttpResponse;->getContent()Ljava/io/InputStream;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L3
  .line 43
    invoke-static { v0 }, Lcom/baidubce/util/JsonUtils;->loadError(Ljava/io/InputStream;)Lcom/baidubce/BceErrorResponse;
    move-result-object v2
    if-nez v2, :L1
  .line 45
    new-instance v2, Lcom/baidubce/BceServiceException;
    invoke-virtual { p1 }, Lcom/baidubce/http/BceHttpResponse;->getStatusText()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v2, v3 }, Lcom/baidubce/BceServiceException;-><init>(Ljava/lang/String;)V
  .line 46
    invoke-virtual { v2, v1 }, Lcom/baidubce/BceServiceException;->setErrorCode(Ljava/lang/String;)V
  .line 47
    const-string/jumbo v1, "x-bce-request-id"
    invoke-virtual { p1, v1 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Lcom/baidubce/BceServiceException;->setRequestId(Ljava/lang/String;)V
    move-object v1, v2
    goto :L2
  :L1
  .line 48
    invoke-virtual { v2 }, Lcom/baidubce/BceErrorResponse;->getMessage()Ljava/lang/String;
    move-result-object v3
    if-eqz v3, :L2
  .line 49
    new-instance v1, Lcom/baidubce/BceServiceException;
    invoke-virtual { v2 }, Lcom/baidubce/BceErrorResponse;->getMessage()Ljava/lang/String;
    move-result-object v3
    invoke-direct { v1, v3 }, Lcom/baidubce/BceServiceException;-><init>(Ljava/lang/String;)V
  .line 50
    invoke-virtual { v2 }, Lcom/baidubce/BceErrorResponse;->getCode()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lcom/baidubce/BceServiceException;->setErrorCode(Ljava/lang/String;)V
  .line 51
    invoke-virtual { v2 }, Lcom/baidubce/BceErrorResponse;->getRequestId()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Lcom/baidubce/BceServiceException;->setRequestId(Ljava/lang/String;)V
  :L2
  .line 53
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L3
    if-nez v1, :L4
  .line 56
    new-instance v1, Lcom/baidubce/BceServiceException;
    invoke-virtual { p1 }, Lcom/baidubce/http/BceHttpResponse;->getStatusText()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v1, v0 }, Lcom/baidubce/BceServiceException;-><init>(Ljava/lang/String;)V
  .line 57
    invoke-virtual { p2 }, Lcom/baidubce/model/AbstractBceResponse;->getMetadata()Lcom/baidubce/BceResponseMetadata;
    move-result-object p2
    invoke-virtual { p2 }, Lcom/baidubce/BceResponseMetadata;->getBceRequestId()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { v1, p2 }, Lcom/baidubce/BceServiceException;->setRequestId(Ljava/lang/String;)V
  :L4
  .line 59
    invoke-virtual { p1 }, Lcom/baidubce/http/BceHttpResponse;->getStatusCode()I
    move-result p1
    invoke-virtual { v1, p1 }, Lcom/baidubce/BceServiceException;->setStatusCode(I)V
  .line 60
    invoke-virtual { v1 }, Lcom/baidubce/BceServiceException;->getStatusCode()I
    move-result p1
    const/16 p2, 500
    if-lt p1, p2, :L5
  .line 61
    sget-object p1, Lcom/baidubce/BceServiceException$ErrorType;->Service:Lcom/baidubce/BceServiceException$ErrorType;
    invoke-virtual { v1, p1 }, Lcom/baidubce/BceServiceException;->setErrorType(Lcom/baidubce/BceServiceException$ErrorType;)V
    goto :L6
  :L5
  .line 63
    sget-object p1, Lcom/baidubce/BceServiceException$ErrorType;->Client:Lcom/baidubce/BceServiceException$ErrorType;
    invoke-virtual { v1, p1 }, Lcom/baidubce/BceServiceException;->setErrorType(Lcom/baidubce/BceServiceException$ErrorType;)V
  :L6
  .line 66
    throw v1
.end method
