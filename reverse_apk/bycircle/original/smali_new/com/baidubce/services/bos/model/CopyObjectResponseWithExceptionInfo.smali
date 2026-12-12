.class public Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;
.super Lcom/baidubce/services/bos/model/CopyObjectResponse;
.source "CopyObjectResponseWithExceptionInfo.java"

.field private code:Ljava/lang/String;

.field private message:Ljava/lang/String;

.field private requestId:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 16
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/CopyObjectResponse;-><init>()V
    return-void
.end method

.method public getCode()Ljava/lang/String;
  .registers 2
  .line 54
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;->code:Ljava/lang/String;
    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
  .registers 2
  .line 36
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;->message:Ljava/lang/String;
    return-object v0
.end method

.method public getRequestId()Ljava/lang/String;
  .registers 2
  .line 72
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;->requestId:Ljava/lang/String;
    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
  .registers 2
  .line 63
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;->code:Ljava/lang/String;
    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
  .registers 2
  .line 45
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;->message:Ljava/lang/String;
    return-void
.end method

.method public setRequestId(Ljava/lang/String;)V
  .registers 2
  .line 81
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CopyObjectResponseWithExceptionInfo;->requestId:Ljava/lang/String;
    return-void
.end method
