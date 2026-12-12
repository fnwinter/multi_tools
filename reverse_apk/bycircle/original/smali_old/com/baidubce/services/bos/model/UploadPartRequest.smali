.class public Lcom/baidubce/services/bos/model/UploadPartRequest;
.super Lcom/baidubce/services/bos/model/GenericUploadRequest;
.source "UploadPartRequest.java"

.field private inputStream:Ljava/io/InputStream;

.field private md5Digest:Ljava/lang/String;

.field private partNumber:I

.field private partSize:J

.method public constructor <init>()V
  .registers 1
  .line 52
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/GenericUploadRequest;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJLjava/io/InputStream;)V
  .registers 8
  .line 70
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidubce/services/bos/model/GenericUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .line 71
    invoke-virtual { p0, p4 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->setPartNumber(I)V
  .line 72
    invoke-virtual { p0, p5, p6 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->setPartSize(J)V
  .line 73
    invoke-virtual { p0, p7 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->setInputStream(Ljava/io/InputStream;)V
    return-void
.end method

.method public getInputStream()Ljava/io/InputStream;
  .registers 2
  .line 236
    iget-object v0, p0, Lcom/baidubce/services/bos/model/UploadPartRequest;->inputStream:Ljava/io/InputStream;
    return-object v0
.end method

.method public getMd5Digest()Ljava/lang/String;
  .registers 2
  .line 200
    iget-object v0, p0, Lcom/baidubce/services/bos/model/UploadPartRequest;->md5Digest:Ljava/lang/String;
    return-object v0
.end method

.method public getPartNumber()I
  .registers 2
  .line 130
    iget v0, p0, Lcom/baidubce/services/bos/model/UploadPartRequest;->partNumber:I
    return v0
.end method

.method public getPartSize()J
  .registers 3
  .line 167
    iget-wide v0, p0, Lcom/baidubce/services/bos/model/UploadPartRequest;->partSize:J
    return-wide v0
.end method

.method public setInputStream(Ljava/io/InputStream;)V
  .registers 3
  .line 245
    const-string v0, "inputStream should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 246
    iput-object p1, p0, Lcom/baidubce/services/bos/model/UploadPartRequest;->inputStream:Ljava/io/InputStream;
    return-void
.end method

.method public setMd5Digest(Ljava/lang/String;)V
  .registers 2
  .line 211
    iput-object p1, p0, Lcom/baidubce/services/bos/model/UploadPartRequest;->md5Digest:Ljava/lang/String;
    return-void
.end method

.method public setPartNumber(I)V
  .registers 5
    if-lez p1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 141
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    filled-new-array { v1 }, [Ljava/lang/Object;
    move-result-object v1
    const-string v2, "partNumber should be positive, but is %s"
    invoke-static { v0, v2, v1 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V
  .line 142
    iput p1, p0, Lcom/baidubce/services/bos/model/UploadPartRequest;->partNumber:I
    return-void
.end method

.method public setPartSize(J)V
  .registers 5
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    if-ltz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 176
    const-string v1, "partSize should not be negative."
    invoke-static { v0, v1 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 177
    iput-wide p1, p0, Lcom/baidubce/services/bos/model/UploadPartRequest;->partSize:J
    return-void
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 26
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/UploadPartRequest;
    move-result-object p1
    return-object p1
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/UploadPartRequest;
  .registers 2
  .line 92
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public withInputStream(Ljava/io/InputStream;)Lcom/baidubce/services/bos/model/UploadPartRequest;
  .registers 2
  .line 257
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->setInputStream(Ljava/io/InputStream;)V
    return-object p0
.end method

.method public bridge synthetic withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericObjectRequest;
  .registers 2
  .line 26
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/UploadPartRequest;
    move-result-object p1
    return-object p1
.end method

.method public withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/UploadPartRequest;
  .registers 2
  .line 105
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->setKey(Ljava/lang/String;)V
    return-object p0
.end method

.method public withMD5Digest(Ljava/lang/String;)Lcom/baidubce/services/bos/model/UploadPartRequest;
  .registers 2
  .line 226
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->setMd5Digest(Ljava/lang/String;)V
    return-object p0
.end method

.method public withPartNumber(I)Lcom/baidubce/services/bos/model/UploadPartRequest;
  .registers 2
  .line 157
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->setPartNumber(I)V
    return-object p0
.end method

.method public withPartSize(J)Lcom/baidubce/services/bos/model/UploadPartRequest;
  .registers 3
  .line 188
    invoke-virtual { p0, p1, p2 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->setPartSize(J)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 26
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/UploadPartRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/UploadPartRequest;
  .registers 2
  .line 78
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method

.method public bridge synthetic withUploadId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericUploadRequest;
  .registers 2
  .line 26
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->withUploadId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/UploadPartRequest;
    move-result-object p1
    return-object p1
.end method

.method public withUploadId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/UploadPartRequest;
  .registers 2
  .line 118
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/UploadPartRequest;->setUploadId(Ljava/lang/String;)V
    return-object p0
.end method
