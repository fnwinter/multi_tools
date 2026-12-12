.class public Lcom/baidubce/services/bos/model/CopyObjectRequest;
.super Lcom/baidubce/services/bos/model/GenericObjectRequest;
.source "CopyObjectRequest.java"

.field private eTag:Ljava/lang/String;

.field private modifiedSinceConstraint:Ljava/lang/String;

.field private newObjectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;

.field private noneMatchETagConstraint:Ljava/lang/String;

.field private sourceBucketName:Ljava/lang/String;

.field private sourceKey:Ljava/lang/String;

.field private storageClass:Ljava/lang/String;

.field private unmodifiedSinceConstraint:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .registers 5
  .line 80
    invoke-direct { p0, p3, p4 }, Lcom/baidubce/services/bos/model/GenericObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    const/4 p3, 0
  .line 39
    iput-object p3, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->newObjectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
  .line 81
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->setSourceBucketName(Ljava/lang/String;)V
  .line 82
    invoke-virtual { p0, p2 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->setSourceKey(Ljava/lang/String;)V
    return-void
.end method

.method public getETag()Ljava/lang/String;
  .registers 2
  .line 226
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->eTag:Ljava/lang/String;
    return-object v0
.end method

.method public getModifiedSinceConstraint()Ljava/lang/String;
  .registers 2
  .line 327
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->modifiedSinceConstraint:Ljava/lang/String;
    return-object v0
.end method

.method public getNewObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
  .registers 2
  .line 190
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->newObjectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-object v0
.end method

.method public getNoneMatchETagConstraint()Ljava/lang/String;
  .registers 2
  .line 360
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->noneMatchETagConstraint:Ljava/lang/String;
    return-object v0
.end method

.method public getSourceBucketName()Ljava/lang/String;
  .registers 2
  .line 91
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->sourceBucketName:Ljava/lang/String;
    return-object v0
.end method

.method public getSourceKey()Ljava/lang/String;
  .registers 2
  .line 123
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->sourceKey:Ljava/lang/String;
    return-object v0
.end method

.method public getStorageClass()Ljava/lang/String;
  .registers 2
  .line 261
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->storageClass:Ljava/lang/String;
    return-object v0
.end method

.method public getUnmodifiedSinceConstraint()Ljava/lang/String;
  .registers 2
  .line 294
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->unmodifiedSinceConstraint:Ljava/lang/String;
    return-object v0
.end method

.method public setETag(Ljava/lang/String;)V
  .registers 2
  .line 237
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->eTag:Ljava/lang/String;
    return-void
.end method

.method public setModifiedSinceConstraint(Ljava/lang/String;)V
  .registers 2
  .line 337
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->modifiedSinceConstraint:Ljava/lang/String;
    return-void
.end method

.method public setNewObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 2
  .line 201
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->newObjectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public setNoneMatchETagConstraint(Ljava/lang/String;)V
  .registers 2
  .line 370
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->noneMatchETagConstraint:Ljava/lang/String;
    return-void
.end method

.method public setSourceBucketName(Ljava/lang/String;)V
  .registers 3
  .line 100
    const-string v0, "sourceBucketName should not be null"
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 101
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->sourceBucketName:Ljava/lang/String;
    return-void
.end method

.method public setSourceKey(Ljava/lang/String;)V
  .registers 3
  .line 132
    const-string v0, "sourceKey should not be null"
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 133
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->sourceKey:Ljava/lang/String;
    return-void
.end method

.method public setStorageClass(Ljava/lang/String;)V
  .registers 2
  .line 271
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->storageClass:Ljava/lang/String;
    return-void
.end method

.method public setUnmodifiedSinceConstraint(Ljava/lang/String;)V
  .registers 2
  .line 304
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CopyObjectRequest;->unmodifiedSinceConstraint:Ljava/lang/String;
    return-void
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
  .registers 2
  .line 165
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withETag(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
  .registers 2
  .line 250
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->setETag(Ljava/lang/String;)V
    return-object p0
.end method

.method public withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
  .registers 2
  .line 179
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->setKey(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericObjectRequest;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withModifiedSinceConstraint(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
  .registers 2
  .line 349
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->setModifiedSinceConstraint(Ljava/lang/String;)V
    return-object p0
.end method

.method public withNewObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
  .registers 2
  .line 214
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->setNewObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    return-object p0
.end method

.method public withNoMatchingETagConstraint(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
  .registers 2
  .line 382
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->setNoneMatchETagConstraint(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
  .registers 2
  .line 151
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method

.method public withSourceBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
  .registers 2
  .line 113
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->setSourceBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public withSourceKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
  .registers 2
  .line 145
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->setSourceKey(Ljava/lang/String;)V
    return-object p0
.end method

.method public withStorageClass(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
  .registers 2
  .line 283
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->setStorageClass(Ljava/lang/String;)V
    return-object p0
.end method

.method public withUnmodifiedSinceConstraint(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CopyObjectRequest;
  .registers 2
  .line 316
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CopyObjectRequest;->setUnmodifiedSinceConstraint(Ljava/lang/String;)V
    return-object p0
.end method
