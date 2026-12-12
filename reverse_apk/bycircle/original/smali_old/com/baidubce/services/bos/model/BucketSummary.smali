.class public Lcom/baidubce/services/bos/model/BucketSummary;
.super Ljava/lang/Object;
.source "BucketSummary.java"

.field private creationDate:Ljava/util/Date;

.field private location:Ljava/lang/String;

.field private name:Ljava/lang/String;

.method public constructor <init>()V
  .registers 2
  .line 46
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 34
    iput-object v0, p0, Lcom/baidubce/services/bos/model/BucketSummary;->name:Ljava/lang/String;
  .line 39
    iput-object v0, p0, Lcom/baidubce/services/bos/model/BucketSummary;->creationDate:Ljava/util/Date;
  .line 41
    iput-object v0, p0, Lcom/baidubce/services/bos/model/BucketSummary;->location:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 55
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 39
    iput-object v0, p0, Lcom/baidubce/services/bos/model/BucketSummary;->creationDate:Ljava/util/Date;
  .line 56
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BucketSummary;->name:Ljava/lang/String;
  .line 57
    iput-object p2, p0, Lcom/baidubce/services/bos/model/BucketSummary;->location:Ljava/lang/String;
    return-void
.end method

.method public getCreationDate()Ljava/util/Date;
  .registers 2
  .line 85
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BucketSummary;->creationDate:Ljava/util/Date;
    return-object v0
.end method

.method public getLocation()Ljava/lang/String;
  .registers 2
  .line 89
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BucketSummary;->location:Ljava/lang/String;
    return-object v0
.end method

.method public getName()Ljava/lang/String;
  .registers 2
  .line 66
    iget-object v0, p0, Lcom/baidubce/services/bos/model/BucketSummary;->name:Ljava/lang/String;
    return-object v0
.end method

.method public setCreationDate(Ljava/util/Date;)V
  .registers 2
  .line 102
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BucketSummary;->creationDate:Ljava/util/Date;
    return-void
.end method

.method public setLocation(Ljava/lang/String;)V
  .registers 2
  .line 93
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BucketSummary;->location:Ljava/lang/String;
    return-void
.end method

.method public setName(Ljava/lang/String;)V
  .registers 2
  .line 76
    iput-object p1, p0, Lcom/baidubce/services/bos/model/BucketSummary;->name:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 107
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Bucket [name="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidubce/services/bos/model/BucketSummary;->name:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", creationDate="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/services/bos/model/BucketSummary;->creationDate:Ljava/util/Date;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
