.class public Lcom/baidubce/BceServiceException;
.super Lcom/baidubce/BceClientException;
.source "BceServiceException.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidubce/BceServiceException$ErrorType;
  }
.end annotation

.field private final static serialVersionUID:J = 1483785729559154396L

.field private errorCode:Ljava/lang/String;

.field private errorMessage:Ljava/lang/String;

.field private errorType:Lcom/baidubce/BceServiceException$ErrorType;

.field private requestId:Ljava/lang/String;

.field private statusCode:I

.method public constructor <init>(Ljava/lang/String;)V
  .registers 3
    const/4 v0, 0
  .line 67
    invoke-direct { p0, v0 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;)V
  .line 49
    sget-object v0, Lcom/baidubce/BceServiceException$ErrorType;->Unknown:Lcom/baidubce/BceServiceException$ErrorType;
    iput-object v0, p0, Lcom/baidubce/BceServiceException;->errorType:Lcom/baidubce/BceServiceException$ErrorType;
  .line 68
    iput-object p1, p0, Lcom/baidubce/BceServiceException;->errorMessage:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/Exception;)V
  .registers 4
    const/4 v0, 0
  .line 78
    invoke-direct { p0, v0, p2 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
  .line 49
    sget-object p2, Lcom/baidubce/BceServiceException$ErrorType;->Unknown:Lcom/baidubce/BceServiceException$ErrorType;
    iput-object p2, p0, Lcom/baidubce/BceServiceException;->errorType:Lcom/baidubce/BceServiceException$ErrorType;
  .line 79
    iput-object p1, p0, Lcom/baidubce/BceServiceException;->errorMessage:Ljava/lang/String;
    return-void
.end method

.method public getErrorCode()Ljava/lang/String;
  .registers 2
  .line 115
    iget-object v0, p0, Lcom/baidubce/BceServiceException;->errorCode:Ljava/lang/String;
    return-object v0
.end method

.method public getErrorMessage()Ljava/lang/String;
  .registers 2
  .line 153
    iget-object v0, p0, Lcom/baidubce/BceServiceException;->errorMessage:Ljava/lang/String;
    return-object v0
.end method

.method public getErrorType()Lcom/baidubce/BceServiceException$ErrorType;
  .registers 2
  .line 135
    iget-object v0, p0, Lcom/baidubce/BceServiceException;->errorType:Lcom/baidubce/BceServiceException$ErrorType;
    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
  .registers 3
  .line 176
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Lcom/baidubce/BceServiceException;->getErrorMessage()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " (Status Code: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/baidubce/BceServiceException;->getStatusCode()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "; Error Code: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
  .line 177
    invoke-virtual { p0 }, Lcom/baidubce/BceServiceException;->getErrorCode()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "; Request ID: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/baidubce/BceServiceException;->getRequestId()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getRequestId()Ljava/lang/String;
  .registers 2
  .line 97
    iget-object v0, p0, Lcom/baidubce/BceServiceException;->requestId:Ljava/lang/String;
    return-object v0
.end method

.method public getStatusCode()I
  .registers 2
  .line 171
    iget v0, p0, Lcom/baidubce/BceServiceException;->statusCode:I
    return v0
.end method

.method public setErrorCode(Ljava/lang/String;)V
  .registers 2
  .line 106
    iput-object p1, p0, Lcom/baidubce/BceServiceException;->errorCode:Ljava/lang/String;
    return-void
.end method

.method public setErrorMessage(Ljava/lang/String;)V
  .registers 2
  .line 144
    iput-object p1, p0, Lcom/baidubce/BceServiceException;->errorMessage:Ljava/lang/String;
    return-void
.end method

.method public setErrorType(Lcom/baidubce/BceServiceException$ErrorType;)V
  .registers 2
  .line 126
    iput-object p1, p0, Lcom/baidubce/BceServiceException;->errorType:Lcom/baidubce/BceServiceException$ErrorType;
    return-void
.end method

.method public setRequestId(Ljava/lang/String;)V
  .registers 2
  .line 88
    iput-object p1, p0, Lcom/baidubce/BceServiceException;->requestId:Ljava/lang/String;
    return-void
.end method

.method public setStatusCode(I)V
  .registers 2
  .line 162
    iput p1, p0, Lcom/baidubce/BceServiceException;->statusCode:I
    return-void
.end method
