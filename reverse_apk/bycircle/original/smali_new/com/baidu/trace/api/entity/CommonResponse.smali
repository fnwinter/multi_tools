.class public Lcom/baidu/trace/api/entity/CommonResponse;
.super Lcom/baidu/trace/model/BaseResponse;

.field protected a:I

.field protected b:I

.field protected c:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/entity/EntityInfo;",
      ">;"
    }
  .end annotation
.end field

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
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    iput p4, p0, Lcom/baidu/trace/api/entity/CommonResponse;->a:I
    iput p5, p0, Lcom/baidu/trace/api/entity/CommonResponse;->b:I
    iput-object p6, p0, Lcom/baidu/trace/api/entity/CommonResponse;->c:Ljava/util/List;
    return-void
.end method

.method public getEntities()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/entity/EntityInfo;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/CommonResponse;->c:Ljava/util/List;
    return-object v0
.end method

.method public getSize()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/entity/CommonResponse;->b:I
    return v0
.end method

.method public getTotal()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/entity/CommonResponse;->a:I
    return v0
.end method

.method public setEntities(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/entity/EntityInfo;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/CommonResponse;->c:Ljava/util/List;
    return-void
.end method

.method public setSize(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/entity/CommonResponse;->b:I
    return-void
.end method

.method public setTotal(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/entity/CommonResponse;->a:I
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 9
    iget v0, p0, Lcom/baidu/trace/api/entity/CommonResponse;->tag:I
    iget v1, p0, Lcom/baidu/trace/api/entity/CommonResponse;->status:I
    iget-object v2, p0, Lcom/baidu/trace/api/entity/CommonResponse;->message:Ljava/lang/String;
    iget v3, p0, Lcom/baidu/trace/api/entity/CommonResponse;->a:I
    iget v4, p0, Lcom/baidu/trace/api/entity/CommonResponse;->b:I
    iget-object v5, p0, Lcom/baidu/trace/api/entity/CommonResponse;->c:Ljava/util/List;
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "CommonResponse [tag="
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
