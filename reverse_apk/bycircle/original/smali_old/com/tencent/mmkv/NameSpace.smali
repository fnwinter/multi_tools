.class public final Lcom/tencent/mmkv/NameSpace;
.super Ljava/lang/Object;
.source "NameSpace.java"

.field private final rootDir:Ljava/lang/String;

.method constructor <init>(Ljava/lang/String;)V
  .registers 2
  .line 34
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 35
    iput-object p1, p0, Lcom/tencent/mmkv/NameSpace;->rootDir:Ljava/lang/String;
    return-void
.end method

.method public backupOneToDirectory(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 4
  .line 121
    iget-object v0, p0, Lcom/tencent/mmkv/NameSpace;->rootDir:Ljava/lang/String;
    invoke-static { p1, p2, v0 }, Lcom/tencent/mmkv/MMKV;->backupOneToDirectory(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method public checkExist(Ljava/lang/String;)Z
  .registers 3
  .line 180
    iget-object v0, p0, Lcom/tencent/mmkv/NameSpace;->rootDir:Ljava/lang/String;
    invoke-static { p1, v0 }, Lcom/tencent/mmkv/MMKV;->checkExist(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method public getRootDir()Ljava/lang/String;
  .registers 2
  .line 42
    iget-object v0, p0, Lcom/tencent/mmkv/NameSpace;->rootDir:Ljava/lang/String;
    return-object v0
.end method

.method public isFileValid(Ljava/lang/String;)Z
  .registers 3
  .line 162
    iget-object v0, p0, Lcom/tencent/mmkv/NameSpace;->rootDir:Ljava/lang/String;
    invoke-static { p1, v0 }, Lcom/tencent/mmkv/MMKV;->isFileValid(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method public mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 8
  .line 53
    iget-object v3, p0, Lcom/tencent/mmkv/NameSpace;->rootDir:Ljava/lang/String;
    const-wide/16 v4, 0
    const/4 v1, 1
    const/4 v2, 0
    move-object v0, p1
    invoke-static/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide v0
    const/4 v2, 1
  .line 54
    invoke-static { v0, v1, p1, v2 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p1
    return-object p1
.end method

.method public mmkvWithID(Ljava/lang/String;I)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 9
  .line 66
    iget-object v3, p0, Lcom/tencent/mmkv/NameSpace;->rootDir:Ljava/lang/String;
    const-wide/16 v4, 0
    const/4 v2, 0
    move-object v0, p1
    move v1, p2
    invoke-static/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide v0
  .line 67
    invoke-static { v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p1
    return-object p1
.end method

.method public mmkvWithID(Ljava/lang/String;IJ)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 11
    const/4 v2, 0
  .line 80
    iget-object v3, p0, Lcom/tencent/mmkv/NameSpace;->rootDir:Ljava/lang/String;
    move-object v0, p1
    move v1, p2
    move-wide v4, p3
    invoke-static/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide p3
  .line 81
    invoke-static { p3, p4, p1, p2 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p1
    return-object p1
.end method

.method public mmkvWithID(Ljava/lang/String;ILjava/lang/String;)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 10
  .line 94
    iget-object v3, p0, Lcom/tencent/mmkv/NameSpace;->rootDir:Ljava/lang/String;
    const-wide/16 v4, 0
    move-object v0, p1
    move v1, p2
    move-object v2, p3
    invoke-static/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide v0
  .line 95
    invoke-static { v0, v1, p1, p2 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p1
    return-object p1
.end method

.method public mmkvWithID(Ljava/lang/String;ILjava/lang/String;J)Lcom/tencent/mmkv/MMKV;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/RuntimeException;
    }
  .end annotation
  .registers 12
  .line 110
    iget-object v3, p0, Lcom/tencent/mmkv/NameSpace;->rootDir:Ljava/lang/String;
    move-object v0, p1
    move v1, p2
    move-object v2, p3
    move-wide v4, p4
    invoke-static/range { v0 .. v5 }, Lcom/tencent/mmkv/MMKV;->getMMKVWithID(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;J)J
    move-result-wide p3
  .line 111
    invoke-static { p3, p4, p1, p2 }, Lcom/tencent/mmkv/MMKV;->checkProcessMode(JLjava/lang/String;I)Lcom/tencent/mmkv/MMKV;
    move-result-object p1
    return-object p1
.end method

.method public removeStorage(Ljava/lang/String;)Z
  .registers 3
  .line 172
    iget-object v0, p0, Lcom/tencent/mmkv/NameSpace;->rootDir:Ljava/lang/String;
    invoke-static { p1, v0 }, Lcom/tencent/mmkv/MMKV;->removeStorage(Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    return p1
.end method

.method public restoreOneMMKVFromDirectory(Ljava/lang/String;Ljava/lang/String;)Z
  .registers 4
  .line 131
    iget-object v0, p0, Lcom/tencent/mmkv/NameSpace;->rootDir:Ljava/lang/String;
    invoke-static { p1, p2, v0 }, Lcom/tencent/mmkv/MMKV;->restoreOneMMKVFromDirectory(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    move-result p1
    return p1
.end method
