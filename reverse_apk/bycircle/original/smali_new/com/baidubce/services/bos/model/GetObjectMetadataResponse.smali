.class public Lcom/baidubce/services/bos/model/GetObjectMetadataResponse;
.super Lcom/baidubce/services/bos/model/BosResponse;
.source "GetObjectMetadataResponse.java"

.field private objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;

.method public constructor <init>()V
  .registers 2
  .line 15
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/BosResponse;-><init>()V
  .line 17
    new-instance v0, Lcom/baidubce/services/bos/model/ObjectMetadata;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/ObjectMetadata;-><init>()V
    iput-object v0, p0, Lcom/baidubce/services/bos/model/GetObjectMetadataResponse;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method

.method public getObjectMetadata()Lcom/baidubce/services/bos/model/ObjectMetadata;
  .registers 2
  .line 20
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GetObjectMetadataResponse;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-object v0
.end method

.method public setObjectMetadata(Lcom/baidubce/services/bos/model/ObjectMetadata;)V
  .registers 2
  .line 24
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GetObjectMetadataResponse;->objectMetadata:Lcom/baidubce/services/bos/model/ObjectMetadata;
    return-void
.end method
