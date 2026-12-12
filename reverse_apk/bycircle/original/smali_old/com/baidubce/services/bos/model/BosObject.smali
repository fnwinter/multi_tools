.class public Lcom/baidubce/services/bos/model/BosObject;
.super Ljava/lang/Object;
.implements Ljava/io/Closeable;
.source "BosObject.java"

.field private bucketName:Ljava/lang/String;

.field private key:Ljava/lang/String;

.field private objectContent:Lcom/baidubce/services/bos/BosObjectInputStream;

.field private objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;

.method public constructor <init>()V
  .registers 2
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 29
    iput-object v0, p0, Lcom/baidubce/services/bos/model/BosObject;->bucketName:Ljava/lang/String;
  .line 34
    iput-object v0, p0, Lcom/baidubce/services/bos/model/BosObject;->key:Ljava/lang/String;
  .line 39
    new-instance v0, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
    iput-object v0, p0, Lcom/baidubce/services/bos/model/BosObject;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public close()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 129
    invoke-virtual { p0 }, Lcom/baidubce/services/bos/model/BosObject;->getObjectContent()Lcom/baidubce/services/bos/BosObjectInputStream;
    move-result-object v0
    if-eqz v0, :L0
  .line 130
    invoke-virtual { p0 }, Lcom/baidubce/services/bos/model/BosObject;->getObjectContent()Lcom/baidubce/services/bos/BosObjectInputStream;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidubce/services/bos/BosObjectInputStream;->close()V
  :L0
    return-void
.end method

.method public getBucketName()Ljava/lang/String;
  .registers 2
  .line 52
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BosObject;->bucketName:Ljava/lang/String;
    return-object v0
.end method

.method public getKey()Ljava/lang/String;
  .registers 2
  .line 70
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BosObject;->key:Ljava/lang/String;
    return-object v0
.end method

.method public getObjectContent()Lcom/baidubce/services/bos/BosObjectInputStream;
  .registers 2
  .line 109
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BosObject;->objectContent:Lcom/baidubce/services/bos/BosObjectInputStream;
    return-object v0
.end method

.method public getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
  .registers 2
  .line 90
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BosObject;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-object v0
.end method

.method public setBucketName(Ljava/lang/String;)V
  .registers 2
  .line 61
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BosObject;->bucketName:Ljava/lang/String;
    return-void
.end method

.method public setKey(Ljava/lang/String;)V
  .registers 2
  .line 79
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BosObject;->key:Ljava/lang/String;
    return-void
.end method

.method public setObjectContent(Lcom/baidubce/services/bos/BosObjectInputStream;)V
  .registers 2
  .line 118
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BosObject;->objectContent:Lcom/baidubce/services/bos/BosObjectInputStream;
    return-void
.end method

.method public setObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 2
  .line 99
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BosObject;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 123
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "BosObject [bucketName="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidubce/services/bos/model/BosObject;->bucketName:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", key="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/services/bos/model/BosObject;->key:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", metadata="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/services/bos/model/BosObject;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
