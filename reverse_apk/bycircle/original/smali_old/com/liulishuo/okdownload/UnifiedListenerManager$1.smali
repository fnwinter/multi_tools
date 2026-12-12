.class Lcom/liulishuo/okdownload/UnifiedListenerManager$1;
.super Ljava/lang/Object;
.implements Lcom/liulishuo/okdownload/DownloadListener;
.source "UnifiedListenerManager.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/UnifiedListenerManager;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;

.method constructor <init>(Lcom/liulishuo/okdownload/UnifiedListenerManager;)V
  .registers 2
  .line 147
    iput-object p1, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public connectEnd(Lcom/liulishuo/okdownload/DownloadTask;IILjava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      "II",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;)V"
    }
  .end annotation
  .registers 9
  .line 220
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    iget-object v0, v0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-static { p1, v0 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->access$000(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 223
    array-length v1, v0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, v0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 225
    invoke-interface { v3, p1, p2, p3, p4 }, Lcom/liulishuo/okdownload/DownloadListener;->connectEnd(Lcom/liulishuo/okdownload/DownloadTask;IILjava/util/Map;)V
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-void
.end method

.method public connectStart(Lcom/liulishuo/okdownload/DownloadTask;ILjava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      "I",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;)V"
    }
  .end annotation
  .registers 8
  .line 208
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    iget-object v0, v0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-static { p1, v0 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->access$000(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 211
    array-length v1, v0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, v0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 213
    invoke-interface { v3, p1, p2, p3 }, Lcom/liulishuo/okdownload/DownloadListener;->connectStart(Lcom/liulishuo/okdownload/DownloadTask;ILjava/util/Map;)V
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-void
.end method

.method public connectTrialEnd(Lcom/liulishuo/okdownload/DownloadTask;ILjava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      "I",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;)V"
    }
  .end annotation
  .registers 8
  .line 173
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    iget-object v0, v0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-static { p1, v0 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->access$000(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 176
    array-length v1, v0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, v0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 178
    invoke-interface { v3, p1, p2, p3 }, Lcom/liulishuo/okdownload/DownloadListener;->connectTrialEnd(Lcom/liulishuo/okdownload/DownloadTask;ILjava/util/Map;)V
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-void
.end method

.method public connectTrialStart(Lcom/liulishuo/okdownload/DownloadTask;Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/liulishuo/okdownload/DownloadTask;",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;)V"
    }
  .end annotation
  .registers 7
  .line 161
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    iget-object v0, v0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-static { p1, v0 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->access$000(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 164
    array-length v1, v0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, v0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 166
    invoke-interface { v3, p1, p2 }, Lcom/liulishuo/okdownload/DownloadListener;->connectTrialStart(Lcom/liulishuo/okdownload/DownloadTask;Ljava/util/Map;)V
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-void
.end method

.method public downloadFromBeginning(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;)V
  .registers 8
  .line 185
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    iget-object v0, v0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-static { p1, v0 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->access$000(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 188
    array-length v1, v0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, v0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 190
    invoke-interface { v3, p1, p2, p3 }, Lcom/liulishuo/okdownload/DownloadListener;->downloadFromBeginning(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/cause/ResumeFailedCause;)V
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-void
.end method

.method public downloadFromBreakpoint(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  .registers 7
  .line 197
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    iget-object v0, v0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-static { p1, v0 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->access$000(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 200
    array-length v1, v0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, v0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 202
    invoke-interface { v3, p1, p2 }, Lcom/liulishuo/okdownload/DownloadListener;->downloadFromBreakpoint(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;)V
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-void
.end method

.method public fetchEnd(Lcom/liulishuo/okdownload/DownloadTask;IJ)V
  .registers 9
  .line 254
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    iget-object v0, v0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-static { p1, v0 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->access$000(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 257
    array-length v1, v0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, v0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 259
    invoke-interface { v3, p1, p2, p3, p4 }, Lcom/liulishuo/okdownload/DownloadListener;->fetchEnd(Lcom/liulishuo/okdownload/DownloadTask;IJ)V
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-void
.end method

.method public fetchProgress(Lcom/liulishuo/okdownload/DownloadTask;IJ)V
  .registers 9
  .line 243
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    iget-object v0, v0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-static { p1, v0 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->access$000(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 246
    array-length v1, v0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, v0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 248
    invoke-interface { v3, p1, p2, p3, p4 }, Lcom/liulishuo/okdownload/DownloadListener;->fetchProgress(Lcom/liulishuo/okdownload/DownloadTask;IJ)V
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-void
.end method

.method public fetchStart(Lcom/liulishuo/okdownload/DownloadTask;IJ)V
  .registers 9
  .line 231
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    iget-object v0, v0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-static { p1, v0 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->access$000(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 234
    array-length v1, v0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, v0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 236
    invoke-interface { v3, p1, p2, p3, p4 }, Lcom/liulishuo/okdownload/DownloadListener;->fetchStart(Lcom/liulishuo/okdownload/DownloadTask;IJ)V
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-void
.end method

.method public taskEnd(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
  .registers 8
  .line 266
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    iget-object v0, v0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-static { p1, v0 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->access$000(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 269
    array-length v1, v0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, v0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 271
    invoke-interface { v3, p1, p2, p3 }, Lcom/liulishuo/okdownload/DownloadListener;->taskEnd(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;)V
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
  .line 274
    iget-object p2, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    iget-object p2, p2, Lcom/liulishuo/okdownload/UnifiedListenerManager;->autoRemoveListenerIdList:Ljava/util/List;
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result p3
    invoke-static { p3 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p3
    invoke-interface { p2, p3 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result p2
    if-eqz p2, :L5
  .line 275
    iget-object p2, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    invoke-virtual { p1 }, Lcom/liulishuo/okdownload/DownloadTask;->getId()I
    move-result p1
    invoke-virtual { p2, p1 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->detachListener(I)V
  :L5
    return-void
.end method

.method public taskStart(Lcom/liulishuo/okdownload/DownloadTask;)V
  .registers 6
  .line 149
    iget-object v0, p0, Lcom/liulishuo/okdownload/UnifiedListenerManager$1;->this$0:Lcom/liulishuo/okdownload/UnifiedListenerManager;
    iget-object v0, v0, Lcom/liulishuo/okdownload/UnifiedListenerManager;->realListenerMap:Landroid/util/SparseArray;
    invoke-static { p1, v0 }, Lcom/liulishuo/okdownload/UnifiedListenerManager;->access$000(Lcom/liulishuo/okdownload/DownloadTask;Landroid/util/SparseArray;)[Lcom/liulishuo/okdownload/DownloadListener;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 152
    array-length v1, v0
    const/4 v2, 0
  :L1
    if-ge v2, v1, :L4
    aget-object v3, v0, v2
    if-nez v3, :L2
    goto :L3
  :L2
  .line 154
    invoke-interface { v3, p1 }, Lcom/liulishuo/okdownload/DownloadListener;->taskStart(Lcom/liulishuo/okdownload/DownloadTask;)V
  :L3
    add-int/lit8 v2, v2, 1
    goto :L1
  :L4
    return-void
.end method
