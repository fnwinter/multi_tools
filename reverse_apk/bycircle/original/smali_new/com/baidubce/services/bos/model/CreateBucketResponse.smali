.class public Lcom/baidubce/services/bos/model/CreateBucketResponse;
.super Ljava/lang/Object;
.source "CreateBucketResponse.java"

.field private location:Ljava/lang/String;

.field private name:Ljava/lang/String;

.method public constructor <init>()V
  .registers 2
  .line 15
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 20
    iput-object v0, p0, Lcom/baidubce/services/bos/model/CreateBucketResponse;->name:Ljava/lang/String;
  .line 25
    iput-object v0, p0, Lcom/baidubce/services/bos/model/CreateBucketResponse;->location:Ljava/lang/String;
    return-void
.end method

.method public getLocation()Ljava/lang/String;
  .registers 2
  .line 36
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CreateBucketResponse;->location:Ljava/lang/String;
    return-object v0
.end method

.method public getName()Ljava/lang/String;
  .registers 2
  .line 28
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CreateBucketResponse;->name:Ljava/lang/String;
    return-object v0
.end method

.method public setLocation(Ljava/lang/String;)V
  .registers 2
  .line 40
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CreateBucketResponse;->location:Ljava/lang/String;
    return-void
.end method

.method public setName(Ljava/lang/String;)V
  .registers 2
  .line 32
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CreateBucketResponse;->name:Ljava/lang/String;
    return-void
.end method
