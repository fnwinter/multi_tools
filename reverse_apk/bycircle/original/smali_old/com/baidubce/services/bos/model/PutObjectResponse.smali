.class public Lcom/baidubce/services/bos/model/PutObjectResponse;
.super Ljava/lang/Object;
.source "PutObjectResponse.java"

.field private eTag:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 20
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getETag()Ljava/lang/String;
  .registers 2
  .line 33
    iget-object v0, p0, Lcom/baidubce/services/bos/model/PutObjectResponse;->eTag:Ljava/lang/String;
    return-object v0
.end method

.method public setETag(Ljava/lang/String;)V
  .registers 2
  .line 42
    iput-object p1, p0, Lcom/baidubce/services/bos/model/PutObjectResponse;->eTag:Ljava/lang/String;
    return-void
.end method
