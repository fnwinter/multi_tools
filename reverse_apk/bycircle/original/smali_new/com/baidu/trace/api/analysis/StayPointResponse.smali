.class public final Lcom/baidu/trace/api/analysis/StayPointResponse;
.super Lcom/baidu/trace/model/BaseResponse;

.field private a:I

.field private b:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/StayPoint;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(IILjava/lang/String;)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;ILjava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/lang/String;",
      "I",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/StayPoint;",
      ">;)V"
    }
  .end annotation
  .registers 6
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    iput p4, p0, Lcom/baidu/trace/api/analysis/StayPointResponse;->a:I
    iput-object p5, p0, Lcom/baidu/trace/api/analysis/StayPointResponse;->b:Ljava/util/List;
    return-void
.end method

.method public final getStayPointNum()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/analysis/StayPointResponse;->a:I
    return v0
.end method

.method public final getStayPoints()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/StayPoint;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/analysis/StayPointResponse;->b:Ljava/util/List;
    return-object v0
.end method

.method public final setStayPointNum(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/analysis/StayPointResponse;->a:I
    return-void
.end method

.method public final setStayPoints(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/analysis/StayPoint;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/analysis/StayPointResponse;->b:Ljava/util/List;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 8
    iget v0, p0, Lcom/baidu/trace/api/analysis/StayPointResponse;->tag:I
    iget v1, p0, Lcom/baidu/trace/api/analysis/StayPointResponse;->status:I
    iget-object v2, p0, Lcom/baidu/trace/api/analysis/StayPointResponse;->message:Ljava/lang/String;
    iget v3, p0, Lcom/baidu/trace/api/analysis/StayPointResponse;->a:I
    iget-object v4, p0, Lcom/baidu/trace/api/analysis/StayPointResponse;->b:Ljava/util/List;
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v6, "StayPointResponse [tag="
    invoke-direct { v5, v6 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v5, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v5, ", status="
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", message="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", stayPointNum="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", stayPoints="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
