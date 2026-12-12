.class public final Lcom/baidu/trace/api/fence/PolylineFence;
.super Lcom/baidu/trace/api/fence/Fence;

.field private f:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidu/trace/model/LatLng;",
      ">;"
    }
  .end annotation
.end field

.field private g:I

.field private h:Lcom/baidu/trace/model/CoordType;

.method private constructor <init>(JLjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;Ljava/lang/String;Ljava/util/List;IILcom/baidu/trace/model/CoordType;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/lang/String;",
      "Lcom/baidu/trace/api/fence/FenceType;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/model/LatLng;",
      ">;II",
      "Lcom/baidu/trace/model/CoordType;",
      ")V"
    }
  .end annotation
  .registers 18
    move-object v7, p0
    move-object v0, p0
    move-wide v1, p1
    move-object v3, p3
    move-object v4, p5
    move/from16 v5, p8
    move-object v6, p4
    invoke-direct/range { v0 .. v6 }, Lcom/baidu/trace/api/fence/Fence;-><init>(JLjava/lang/String;Ljava/lang/String;ILcom/baidu/trace/api/fence/FenceType;)V
    sget-object v0, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    move-object v0, p6
    iput-object v0, v7, Lcom/baidu/trace/api/fence/PolylineFence;->f:Ljava/util/List;
    move v0, p7
    iput v0, v7, Lcom/baidu/trace/api/fence/PolylineFence;->g:I
    move-object/from16 v0, p9
    iput-object v0, v7, Lcom/baidu/trace/api/fence/PolylineFence;->h:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public static buildServerFence(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;IILcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/PolylineFence;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(J",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Lcom/baidu/trace/model/LatLng;",
      ">;II",
      "Lcom/baidu/trace/model/CoordType;",
      ")",
      "Lcom/baidu/trace/api/fence/PolylineFence;"
    }
  .end annotation
  .registers 19
    new-instance v10, Lcom/baidu/trace/api/fence/PolylineFence;
    sget-object v4, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    move-object v0, v10
    move-wide v1, p0
    move-object v3, p2
    move-object v5, p3
    move-object v6, p4
    move/from16 v7, p5
    move/from16 v8, p6
    move-object/from16 v9, p7
    invoke-direct/range { v0 .. v9 }, Lcom/baidu/trace/api/fence/PolylineFence;-><init>(JLjava/lang/String;Lcom/baidu/trace/api/fence/FenceType;Ljava/lang/String;Ljava/util/List;IILcom/baidu/trace/model/CoordType;)V
    return-object v10
.end method

.method public final getCoordType()Lcom/baidu/trace/model/CoordType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/PolylineFence;->h:Lcom/baidu/trace/model/CoordType;
    return-object v0
.end method

.method public final getOffset()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/PolylineFence;->g:I
    return v0
.end method

.method public final getVertexes()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidu/trace/model/LatLng;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/PolylineFence;->f:Ljava/util/List;
    return-object v0
.end method

.method public final setCoordType(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/PolylineFence;->h:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public final setOffset(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/PolylineFence;->g:I
    return-void
.end method

.method public final setVertexes(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidu/trace/model/LatLng;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/PolylineFence;->f:Ljava/util/List;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 12
    iget-wide v0, p0, Lcom/baidu/trace/api/fence/PolylineFence;->a:J
    iget-object v2, p0, Lcom/baidu/trace/api/fence/PolylineFence;->b:Ljava/lang/String;
    iget-object v3, p0, Lcom/baidu/trace/api/fence/PolylineFence;->e:Lcom/baidu/trace/api/fence/FenceType;
    iget-object v4, p0, Lcom/baidu/trace/api/fence/PolylineFence;->c:Ljava/lang/String;
    iget-object v5, p0, Lcom/baidu/trace/api/fence/PolylineFence;->f:Ljava/util/List;
    iget v6, p0, Lcom/baidu/trace/api/fence/PolylineFence;->g:I
    iget v7, p0, Lcom/baidu/trace/api/fence/PolylineFence;->d:I
    iget-object v8, p0, Lcom/baidu/trace/api/fence/PolylineFence;->h:Lcom/baidu/trace/model/CoordType;
    new-instance v9, Ljava/lang/StringBuilder;
    const-string v10, "PolylineFence [fenceId="
    invoke-direct { v9, v10 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v9, v0, v1 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceName="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", monitoredPerson="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", vertexes="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", offset="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", denoise="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", coordType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
