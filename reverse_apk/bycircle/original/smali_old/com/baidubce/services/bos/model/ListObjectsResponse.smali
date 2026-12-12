.class public Lcom/baidubce/services/bos/model/ListObjectsResponse;
.super Lcom/baidubce/services/bos/model/BosResponse;
.source "ListObjectsResponse.java"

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

.field private contents:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/BosObjectSummary;",
      ">;"
    }
  .end annotation
.end field

.field private delimiter:Ljava/lang/String;

.field private isTruncated:Z

.field private marker:Ljava/lang/String;

.field private maxKeys:I

.field private nextMarker:Ljava/lang/String;

.field private prefix:Ljava/lang/String;

.method public constructor <init>()V
  .registers 2
  .line 23
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/BosResponse;-><init>()V
  .line 50
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->contents:Ljava/util/List;
    return-void
.end method

.method public getBucketName()Ljava/lang/String;
  .registers 2
  .line 151
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->bucketName:Ljava/lang/String;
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
  .line 106
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->commonPrefixes:Ljava/util/List;
    return-object v0
.end method

.method public getContents()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/BosObjectSummary;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 80
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->contents:Ljava/util/List;
    return-object v0
.end method

.method public getDelimiter()Ljava/lang/String;
  .registers 2
  .line 247
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->delimiter:Ljava/lang/String;
    return-object v0
.end method

.method public getMarker()Ljava/lang/String;
  .registers 2
  .line 196
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->marker:Ljava/lang/String;
    return-object v0
.end method

.method public getMaxKeys()I
  .registers 2
  .line 219
    iget v0, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->maxKeys:I
    return v0
.end method

.method public getNextMarker()Ljava/lang/String;
  .registers 2
  .line 131
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->nextMarker:Ljava/lang/String;
    return-object v0
.end method

.method public getPrefix()Ljava/lang/String;
  .registers 2
  .line 175
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->prefix:Ljava/lang/String;
    return-object v0
.end method

.method public isTruncated()Z
  .registers 2
  .line 267
    iget-boolean v0, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->isTruncated:Z
    return v0
.end method

.method public setBucketName(Ljava/lang/String;)V
  .registers 2
  .line 161
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->bucketName:Ljava/lang/String;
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
  .line 116
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->commonPrefixes:Ljava/util/List;
    return-void
.end method

.method public setContents(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/BosObjectSummary;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 90
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->contents:Ljava/util/List;
    return-void
.end method

.method public setDelimiter(Ljava/lang/String;)V
  .registers 2
  .line 256
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->delimiter:Ljava/lang/String;
    return-void
.end method

.method public setMarker(Ljava/lang/String;)V
  .registers 2
  .line 205
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->marker:Ljava/lang/String;
    return-void
.end method

.method public setMaxKeys(I)V
  .registers 2
  .line 230
    iput p1, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->maxKeys:I
    return-void
.end method

.method public setNextMarker(Ljava/lang/String;)V
  .registers 2
  .line 142
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->nextMarker:Ljava/lang/String;
    return-void
.end method

.method public setPrefix(Ljava/lang/String;)V
  .registers 2
  .line 184
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->prefix:Ljava/lang/String;
    return-void
.end method

.method public setTruncated(Z)V
  .registers 2
  .line 278
    iput-boolean p1, p0, Lcom/baidubce/services/bos/model/ListObjectsResponse;->isTruncated:Z
    return-void
.end method
