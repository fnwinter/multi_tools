.class public Lcom/baidubce/services/bos/model/ListPartsResponse;
.super Lcom/baidubce/services/bos/model/BosResponse;
.source "ListPartsResponse.java"

.field private bucketName:Ljava/lang/String;

.field private initiated:Ljava/util/Date;

.field private isTruncated:Z

.field private key:Ljava/lang/String;

.field private maxParts:Ljava/lang/Integer;

.field private nextPartNumberMarker:I

.field private owner:Lcom/baidubce/model/User;

.field private partNumberMarker:I

.field private parts:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/PartSummary;",
      ">;"
    }
  .end annotation
.end field

.field private storageClass:Ljava/lang/String;

.field private uploadId:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/BosResponse;-><init>()V
    return-void
.end method

.method public getBucketName()Ljava/lang/String;
  .registers 2
  .line 92
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->bucketName:Ljava/lang/String;
    return-object v0
.end method

.method public getInitiated()Ljava/util/Date;
  .registers 2
  .line 172
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->initiated:Ljava/util/Date;
    return-object v0
.end method

.method public getKey()Ljava/lang/String;
  .registers 2
  .line 112
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->key:Ljava/lang/String;
    return-object v0
.end method

.method public getMaxParts()Ljava/lang/Integer;
  .registers 2
  .line 232
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->maxParts:Ljava/lang/Integer;
    return-object v0
.end method

.method public getNextPartNumberMarker()I
  .registers 2
  .line 213
    iget v0, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->nextPartNumberMarker:I
    return v0
.end method

.method public getOwner()Lcom/baidubce/model/User;
  .registers 2
  .line 154
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->owner:Lcom/baidubce/model/User;
    return-object v0
.end method

.method public getPartNumberMarker()I
  .registers 2
  .line 192
    iget v0, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->partNumberMarker:I
    return v0
.end method

.method public getParts()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/PartSummary;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 270
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->parts:Ljava/util/List;
    if-nez v0, :L0
  .line 271
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->parts:Ljava/util/List;
  :L0
  .line 273
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->parts:Ljava/util/List;
    return-object v0
.end method

.method public getStorageClass()Ljava/lang/String;
  .registers 2
  .line 292
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->storageClass:Ljava/lang/String;
    return-object v0
.end method

.method public getUploadId()Ljava/lang/String;
  .registers 2
  .line 134
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->uploadId:Ljava/lang/String;
    return-object v0
.end method

.method public isTruncated()Z
  .registers 2
  .line 251
    iget-boolean v0, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->isTruncated:Z
    return v0
.end method

.method public setBucketName(Ljava/lang/String;)V
  .registers 2
  .line 101
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->bucketName:Ljava/lang/String;
    return-void
.end method

.method public setInitiated(Ljava/util/Date;)V
  .registers 2
  .line 181
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->initiated:Ljava/util/Date;
    return-void
.end method

.method public setKey(Ljava/lang/String;)V
  .registers 2
  .line 123
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->key:Ljava/lang/String;
    return-void
.end method

.method public setMaxParts(I)V
  .registers 2
  .line 242
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->maxParts:Ljava/lang/Integer;
    return-void
.end method

.method public setNextPartNumberMarker(I)V
  .registers 2
  .line 223
    iput p1, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->nextPartNumberMarker:I
    return-void
.end method

.method public setOwner(Lcom/baidubce/model/User;)V
  .registers 2
  .line 163
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->owner:Lcom/baidubce/model/User;
    return-void
.end method

.method public setPartNumberMarker(I)V
  .registers 2
  .line 203
    iput p1, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->partNumberMarker:I
    return-void
.end method

.method public setParts(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/PartSummary;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 282
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->parts:Ljava/util/List;
    return-void
.end method

.method public setStorageClass(Ljava/lang/String;)V
  .registers 2
  .line 302
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->storageClass:Ljava/lang/String;
    return-void
.end method

.method public setTruncated(Z)V
  .registers 2
  .line 261
    iput-boolean p1, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->isTruncated:Z
    return-void
.end method

.method public setUploadId(Ljava/lang/String;)V
  .registers 2
  .line 145
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListPartsResponse;->uploadId:Ljava/lang/String;
    return-void
.end method
