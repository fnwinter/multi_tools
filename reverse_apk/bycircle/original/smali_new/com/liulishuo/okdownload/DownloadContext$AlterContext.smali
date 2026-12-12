.class public Lcom/liulishuo/okdownload/DownloadContext$AlterContext;
.super Ljava/lang/Object;
.source "DownloadContext.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/DownloadContext;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "AlterContext"
.end annotation

.field private final context:Lcom/liulishuo/okdownload/DownloadContext;

.method constructor <init>(Lcom/liulishuo/okdownload/DownloadContext;)V
  .registers 2
  .line 437
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 438
    iput-object p1, p0, Lcom/liulishuo/okdownload/DownloadContext$AlterContext;->context:Lcom/liulishuo/okdownload/DownloadContext;
    return-void
.end method

.method public replaceTask(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/DownloadTask;)Lcom/liulishuo/okdownload/DownloadContext$AlterContext;
  .registers 6
  .line 449
    iget-object v0, p0, Lcom/liulishuo/okdownload/DownloadContext$AlterContext;->context:Lcom/liulishuo/okdownload/DownloadContext;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/DownloadContext;->access$1200(Lcom/liulishuo/okdownload/DownloadContext;)[Lcom/liulishuo/okdownload/DownloadTask;
    move-result-object v0
    const/4 v1, 0
  :L0
  .line 450
    array-length v2, v0
    if-ge v1, v2, :L2
  .line 451
    aget-object v2, v0, v1
    if-ne v2, p1, :L1
  .line 453
    aput-object p2, v0, v1
  :L1
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
    return-object p0
.end method
