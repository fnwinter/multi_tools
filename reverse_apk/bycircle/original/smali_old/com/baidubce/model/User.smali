.class public Lcom/baidubce/model/User;
.super Ljava/lang/Object;
.source "User.java"

.field private displayName:Ljava/lang/String;

.field private id:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 36
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 37
    invoke-virtual { p0, p1 }, Lcom/baidubce/model/User;->setId(Ljava/lang/String;)V
  .line 38
    invoke-virtual { p0, p2 }, Lcom/baidubce/model/User;->setDisplayName(Ljava/lang/String;)V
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
  .line 114
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v2
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v3
    if-eq v2, v3, :L2
    return v1
  :L2
  .line 117
    check-cast p1, Lcom/baidubce/model/User;
  .line 118
    iget-object v2, p0, Lcom/baidubce/model/User;->displayName:Ljava/lang/String;
    if-nez v2, :L3
  .line 119
    iget-object v2, p1, Lcom/baidubce/model/User;->displayName:Ljava/lang/String;
    if-eqz v2, :L4
    return v1
  :L3
  .line 122
    iget-object v3, p1, Lcom/baidubce/model/User;->displayName:Ljava/lang/String;
    invoke-virtual { v2, v3 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L4
    return v1
  :L4
  .line 125
    iget-object v2, p0, Lcom/baidubce/model/User;->id:Ljava/lang/String;
    if-nez v2, :L5
  .line 126
    iget-object p1, p1, Lcom/baidubce/model/User;->id:Ljava/lang/String;
    if-eqz p1, :L6
    return v1
  :L5
  .line 129
    iget-object p1, p1, Lcom/baidubce/model/User;->id:Ljava/lang/String;
    invoke-virtual { v2, p1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p1
    if-nez p1, :L6
    return v1
  :L6
    return v0
.end method

.method public getDisplayName()Ljava/lang/String;
  .registers 2
  .line 75
    iget-object v0, p0, Lcom/baidubce/model/User;->displayName:Ljava/lang/String;
    return-object v0
.end method

.method public getId()Ljava/lang/String;
  .registers 2
  .line 47
    iget-object v0, p0, Lcom/baidubce/model/User;->id:Ljava/lang/String;
    return-object v0
.end method

.method public hashCode()I
  .registers 4
  .line 101
    iget-object v0, p0, Lcom/baidubce/model/User;->displayName:Ljava/lang/String;
    const/4 v1, 0
    if-nez v0, :L0
    move v0, v1
    goto :L1
  :L0
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v0
  :L1
    const/16 v2, 31
    add-int/2addr v0, v2
    mul-int/2addr v0, v2
  .line 102
    iget-object v2, p0, Lcom/baidubce/model/User;->id:Ljava/lang/String;
    if-nez v2, :L2
    goto :L3
  :L2
    invoke-virtual { v2 }, Ljava/lang/String;->hashCode()I
    move-result v1
  :L3
    add-int/2addr v0, v1
    return v0
.end method

.method public setDisplayName(Ljava/lang/String;)V
  .registers 2
  .line 84
    iput-object p1, p0, Lcom/baidubce/model/User;->displayName:Ljava/lang/String;
    return-void
.end method

.method public setId(Ljava/lang/String;)V
  .registers 2
  .line 56
    iput-object p1, p0, Lcom/baidubce/model/User;->id:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 137
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "User [id="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidubce/model/User;->id:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", displayName="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/model/User;->displayName:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public withDisplayName(Ljava/lang/String;)Lcom/baidubce/model/User;
  .registers 2
  .line 93
    invoke-virtual { p0, p1 }, Lcom/baidubce/model/User;->setDisplayName(Ljava/lang/String;)V
    return-object p0
.end method

.method public withId(Ljava/lang/String;)Lcom/baidubce/model/User;
  .registers 2
  .line 65
    invoke-virtual { p0, p1 }, Lcom/baidubce/model/User;->setId(Ljava/lang/String;)V
    return-object p0
.end method
