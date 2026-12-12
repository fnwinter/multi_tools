.class public final Lcom/baidu/trace/api/fence/UpdateFenceResponse;
.super Lcom/baidu/trace/model/BaseResponse;

.field private a:J

.field private b:Ljava/lang/String;

.field private c:Lcom/baidu/trace/api/fence/FenceType;

.field private d:Lcom/baidu/trace/api/fence/FenceShape;

.field private e:Ljava/lang/String;

.field private f:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseResponse;-><init>()V
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;JLjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
  .registers 8
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    iput-wide p4, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->a:J
    iput-object p6, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->b:Ljava/lang/String;
    iput-object p7, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->c:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;)V
  .registers 5
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    iput-object p4, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->c:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public final getDistrict()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->e:Ljava/lang/String;
    return-object v0
.end method

.method public final getDistrictList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->f:Ljava/util/List;
    return-object v0
.end method

.method public final getFenceId()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->a:J
    return-wide v0
.end method

.method public final getFenceName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->b:Ljava/lang/String;
    return-object v0
.end method

.method public final getFenceShape()Lcom/baidu/trace/api/fence/FenceShape;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->d:Lcom/baidu/trace/api/fence/FenceShape;
    return-object v0
.end method

.method public final getFenceType()Lcom/baidu/trace/api/fence/FenceType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->c:Lcom/baidu/trace/api/fence/FenceType;
    return-object v0
.end method

.method public final setDistrict(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->e:Ljava/lang/String;
    return-void
.end method

.method public final setDistrictList(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->f:Ljava/util/List;
    return-void
.end method

.method public final setFenceId(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->a:J
    return-void
.end method

.method public final setFenceName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->b:Ljava/lang/String;
    return-void
.end method

.method public final setFenceShape(Lcom/baidu/trace/api/fence/FenceShape;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->d:Lcom/baidu/trace/api/fence/FenceShape;
    return-void
.end method

.method public final setFenceType(Lcom/baidu/trace/api/fence/FenceType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->c:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 20
    move-object/from16 v0, p0
    sget-object v1, Lcom/baidu/trace/api/fence/FenceShape;->district:Lcom/baidu/trace/api/fence/FenceShape;
    iget-object v2, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->d:Lcom/baidu/trace/api/fence/FenceShape;
    const-string v3, "]"
    const-string v4, ", fenceShape="
    const-string v5, ", fenceType="
    const-string v6, ", fenceName="
    const-string v7, ", fenceId="
    const-string v8, ", message="
    const-string v9, ", status="
    const-string v10, "UpdateFenceResponse [tag="
    if-eq v1, v2, :L1
    iget v1, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->tag:I
    iget v2, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->status:I
    iget-object v11, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->message:Ljava/lang/String;
    iget-wide v12, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->a:J
    iget-object v14, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->b:Ljava/lang/String;
    iget-object v15, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->c:Lcom/baidu/trace/api/fence/FenceType;
    move-object/from16 v16, v3
    iget-object v3, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->d:Lcom/baidu/trace/api/fence/FenceShape;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v10 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v12, v13 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
  :L0
    move-object/from16 v1, v16
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L1
    move-object v1, v3
    iget v2, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->tag:I
    iget v3, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->status:I
    iget-object v11, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->message:Ljava/lang/String;
    iget-wide v12, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->a:J
    iget-object v14, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->b:Ljava/lang/String;
    iget-object v15, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->c:Lcom/baidu/trace/api/fence/FenceType;
    move-object/from16 v16, v1
    iget-object v1, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->d:Lcom/baidu/trace/api/fence/FenceShape;
    move-object/from16 v17, v1
    iget-object v1, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->e:Ljava/lang/String;
    move-object/from16 v18, v1
    iget-object v1, v0, Lcom/baidu/trace/api/fence/UpdateFenceResponse;->f:Ljava/util/List;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v10 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v12, v13 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v2, v17
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ", district="
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v2, v18
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v2, ", districtList="
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    goto :L0
.end method
