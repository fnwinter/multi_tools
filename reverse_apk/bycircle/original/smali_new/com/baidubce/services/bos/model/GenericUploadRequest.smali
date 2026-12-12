.class public abstract Lcom/baidubce/services/bos/model/GenericUploadRequest;
.super Lcom/baidubce/services/bos/model/GenericObjectRequest;
.source "GenericUploadRequest.java"

.field private uploadId:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 25
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/GenericObjectRequest;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 29
    invoke-direct { p0, p1, p2 }, Lcom/baidubce/services/bos/model/GenericObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  .line 30
    invoke-virtual { p0, p3 }, Lcom/baidubce/services/bos/model/GenericUploadRequest;->setUploadId(Ljava/lang/String;)V
    return-void
.end method

.method public getUploadId()Ljava/lang/String;
  .registers 2
  .line 39
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GenericUploadRequest;->uploadId:Ljava/lang/String;
    return-object v0
.end method

.method public setUploadId(Ljava/lang/String;)V
  .registers 3
  .line 48
    const-string/jumbo v0, "uploadId should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 49
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GenericUploadRequest;->uploadId:Ljava/lang/String;
    return-void
.end method

.method public abstract withUploadId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericUploadRequest;
.end method
