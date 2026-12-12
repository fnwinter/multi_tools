.class public Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;
.super Lcom/baidubce/services/bos/model/BosResponse;
.source "ListMultipartUploadsResponse.java"

.field private bucketName:Ljava/lang/String;

.field private commonPrefixes:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private delimiter:Ljava/lang/String;

.field private isTruncated:Z

.field private keyMarker:Ljava/lang/String;

.field private maxUploads:I

.field private multipartUploads:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/MultipartUploadSummary;",
      ">;"
    }
  .end annotation
.end field

.field private nextKeyMarker:Ljava/lang/String;

.field private prefix:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 21
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/BosResponse;-><init>()V
    return-void
.end method

.method public getBucketName()Ljava/lang/String;
  .registers 2
  .line 78
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->bucketName:Ljava/lang/String;
    return-object v0
.end method

.method public getCommonPrefixes()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 203
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->commonPrefixes:Ljava/util/List;
    return-object v0
.end method

.method public getDelimiter()Ljava/lang/String;
  .registers 2
  .line 251
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->delimiter:Ljava/lang/String;
    return-object v0
.end method

.method public getKeyMarker()Ljava/lang/String;
  .registers 2
  .line 99
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->keyMarker:Ljava/lang/String;
    return-object v0
.end method

.method public getMaxUploads()I
  .registers 2
  .line 139
    iget v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->maxUploads:I
    return v0
.end method

.method public getMultipartUploads()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/MultipartUploadSummary;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 175
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->multipartUploads:Ljava/util/List;
    if-nez v0, :L0
  .line 176
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->multipartUploads:Ljava/util/List;
  :L0
  .line 178
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->multipartUploads:Ljava/util/List;
    return-object v0
.end method

.method public getNextKeyMarker()Ljava/lang/String;
  .registers 2
  .line 121
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->nextKeyMarker:Ljava/lang/String;
    return-object v0
.end method

.method public getPrefix()Ljava/lang/String;
  .registers 2
  .line 225
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->prefix:Ljava/lang/String;
    return-object v0
.end method

.method public isTruncated()Z
  .registers 2
  .line 157
    iget-boolean v0, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->isTruncated:Z
    return v0
.end method

.method public setBucketName(Ljava/lang/String;)V
  .registers 2
  .line 88
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->bucketName:Ljava/lang/String;
    return-void
.end method

.method public setCommonPrefixes(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 213
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->commonPrefixes:Ljava/util/List;
    return-void
.end method

.method public setDelimiter(Ljava/lang/String;)V
  .registers 2
  .line 260
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->delimiter:Ljava/lang/String;
    return-void
.end method

.method public setKeyMarker(Ljava/lang/String;)V
  .registers 2
  .line 110
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->keyMarker:Ljava/lang/String;
    return-void
.end method

.method public setMaxUploads(I)V
  .registers 2
  .line 148
    iput p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->maxUploads:I
    return-void
.end method

.method public setMultipartUploads(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/MultipartUploadSummary;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 187
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->multipartUploads:Ljava/util/List;
    return-void
.end method

.method public setNextKeyMarker(Ljava/lang/String;)V
  .registers 2
  .line 130
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->nextKeyMarker:Ljava/lang/String;
    return-void
.end method

.method public setPrefix(Ljava/lang/String;)V
  .registers 2
  .line 234
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->prefix:Ljava/lang/String;
    return-void
.end method

.method public setTruncated(Z)V
  .registers 2
  .line 166
    iput-boolean p1, p0, Lcom/baidubce/services/bos/model/ListMultipartUploadsResponse;->isTruncated:Z
    return-void
.end method
