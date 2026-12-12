.class public Lcom/baidubce/services/bos/model/Grant;
.super Ljava/lang/Object;
.source "Grant.java"

.field private grantee:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Grantee;",
      ">;"
    }
  .end annotation
.end field

.field private permission:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Permission;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Grantee;",
      ">;",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Permission;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 33
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 34
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/Grant;->setGrantee(Ljava/util/List;)V
  .line 35
    invoke-virtual { p0, p2 }, Lcom/baidubce/services/bos/model/Grant;->setPermission(Ljava/util/List;)V
    return-void
.end method

.method private equalList(Ljava/util/List;Ljava/util/List;)Z
  .registers 6
  .line 129
    invoke-interface { p1 }, Ljava/util/List;->size()I
    move-result v0
    invoke-interface { p2 }, Ljava/util/List;->size()I
    move-result v1
    const/4 v2, 0
    if-eq v0, v1, :L0
    return v2
  :L0
  .line 132
    invoke-interface { p1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L2
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
  .line 133
    invoke-interface { p2, v0 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
    return v2
  :L2
    const/4 p1, 1
    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
  .registers 6
    const/4 v0, 1
    if-ne p0, p1, :L0
    return v0
  :L0
    const/4 v1, 0
    if-nez p1, :L1
    return v1
  :L1
  .line 111
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    if-eq v2, v3, :L2
    return v1
  :L2
  .line 114
    check-cast p1, Lcom/baidubce/services/bos/model/Grant;
  .line 115
    iget-object v2, p0, Lcom/baidubce/services/bos/model/Grant;->grantee:Ljava/util/List;
    if-nez v2, :L3
  .line 116
    iget-object v2, p1, Lcom/baidubce/services/bos/model/Grant;->grantee:Ljava/util/List;
    if-eqz v2, :L4
    return v1
  :L3
  .line 119
    iget-object v3, p1, Lcom/baidubce/services/bos/model/Grant;->grantee:Ljava/util/List;
    invoke-virtual { v2, v3 }, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L4
    return v1
  :L4
  .line 122
    iget-object v2, p0, Lcom/baidubce/services/bos/model/Grant;->permission:Ljava/util/List;
    iget-object p1, p1, Lcom/baidubce/services/bos/model/Grant;->permission:Ljava/util/List;
    invoke-direct { p0, v2, p1 }, Lcom/baidubce/services/bos/model/Grant;->equalList(Ljava/util/List;Ljava/util/List;)Z
    move-result p1
    if-nez p1, :L5
    return v1
  :L5
    return v0
.end method

.method public getGrantee()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Grantee;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 44
    iget-object v0, p0, Lcom/baidubce/services/bos/model/Grant;->grantee:Ljava/util/List;
    return-object v0
.end method

.method public getPermission()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Permission;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 72
    iget-object v0, p0, Lcom/baidubce/services/bos/model/Grant;->permission:Ljava/util/List;
    return-object v0
.end method

.method public hashCode()I
  .registers 4
  .line 98
    iget-object v0, p0, Lcom/baidubce/services/bos/model/Grant;->grantee:Ljava/util/List;
    const/4 v1, 0
    if-nez v0, :L0
    move v0, v1
    goto :L1
  :L0
    invoke-virtual { v0 }, Ljava/lang/Object;->hashCode()I
    move-result v0
  :L1
    const/16 v2, 31
    add-int/2addr v0, v2
    mul-int/2addr v0, v2
  .line 99
    iget-object v2, p0, Lcom/baidubce/services/bos/model/Grant;->permission:Ljava/util/List;
    if-nez v2, :L2
    goto :L3
  :L2
    invoke-virtual { v2 }, Ljava/lang/Object;->hashCode()I
    move-result v1
  :L3
    add-int/2addr v0, v1
    return v0
.end method

.method public setGrantee(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Grantee;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 53
    iput-object p1, p0, Lcom/baidubce/services/bos/model/Grant;->grantee:Ljava/util/List;
    return-void
.end method

.method public setPermission(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Permission;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 81
    iput-object p1, p0, Lcom/baidubce/services/bos/model/Grant;->permission:Ljava/util/List;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 142
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Grant [grantee="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidubce/services/bos/model/Grant;->grantee:Ljava/util/List;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", permission="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/services/bos/model/Grant;->permission:Ljava/util/List;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public withGrantee(Ljava/util/List;)Lcom/baidubce/services/bos/model/Grant;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Grantee;",
      ">;)",
      "Lcom/baidubce/services/bos/model/Grant;"
    }
  .end annotation
  .registers 2
  .line 62
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/Grant;->setGrantee(Ljava/util/List;)V
    return-object p0
.end method

.method public withPermission(Ljava/util/List;)Lcom/baidubce/services/bos/model/Grant;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/baidubce/services/bos/model/Permission;",
      ">;)",
      "Lcom/baidubce/services/bos/model/Grant;"
    }
  .end annotation
  .registers 2
  .line 90
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/Grant;->setPermission(Ljava/util/List;)V
    return-object p0
.end method
