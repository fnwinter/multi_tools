.class public Lcom/baidubce/services/bos/model/ListBucketsResponse;
.super Lcom/baidubce/services/bos/model/BosResponse;
.source "ListBucketsResponse.java"

.field private buckets:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/BucketSummary;",
      ">;"
    }
  .end annotation
.end field

.field private owner:Lcom/baidubce/model/User;

.method public constructor <init>()V
  .registers 2
  .line 22
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/BosResponse;-><init>()V
  .line 32
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/baidubce/services/bos/model/ListBucketsResponse;->buckets:Ljava/util/List;
    return-void
.end method

.method public getBuckets()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/BucketSummary;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 43
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListBucketsResponse;->buckets:Ljava/util/List;
    return-object v0
.end method

.method public getOwner()Lcom/baidubce/model/User;
  .registers 2
  .line 35
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ListBucketsResponse;->owner:Lcom/baidubce/model/User;
    return-object v0
.end method

.method public setBuckets(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/BucketSummary;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 47
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListBucketsResponse;->buckets:Ljava/util/List;
    return-void
.end method

.method public setOwner(Lcom/baidubce/model/User;)V
  .registers 2
  .line 39
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ListBucketsResponse;->owner:Lcom/baidubce/model/User;
    return-void
.end method
