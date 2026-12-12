.class public Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
.super Lcom/baidubce/services/bos/model/GenericUploadRequest;
.source "CompleteMultipartUploadRequest.java"

.field private objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;

.field private partETags:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/PartETag;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 41
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/GenericUploadRequest;-><init>()V
  .line 33
    new-instance v0, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
    iput-object v0, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/PartETag;",
      ">;)V"
    }
  .end annotation
  .registers 11
    const/4 v5, 0
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    move-object v4, p4
  .line 53
    invoke-direct/range { v0 .. v5 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/PartETag;",
      ">;",
      "Lcom/baidubce/services/bos/model/ObjectMetadata;",
      ")V"
    }
  .end annotation
  .registers 6
  .line 67
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidubce/services/bos/model/GenericUploadRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .line 33
    new-instance p1, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
  .line 68
    iput-object p4, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->partETags:Ljava/util/List;
  .line 69
    iput-object p5, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
  .registers 2
  .line 123
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-object v0
.end method

.method public getPartETags()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/PartETag;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 155
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->partETags:Ljava/util/List;
    return-object v0
.end method

.method public setObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 2
  .line 132
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public setPartETags(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/PartETag;",
      ">;)V"
    }
  .end annotation
  .registers 9
  .line 165
    const-string v0, "partETags should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    const/4 v0, 0
    move v1, v0
  :L0
  .line 166
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v2
    const/4 v3, 1
    if-ge v1, v2, :L3
  .line 167
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/baidubce/services/bos/model/PartETag;
  .line 168
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    const-string v5, "partETags[%s] should not be null."
    invoke-static { v2, v5, v4 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
  .line 169
    invoke-virtual { v2 }, Lcom/baidubce/services/bos/model/PartETag;->getPartNumber()I
    move-result v4
    if-lez v4, :L1
    goto :L2
  :L1
    move v3, v0
  :L2
  .line 170
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
  .line 171
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    filled-new-array { v5, v4 }, [Ljava/lang/Object;
    move-result-object v4
  .line 170
    const-string v5, "partNumber should be positive. partETags[%s].partNumber:%s"
    invoke-static { v3, v5, v4 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V
  .line 172
    invoke-virtual { v2 }, Lcom/baidubce/services/bos/model/PartETag;->getETag()Ljava/lang/String;
    move-result-object v2
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v3
    filled-new-array { v3 }, [Ljava/lang/Object;
    move-result-object v3
    const-string v4, "partETags[%s].eTag should not be null."
    invoke-static { v2, v4, v3 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    add-int/lit8 v1, v1, 1
    goto :L0
  :L3
  .line 174
    new-instance v1, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest$1;
    invoke-direct { v1, p0 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest$1;-><init>(Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;)V
    invoke-static { p1, v1 }, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    move v1, v0
    move v2, v1
  :L4
  .line 181
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v4
    if-ge v1, v4, :L7
  .line 182
    invoke-interface { p1, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/baidubce/services/bos/model/PartETag;
    invoke-virtual { v4 }, Lcom/baidubce/services/bos/model/PartETag;->getPartNumber()I
    move-result v4
    if-eq v4, v2, :L5
    move v2, v3
    goto :L6
  :L5
    move v2, v0
  :L6
  .line 183
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v5
    filled-new-array { v5 }, [Ljava/lang/Object;
    move-result-object v5
    const-string v6, "Duplicated partNumber %s."
    invoke-static { v2, v6, v5 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/String;[Ljava/lang/Object;)V
    add-int/lit8 v1, v1, 1
    move v2, v4
    goto :L4
  :L7
  .line 186
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->partETags:Ljava/util/List;
    return-void
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
  .registers 2
  .line 87
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 28
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
    move-result-object p1
    return-object p1
.end method

.method public withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
  .registers 2
  .line 100
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->setKey(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericObjectRequest;
  .registers 2
  .line 28
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
    move-result-object p1
    return-object p1
.end method

.method public withObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
  .registers 2
  .line 143
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->setObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
    return-object p0
.end method

.method public withPartETags(Ljava/util/List;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/PartETag;",
      ">;)",
      "Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;"
    }
  .end annotation
  .registers 2
  .line 198
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->setPartETags(Ljava/util/List;)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 28
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
  .registers 2
  .line 74
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method

.method public withUploadId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
  .registers 2
  .line 113
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->setUploadId(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withUploadId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericUploadRequest;
  .registers 2
  .line 28
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;->withUploadId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/CompleteMultipartUploadRequest;
    move-result-object p1
    return-object p1
.end method
