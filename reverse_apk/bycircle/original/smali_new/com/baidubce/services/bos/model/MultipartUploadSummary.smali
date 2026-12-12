.class public Lcom/baidubce/services/bos/model/MultipartUploadSummary;
.super Ljava/lang/Object;
.source "MultipartUploadSummary.java"

.field private initiated:Ljava/util/Date;

.field private key:Ljava/lang/String;

.field private owner:Lcom/baidubce/model/User;

.field private storageClass:Ljava/lang/String;

.field private uploadId:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getInitiated()Ljava/util/Date;
  .registers 2
  .line 112
    iget-object v0, p0, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->initiated:Ljava/util/Date;
    return-object v0
.end method

.method public getKey()Ljava/lang/String;
  .registers 2
  .line 58
    iget-object v0, p0, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->key:Ljava/lang/String;
    return-object v0
.end method

.method public getOwner()Lcom/baidubce/model/User;
  .registers 2
  .line 94
    iget-object v0, p0, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->owner:Lcom/baidubce/model/User;
    return-object v0
.end method

.method public getStorageClass()Ljava/lang/String;
  .registers 2
  .line 131
    iget-object v0, p0, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->storageClass:Ljava/lang/String;
    return-object v0
.end method

.method public getUploadId()Ljava/lang/String;
  .registers 2
  .line 76
    iget-object v0, p0, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->uploadId:Ljava/lang/String;
    return-object v0
.end method

.method public setInitiated(Ljava/util/Date;)V
  .registers 2
  .line 121
    iput-object p1, p0, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->initiated:Ljava/util/Date;
    return-void
.end method

.method public setKey(Ljava/lang/String;)V
  .registers 2
  .line 67
    iput-object p1, p0, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->key:Ljava/lang/String;
    return-void
.end method

.method public setOwner(Lcom/baidubce/model/User;)V
  .registers 2
  .line 103
    iput-object p1, p0, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->owner:Lcom/baidubce/model/User;
    return-void
.end method

.method public setStorageClass(Ljava/lang/String;)V
  .registers 2
  .line 141
    iput-object p1, p0, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->storageClass:Ljava/lang/String;
    return-void
.end method

.method public setUploadId(Ljava/lang/String;)V
  .registers 2
  .line 85
    iput-object p1, p0, Lcom/baidubce/services/bos/model/MultipartUploadSummary;->uploadId:Ljava/lang/String;
    return-void
.end method
