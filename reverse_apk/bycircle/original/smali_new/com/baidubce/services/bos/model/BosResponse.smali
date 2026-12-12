.class public Lcom/baidubce/services/bos/model/BosResponse;
.super Lcom/baidubce/model/AbstractBceResponse;
.source "BosResponse.java"

.method public constructor <init>()V
  .registers 2
  .line 18
    invoke-direct { p0 }, Lcom/baidubce/model/AbstractBceResponse;-><init>()V
  .line 19
    new-instance v0, Lcom/baidubce/services/bos/model/BosResponseMetadata;
    invoke-direct { v0 }, Lcom/baidubce/services/bos/model/BosResponseMetadata;-><init>()V
    iput-object v0, p0, Lcom/baidubce/services/bos/model/BosResponse;->metadata:Lcom/baidubce/BceResponseMetadata;
    return-void
.end method

.method public bridge synthetic getMetadata()Lcom/baidubce/BceResponseMetadata;
  .registers 2
  .line 17
    invoke-virtual { p0 }, Lcom/baidubce/services/bos/model/BosResponse;->getMetadata()Lcom/baidubce/services/bos/model/BosResponseMetadata;
    move-result-object v0
    return-object v0
.end method

.method public getMetadata()Lcom/baidubce/services/bos/model/BosResponseMetadata;
  .registers 2
  .line 24
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BosResponse;->metadata:Lcom/baidubce/BceResponseMetadata;
    check-cast v0, Lcom/baidubce/services/bos/model/BosResponseMetadata;
    return-object v0
.end method
