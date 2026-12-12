.class public final Lcom/baidu/trace/api/fence/FenceListResponse;
.super Lcom/baidu/trace/model/BaseResponse;

.field private a:I

.field private b:I

.field private c:Lcom/baidu/trace/api/fence/FenceType;

.field private d:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/fence/FenceInfo;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>(IILjava/lang/String;ILcom/baidu/trace/api/fence/FenceType;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/lang/String;",
      "I",
      "Lcom/baidu/trace/api/fence/FenceType;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/fence/FenceInfo;",
      ">;)V"
    }
  .end annotation
  .registers 7
    invoke-direct { p0, p1, p2, p3, p5 }, Lcom/baidu/trace/api/fence/FenceListResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    iput p4, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->a:I
    iput-object p6, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->d:Ljava/util/List;
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;ILcom/baidu/trace/api/fence/FenceType;Ljava/util/List;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(II",
      "Ljava/lang/String;",
      "I",
      "Lcom/baidu/trace/api/fence/FenceType;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/fence/FenceInfo;",
      ">;I)V"
    }
  .end annotation
  .registers 8
    invoke-direct { p0, p1, p2, p3, p5 }, Lcom/baidu/trace/api/fence/FenceListResponse;-><init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
    iput p4, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->a:I
    iput-object p6, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->d:Ljava/util/List;
    iput p7, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->b:I
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
  .registers 5
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    iput-object p4, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->c:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public final getFenceInfos()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/fence/FenceInfo;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->d:Ljava/util/List;
    return-object v0
.end method

.method public final getFenceType()Lcom/baidu/trace/api/fence/FenceType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->c:Lcom/baidu/trace/api/fence/FenceType;
    return-object v0
.end method

.method public final getSize()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->a:I
    return v0
.end method

.method public final getTotalSize()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->b:I
    return v0
.end method

.method public final setFenceInfos(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/api/fence/FenceInfo;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->d:Ljava/util/List;
    return-void
.end method

.method public final setFenceType(Lcom/baidu/trace/api/fence/FenceType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->c:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public final setSize(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->a:I
    return-void
.end method

.method public final setTotalSize(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->b:I
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 10
    iget v0, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->tag:I
    iget v1, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->status:I
    iget-object v2, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->message:Ljava/lang/String;
    iget v3, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->a:I
    iget-object v4, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->c:Lcom/baidu/trace/api/fence/FenceType;
    iget-object v5, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->d:Ljava/util/List;
    iget v6, p0, Lcom/baidu/trace/api/fence/FenceListResponse;->b:I
    new-instance v7, Ljava/lang/StringBuilder;
    const-string v8, "FenceListResponse [tag="
    invoke-direct { v7, v8 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v7, ", status="
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", message="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", size="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceInfos="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string/jumbo v1, "totalSize="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
