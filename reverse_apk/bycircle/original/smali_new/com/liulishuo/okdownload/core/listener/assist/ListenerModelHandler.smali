.class public Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;
.super Ljava/lang/Object;
.implements Lcom/liulishuo/okdownload/core/listener/assist/ListenerAssist;
.source "ListenerModelHandler.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;,
    Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<T::",
    "Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/liulishuo/okdownload/core/listener/assist/ListenerAssist;"
  }
.end annotation

.field private alwaysRecoverModel:Ljava/lang/Boolean;

.field private final creator:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator<",
      "TT;>;"
    }
  .end annotation
.end field

.field final modelList:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "TT;>;"
    }
  .end annotation
.end field

.field volatile singleTaskModel:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "TT;"
    }
  .end annotation
.end field

.method constructor <init>(Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator<",
      "TT;>;)V"
    }
  .end annotation
  .registers 3
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 30
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0 }, Landroid/util/SparseArray;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->modelList:Landroid/util/SparseArray;
  .line 36
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->creator:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator;
    return-void
.end method

.method addAndGetModel(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      "Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;",
      ")TT;"
    }
  .end annotation
  .catchall { :L0 .. :L5 } :L4
  .registers 5
  .line 52
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->creator:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator;
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v1
    invoke-interface { v0, v1 }, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator;->create(I)Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    move-result-object v0
  .line 53
    monitor-enter p0
  :L0
  .line 54
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->singleTaskModel:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    if-nez v1, :L1
  .line 55
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->singleTaskModel:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    goto :L2
  :L1
  .line 57
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->modelList:Landroid/util/SparseArray;
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result p1
    invoke-virtual { v1, p1, v0 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  :L2
    if-eqz p2, :L3
  .line 61
    invoke-interface { v0, p2 }, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;->onInfoValid(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  :L3
  .line 63
    monitor-exit p0
    return-object v0
  :L4
    move-exception p1
    monitor-exit p0
  :L5
    throw p1
.end method

.method getOrRecoverModel(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      "Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;",
      ")TT;"
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L7
  .catchall { :L8 .. :L9 } :L7
  .registers 5
  .line 69
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v0
  .line 72
    monitor-enter p0
  :L0
  .line 73
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->singleTaskModel:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    if-eqz v1, :L1
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->singleTaskModel:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    invoke-interface { v1 }, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;->getId()I
    move-result v1
    if-ne v1, v0, :L1
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->singleTaskModel:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    goto :L2
  :L1
    const/4 v1, 0
  :L2
  .line 74
    monitor-exit p0
  :L3
    if-nez v1, :L4
  .line 75
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->modelList:Landroid/util/SparseArray;
    invoke-virtual { v1, v0 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    move-object v1, v0
    check-cast v1, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
  :L4
    if-nez v1, :L6
  .line 77
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->isAlwaysRecoverAssistModel()Z
    move-result v0
    if-nez v0, :L5
    goto :L6
  :L5
  .line 79
    invoke-virtual { p0, p1, p2 }, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->addAndGetModel(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    move-result-object p1
    return-object p1
  :L6
    return-object v1
  :L7
    move-exception p1
  :L8
  .line 74
    monitor-exit p0
  :L9
    throw p1
.end method

.method public isAlwaysRecoverAssistModel()Z
  .registers 2
  .line 40
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->alwaysRecoverModel:Ljava/lang/Boolean;
    if-eqz v0, :L0
    invoke-virtual { v0 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method removeOrCreate(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      "Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;",
      ")TT;"
    }
  .end annotation
  .catchall { :L0 .. :L3 } :L6
  .catchall { :L7 .. :L8 } :L6
  .registers 5
  .line 84
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result p1
  .line 86
    monitor-enter p0
  :L0
  .line 87
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->singleTaskModel:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    if-eqz v0, :L1
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->singleTaskModel:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    invoke-interface { v0 }, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;->getId()I
    move-result v0
    if-ne v0, p1, :L1
  .line 88
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->singleTaskModel:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    const/4 v1, 0
  .line 89
    iput-object v1, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->singleTaskModel:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    goto :L2
  :L1
  .line 91
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->modelList:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
  .line 92
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->modelList:Landroid/util/SparseArray;
    invoke-virtual { v1, p1 }, Landroid/util/SparseArray;->remove(I)V
  :L2
  .line 94
    monitor-exit p0
  :L3
    if-nez v0, :L5
  .line 97
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->creator:Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator;
    invoke-interface { v0, p1 }, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ModelCreator;->create(I)Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;
    move-result-object p1
    if-eqz p2, :L4
  .line 100
    invoke-interface { p1, p2 }, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler$ListenerModel;->onInfoValid(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  :L4
    return-object p1
  :L5
    return-object v0
  :L6
    move-exception p1
  :L7
  .line 94
    monitor-exit p0
  :L8
    throw p1
.end method

.method public setAlwaysRecoverAssistModel(Z)V
  .registers 2
  .line 44
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->alwaysRecoverModel:Ljava/lang/Boolean;
    return-void
.end method

.method public setAlwaysRecoverAssistModelIfNotSet(Z)V
  .registers 3
  .line 48
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->alwaysRecoverModel:Ljava/lang/Boolean;
    if-nez v0, :L0
    invoke-static { p1 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/listener/assist/ListenerModelHandler;->alwaysRecoverModel:Ljava/lang/Boolean;
  :L0
    return-void
.end method
