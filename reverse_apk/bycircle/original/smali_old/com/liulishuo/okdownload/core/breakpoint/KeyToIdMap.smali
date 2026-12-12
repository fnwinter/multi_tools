.class public Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;
.super Ljava/lang/Object;
.source "KeyToIdMap.java"

.field private final idToKeyMap:Landroid/util/SparseArray;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/util/SparseArray<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private final keyToIdMap:Ljava/util/HashMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.method constructor <init>()V
  .registers 3
  .line 34
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    new-instance v1, Landroid/util/SparseArray;
    invoke-direct { v1 }, Landroid/util/SparseArray;-><init>()V
    invoke-direct { p0, v0, v1 }, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;-><init>(Ljava/util/HashMap;Landroid/util/SparseArray;)V
    return-void
.end method

.method constructor <init>(Ljava/util/HashMap;Landroid/util/SparseArray;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/HashMap<",
      "Ljava/lang/String;",
      "Ljava/lang/Integer;",
      ">;",
      "Landroid/util/SparseArray<",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 38
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 39
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;->keyToIdMap:Ljava/util/HashMap;
  .line 40
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;->idToKeyMap:Landroid/util/SparseArray;
    return-void
.end method

.method public add(Lcom/liulishuo/okdownload/DownloadTask;I)V
  .registers 5
  .line 58
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;->generateKey(Lcom/liulishuo/okdownload/DownloadTask;)Ljava/lang/String;
    move-result-object p1
  .line 59
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;->keyToIdMap:Ljava/util/HashMap;
    invoke-static { p2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v0, p1, v1 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 60
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;->idToKeyMap:Landroid/util/SparseArray;
    invoke-virtual { v0, p2, p1 }, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    return-void
.end method

.method generateKey(Lcom/liulishuo/okdownload/DownloadTask;)Ljava/lang/String;
  .registers 4
  .line 64
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getUrl()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getUri()Landroid/net/Uri;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getFilename()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public get(Lcom/liulishuo/okdownload/DownloadTask;)Ljava/lang/Integer;
  .registers 3
  .line 44
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;->keyToIdMap:Ljava/util/HashMap;
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;->generateKey(Lcom/liulishuo/okdownload/DownloadTask;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    if-eqz p1, :L0
    return-object p1
  :L0
    const/4 p1, 0
    return-object p1
.end method

.method public remove(I)V
  .registers 4
  .line 50
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;->idToKeyMap:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Ljava/lang/String;
    if-eqz v0, :L0
  .line 52
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;->keyToIdMap:Ljava/util/HashMap;
    invoke-virtual { v1, v0 }, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
  .line 53
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/breakpoint/KeyToIdMap;->idToKeyMap:Landroid/util/SparseArray;
    invoke-virtual { v0, p1 }, Landroid/util/SparseArray;->remove(I)V
  :L0
    return-void
.end method
