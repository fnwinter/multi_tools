.class Lcom/liulishuo/okdownload/DownloadContext$2;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "DownloadContext.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/liulishuo/okdownload/DownloadContext;->callbackQueueEndOnSerialLoop(Z)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/liulishuo/okdownload/DownloadContext;

.method constructor <init>(Lcom/liulishuo/okdownload/DownloadContext;)V
  .registers 2
  .line 149
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$2;->this$0:Lcom/liulishuo/okdownload/DownloadContext;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 3
  .line 151
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$2;->this$0:Lcom/liulishuo/okdownload/DownloadContext;
    iget-object v0, v0, Lcom/liulishuo/okdownload/DownloadContext;->contextListener:Lcom/liulishuo/okdownload/DownloadContextListener;
    iget-object v1, p0, Lcom/liulishuo/okdownload/DownloadContext$2;->this$0:Lcom/liulishuo/okdownload/DownloadContext;
    invoke-interface { v0, v1 }, Lcom/liulishuo/okdownload/DownloadContextListener;->queueEnd(Lcom/liulishuo/okdownload/DownloadContext;)V
    return-void
.end method
