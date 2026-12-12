.class Lcom/liulishuo/okdownload/DownloadContext$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "DownloadContext.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/liulishuo/okdownload/DownloadContext;->start(Lcom/liulishuo/okdownload/DownloadListener;Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/liulishuo/okdownload/DownloadContext;

.field final synthetic val$scheduleTaskList:Ljava/util/List;

.field final synthetic val$targetListener:Lcom/liulishuo/okdownload/DownloadListener;

.method constructor <init>(Lcom/liulishuo/okdownload/DownloadContext;Ljava/util/List;Lcom/liulishuo/okdownload/DownloadListener;)V
  .registers 4
  .line 117
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$1;->this$0:Lcom/liulishuo/okdownload/DownloadContext;
    iput-object p2, p0, Lcom/liulishuo/okdownload/DownloadContext$1;->val$scheduleTaskList:Ljava/util/List;
    iput-object p3, p0, Lcom/liulishuo/okdownload/DownloadContext$1;->val$targetListener:Lcom/liulishuo/okdownload/DownloadListener;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 4
  .line 119
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$1;->val$scheduleTaskList:Ljava/util/List;
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L2
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/liulishuo/okdownload/DownloadTask;
  .line 120
    iget-object v2, p0, Lcom/liulishuo/okdownload/DownloadContext$1;->this$0:Lcom/liulishuo/okdownload/DownloadContext;
    invoke-virtual { v2 }, Lcom/liulishuo/okdownload/DownloadContext;->isStarted()Z
    move-result v2
    if-nez v2, :L1
  .line 121
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$1;->this$0:Lcom/liulishuo/okdownload/DownloadContext;
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/DownloadTask;->isAutoCallbackToUIThread()Z
    move-result v1
    invoke-static { v0, v1 }, Lcom/liulishuo/okdownload/DownloadContext;->access$000(Lcom/liulishuo/okdownload/DownloadContext;Z)V
    return-void
  :L1
  .line 124
    iget-object v2, p0, Lcom/liulishuo/okdownload/DownloadContext$1;->val$targetListener:Lcom/liulishuo/okdownload/DownloadListener;
    invoke-virtual { v1, v2 }, Lcom/liulishuo/okdownload/DownloadTask;->execute(Lcom/liulishuo/okdownload/DownloadListener;)V
    goto :L0
  :L2
    return-void
.end method
