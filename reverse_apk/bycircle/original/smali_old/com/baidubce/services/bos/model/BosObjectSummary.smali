.class public Lcom/baidubce/services/bos/model/BosObjectSummary;
.super Ljava/lang/Object;
.source "BosObjectSummary.java"

.field protected bucketName:Ljava/lang/String;

.field protected eTag:Ljava/lang/String;

.field protected key:Ljava/lang/String;

.field protected lastModified:Ljava/util/Date;

.field protected owner:Lcom/baidubce/model/User;

.field protected size:J

.field protected storageClass:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public getBucketName()Ljava/lang/String;
  .registers 2
  .line 67
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->bucketName:Ljava/lang/String;
    return-object v0
.end method

.method public getETag()Ljava/lang/String;
  .registers 2
  .line 103
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->eTag:Ljava/lang/String;
    return-object v0
.end method

.method public getKey()Ljava/lang/String;
  .registers 2
  .line 85
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->key:Ljava/lang/String;
    return-object v0
.end method

.method public getLastModified()Ljava/util/Date;
  .registers 2
  .line 139
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->lastModified:Ljava/util/Date;
    return-object v0
.end method

.method public getOwner()Lcom/baidubce/model/User;
  .registers 2
  .line 157
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->owner:Lcom/baidubce/model/User;
    return-object v0
.end method

.method public getSize()J
  .registers 3
  .line 121
    iget-wide v0, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->size:J
    return-wide v0
.end method

.method public getStorageClass()Ljava/lang/String;
  .registers 2
  .line 175
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->storageClass:Ljava/lang/String;
    return-object v0
.end method

.method public setBucketName(Ljava/lang/String;)V
  .registers 2
  .line 76
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->bucketName:Ljava/lang/String;
    return-void
.end method

.method public setETag(Ljava/lang/String;)V
  .registers 2
  .line 112
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->eTag:Ljava/lang/String;
    return-void
.end method

.method public setKey(Ljava/lang/String;)V
  .registers 2
  .line 94
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->key:Ljava/lang/String;
    return-void
.end method

.method public setLastModified(Ljava/util/Date;)V
  .registers 2
  .line 148
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->lastModified:Ljava/util/Date;
    return-void
.end method

.method public setOwner(Lcom/baidubce/model/User;)V
  .registers 2
  .line 166
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->owner:Lcom/baidubce/model/User;
    return-void
.end method

.method public setSize(J)V
  .registers 3
  .line 130
    iput-wide p1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->size:J
    return-void
.end method

.method public setStorageClass(Ljava/lang/String;)V
  .registers 2
  .line 184
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->storageClass:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 4
  .line 189
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "BosObjectSummary [\n  bucketName="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->bucketName:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  key="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->key:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  eTag="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->eTag:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  size="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->size:J
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  lastModified="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->lastModified:Ljava/util/Date;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  owner="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->owner:Lcom/baidubce/model/User;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  storageClass="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/services/bos/model/BosObjectSummary;->storageClass:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "\n]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
