.class public Lcom/baidubce/services/bos/model/GetBucketAclResponse;
.super Lcom/baidubce/services/bos/model/BosResponse;
.source "GetBucketAclResponse.java"

.field public final static MAX_SUPPORTED_ACL_VERSION:I = 1

.field private accessControlList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Grant;",
      ">;"
    }
  .end annotation
.end field

.field private owner:Lcom/baidubce/services/bos/model/Grantee;

.field private version:I

.method public constructor <init>()V
  .registers 2
  .line 17
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/BosResponse;-><init>()V
    const/4 v0, 1
  .line 22
    iput v0, p0, Lcom/baidubce/services/bos/model/GetBucketAclResponse;->version:I
    return-void
.end method

.method public getAccessControlList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Grant;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 72
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GetBucketAclResponse;->accessControlList:Ljava/util/List;
    return-object v0
.end method

.method public getOwner()Lcom/baidubce/services/bos/model/Grantee;
  .registers 2
  .line 54
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GetBucketAclResponse;->owner:Lcom/baidubce/services/bos/model/Grantee;
    return-object v0
.end method

.method public getVersion()I
  .registers 2
  .line 38
    iget v0, p0, Lcom/baidubce/services/bos/model/GetBucketAclResponse;->version:I
    return v0
.end method

.method public setAccessControlList(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Grant;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 81
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GetBucketAclResponse;->accessControlList:Ljava/util/List;
    return-void
.end method

.method public setOwner(Lcom/baidubce/services/bos/model/Grantee;)V
  .registers 2
  .line 63
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GetBucketAclResponse;->owner:Lcom/baidubce/services/bos/model/Grantee;
    return-void
.end method

.method public setVersion(I)V
  .registers 2
  .line 45
    iput p1, p0, Lcom/baidubce/services/bos/model/GetBucketAclResponse;->version:I
    return-void
.end method
