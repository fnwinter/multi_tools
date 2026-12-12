.class public final Lcom/baidu/trace/api/fence/UpdateFenceRequest;
.super Lcom/baidu/trace/model/BaseRequest;

.field private a:Lcom/baidu/trace/api/fence/Fence;

.method private constructor <init>(IJLcom/baidu/trace/api/fence/Fence;)V
  .registers 5
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    iput-object p4, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->a:Lcom/baidu/trace/api/fence/Fence;
    return-void
.end method

.method public static buildLocalCircleRequest(IJJLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/UpdateFenceRequest;
  .registers 13
    new-instance v0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;
    invoke-static/range { p3 .. p11 }, Lcom/baidu/trace/api/fence/CircleFence;->buildLocalFence(JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/CircleFence;
    move-result-object p3
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/baidu/trace/api/fence/UpdateFenceRequest;-><init>(IJLcom/baidu/trace/api/fence/Fence;)V
    return-object v0
.end method

.method public static buildServerCircleRequest(IJJLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/UpdateFenceRequest;
  .registers 13
    new-instance v0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;
    invoke-static/range { p3 .. p11 }, Lcom/baidu/trace/api/fence/CircleFence;->buildServerFence(JLjava/lang/String;Ljava/lang/String;Lcom/baidu/trace/model/LatLng;DILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/CircleFence;
    move-result-object p3
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/baidu/trace/api/fence/UpdateFenceRequest;-><init>(IJLcom/baidu/trace/api/fence/Fence;)V
    return-object v0
.end method

.method public static buildServerDistrictRequest(IJJLjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Lcom/baidu/trace/api/fence/UpdateFenceRequest;
  .registers 16
    new-instance v0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;
    move-wide v1, p3
    move-object v3, p5
    move-object v4, p6
    move v5, p8
    move-object v6, p7
    invoke-static/range { v1 .. v6 }, Lcom/baidu/trace/api/fence/DistrictFence;->buildServerFence(JLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lcom/baidu/trace/api/fence/DistrictFence;
    move-result-object p3
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/baidu/trace/api/fence/UpdateFenceRequest;-><init>(IJLcom/baidu/trace/api/fence/Fence;)V
    return-object v0
.end method

.method public static buildServerPolygonRequest(IJJLjava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/UpdateFenceRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJJ",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/model/LatLng;",
      ">;I",
      "Lcom/baidu/trace/model/CoordType;",
      ")",
      "Lcom/baidu/trace/api/fence/UpdateFenceRequest;"
    }
  .end annotation
  .registers 11
    new-instance v0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;
    invoke-static/range { p3 .. p9 }, Lcom/baidu/trace/api/fence/PolygonFence;->buildServerFence(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;ILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/PolygonFence;
    move-result-object p3
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/baidu/trace/api/fence/UpdateFenceRequest;-><init>(IJLcom/baidu/trace/api/fence/Fence;)V
    return-object v0
.end method

.method public static buildServerPolylineRequest(IJJLjava/lang/String;Ljava/lang/String;Ljava/util/List;IILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/UpdateFenceRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJJ",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/model/LatLng;",
      ">;II",
      "Lcom/baidu/trace/model/CoordType;",
      ")",
      "Lcom/baidu/trace/api/fence/UpdateFenceRequest;"
    }
  .end annotation
  .registers 12
    new-instance v0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;
    invoke-static/range { p3 .. p10 }, Lcom/baidu/trace/api/fence/PolylineFence;->buildServerFence(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;IILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/PolylineFence;
    move-result-object p3
    invoke-direct { v0, p0, p1, p2, p3 }, Lcom/baidu/trace/api/fence/UpdateFenceRequest;-><init>(IJLcom/baidu/trace/api/fence/Fence;)V
    return-object v0
.end method

.method public final getFence()Lcom/baidu/trace/api/fence/Fence;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->a:Lcom/baidu/trace/api/fence/Fence;
    return-object v0
.end method

.method public final toString()Ljava/lang/String;
  .registers 9
    iget-object v0, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->a:Lcom/baidu/trace/api/fence/Fence;
    instance-of v1, v0, Lcom/baidu/trace/api/fence/CircleFence;
    const-string v2, "]"
    const-string v3, ", serviceId="
    const-string v4, "UpdateFenceRequest [tag="
    if-eqz v1, :L1
    iget v0, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->tag:I
    iget-wide v5, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->serviceId:J
    iget-object v1, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->a:Lcom/baidu/trace/api/fence/Fence;
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/Fence;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5, v6 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, ", circleFence="
  :L0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L1
    instance-of v1, v0, Lcom/baidu/trace/api/fence/PolygonFence;
    if-eqz v1, :L2
    iget v0, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->tag:I
    iget-wide v5, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->serviceId:J
    iget-object v1, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->a:Lcom/baidu/trace/api/fence/Fence;
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/Fence;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5, v6 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, ", polygonFence="
    goto :L0
  :L2
    instance-of v1, v0, Lcom/baidu/trace/api/fence/PolylineFence;
    if-eqz v1, :L3
    iget v0, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->tag:I
    iget-wide v5, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->serviceId:J
    iget-object v1, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->a:Lcom/baidu/trace/api/fence/Fence;
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/Fence;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5, v6 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, ", polylineFence="
    goto :L0
  :L3
    instance-of v0, v0, Lcom/baidu/trace/api/fence/DistrictFence;
    if-eqz v0, :L4
    iget v0, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->tag:I
    iget-wide v5, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->serviceId:J
    iget-object v1, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->a:Lcom/baidu/trace/api/fence/Fence;
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/Fence;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5, v6 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, ", districtFence="
    goto :L0
  :L4
    iget v0, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->tag:I
    iget-wide v5, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->serviceId:J
    iget-object v1, p0, Lcom/baidu/trace/api/fence/UpdateFenceRequest;->a:Lcom/baidu/trace/api/fence/Fence;
    invoke-virtual { v1 }, Lcom/baidu/trace/api/fence/Fence;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5, v6 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, ", fence="
    goto/16 :L0
.end method
