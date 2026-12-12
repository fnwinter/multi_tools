.class Lcom/liulishuo/okdownload/core/download/DownloadChain$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "DownloadChain.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/core/download/DownloadChain;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/liulishuo/okdownload/core/download/DownloadChain;

.method constructor <init>(Lcom/liulishuo/okdownload/core/download/DownloadChain;)V
  .registers 2
  .line 260
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain$1;->this$0:Lcom/liulishuo/okdownload/core/download/DownloadChain;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 262
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/download/DownloadChain$1;->this$0:Lcom/liulishuo/okdownload/core/download/DownloadChain;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/download/DownloadChain;->releaseConnection()V
    return-void
.end method
