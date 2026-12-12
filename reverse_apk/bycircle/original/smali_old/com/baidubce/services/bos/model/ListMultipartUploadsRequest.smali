.class public Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;
.super Lcom/baidubce/services/bos/model/GenericBucketRequest;
.source "ListMultipartUploadsRequest.java"

.field private delimiter:Ljava/lang/String;

.field private keyMarker:Ljava/lang/String;

.field private maxUploads:I

.field private prefix:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;)V
  .registers 3
    const/4 v0, 0
  .line 67
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 77
    invoke-direct { p0, p1 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;-><init>(Ljava/lang/String;)V
    const/4 p1, -1
  .line 59
    iput p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->maxUploads:I
  .line 78
    iput-object p2, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->prefix:Ljava/lang/String;
    return-void
.end method

.method public getDelimiter()Ljava/lang/String;
  .registers 2
  .line 192
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->delimiter:Ljava/lang/String;
    return-object v0
.end method

.method public getKeyMarker()Ljava/lang/String;
  .registers 2
  .line 148
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->keyMarker:Ljava/lang/String;
    return-object v0
.end method

.method public getMaxUploads()I
  .registers 2
  .line 107
    iget v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->maxUploads:I
    return v0
.end method

.method public getPrefix()Ljava/lang/String;
  .registers 2
  .line 231
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->prefix:Ljava/lang/String;
    return-object v0
.end method

.method public setDelimiter(Ljava/lang/String;)V
  .registers 2
  .line 204
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->delimiter:Ljava/lang/String;
    return-void
.end method

.method public setKeyMarker(Ljava/lang/String;)V
  .registers 2
  .line 168
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->keyMarker:Ljava/lang/String;
    return-void
.end method

.method public setMaxUploads(I)V
  .registers 2
  .line 116
    iput p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->maxUploads:I
    return-void
.end method

.method public setPrefix(Ljava/lang/String;)V
  .registers 2
  .line 242
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->prefix:Ljava/lang/String;
    return-void
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;
    move-result-object p1
    return-object p1
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;
  .registers 2
  .line 96
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public withDelimiter(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;
  .registers 2
  .line 218
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->setDelimiter(Ljava/lang/String;)V
    return-object p0
.end method

.method public withKeyMarker(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;
  .registers 2
  .line 178
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->keyMarker:Ljava/lang/String;
    return-object p0
.end method

.method public withMaxUploads(I)Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;
  .registers 2
  .line 127
    iput p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->maxUploads:I
    return-object p0
.end method

.method public withPrefix(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;
  .registers 2
  .line 255
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->setPrefix(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;
  .registers 2
  .line 83
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListMultipartUploadsRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method
