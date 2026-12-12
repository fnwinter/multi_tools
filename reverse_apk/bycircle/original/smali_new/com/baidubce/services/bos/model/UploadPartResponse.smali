.class public Lcom/baidubce/services/bos/model/UploadPartResponse;
.super Ljava/lang/Object;
.source "UploadPartResponse.java"

.field private eTag:Ljava/lang/String;

.field private partNumber:I

.method public constructor <init>()V
  .registers 1
  .line 19
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getETag()Ljava/lang/String;
  .registers 2
  .line 56
    iget-object v0, p0, Lcom/baidubce/services/bos/model/UploadPartResponse;->eTag:Ljava/lang/String;
    return-object v0
.end method

.method public getPartETag()Lcom/baidubce/services/bos/model/PartETag;
  .registers 4
  .line 77
    new-instance v0, Lcom/baidubce/services/bos/model/PartETag;
    iget v1, p0, Lcom/baidubce/services/bos/model/UploadPartResponse;->partNumber:I
    iget-object v2, p0, Lcom/baidubce/services/bos/model/UploadPartResponse;->eTag:Ljava/lang/String;
    invoke-direct { v0, v1, v2 }, Lcom/baidubce/services/bos/model/PartETag;-><init>(ILjava/lang/String;)V
    return-object v0
.end method

.method public getPartNumber()I
  .registers 2
  .line 37
    iget v0, p0, Lcom/baidubce/services/bos/model/UploadPartResponse;->partNumber:I
    return v0
.end method

.method public setETag(Ljava/lang/String;)V
  .registers 2
  .line 65
    iput-object p1, p0, Lcom/baidubce/services/bos/model/UploadPartResponse;->eTag:Ljava/lang/String;
    return-void
.end method

.method public setPartNumber(I)V
  .registers 2
  .line 46
    iput p1, p0, Lcom/baidubce/services/bos/model/UploadPartResponse;->partNumber:I
    return-void
.end method
