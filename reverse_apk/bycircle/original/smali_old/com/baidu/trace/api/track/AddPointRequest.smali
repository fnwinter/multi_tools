.class public Lcom/baidu/trace/api/track/AddPointRequest;
.super Lcom/baidu/trace/model/BaseRequest;

.field private a:Ljava/lang/String;

.field private b:Lcom/baidu/trace/model/Point;

.field private c:Ljava/lang/String;

.field private d:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseRequest;-><init>()V
    return-void
.end method

.method public constructor <init>(IJ)V
  .registers 4
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseRequest;-><init>(IJ)V
    return-void
.end method

.method public constructor <init>(IJLjava/lang/String;Lcom/baidu/trace/model/Point;Ljava/lang/String;Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(IJ",
      "Ljava/lang/String;",
      "Lcom/baidu/trace/model/Point;",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 8
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/api/track/AddPointRequest;-><init>(IJ)V
    iput-object p4, p0, Lcom/baidu/trace/api/track/AddPointRequest;->a:Ljava/lang/String;
    iput-object p5, p0, Lcom/baidu/trace/api/track/AddPointRequest;->b:Lcom/baidu/trace/model/Point;
    iput-object p6, p0, Lcom/baidu/trace/api/track/AddPointRequest;->c:Ljava/lang/String;
    iput-object p7, p0, Lcom/baidu/trace/api/track/AddPointRequest;->d:Ljava/util/Map;
    return-void
.end method

.method public getColumns()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/AddPointRequest;->d:Ljava/util/Map;
    return-object v0
.end method

.method public getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/AddPointRequest;->a:Ljava/lang/String;
    return-object v0
.end method

.method public getObjectName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/AddPointRequest;->c:Ljava/lang/String;
    return-object v0
.end method

.method public getPoint()Lcom/baidu/trace/model/Point;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/track/AddPointRequest;->b:Lcom/baidu/trace/model/Point;
    return-object v0
.end method

.method public setColumns(Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/AddPointRequest;->d:Ljava/util/Map;
    return-void
.end method

.method public setEntityName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/AddPointRequest;->a:Ljava/lang/String;
    return-void
.end method

.method public setObjectName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/AddPointRequest;->c:Ljava/lang/String;
    return-void
.end method

.method public setPoint(Lcom/baidu/trace/model/Point;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/track/AddPointRequest;->b:Lcom/baidu/trace/model/Point;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 5
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, "AddPointRequest{tag="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/baidu/trace/api/track/AddPointRequest;->tag:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", serviceId="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-wide v2, p0, Lcom/baidu/trace/api/track/AddPointRequest;->serviceId:J
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;
    const-string v1, ", entityName='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/track/AddPointRequest;->a:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "', point="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v1, p0, Lcom/baidu/trace/api/track/AddPointRequest;->b:Lcom/baidu/trace/model/Point;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const-string v1, ", objectName='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/api/track/AddPointRequest;->c:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "', columns="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v1, p0, Lcom/baidu/trace/api/track/AddPointRequest;->d:Ljava/util/Map;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const/16 v1, 125
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
