.class public Lcom/baidubce/services/bos/model/SetBucketAclRequest;
.super Lcom/baidubce/services/bos/model/GenericBucketRequest;
.source "SetBucketAclRequest.java"

.field private accessControlList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Grant;",
      ">;"
    }
  .end annotation
.end field

.field private cannedAcl:Lcom/baidubce/services/bos/model/CannedAccessControlList;

.method public constructor <init>(Ljava/lang/String;Lcom/baidubce/services/bos/model/CannedAccessControlList;)V
  .registers 3
  .line 43
    invoke-direct { p0, p1 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;-><init>(Ljava/lang/String;)V
  .line 44
    invoke-virtual { p0, p2 }, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->setCannedAcl(Lcom/baidubce/services/bos/model/CannedAccessControlList;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Grant;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 56
    invoke-direct { p0, p1 }, Lcom/baidubce/services/bos/model/GenericBucketRequest;-><init>(Ljava/lang/String;)V
  .line 57
    invoke-virtual { p0, p2 }, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->setAccessControlList(Ljava/util/List;)V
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
  .line 115
    iget-object v0, p0, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->accessControlList:Ljava/util/List;
    return-object v0
.end method

.method public getCannedAcl()Lcom/baidubce/services/bos/model/CannedAccessControlList;
  .registers 2
  .line 80
    iget-object v0, p0, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->cannedAcl:Lcom/baidubce/services/bos/model/CannedAccessControlList;
    return-object v0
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
  .line 126
    iput-object p1, p0, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->accessControlList:Ljava/util/List;
    return-void
.end method

.method public setCannedAcl(Lcom/baidubce/services/bos/model/CannedAccessControlList;)V
  .registers 2
  .line 91
    iput-object p1, p0, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->cannedAcl:Lcom/baidubce/services/bos/model/CannedAccessControlList;
    return-void
.end method

.method public withAccessControlList(Ljava/util/List;)Lcom/baidubce/services/bos/model/SetBucketAclRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Grant;",
      ">;)",
      "Lcom/baidubce/services/bos/model/SetBucketAclRequest;"
    }
  .end annotation
  .registers 2
  .line 137
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->setAccessControlList(Ljava/util/List;)V
    return-object p0
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 22
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/SetBucketAclRequest;
    move-result-object p1
    return-object p1
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/SetBucketAclRequest;
  .registers 2
  .line 68
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public withCannedAcl(Lcom/baidubce/services/bos/model/CannedAccessControlList;)Lcom/baidubce/services/bos/model/SetBucketAclRequest;
  .registers 2
  .line 102
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->setCannedAcl(Lcom/baidubce/services/bos/model/CannedAccessControlList;)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 22
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/SetBucketAclRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/SetBucketAclRequest;
  .registers 2
  .line 62
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/SetBucketAclRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method
