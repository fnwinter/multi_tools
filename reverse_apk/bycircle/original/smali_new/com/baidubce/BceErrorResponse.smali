.class public Lcom/baidubce/BceErrorResponse;
.super Ljava/lang/Object;
.source "BceErrorResponse.java"

.field private code:Ljava/lang/String;

.field private message:Ljava/lang/String;

.field private requestId:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getCode()Ljava/lang/String;
  .registers 2
  .line 43
    iget-object v0, p0, Lcom/baidubce/BceErrorResponse;->code:Ljava/lang/String;
    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
  .registers 2
  .line 61
    iget-object v0, p0, Lcom/baidubce/BceErrorResponse;->message:Ljava/lang/String;
    return-object v0
.end method

.method public getRequestId()Ljava/lang/String;
  .registers 2
  .line 30
    iget-object v0, p0, Lcom/baidubce/BceErrorResponse;->requestId:Ljava/lang/String;
    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
  .registers 2
  .line 52
    iput-object p1, p0, Lcom/baidubce/BceErrorResponse;->code:Ljava/lang/String;
    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
  .registers 2
  .line 70
    iput-object p1, p0, Lcom/baidubce/BceErrorResponse;->message:Ljava/lang/String;
    return-void
.end method

.method public setRequestId(Ljava/lang/String;)V
  .registers 2
  .line 34
    iput-object p1, p0, Lcom/baidubce/BceErrorResponse;->requestId:Ljava/lang/String;
    return-void
.end method
