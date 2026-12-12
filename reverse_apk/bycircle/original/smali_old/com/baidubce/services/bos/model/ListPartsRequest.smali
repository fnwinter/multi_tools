.class public Lcom/baidubce/services/bos/model/ListPartsRequest;
.super Lcom/baidubce/services/bos/model/GenericUploadRequest;
.source "ListPartsRequest.java"

.field private maxParts:I

.field private partNumberMarker:I

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 43
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidubce/services/bos/model/GenericUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    const/4 p1, -1
  .line 28
    iput p1, p0, Lcom/baidubce/services/bos/model/ListPartsRequest;->maxParts:I
    return-void
.end method

.method public getMaxParts()I
  .registers 2
  .line 96
    iget v0, p0, Lcom/baidubce/services/bos/model/ListPartsRequest;->maxParts:I
    return v0
.end method

.method public getPartNumberMarker()I
  .registers 2
  .line 126
    iget v0, p0, Lcom/baidubce/services/bos/model/ListPartsRequest;->partNumberMarker:I
    return v0
.end method

.method public setMaxParts(I)V
  .registers 2
  .line 105
    iput p1, p0, Lcom/baidubce/services/bos/model/ListPartsRequest;->maxParts:I
    return-void
.end method

.method public setPartNumberMarker(I)V
  .registers 2
  .line 135
    iput p1, p0, Lcom/baidubce/services/bos/model/ListPartsRequest;->partNumberMarker:I
    return-void
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListPartsRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListPartsRequest;
    move-result-object p1
    return-object p1
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListPartsRequest;
  .registers 2
  .line 60
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListPartsRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericObjectRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListPartsRequest;->withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListPartsRequest;
    move-result-object p1
    return-object p1
.end method

.method public withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListPartsRequest;
  .registers 2
  .line 73
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListPartsRequest;->setKey(Ljava/lang/String;)V
    return-object p0
.end method

.method public withMaxParts(I)Lcom/baidubce/services/bos/model/ListPartsRequest;
  .registers 2
  .line 116
    iput p1, p0, Lcom/baidubce/services/bos/model/ListPartsRequest;->maxParts:I
    return-object p0
.end method

.method public withPartNumberMarker(I)Lcom/baidubce/services/bos/model/ListPartsRequest;
  .registers 2
  .line 146
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListPartsRequest;->setPartNumberMarker(I)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListPartsRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/ListPartsRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/ListPartsRequest;
  .registers 2
  .line 48
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListPartsRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method

.method public bridge synthetic withUploadId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericUploadRequest;
  .registers 2
  .line 23
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListPartsRequest;->withUploadId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListPartsRequest;
    move-result-object p1
    return-object p1
.end method

.method public withUploadId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListPartsRequest;
  .registers 2
  .line 86
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListPartsRequest;->setUploadId(Ljava/lang/String;)V
    return-object p0
.end method
