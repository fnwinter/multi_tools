.class public final Lcom/baidu/trace/api/entity/AroundSearchResponse;
.super Lcom/baidu/trace/api/entity/CommonResponse;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/api/entity/CommonResponse;-><init>()V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/api/entity/CommonResponse;-><init>(IILjava/lang/String;)V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;IILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/lang/String;",
      "II",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/entity/EntityInfo;",
      ">;)V"
    }
  .end annotation
  .registers 7
    invoke-direct/range { p0 .. p6 }, Lcom/baidu/trace/api/entity/CommonResponse;-><init>(IILjava/lang/String;IILjava/util/List;)V
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 9
    iget v0, p0, Lcom/baidu/trace/api/entity/AroundSearchResponse;->tag:I
    iget v1, p0, Lcom/baidu/trace/api/entity/AroundSearchResponse;->status:I
    iget-object v2, p0, Lcom/baidu/trace/api/entity/AroundSearchResponse;->message:Ljava/lang/String;
    iget v3, p0, Lcom/baidu/trace/api/entity/AroundSearchResponse;->a:I
    iget v4, p0, Lcom/baidu/trace/api/entity/AroundSearchResponse;->b:I
    iget-object v5, p0, Lcom/baidu/trace/api/entity/AroundSearchResponse;->c:Ljava/util/List;
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "AroundSearchResponse [tag="
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, ", status="
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", message="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", total="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", size="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", entities="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
