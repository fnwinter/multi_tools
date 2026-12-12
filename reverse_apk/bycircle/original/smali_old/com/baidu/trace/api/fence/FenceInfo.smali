.class public final Lcom/baidu/trace/api/fence/FenceInfo;
.super Ljava/lang/Object;

.field private a:Lcom/baidu/trace/api/fence/FenceShape;

.field private b:Lcom/baidu/trace/api/fence/CircleFence;

.field private c:Lcom/baidu/trace/api/fence/PolygonFence;

.field private d:Lcom/baidu/trace/api/fence/PolylineFence;

.field private e:Lcom/baidu/trace/api/fence/DistrictFence;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/api/fence/FenceShape;Lcom/baidu/trace/api/fence/CircleFence;Lcom/baidu/trace/api/fence/PolygonFence;Lcom/baidu/trace/api/fence/PolylineFence;Lcom/baidu/trace/api/fence/DistrictFence;Ljava/lang/String;Ljava/lang/String;)V
  .registers 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceInfo;->a:Lcom/baidu/trace/api/fence/FenceShape;
    iput-object p2, p0, Lcom/baidu/trace/api/fence/FenceInfo;->b:Lcom/baidu/trace/api/fence/CircleFence;
    iput-object p3, p0, Lcom/baidu/trace/api/fence/FenceInfo;->c:Lcom/baidu/trace/api/fence/PolygonFence;
    iput-object p4, p0, Lcom/baidu/trace/api/fence/FenceInfo;->d:Lcom/baidu/trace/api/fence/PolylineFence;
    iput-object p5, p0, Lcom/baidu/trace/api/fence/FenceInfo;->e:Lcom/baidu/trace/api/fence/DistrictFence;
    iput-object p6, p0, Lcom/baidu/trace/api/fence/FenceInfo;->f:Ljava/lang/String;
    iput-object p7, p0, Lcom/baidu/trace/api/fence/FenceInfo;->g:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(Lcom/baidu/trace/api/fence/FenceShape;Lcom/baidu/trace/api/fence/CircleFence;Lcom/baidu/trace/api/fence/PolygonFence;Lcom/baidu/trace/api/fence/PolylineFence;Ljava/lang/String;Ljava/lang/String;)V
  .registers 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceInfo;->a:Lcom/baidu/trace/api/fence/FenceShape;
    iput-object p2, p0, Lcom/baidu/trace/api/fence/FenceInfo;->b:Lcom/baidu/trace/api/fence/CircleFence;
    iput-object p3, p0, Lcom/baidu/trace/api/fence/FenceInfo;->c:Lcom/baidu/trace/api/fence/PolygonFence;
    iput-object p4, p0, Lcom/baidu/trace/api/fence/FenceInfo;->d:Lcom/baidu/trace/api/fence/PolylineFence;
    iput-object p5, p0, Lcom/baidu/trace/api/fence/FenceInfo;->f:Ljava/lang/String;
    iput-object p6, p0, Lcom/baidu/trace/api/fence/FenceInfo;->g:Ljava/lang/String;
    return-void
.end method

.method public final getCircleFence()Lcom/baidu/trace/api/fence/CircleFence;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/FenceInfo;->b:Lcom/baidu/trace/api/fence/CircleFence;
    return-object v0
.end method

.method public final getCreateTime()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/FenceInfo;->f:Ljava/lang/String;
    return-object v0
.end method

.method public final getDistrictFence()Lcom/baidu/trace/api/fence/DistrictFence;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/FenceInfo;->e:Lcom/baidu/trace/api/fence/DistrictFence;
    return-object v0
.end method

.method public final getFenceShape()Lcom/baidu/trace/api/fence/FenceShape;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/FenceInfo;->a:Lcom/baidu/trace/api/fence/FenceShape;
    return-object v0
.end method

.method public final getModifyTime()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/FenceInfo;->g:Ljava/lang/String;
    return-object v0
.end method

.method public final getPolygonFence()Lcom/baidu/trace/api/fence/PolygonFence;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/FenceInfo;->c:Lcom/baidu/trace/api/fence/PolygonFence;
    return-object v0
.end method

.method public final getPolylineFence()Lcom/baidu/trace/api/fence/PolylineFence;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/FenceInfo;->d:Lcom/baidu/trace/api/fence/PolylineFence;
    return-object v0
.end method

.method public final setCircleFence(Lcom/baidu/trace/api/fence/CircleFence;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceInfo;->b:Lcom/baidu/trace/api/fence/CircleFence;
    return-void
.end method

.method public final setCreateTime(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceInfo;->f:Ljava/lang/String;
    return-void
.end method

.method public final setDistrictFence(Lcom/baidu/trace/api/fence/DistrictFence;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceInfo;->e:Lcom/baidu/trace/api/fence/DistrictFence;
    return-void
.end method

.method public final setFenceShape(Lcom/baidu/trace/api/fence/FenceShape;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceInfo;->a:Lcom/baidu/trace/api/fence/FenceShape;
    return-void
.end method

.method public final setModifyTime(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceInfo;->g:Ljava/lang/String;
    return-void
.end method

.method public final setPolygonFence(Lcom/baidu/trace/api/fence/PolygonFence;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceInfo;->c:Lcom/baidu/trace/api/fence/PolygonFence;
    return-void
.end method

.method public final setPolylineFence(Lcom/baidu/trace/api/fence/PolylineFence;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/FenceInfo;->d:Lcom/baidu/trace/api/fence/PolylineFence;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 17
    move-object/from16 v0, p0
    sget-object v1, Lcom/baidu/trace/api/fence/FenceShape;->circle:Lcom/baidu/trace/api/fence/FenceShape;
    iget-object v2, v0, Lcom/baidu/trace/api/fence/FenceInfo;->a:Lcom/baidu/trace/api/fence/FenceShape;
    const-string v3, ", circleFence="
    const-string v4, "]"
    const-string v5, ", modifyTime="
    const-string v6, ", createTime="
    const-string v7, "FenceInfo [fenceShape="
    if-ne v1, v2, :L2
    iget-object v1, v0, Lcom/baidu/trace/api/fence/FenceInfo;->b:Lcom/baidu/trace/api/fence/CircleFence;
    iget-object v8, v0, Lcom/baidu/trace/api/fence/FenceInfo;->f:Ljava/lang/String;
    iget-object v9, v0, Lcom/baidu/trace/api/fence/FenceInfo;->g:Ljava/lang/String;
    new-instance v10, Ljava/lang/StringBuilder;
    invoke-direct { v10, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v10, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  :L0
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
  :L1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    return-object v1
  :L2
    sget-object v1, Lcom/baidu/trace/api/fence/FenceShape;->polygon:Lcom/baidu/trace/api/fence/FenceShape;
    iget-object v2, v0, Lcom/baidu/trace/api/fence/FenceInfo;->a:Lcom/baidu/trace/api/fence/FenceShape;
    const-string v8, ", polygonFence="
    if-ne v1, v2, :L3
    iget-object v1, v0, Lcom/baidu/trace/api/fence/FenceInfo;->c:Lcom/baidu/trace/api/fence/PolygonFence;
    iget-object v3, v0, Lcom/baidu/trace/api/fence/FenceInfo;->f:Ljava/lang/String;
    iget-object v9, v0, Lcom/baidu/trace/api/fence/FenceInfo;->g:Ljava/lang/String;
    new-instance v10, Ljava/lang/StringBuilder;
    invoke-direct { v10, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v10, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    goto :L0
  :L3
    sget-object v1, Lcom/baidu/trace/api/fence/FenceShape;->polyline:Lcom/baidu/trace/api/fence/FenceShape;
    iget-object v2, v0, Lcom/baidu/trace/api/fence/FenceInfo;->a:Lcom/baidu/trace/api/fence/FenceShape;
    const-string v9, ", polylineFence="
    if-ne v1, v2, :L5
    iget-object v1, v0, Lcom/baidu/trace/api/fence/FenceInfo;->d:Lcom/baidu/trace/api/fence/PolylineFence;
    iget-object v3, v0, Lcom/baidu/trace/api/fence/FenceInfo;->f:Ljava/lang/String;
    iget-object v8, v0, Lcom/baidu/trace/api/fence/FenceInfo;->g:Ljava/lang/String;
    new-instance v10, Ljava/lang/StringBuilder;
    invoke-direct { v10, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v10, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
  :L4
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    goto :L1
  :L5
    sget-object v1, Lcom/baidu/trace/api/fence/FenceShape;->district:Lcom/baidu/trace/api/fence/FenceShape;
    iget-object v2, v0, Lcom/baidu/trace/api/fence/FenceInfo;->a:Lcom/baidu/trace/api/fence/FenceShape;
    const-string v10, ", districtFence="
    if-ne v1, v2, :L6
    iget-object v1, v0, Lcom/baidu/trace/api/fence/FenceInfo;->e:Lcom/baidu/trace/api/fence/DistrictFence;
    iget-object v3, v0, Lcom/baidu/trace/api/fence/FenceInfo;->f:Ljava/lang/String;
    iget-object v8, v0, Lcom/baidu/trace/api/fence/FenceInfo;->g:Ljava/lang/String;
    new-instance v9, Ljava/lang/StringBuilder;
    invoke-direct { v9, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v9, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    goto :L4
  :L6
    iget-object v1, v0, Lcom/baidu/trace/api/fence/FenceInfo;->b:Lcom/baidu/trace/api/fence/CircleFence;
    iget-object v11, v0, Lcom/baidu/trace/api/fence/FenceInfo;->c:Lcom/baidu/trace/api/fence/PolygonFence;
    iget-object v12, v0, Lcom/baidu/trace/api/fence/FenceInfo;->d:Lcom/baidu/trace/api/fence/PolylineFence;
    iget-object v13, v0, Lcom/baidu/trace/api/fence/FenceInfo;->e:Lcom/baidu/trace/api/fence/DistrictFence;
    iget-object v14, v0, Lcom/baidu/trace/api/fence/FenceInfo;->f:Ljava/lang/String;
    iget-object v15, v0, Lcom/baidu/trace/api/fence/FenceInfo;->g:Ljava/lang/String;
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v11 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v9 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
