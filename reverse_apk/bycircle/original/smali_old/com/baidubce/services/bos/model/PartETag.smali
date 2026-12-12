.class public Lcom/baidubce/services/bos/model/PartETag;
.super Ljava/lang/Object;
.source "PartETag.java"

.field private eTag:Ljava/lang/String;

.field private partNumber:I

.method public constructor <init>()V
  .registers 1
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
  .registers 3
  .line 40
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 41
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/PartETag;->setPartNumber(I)V
  .line 42
    invoke-virtual { p0, p2 }, Lcom/baidubce/services/bos/model/PartETag;->setETag(Ljava/lang/String;)V
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
    const/4 v1, 0
    if-nez p1, :L1
    return v1
  :L1
  .line 122
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    if-eq v2, v3, :L2
    return v1
  :L2
  .line 125
    check-cast p1, Lcom/baidubce/services/bos/model/PartETag;
  .line 126
    iget-object v2, p0, Lcom/baidubce/services/bos/model/PartETag;->eTag:Ljava/lang/String;
    if-nez v2, :L3
  .line 127
    iget-object v2, p1, Lcom/baidubce/services/bos/model/PartETag;->eTag:Ljava/lang/String;
    if-eqz v2, :L4
    return v1
  :L3
  .line 130
    iget-object v3, p1, Lcom/baidubce/services/bos/model/PartETag;->eTag:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L4
    return v1
  :L4
  .line 133
    iget v2, p0, Lcom/baidubce/services/bos/model/PartETag;->partNumber:I
    iget p1, p1, Lcom/baidubce/services/bos/model/PartETag;->partNumber:I
    if-eq v2, p1, :L5
    return v1
  :L5
    return v0
.end method

.method public getETag()Ljava/lang/String;
  .registers 2
  .line 81
    iget-object v0, p0, Lcom/baidubce/services/bos/model/PartETag;->eTag:Ljava/lang/String;
    return-object v0
.end method

.method public getPartNumber()I
  .registers 2
  .line 51
    iget v0, p0, Lcom/baidubce/services/bos/model/PartETag;->partNumber:I
    return v0
.end method

.method public hashCode()I
  .registers 3
  .line 109
    iget-object v0, p0, Lcom/baidubce/services/bos/model/PartETag;->eTag:Ljava/lang/String;
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
  :L1
    const/16 v1, 31
    add-int/2addr v0, v1
    mul-int/2addr v0, v1
  .line 110
    iget v1, p0, Lcom/baidubce/services/bos/model/PartETag;->partNumber:I
    add-int/2addr v0, v1
    return v0
.end method

.method public setETag(Ljava/lang/String;)V
  .registers 2
  .line 90
    iput-object p1, p0, Lcom/baidubce/services/bos/model/PartETag;->eTag:Ljava/lang/String;
    return-void
.end method

.method public setPartNumber(I)V
  .registers 2
  .line 60
    iput p1, p0, Lcom/baidubce/services/bos/model/PartETag;->partNumber:I
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 141
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "PartETag [partNumber="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/baidubce/services/bos/model/PartETag;->partNumber:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", eTag="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/services/bos/model/PartETag;->eTag:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public withETag(Ljava/lang/String;)Lcom/baidubce/services/bos/model/PartETag;
  .registers 2
  .line 101
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/PartETag;->setETag(Ljava/lang/String;)V
    return-object p0
.end method

.method public withPartNumber(I)Lcom/baidubce/services/bos/model/PartETag;
  .registers 2
  .line 71
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/PartETag;->setPartNumber(I)V
    return-object p0
.end method
