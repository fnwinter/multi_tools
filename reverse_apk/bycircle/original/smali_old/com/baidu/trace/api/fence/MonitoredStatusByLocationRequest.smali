.class public final Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;
.super Lcom/baidu/trace/model/BaseRequest;

.field private a:Ljava/lang/String;

.field private b:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
.end field

.field private c:Lcom/baidu/trace/model/LatLng;

.field private d:Lcom/baidu/trace/model/CoordType;

.field private e:Lcom/baidu/trace/api/fence/FenceType;

.field private f:I

.field private g:I

.method private constructor <init>(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/FenceType;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;",
      "Lcom/baidu/trace/model/LatLng;",
      "Lcom/baidu/trace/model/CoordType;",
      "Lcom/baidu/trace/api/fence/FenceType;",
      ")V"
    }
  .end annotation
  .registers 9
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    iput-object p4, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->a:Ljava/lang/String;
    iput-object p5, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->b:Ljava/util/List;
    iput-object p6, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->c:Lcom/baidu/trace/model/LatLng;
    iput-object p7, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->d:Lcom/baidu/trace/model/CoordType;
    iput-object p8, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->e:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public static buildLocalRequest(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;",
      "Lcom/baidu/trace/model/LatLng;",
      "Lcom/baidu/trace/model/CoordType;",
      ")",
      "Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;"
    }
  .end annotation
  .registers 17
    new-instance v9, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;
    sget-object v8, Lcom/baidu/trace/api/fence/FenceType;->local:Lcom/baidu/trace/api/fence/FenceType;
    move-object v0, v9
    move v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    move-object v6, p5
    move-object/from16 v7, p6
    invoke-direct/range { v0 .. v8 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;-><init>(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/FenceType;)V
    return-object v9
.end method

.method public static buildServerRequest(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;)Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;",
      "Lcom/baidu/trace/model/LatLng;",
      "Lcom/baidu/trace/model/CoordType;",
      ")",
      "Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;"
    }
  .end annotation
  .registers 17
    new-instance v9, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;
    sget-object v8, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    move-object v0, v9
    move v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    move-object v6, p5
    move-object/from16 v7, p6
    invoke-direct/range { v0 .. v8 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;-><init>(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/FenceType;)V
    return-object v9
.end method

.method public static buildServerRequest(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;II)Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;",
      "Lcom/baidu/trace/model/LatLng;",
      "Lcom/baidu/trace/model/CoordType;",
      "II)",
      "Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;"
    }
  .end annotation
  .registers 19
    new-instance v9, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;
    sget-object v8, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    move-object v0, v9
    move v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    move-object v6, p5
    move-object/from16 v7, p6
    invoke-direct/range { v0 .. v8 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;-><init>(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/model/LatLng;Lcom/baidu/trace/model/CoordType;Lcom/baidu/trace/api/fence/FenceType;)V
    move/from16 v0, p7
    invoke-virtual { v9, v0 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->setPageIndex(I)V
    move/from16 v0, p8
    invoke-virtual { v9, v0 }, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->setPageSize(I)V
    return-object v9
.end method

.method public final getCoordType()Lcom/baidu/trace/model/CoordType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->d:Lcom/baidu/trace/model/CoordType;
    return-object v0
.end method

.method public final getFenceIds()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->b:Ljava/util/List;
    return-object v0
.end method

.method public final getFenceType()Lcom/baidu/trace/api/fence/FenceType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->e:Lcom/baidu/trace/api/fence/FenceType;
    return-object v0
.end method

.method public final getLatLng()Lcom/baidu/trace/model/LatLng;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->c:Lcom/baidu/trace/model/LatLng;
    return-object v0
.end method

.method public final getMonitoredPerson()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->a:Ljava/lang/String;
    return-object v0
.end method

.method public final getPageIndex()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->f:I
    return v0
.end method

.method public final getPageSize()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->g:I
    return v0
.end method

.method public final setCoordType(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->d:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public final setFenceIds(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->b:Ljava/util/List;
    return-void
.end method

.method public final setLatLng(Lcom/baidu/trace/model/LatLng;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->c:Lcom/baidu/trace/model/LatLng;
    return-void
.end method

.method public final setMonitoredPerson(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public final setPageIndex(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->f:I
    return-void
.end method

.method public final setPageSize(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->g:I
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 19
    move-object/from16 v0, p0
    sget-object v1, Lcom/baidu/trace/api/fence/FenceType;->local:Lcom/baidu/trace/api/fence/FenceType;
    iget-object v2, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->e:Lcom/baidu/trace/api/fence/FenceType;
    const-string v3, "]"
    const-string v4, ", fenceType="
    const-string v5, ", coordType="
    const-string v6, ", latLng="
    const-string v7, ", fenceIds="
    const-string v8, ", serviceId="
    const-string v9, "MonitoredStatusByLocationRequest [tag="
    if-ne v1, v2, :L0
    iget v1, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->tag:I
    iget-wide v10, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->serviceId:J
    iget-object v2, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->b:Ljava/util/List;
    iget-object v12, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->c:Lcom/baidu/trace/model/LatLng;
    iget-object v13, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->d:Lcom/baidu/trace/model/CoordType;
    iget-object v14, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->e:Lcom/baidu/trace/api/fence/FenceType;
    new-instance v15, Ljava/lang/StringBuilder;
    invoke-direct { v15, v9 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v15, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v10, v11 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    return-object v1
  :L0
    iget v1, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->tag:I
    iget-wide v10, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->serviceId:J
    iget-object v2, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->a:Ljava/lang/String;
    iget-object v12, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->b:Ljava/util/List;
    iget-object v13, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->c:Lcom/baidu/trace/model/LatLng;
    iget-object v14, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->d:Lcom/baidu/trace/model/CoordType;
    iget-object v15, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->e:Lcom/baidu/trace/api/fence/FenceType;
    move-object/from16 v16, v3
    iget v3, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->f:I
    move/from16 v17, v3
    iget v3, v0, Lcom/baidu/trace/api/fence/MonitoredStatusByLocationRequest;->g:I
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v9 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v10, v11 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", monitoredPerson="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v12 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v13 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v14 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v15 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", pageIndex = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    move/from16 v1, v17
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", pageSize = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    move-object/from16 v1, v16
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
