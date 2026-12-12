.class public Lcom/baidubce/model/AbstractBceResponse;
.super Ljava/lang/Object;
.source "AbstractBceResponse.java"

.field protected metadata:Lcom/baidubce/BceResponseMetadata;

.method public constructor <init>()V
  .registers 2
  .line 22
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 23
    new-instance v0, Lcom/baidubce/BceResponseMetadata;
    invoke-direct { v0 }, Lcom/baidubce/BceResponseMetadata;-><init>()V
    iput-object v0, p0, Lcom/baidubce/model/AbstractBceResponse;->metadata:Lcom/baidubce/BceResponseMetadata;
    return-void
.end method

.method public getMetadata()Lcom/baidubce/BceResponseMetadata;
  .registers 2
  .line 26
    iget-object v0, p0, Lcom/baidubce/model/AbstractBceResponse;->metadata:Lcom/baidubce/BceResponseMetadata;
    return-object v0
.end method
