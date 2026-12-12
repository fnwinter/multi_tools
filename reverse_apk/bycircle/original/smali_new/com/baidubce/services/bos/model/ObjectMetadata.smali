.class public Lcom/baidubce/services/bos/model/ObjectMetadata;
.super Ljava/lang/Object;
.source "ObjectMetadata.java"

.field private appendOffset:J

.field private bceContentSha256:Ljava/lang/String;

.field private cacheControl:Ljava/lang/String;

.field private contentDisposition:Ljava/lang/String;

.field private contentEncoding:Ljava/lang/String;

.field private contentLength:J

.field private contentMd5:Ljava/lang/String;

.field private contentRange:Ljava/lang/String;

.field private contentType:Ljava/lang/String;

.field private eTag:Ljava/lang/String;

.field private expires:Ljava/lang/String;

.field private instanceLength:J

.field private lastModified:Ljava/util/Date;

.field private objectType:Ljava/lang/String;

.field private storageClass:Ljava/lang/String;

.field private userMetadata:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 3
  .line 102
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 30
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->userMetadata:Ljava/util/Map;
    const-wide/16 v0, -1
  .line 47
    iput-wide v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentLength:J
  .line 64
    iput-wide v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->instanceLength:J
    return-void
.end method

.method public constructor <init>(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 4
  .line 105
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 30
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->userMetadata:Ljava/util/Map;
    const-wide/16 v0, -1
  .line 47
    iput-wide v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentLength:J
  .line 64
    iput-wide v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->instanceLength:J
  .line 106
    iget-object v0, p1, Lcom/baidubce/services/bos/model/ObjectMetadata;->userMetadata:Ljava/util/Map;
    if-eqz v0, :L0
  .line 107
    new-instance v0, Ljava/util/HashMap;
    iget-object v1, p1, Lcom/baidubce/services/bos/model/ObjectMetadata;->userMetadata:Ljava/util/Map;
    invoke-direct { v0, v1 }, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V
    iput-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->userMetadata:Ljava/util/Map;
  :L0
  .line 109
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getBceContentSha256()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setBceContentSha256(Ljava/lang/String;)V
  .line 110
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentDisposition()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentDisposition(Ljava/lang/String;)V
  .line 111
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentEncoding()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentEncoding(Ljava/lang/String;)V
  .line 112
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentLength()J
    move-result-wide v0
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentLength(J)V
  .line 113
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentMd5()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentMd5(Ljava/lang/String;)V
  .line 114
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getContentType()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setContentType(Ljava/lang/String;)V
  .line 115
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getETag()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setETag(Ljava/lang/String;)V
  .line 116
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getInstanceLength()J
    move-result-wide v0
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setInstanceLength(J)V
  .line 117
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getLastModified()Ljava/util/Date;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setLastModified(Ljava/util/Date;)V
  .line 118
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getExpires()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setExpires(Ljava/lang/String;)V
  .line 119
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getAppendOffset()J
    move-result-wide v0
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setAppendOffset(J)V
  .line 120
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getObjectType()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setObjectType(Ljava/lang/String;)V
  .line 121
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getCacheControl()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setCacheControl(Ljava/lang/String;)V
  .line 122
    invoke-virtual { p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->getStorageClass()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ObjectMetadata;->setStorageClass(Ljava/lang/String;)V
    return-void
.end method

.method public addUserMetadata(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 155
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->userMetadata:Ljava/util/Map;
    invoke-interface { v0, p1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public getAppendOffset()J
  .registers 3
  .line 449
    iget-wide v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->appendOffset:J
    return-wide v0
.end method

.method public getBceContentSha256()Ljava/lang/String;
  .registers 2
  .line 189
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->bceContentSha256:Ljava/lang/String;
    return-object v0
.end method

.method public getCacheControl()Ljava/lang/String;
  .registers 2
  .line 465
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->cacheControl:Ljava/lang/String;
    return-object v0
.end method

.method public getContentDisposition()Ljava/lang/String;
  .registers 2
  .line 210
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentDisposition:Ljava/lang/String;
    return-object v0
.end method

.method public getContentEncoding()Ljava/lang/String;
  .registers 2
  .line 233
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentEncoding:Ljava/lang/String;
    return-object v0
.end method

.method public getContentLength()J
  .registers 3
  .line 256
    iget-wide v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentLength:J
    return-wide v0
.end method

.method public getContentMd5()Ljava/lang/String;
  .registers 2
  .line 280
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentMd5:Ljava/lang/String;
    return-object v0
.end method

.method public getContentRange()Ljava/lang/String;
  .registers 2
  .line 180
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentRange:Ljava/lang/String;
    return-object v0
.end method

.method public getContentType()Ljava/lang/String;
  .registers 2
  .line 306
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentType:Ljava/lang/String;
    return-object v0
.end method

.method public getETag()Ljava/lang/String;
  .registers 2
  .line 336
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->eTag:Ljava/lang/String;
    return-object v0
.end method

.method public getExpires()Ljava/lang/String;
  .registers 2
  .line 441
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->expires:Ljava/lang/String;
    return-object v0
.end method

.method public getInstanceLength()J
  .registers 3
  .line 362
    iget-wide v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->instanceLength:J
    return-wide v0
.end method

.method public getLastModified()Ljava/util/Date;
  .registers 2
  .line 384
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->lastModified:Ljava/util/Date;
    return-object v0
.end method

.method public getObjectType()Ljava/lang/String;
  .registers 2
  .line 457
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->objectType:Ljava/lang/String;
    return-object v0
.end method

.method public getStorageClass()Ljava/lang/String;
  .registers 2
  .line 473
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->storageClass:Ljava/lang/String;
    return-object v0
.end method

.method public getUserMetaDataOf(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 162
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->userMetadata:Ljava/util/Map;
    if-nez v0, :L0
    const/4 p1, 0
    return-object p1
  :L0
    invoke-interface { v0, p1 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    return-object p1
.end method

.method public getUserMetadata()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 131
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->userMetadata:Ljava/util/Map;
    return-object v0
.end method

.method public setAppendOffset(J)V
  .registers 3
  .line 453
    iput-wide p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->appendOffset:J
    return-void
.end method

.method public setBceContentSha256(Ljava/lang/String;)V
  .registers 2
  .line 198
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->bceContentSha256:Ljava/lang/String;
    return-void
.end method

.method public setCacheControl(Ljava/lang/String;)V
  .registers 2
  .line 469
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->cacheControl:Ljava/lang/String;
    return-void
.end method

.method public setContentDisposition(Ljava/lang/String;)V
  .registers 2
  .line 221
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentDisposition:Ljava/lang/String;
    return-void
.end method

.method public setContentEncoding(Ljava/lang/String;)V
  .registers 2
  .line 245
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentEncoding:Ljava/lang/String;
    return-void
.end method

.method public setContentLength(J)V
  .registers 3
  .line 267
    iput-wide p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentLength:J
    return-void
.end method

.method public setContentMd5(Ljava/lang/String;)V
  .registers 2
  .line 294
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentMd5:Ljava/lang/String;
    return-void
.end method

.method public setContentRange(Ljava/lang/String;)V
  .registers 2
  .line 171
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentRange:Ljava/lang/String;
    return-void
.end method

.method public setContentType(Ljava/lang/String;)V
  .registers 2
  .line 318
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentType:Ljava/lang/String;
    return-void
.end method

.method public setETag(Ljava/lang/String;)V
  .registers 2
  .line 354
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->eTag:Ljava/lang/String;
    return-void
.end method

.method public setExpires(Ljava/lang/String;)V
  .registers 2
  .line 445
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->expires:Ljava/lang/String;
    return-void
.end method

.method public setInstanceLength(J)V
  .registers 3
  .line 371
    iput-wide p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->instanceLength:J
    return-void
.end method

.method public setLastModified(Ljava/util/Date;)V
  .registers 2
  .line 396
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->lastModified:Ljava/util/Date;
    return-void
.end method

.method public setObjectType(Ljava/lang/String;)V
  .registers 2
  .line 461
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->objectType:Ljava/lang/String;
    return-void
.end method

.method public setStorageClass(Ljava/lang/String;)V
  .registers 2
  .line 477
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->storageClass:Ljava/lang/String;
    return-void
.end method

.method public setUserMetadata(Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 141
    const-string/jumbo v0, "userMetadata should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 142
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->userMetadata:Ljava/util/Map;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 8
  .line 401
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "ObjectMetadata [userMetadata="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
  .line 402
    iget-object v1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->userMetadata:Ljava/util/Map;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
  .line 403
    iget-object v1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->bceContentSha256:Ljava/lang/String;
    if-eqz v1, :L0
  .line 404
    const-string v1, ", bceContentSha256="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->bceContentSha256:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L0
  .line 406
    iget-object v1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentDisposition:Ljava/lang/String;
    if-eqz v1, :L1
  .line 407
    const-string v1, ", contentDisposition="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentDisposition:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L1
  .line 409
    iget-object v1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentEncoding:Ljava/lang/String;
    if-eqz v1, :L2
  .line 410
    const-string v1, ", contentEncoding="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentEncoding:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L2
  .line 412
    iget-wide v1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentLength:J
    const-wide/16 v3, 0
    cmp-long v1, v1, v3
    if-ltz v1, :L3
  .line 413
    const-string v1, ", contentLength="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-wide v5, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentLength:J
    invoke-virtual { v1, v5, v6 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
  :L3
  .line 415
    iget-object v1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentMd5:Ljava/lang/String;
    if-eqz v1, :L4
  .line 416
    const-string v1, ", contentMd5="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentMd5:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L4
  .line 418
    iget-object v1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentType:Ljava/lang/String;
    if-eqz v1, :L5
  .line 419
    const-string v1, ", contentType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->contentType:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L5
  .line 421
    iget-object v1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->eTag:Ljava/lang/String;
    if-eqz v1, :L6
  .line 422
    const-string v1, ", eTag="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->eTag:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L6
  .line 424
    iget-wide v1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->instanceLength:J
    cmp-long v1, v1, v3
    if-ltz v1, :L7
  .line 425
    const-string v1, ", instanceLength="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-wide v2, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->instanceLength:J
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
  :L7
  .line 427
    iget-object v1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->lastModified:Ljava/util/Date;
    if-eqz v1, :L8
  .line 428
    const-string v1, ", lastModified="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->lastModified:Ljava/util/Date;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
  :L8
  .line 430
    iget-object v1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->cacheControl:Ljava/lang/String;
    if-eqz v1, :L9
  .line 431
    const-string v1, ", cacheControl="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->cacheControl:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L9
  .line 433
    iget-object v1, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->storageClass:Ljava/lang/String;
    if-eqz v1, :L10
  .line 434
    const-string v1, ", storageClass="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    iget-object v2, p0, Lcom/baidubce/services/bos/model/ObjectMetadata;->storageClass:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
  :L10
    const/16 v1, 93
  .line 436
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
  .line 437
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
