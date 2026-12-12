.class public final Lcom/baidu/trace/api/track/ClearCacheTrackResponse;
.super Lcom/baidu/trace/model/BaseResponse;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseResponse;-><init>()V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
  .registers 3
    invoke-direct { p0, p1, p2 }, Lcom/baidu/trace/model/BaseResponse;-><init>(ILjava/lang/String;)V
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 6
    iget v0, p0, Lcom/baidu/trace/api/track/ClearCacheTrackResponse;->tag:I
    iget v1, p0, Lcom/baidu/trace/api/track/ClearCacheTrackResponse;->status:I
    iget-object v2, p0, Lcom/baidu/trace/api/track/ClearCacheTrackResponse;->message:Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "ClearCacheTrackResponse [tag="
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, ", status="
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", message="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
