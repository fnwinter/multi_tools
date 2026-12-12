.class public Lcom/baidubce/services/bos/model/Grantee;
.super Ljava/lang/Object;
.source "Grantee.java"

.field private id:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 24
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 32
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 33
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/Grantee;->setId(Ljava/lang/String;)V
    return-void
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
  .line 80
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    if-eq v2, v3, :L2
    return v1
  :L2
  .line 83
    check-cast p1, Lcom/baidubce/services/bos/model/Grantee;
  .line 84
    iget-object v2, p0, Lcom/baidubce/services/bos/model/Grantee;->id:Ljava/lang/String;
    if-nez v2, :L3
  .line 85
    iget-object p1, p1, Lcom/baidubce/services/bos/model/Grantee;->id:Ljava/lang/String;
    if-eqz p1, :L4
    return v1
  :L3
  .line 88
    iget-object p1, p1, Lcom/baidubce/services/bos/model/Grantee;->id:Ljava/lang/String;
    invoke-virtual { v2, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L4
    return v1
  :L4
    return v0
.end method

.method public getId()Ljava/lang/String;
  .registers 2
  .line 42
    iget-object v0, p0, Lcom/baidubce/services/bos/model/Grantee;->id:Ljava/lang/String;
    return-object v0
.end method

.method public hashCode()I
  .registers 3
  .line 68
    iget-object v0, p0, Lcom/baidubce/services/bos/model/Grantee;->id:Ljava/lang/String;
    if-nez v0, :L0
    const/4 v0, 0
    goto :L1
  :L0
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
  :L1
    const/16 v1, 31
    add-int/2addr v1, v0
    return v1
.end method

.method public setId(Ljava/lang/String;)V
  .registers 2
  .line 51
    iput-object p1, p0, Lcom/baidubce/services/bos/model/Grantee;->id:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 96
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Grantee [id="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidubce/services/bos/model/Grantee;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public withId(Ljava/lang/String;)Lcom/baidubce/services/bos/model/Grantee;
  .registers 2
  .line 60
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/Grantee;->setId(Ljava/lang/String;)V
    return-object p0
.end method
