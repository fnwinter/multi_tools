.class public Lcom/baidubce/services/bos/model/CopyObjectResponse;
.super Lcom/baidubce/services/bos/model/BosResponse;
.source "CopyObjectResponse.java"

.field private eTag:Ljava/lang/String;

.field private lastModified:Ljava/util/Date;

.method public constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/BosResponse;-><init>()V
    return-void
.end method

.method public getETag()Ljava/lang/String;
  .registers 2
  .line 41
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CopyObjectResponse;->eTag:Ljava/lang/String;
    return-object v0
.end method

.method public getLastModified()Ljava/util/Date;
  .registers 2
  .line 59
    iget-object v0, p0, Lcom/baidubce/services/bos/model/CopyObjectResponse;->lastModified:Ljava/util/Date;
    return-object v0
.end method

.method public setETag(Ljava/lang/String;)V
  .registers 2
  .line 50
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CopyObjectResponse;->eTag:Ljava/lang/String;
    return-void
.end method

.method public setLastModified(Ljava/util/Date;)V
  .registers 2
  .line 68
    iput-object p1, p0, Lcom/baidubce/services/bos/model/CopyObjectResponse;->lastModified:Ljava/util/Date;
    return-void
.end method
