.class public final Lcom/baidu/trace/api/entity/EntityInfo;
.super Ljava/lang/Object;

.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private f:Lcom/baidu/trace/api/entity/LatestLocation;

.method public constructor <init>()V
  .registers 1
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/baidu/trace/api/entity/LatestLocation;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;",
      "Lcom/baidu/trace/api/entity/LatestLocation;",
      ")V"
    }
  .end annotation
  .registers 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/baidu/trace/api/entity/EntityInfo;->a:Ljava/lang/String;
    iput-object p2, p0, Lcom/baidu/trace/api/entity/EntityInfo;->b:Ljava/lang/String;
    iput-object p3, p0, Lcom/baidu/trace/api/entity/EntityInfo;->c:Ljava/lang/String;
    iput-object p4, p0, Lcom/baidu/trace/api/entity/EntityInfo;->d:Ljava/lang/String;
    iput-object p5, p0, Lcom/baidu/trace/api/entity/EntityInfo;->e:Ljava/util/Map;
    iput-object p6, p0, Lcom/baidu/trace/api/entity/EntityInfo;->f:Lcom/baidu/trace/api/entity/LatestLocation;
    return-void
.end method

.method public final getColumns()Ljava/util/Map;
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
    iget-object v0, p0, Lcom/baidu/trace/api/entity/EntityInfo;->e:Ljava/util/Map;
    return-object v0
.end method

.method public final getCreateTime()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/EntityInfo;->d:Ljava/lang/String;
    return-object v0
.end method

.method public final getEntityDesc()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/EntityInfo;->b:Ljava/lang/String;
    return-object v0
.end method

.method public final getEntityName()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/EntityInfo;->a:Ljava/lang/String;
    return-object v0
.end method

.method public final getLatestLocation()Lcom/baidu/trace/api/entity/LatestLocation;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/EntityInfo;->f:Lcom/baidu/trace/api/entity/LatestLocation;
    return-object v0
.end method

.method public final getModifyTime()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/api/entity/EntityInfo;->c:Ljava/lang/String;
    return-object v0
.end method

.method public final setColumns(Ljava/util/Map;)V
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
    iput-object p1, p0, Lcom/baidu/trace/api/entity/EntityInfo;->e:Ljava/util/Map;
    return-void
.end method

.method public final setCreateTime(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/EntityInfo;->d:Ljava/lang/String;
    return-void
.end method

.method public final setEntityDesc(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/EntityInfo;->b:Ljava/lang/String;
    return-void
.end method

.method public final setEntityName(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/EntityInfo;->a:Ljava/lang/String;
    return-void
.end method

.method public final setLatestLocation(Lcom/baidu/trace/api/entity/LatestLocation;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/EntityInfo;->f:Lcom/baidu/trace/api/entity/LatestLocation;
    return-void
.end method

.method public final setModifyTime(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/api/entity/EntityInfo;->c:Ljava/lang/String;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 9
    iget-object v0, p0, Lcom/baidu/trace/api/entity/EntityInfo;->a:Ljava/lang/String;
    iget-object v1, p0, Lcom/baidu/trace/api/entity/EntityInfo;->b:Ljava/lang/String;
    iget-object v2, p0, Lcom/baidu/trace/api/entity/EntityInfo;->c:Ljava/lang/String;
    iget-object v3, p0, Lcom/baidu/trace/api/entity/EntityInfo;->d:Ljava/lang/String;
    iget-object v4, p0, Lcom/baidu/trace/api/entity/EntityInfo;->e:Ljava/util/Map;
    iget-object v5, p0, Lcom/baidu/trace/api/entity/EntityInfo;->f:Lcom/baidu/trace/api/entity/LatestLocation;
    new-instance v6, Ljava/lang/StringBuilder;
    const-string v7, "EntityInfo [entityName="
    invoke-direct { v6, v7 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v6, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v6, ", entityDesc="
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", modifyTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", createTime="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", columns="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", latestLocation="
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
