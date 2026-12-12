.class public final Lcom/baidu/trace/api/fence/MonitoredStatusRequest;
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

.field private c:Lcom/baidu/trace/api/fence/FenceType;

.field private d:I

.field private e:I

.method private constructor <init>(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/api/fence/FenceType;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;",
      "Lcom/baidu/trace/api/fence/FenceType;",
      ")V"
    }
  .end annotation
  .registers 7
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    iput-object p4, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->a:Ljava/lang/String;
    iput-object p5, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->b:Ljava/util/List;
    iput-object p6, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->c:Lcom/baidu/trace/api/fence/FenceType;
    return-void
.end method

.method public static buildLocalRequest(IJLjava/lang/String;Ljava/util/List;)Lcom/baidu/trace/api/fence/MonitoredStatusRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;)",
      "Lcom/baidu/trace/api/fence/MonitoredStatusRequest;"
    }
  .end annotation
  .registers 13
    new-instance v7, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;
    sget-object v6, Lcom/baidu/trace/api/fence/FenceType;->local:Lcom/baidu/trace/api/fence/FenceType;
    move-object v0, v7
    move v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    invoke-direct/range { v0 .. v6 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;-><init>(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/api/fence/FenceType;)V
    return-object v7
.end method

.method public static buildServerRequest(IJLjava/lang/String;Ljava/util/List;)Lcom/baidu/trace/api/fence/MonitoredStatusRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;)",
      "Lcom/baidu/trace/api/fence/MonitoredStatusRequest;"
    }
  .end annotation
  .registers 13
    new-instance v7, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;
    sget-object v6, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    move-object v0, v7
    move v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    invoke-direct/range { v0 .. v6 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;-><init>(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/api/fence/FenceType;)V
    return-object v7
.end method

.method public static buildServerRequest(IJLjava/lang/String;Ljava/util/List;II)Lcom/baidu/trace/api/fence/MonitoredStatusRequest;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/Long;",
      ">;II)",
      "Lcom/baidu/trace/api/fence/MonitoredStatusRequest;"
    }
  .end annotation
  .registers 15
    new-instance v7, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;
    sget-object v6, Lcom/baidu/trace/api/fence/FenceType;->server:Lcom/baidu/trace/api/fence/FenceType;
    move-object v0, v7
    move v1, p0
    move-wide v2, p1
    move-object v4, p3
    move-object v5, p4
    invoke-direct/range { v0 .. v6 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;-><init>(IJLjava/lang/String;Ljava/util/List;Lcom/baidu/trace/api/fence/FenceType;)V
    invoke-virtual { v7, p5 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->setPageIndex(I)V
    invoke-virtual { v7, p6 }, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->setPageSize(I)V
    return-object v7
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
    iget-object v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->b:Ljava/util/List;
    return-object v0
.end method

.method public final getFenceType()Lcom/baidu/trace/api/fence/FenceType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->c:Lcom/baidu/trace/api/fence/FenceType;
    return-object v0
.end method

.method public final getMonitoredPerson()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->a:Ljava/lang/String;
    return-object v0
.end method

.method public final getPageIndex()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->d:I
    return v0
.end method

.method public final getPageSize()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->e:I
    return v0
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
    iput-object p1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->b:Ljava/util/List;
    return-void
.end method

.method public final setMonitoredPerson(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public final setPageIndex(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->d:I
    return-void
.end method

.method public final setPageSize(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->e:I
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 11
    iget v0, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->tag:I
    iget-wide v1, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->serviceId:J
    iget-object v3, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->a:Ljava/lang/String;
    iget-object v4, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->b:Ljava/util/List;
    iget-object v5, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->c:Lcom/baidu/trace/api/fence/FenceType;
    iget v6, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->d:I
    iget v7, p0, Lcom/baidu/trace/api/fence/MonitoredStatusRequest;->e:I
    new-instance v8, Ljava/lang/StringBuilder;
    const-string v9, "MonitoredStatusRequest [tag="
    invoke-direct { v8, v9 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v8, ", serviceId="
    invoke-virtual { v0, v8 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", monitoredPerson="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceIds="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", fenceType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v5 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", pageIndex = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", pageSize = "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v7 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
