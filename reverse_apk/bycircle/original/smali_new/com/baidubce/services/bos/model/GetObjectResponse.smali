.class public Lcom/baidubce/services/bos/model/GetObjectResponse;
.super Lcom/baidubce/services/bos/model/BosResponse;
.source "GetObjectResponse.java"

.field private object:Lcom/baidubce/services/bos/model/BosObject;

.method public constructor <init>()V
  .registers 1
  .line 15
    invoke-direct { p0 }, Lcom/baidubce/services/bos/model/BosResponse;-><init>()V
    return-void
.end method

.method public getObject()Lcom/baidubce/services/bos/model/BosObject;
  .registers 2
  .line 20
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GetObjectResponse;->object:Lcom/baidubce/services/bos/model/BosObject;
    return-object v0
.end method

.method public setObject(Lcom/baidubce/services/bos/model/BosObject;)V
  .registers 2
  .line 24
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GetObjectResponse;->object:Lcom/baidubce/services/bos/model/BosObject;
    return-void
.end method
