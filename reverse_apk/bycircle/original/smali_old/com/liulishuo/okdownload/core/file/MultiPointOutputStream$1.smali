.class Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$1;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "MultiPointOutputStream.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;-><init>(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/breakpoint/BreakpointInfo;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;Ljava/lang/Runnable;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;

.method constructor <init>(Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;)V
  .registers 2
  .line 106
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$1;->this$0:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public run()V
  .registers 2
  .line 109
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream$1;->this$0:Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;
    invoke-virtual { v0 }, Lcom/liulishuo/okdownload/core/file/MultiPointOutputStream;->runSyncDelayException()V
    return-void
.end method
