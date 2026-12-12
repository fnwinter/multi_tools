.class public Lcom/baidubce/services/bos/model/AppendObjectResponse;
.super Lcom/baidubce/services/bos/model/PutObjectResponse;
.source "AppendObjectResponse.java"

.field private contentMd5:Ljava/lang/String;

.field private nextAppendOffset:Ljava/lang/Long;

.method public constructor <init>()V
  .registers 1
  .line 20
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/PutObjectResponse;-><init>()V
    return-void
.end method

.method public getContentMd5()Ljava/lang/String;
  .registers 2
  .line 33
    iget-object v0, p0, Lcom/baidubce/services/bos/model/AppendObjectResponse;->contentMd5:Ljava/lang/String;
    return-object v0
.end method

.method public getNextAppendOffset()Ljava/lang/Long;
  .registers 2
  .line 41
    iget-object v0, p0, Lcom/baidubce/services/bos/model/AppendObjectResponse;->nextAppendOffset:Ljava/lang/Long;
    return-object v0
.end method

.method public setContentMd5(Ljava/lang/String;)V
  .registers 2
  .line 37
    iput-object p1, p0, Lcom/baidubce/services/bos/model/AppendObjectResponse;->contentMd5:Ljava/lang/String;
    return-void
.end method

.method public setNextAppendOffset(Ljava/lang/Long;)V
  .registers 2
  .line 45
    iput-object p1, p0, Lcom/baidubce/services/bos/model/AppendObjectResponse;->nextAppendOffset:Ljava/lang/Long;
    return-void
.end method
