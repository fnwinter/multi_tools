.class public Lcom/baidubce/services/bos/model/ListObjectsRequest;
.super Lcom/baidubce/services/bos/model/GenericBucketRequest;
.source "ListObjectsRequest.java"

.field private delimiter:Ljava/lang/String;

.field private marker:Ljava/lang/String;

.field private maxKeys:I

.field private prefix:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;)V
  .registers 3
    const/4 v0, 0
  .line 57
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 67
    invoke-direct { p0, p1 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;-><init>(Ljava/lang/String;)V
    const/4 p1, -1
  .line 49
    iput p1, p0, Lcom/baidubce/services/bos/model/ListObjectsRequest;->maxKeys:I
  .line 68
    iput-object p2, p0, Lcom/baidubce/services/bos/model/ListObjectsRequest;->prefix:Ljava/lang/String;
    return-void
.end method

.method public getDelimiter()Ljava/lang/String;
  .registers 2
  .line 170
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListObjectsRequest;->delimiter:Ljava/lang/String;
    return-object v0
.end method

.method public getMarker()Ljava/lang/String;
  .registers 2
  .line 132
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListObjectsRequest;->marker:Ljava/lang/String;
    return-object v0
.end method

.method public getMaxKeys()I
  .registers 2
  .line 208
    iget v0, p0, Lcom/baidubce/services/bos/model/ListObjectsRequest;->maxKeys:I
    return v0
.end method

.method public getPrefix()Ljava/lang/String;
  .registers 2
  .line 98
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListObjectsRequest;->prefix:Ljava/lang/String;
    return-object v0
.end method

.method public setDelimiter(Ljava/lang/String;)V
  .registers 2
  .line 181
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListObjectsRequest;->delimiter:Ljava/lang/String;
    return-void
.end method

.method public setMarker(Ljava/lang/String;)V
  .registers 2
  .line 143
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListObjectsRequest;->marker:Ljava/lang/String;
    return-void
.end method

.method public setMaxKeys(I)V
  .registers 2
  .line 218
    iput p1, p0, Lcom/baidubce/services/bos/model/ListObjectsRequest;->maxKeys:I
    return-void
.end method

.method public setPrefix(Ljava/lang/String;)V
  .registers 2
  .line 108
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListObjectsRequest;->prefix:Ljava/lang/String;
    return-void
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 22
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListObjectsRequest;
    move-result-object p1
    return-object p1
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListObjectsRequest;
  .registers 2
  .line 86
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public withDelimiter(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListObjectsRequest;
  .registers 2
  .line 196
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->setDelimiter(Ljava/lang/String;)V
    return-object p0
.end method

.method public withMarker(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListObjectsRequest;
  .registers 2
  .line 156
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->setMarker(Ljava/lang/String;)V
    return-object p0
.end method

.method public withMaxKeys(I)Lcom/baidubce/services/bos/model/ListObjectsRequest;
  .registers 2
  .line 229
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->setMaxKeys(I)V
    return-object p0
.end method

.method public withPrefix(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ListObjectsRequest;
  .registers 2
  .line 120
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->setPrefix(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 22
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/ListObjectsRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/ListObjectsRequest;
  .registers 2
  .line 73
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ListObjectsRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method
