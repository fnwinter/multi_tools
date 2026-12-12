.class public Lcom/baidubce/services/bos/model/GetBucketLocationResponse;
.super Lcom/baidubce/services/bos/model/BosResponse;
.source "GetBucketLocationResponse.java"

.field private locationConstraint:Ljava/lang/String;

.method public constructor <init>()V
  .registers 2
  .line 7
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/BosResponse;-><init>()V
  .line 8
    const-string v0, ""
    iput-object v0, p0, Lcom/baidubce/services/bos/model/GetBucketLocationResponse;->locationConstraint:Ljava/lang/String;
    return-void
.end method

.method public getLocationConstraint()Ljava/lang/String;
  .registers 2
  .line 11
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GetBucketLocationResponse;->locationConstraint:Ljava/lang/String;
    return-object v0
.end method

.method public setLocationConstraint(Ljava/lang/String;)V
  .registers 2
  .line 15
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GetBucketLocationResponse;->locationConstraint:Ljava/lang/String;
    return-void
.end method
