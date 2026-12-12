.class public Lcom/baidu/trace/api/entity/FilterCondition;
.super Ljava/lang/Object;

.field private a:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private b:J

.field private c:J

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
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/util/List;JJLjava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;JJ",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/entity/FilterCondition;->a:Ljava/util/List;
    iput-wide p2, p0, Lcom/baidu/trace/api/entity/FilterCondition;->b:J
    iput-wide p4, p0, Lcom/baidu/trace/api/entity/FilterCondition;->c:J
    iput-object p6, p0, Lcom/baidu/trace/api/entity/FilterCondition;->d:Ljava/util/Map;
    return-void
.end method

.method public getActiveTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/entity/FilterCondition;->b:J
    return-wide v0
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
    iget-object v0, p0, Lcom/baidu/trace/api/entity/FilterCondition;->d:Ljava/util/Map;
    return-object v0
.end method

.method public getEntityNames()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/FilterCondition;->a:Ljava/util/List;
    return-object v0
.end method

.method public getInActiveTime()J
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/api/entity/FilterCondition;->c:J
    return-wide v0
.end method

.method public setActiveTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/entity/FilterCondition;->b:J
    return-void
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
    iput-object p1, p0, Lcom/baidu/trace/api/entity/FilterCondition;->d:Ljava/util/Map;
    return-void
.end method

.method public setEntityNames(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/FilterCondition;->a:Ljava/util/List;
    return-void
.end method

.method public setInActiveTime(J)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/api/entity/FilterCondition;->c:J
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 9
    iget-object v0, p0, Lcom/baidu/trace/api/entity/FilterCondition;->a:Ljava/util/List;
    iget-wide v1, p0, Lcom/baidu/trace/api/entity/FilterCondition;->b:J
    iget-wide v3, p0, Lcom/baidu/trace/api/entity/FilterCondition;->c:J
    iget-object v5, p0, Lcom/baidu/trace/api/entity/FilterCondition;->d:Ljava/util/Map;
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "FilterCondition [entityNames="
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, ", activeTime="
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", inActiveTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3, v4 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", columns="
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
