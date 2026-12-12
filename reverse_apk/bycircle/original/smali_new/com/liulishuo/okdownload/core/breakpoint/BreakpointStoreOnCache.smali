.class public Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;
.super Ljava/lang/Object;
.implements Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
.source "BreakpointStoreOnCache.java"

.field public final static FIRST_ID:I = 1

.field private final fileDirtyList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final keyToIdMap:Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;

.field private final responseFilenameMap:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private final sortedOccupiedIds:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private final storedInfos:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;",
      ">;"
    }
  .end annotation
.end field

.field private final unStoredTasks:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Lcom/liulishuo/okdownload/core/IdentifiedTask;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 4
  .line 44
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0 }, Landroid/util/SparseArray;-><init>()V
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct { v1 }, Ljava/util/ArrayList;-><init>()V
    new-instance v2, Ljava/util/HashMap;
    invoke-direct { v2 }, Ljava/util/HashMap;-><init>()V
    invoke-direct { p0, v0, v1, v2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;-><init>(Landroid/util/SparseArray;Ljava/util/List;Ljava/util/HashMap;)V
    return-void
.end method

.method public constructor <init>(Landroid/util/SparseArray;Ljava/util/List;Ljava/util/HashMap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/util/SparseArray<",
      "Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;",
      ">;",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 6
  .line 64
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 65
    new-instance v0, Landroid/util/SparseArray;
    invoke-direct { v0 }, Landroid/util/SparseArray;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->unStoredTasks:Landroid/util/SparseArray;
  .line 66
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->storedInfos:Landroid/util/SparseArray;
  .line 67
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->fileDirtyList:Ljava/util/List;
  .line 68
    iput-object p3, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->responseFilenameMap:Ljava/util/HashMap;
  .line 69
    new-instance p2, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;
    invoke-direct { p2 }, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;-><init>()V
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->keyToIdMap:Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;
  .line 71
    invoke-virtual { p1 }, Landroid/util/SparseArray;->size()I
    move-result p2
  .line 73
    new-instance p3, Ljava/util/ArrayList;
    invoke-direct { p3, p2 }, Ljava/util/ArrayList;-><init>(I)V
    iput-object p3, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->sortedOccupiedIds:Ljava/util/List;
    const/4 p3, 0
  :L0
    if-ge p3, p2, :L1
  .line 75
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->sortedOccupiedIds:Ljava/util/List;
    invoke-virtual { p1, p3 }, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    iget v1, v1, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->id:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 p3, p3, 1
    goto :L0
  :L1
  .line 77
    iget-object p1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->sortedOccupiedIds:Ljava/util/List;
    invoke-static { p1 }, Ljava/util/Collections;->sort(Ljava/util/List;)V
    return-void
.end method

.method constructor <init>(Landroid/util/SparseArray;Ljava/util/List;Ljava/util/HashMap;Landroid/util/SparseArray;Ljava/util/List;Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Landroid/util/SparseArray<",
      "Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;",
      ">;",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;",
      "Landroid/util/SparseArray<",
      "Lcom/liulishuo/okdownload/core/IdentifiedTask;",
      ">;",
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;",
      "Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;",
      ")V"
    }
  .end annotation
  .registers 7
  .line 53
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 54
    iput-object p4, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->unStoredTasks:Landroid/util/SparseArray;
  .line 55
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->fileDirtyList:Ljava/util/List;
  .line 56
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->storedInfos:Landroid/util/SparseArray;
  .line 57
    iput-object p3, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->responseFilenameMap:Ljava/util/HashMap;
  .line 58
    iput-object p5, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->sortedOccupiedIds:Ljava/util/List;
  .line 59
    iput-object p6, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->keyToIdMap:Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;
    return-void
.end method

.method declared-synchronized allocateId()I
  .catchall { :L0 .. :L9 } :L10
  .catchall { :L11 .. :L12 } :L10
  .registers 6
    monitor-enter p0
    const/4 v0, 0
    move v1, v0
    move v2, v1
  :L0
  .line 235
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->sortedOccupiedIds:Ljava/util/List;
    invoke-interface { v3 }, Ljava/util/List;->size()I
    move-result v3
    const/4 v4, 1
    if-ge v1, v3, :L4
  .line 236
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->sortedOccupiedIds:Ljava/util/List;
    invoke-interface { v3, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Integer;
    if-nez v3, :L1
    add-int/lit8 v0, v2, 1
    goto :L5
  :L1
  .line 243
    invoke-virtual { v3 }, Ljava/lang/Integer;->intValue()I
    move-result v3
    if-nez v2, :L2
    if-eq v3, v4, :L3
    move v1, v0
    move v0, v4
    goto :L5
  :L2
    add-int/lit8 v2, v2, 1
    if-eq v3, v2, :L3
    move v0, v2
    goto :L5
  :L3
    add-int/lit8 v1, v1, 1
    move v2, v3
    goto :L0
  :L4
    move v1, v0
  :L5
    if-nez v0, :L7
  .line 264
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->sortedOccupiedIds:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->isEmpty()Z
    move-result v0
    if-eqz v0, :L6
    goto :L8
  :L6
  .line 267
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->sortedOccupiedIds:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    sub-int/2addr v1, v4
    invoke-interface { v0, v1 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/Integer;
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    add-int/2addr v4, v0
  .line 268
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->sortedOccupiedIds:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v1
    goto :L8
  :L7
    move v4, v0
  :L8
  .line 272
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->sortedOccupiedIds:Ljava/util/List;
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { v0, v1, v2 }, Ljava/util/List;->add(ILjava/lang/Object;)V
  :L9
  .line 274
    monitor-exit p0
    return v4
  :L10
    move-exception v0
  :L11
    monitor-exit p0
  :L12
    throw v0
.end method

.method public createAndInsert(Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .catchall { :L0 .. :L2 } :L1
  .registers 6
  .line 87
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result v0
  .line 89
    new-instance v1, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getUrl()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getParentFile()Ljava/io/File;
    move-result-object v3
  .line 90
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getFilename()Ljava/lang/String;
    move-result-object p1
    invoke-direct { v1, v0, v2, v3, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;-><init>(ILjava/lang/String;Ljava/io/File;Ljava/lang/String;)V
  .line 91
    monitor-enter p0
  :L0
  .line 92
    iget-object p1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->storedInfos:Landroid/util/SparseArray;
    invoke-virtual { p1, v0, v1 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  .line 93
    iget-object p1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->unStoredTasks:Landroid/util/SparseArray;
    invoke-virtual { p1, v0 }, Landroid/util/SparseArray;->remove(I)V
  .line 94
    monitor-exit p0
    return-object v1
  :L1
    move-exception p1
    monitor-exit p0
  :L2
    throw p1
.end method

.method public findAnotherInfoFromCompare(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .catchall { :L0 .. :L1 } :L6
  .catchall { :L7 .. :L8 } :L6
  .registers 8
  .line 197
    monitor-enter p0
  :L0
  .line 198
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->storedInfos:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->clone()Landroid/util/SparseArray;
    move-result-object v0
  .line 199
    monitor-exit p0
  :L1
  .line 200
    invoke-virtual { v0 }, Landroid/util/SparseArray;->size()I
    move-result v1
    const/4 v2, 0
  :L2
    if-ge v2, v1, :L5
  .line 202
    invoke-virtual { v0, v2 }, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    if-ne v3, p2, :L3
    goto :L4
  :L3
  .line 205
    invoke-virtual { v3, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->isSameFrom(Lcom/liulishuo/okdownload/DownloadTask;)Z
    move-result v4
    if-eqz v4, :L4
    return-object v3
  :L4
    add-int/lit8 v2, v2, 1
    goto :L2
  :L5
    const/4 p1, 0
    return-object p1
  :L6
    move-exception p1
  :L7
  .line 199
    monitor-exit p0
  :L8
    throw p1
.end method

.method public declared-synchronized findOrCreateId(Lcom/liulishuo/okdownload/DownloadTask;)I
  .catchall { :L0 .. :L1 } :L13
  .catchall { :L2 .. :L4 } :L13
  .catchall { :L6 .. :L9 } :L13
  .catchall { :L11 .. :L12 } :L13
  .catchall { :L14 .. :L15 } :L13
  .registers 7
    monitor-enter p0
  :L0
  .line 168
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->keyToIdMap:Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;->get(Lcom/liulishuo/okdownload/DownloadTask;)Ljava/lang/Integer;
    move-result-object v0
    if-eqz v0, :L2
  .line 169
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L1
    monitor-exit p0
    return p1
  :L2
  .line 171
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->storedInfos:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->size()I
    move-result v0
    const/4 v1, 0
    move v2, v1
  :L3
    if-ge v2, v0, :L6
  .line 173
    iget-object v3, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->storedInfos:Landroid/util/SparseArray;
    invoke-virtual { v3, v2 }, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    if-eqz v3, :L5
  .line 174
    invoke-virtual { v3, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->isSameFrom(Lcom/liulishuo/okdownload/DownloadTask;)Z
    move-result v4
    if-eqz v4, :L5
  .line 175
    iget p1, v3, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->id:I
  :L4
    monitor-exit p0
    return p1
  :L5
    add-int/lit8 v2, v2, 1
    goto :L3
  :L6
  .line 179
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->unStoredTasks:Landroid/util/SparseArray;
    invoke-virtual { v0 }, Landroid/util/SparseArray;->size()I
    move-result v0
  :L7
    if-ge v1, v0, :L11
  .line 181
    iget-object v2, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->unStoredTasks:Landroid/util/SparseArray;
    invoke-virtual { v2, v1 }, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Lcom/liulishuo/okdownload/core/IdentifiedTask;
    if-nez v2, :L8
    goto :L10
  :L8
  .line 183
    invoke-virtual { v2, p1 }, Lcom/liulishuo/okdownload/core/IdentifiedTask;->compareIgnoreId(Lcom/liulishuo/okdownload/core/IdentifiedTask;)Z
    move-result v3
    if-eqz v3, :L10
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/core/IdentifiedTask;->getId()I
    move-result p1
  :L9
    monitor-exit p0
    return p1
  :L10
    add-int/lit8 v1, v1, 1
    goto :L7
  :L11
  .line 186
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->allocateId()I
    move-result v0
  .line 187
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->unStoredTasks:Landroid/util/SparseArray;
    invoke-virtual { p1, v0 }, Lcom/liulishuo/okdownload/DownloadTask;->mock(I)Lcom/liulishuo/okdownload/DownloadTask$MockTaskForCompare;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  .line 188
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->keyToIdMap:Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;
    invoke-virtual { v1, p1, v0 }, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;->add(Lcom/liulishuo/okdownload/DownloadTask;I)V
  :L12
  .line 189
    monitor-exit p0
    return v0
  :L13
    move-exception p1
  :L14
    monitor-exit p0
  :L15
    throw p1
.end method

.method public get(I)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .registers 3
  .line 82
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->storedInfos:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    return-object p1
.end method

.method public getAfterCompleted(I)Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
  .registers 2
    const/4 p1, 0
    return-object p1
.end method

.method public getResponseFilename(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 222
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->responseFilenameMap:Ljava/util/HashMap;
    invoke-virtual { v0, p1 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    return-object p1
.end method

.method public isFileDirty(I)Z
  .registers 3
  .line 218
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->fileDirtyList:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v0, p1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method

.method public isOnlyMemoryCache()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public markFileClear(I)Z
  .catchall { :L0 .. :L2 } :L1
  .registers 4
  .line 155
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->fileDirtyList:Ljava/util/List;
    monitor-enter v0
  :L0
  .line 156
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->fileDirtyList:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v1, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    move-result p1
    monitor-exit v0
    return p1
  :L1
    move-exception p1
  .line 157
    monitor-exit v0
  :L2
    throw p1
.end method

.method public markFileDirty(I)Z
  .catchall { :L0 .. :L3 } :L2
  .registers 5
  .line 143
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->fileDirtyList:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L4
  .line 144
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->fileDirtyList:Ljava/util/List;
    monitor-enter v0
  :L0
  .line 145
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->fileDirtyList:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
  .line 146
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->fileDirtyList:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    invoke-interface { v1, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const/4 p1, 1
  .line 147
    monitor-exit v0
    return p1
  :L1
  .line 149
    monitor-exit v0
    goto :L4
  :L2
    move-exception p1
    monitor-exit v0
  :L3
    throw p1
  :L4
    const/4 p1, 0
    return p1
.end method

.method public onSyncToFilesystemSuccess(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;IJ)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 7
  .line 103
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->storedInfos:Landroid/util/SparseArray;
    iget v1, p1, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->id:I
    invoke-virtual { v0, v1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    if-ne p1, v0, :L0
  .line 106
    invoke-virtual { v0, p2 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getBlock(I)Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;
    move-result-object p1
    invoke-virtual { p1, p3, p4 }, Lcom/liulishuo/okdownload/core/breakpoint/BlockInfo;->increaseCurrentOffset(J)V
    return-void
  :L0
  .line 104
    new-instance p1, Ljava/io/IOException;
    const-string p2, "Info not on store!"
    invoke-direct { p1, p2 }, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public onTaskEnd(ILcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
  .registers 4
  .line 132
    sget-object p3, Lcom/liulishuo/okdownload/core/cause/EndCause;->COMPLETED:Lcom/liulishuo/okdownload/core/cause/EndCause;
    if-ne p2, p3, :L0
  .line 133
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->remove(I)V
  :L0
    return-void
.end method

.method public onTaskStart(I)V
  .registers 2
    return-void
.end method

.method public declared-synchronized remove(I)V
  .catchall { :L0 .. :L2 } :L3
  .catchall { :L4 .. :L5 } :L3
  .registers 4
    monitor-enter p0
  :L0
  .line 161
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->storedInfos:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->remove(I)V
  .line 162
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->unStoredTasks:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :L1
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->sortedOccupiedIds:Ljava/util/List;
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
  :L1
  .line 163
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->keyToIdMap:Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;
    invoke-virtual { v0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;->remove(I)V
  :L2
  .line 164
    monitor-exit p0
    return-void
  :L3
    move-exception p1
  :L4
    monitor-exit p0
  :L5
    throw p1
.end method

.method public update(Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)Z
  .catchall { :L2 .. :L4 } :L3
  .registers 5
  .line 111
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getFilename()Ljava/lang/String;
    move-result-object v0
  .line 112
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->isTaskOnlyProvidedParentPath()Z
    move-result v1
    if-eqz v1, :L0
    if-eqz v0, :L0
  .line 113
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->responseFilenameMap:Ljava/util/HashMap;
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->getUrl()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2, v0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  :L0
  .line 116
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->storedInfos:Landroid/util/SparseArray;
    iget v1, p1, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->id:I
    invoke-virtual { v0, v1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    if-eqz v0, :L5
    const/4 v1, 1
    if-ne v0, p1, :L1
    return v1
  :L1
  .line 121
    monitor-enter p0
  :L2
  .line 122
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStoreOnCache;->storedInfos:Landroid/util/SparseArray;
    iget v2, p1, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->id:I
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;->copy()Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;
    move-result-object p1
    invoke-virtual { v0, v2, p1 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
  .line 123
    monitor-exit p0
    return v1
  :L3
    move-exception p1
    monitor-exit p0
  :L4
    throw p1
  :L5
    const/4 p1, 0
    return p1
.end method
