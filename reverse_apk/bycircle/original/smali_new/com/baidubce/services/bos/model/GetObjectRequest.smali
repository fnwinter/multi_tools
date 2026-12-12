.class public Lcom/baidubce/services/bos/model/GetObjectRequest;
.super Lcom/baidubce/services/bos/model/GenericObjectRequest;
.source "GetObjectRequest.java"

.field private range:[J

.method public constructor <init>()V
  .registers 1
  .line 37
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/GenericObjectRequest;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 47
    invoke-direct { p0, p1, p2 }, Lcom/baidubce/services/bos/model/GenericObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method public getRange()[J
  .registers 2
  .line 98
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GetObjectRequest;->range:[J
    if-nez v0, :L0
    const/4 v0, 0
    return-object v0
  :L0
    invoke-virtual { v0 }, [J->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [J
    return-object v0
.end method

.method public setRange(JJ)V
  .registers 9
    const-wide/16 v0, 0
    cmp-long v0, p1, v0
    const/4 v1, 1
    const/4 v2, 0
    if-ltz v0, :L0
    move v0, v1
    goto :L1
  :L0
    move v0, v2
  :L1
  .line 115
    const-string v3, "start should be non-negative."
    invoke-static { v0, v3 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
    cmp-long v0, p1, p3
    if-gtz v0, :L2
    move v0, v1
    goto :L3
  :L2
    move v0, v2
  :L3
  .line 116
    const-string v3, "start should not be greater than end"
    invoke-static { v0, v3 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
    const/4 v0, 2
  .line 117
    new-array v0, v0, [J
    aput-wide p1, v0, v2
    aput-wide p3, v0, v1
    iput-object v0, p0, Lcom/baidubce/services/bos/model/GetObjectRequest;->range:[J
    return-void
.end method

.method public bridge synthetic withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericBucketRequest;
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GetObjectRequest;->withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GetObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GetObjectRequest;
  .registers 2
  .line 65
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GetObjectRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GenericObjectRequest;
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GetObjectRequest;->withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GetObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GetObjectRequest;
  .registers 2
  .line 78
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GetObjectRequest;->setKey(Ljava/lang/String;)V
    return-object p0
.end method

.method public withRange(JJ)Lcom/baidubce/services/bos/model/GetObjectRequest;
  .registers 5
  .line 136
    invoke-virtual { p0, p1, p2, p3, p4 }, Lcom/baidubce/services/bos/model/GetObjectRequest;->setRange(JJ)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 29
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GetObjectRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/GetObjectRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/GetObjectRequest;
  .registers 2
  .line 52
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GetObjectRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method
