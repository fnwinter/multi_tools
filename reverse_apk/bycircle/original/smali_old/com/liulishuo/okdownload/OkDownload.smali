.class public Lcom/liulishuo/okdownload/OkDownload;
.super Ljava/lang/Object;
.source "OkDownload.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/liulishuo/okdownload/OkDownload$Builder;
  }
.end annotation

.field static volatile singleton:Lcom/liulishuo/okdownload/OkDownload;

.field private final breakpointStore:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;

.field private final callbackDispatcher:Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;

.field private final connectionFactory:Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;

.field private final context:Landroid/content/Context;

.field private final downloadDispatcher:Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;

.field private final downloadStrategy:Lcom/liulishuo/okdownload/core/download/DownloadStrategy;

.field monitor:Lcom/liulishuo/okdownload/DownloadMonitor;

.field private final outputStreamFactory:Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;

.field private final processFileStrategy:Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;

.method constructor <init>(Landroid/content/Context;Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;Lcom/liulishuo/okdownload/core/download/DownloadStrategy;)V
  .registers 9
  .line 56
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 57
    iput-object p1, p0, Lcom/liulishuo/okdownload/OkDownload;->context:Landroid/content/Context;
  .line 58
    iput-object p2, p0, Lcom/liulishuo/okdownload/OkDownload;->downloadDispatcher:Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;
  .line 59
    iput-object p3, p0, Lcom/liulishuo/okdownload/OkDownload;->callbackDispatcher:Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
  .line 60
    iput-object p4, p0, Lcom/liulishuo/okdownload/OkDownload;->breakpointStore:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;
  .line 61
    iput-object p5, p0, Lcom/liulishuo/okdownload/OkDownload;->connectionFactory:Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;
  .line 62
    iput-object p6, p0, Lcom/liulishuo/okdownload/OkDownload;->outputStreamFactory:Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;
  .line 63
    iput-object p7, p0, Lcom/liulishuo/okdownload/OkDownload;->processFileStrategy:Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
  .line 64
    iput-object p8, p0, Lcom/liulishuo/okdownload/OkDownload;->downloadStrategy:Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
  .line 66
    invoke-static { p4 }, Lcom/liulishuo/okdownload/core/Util;->createRemitDatabase(Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;
    move-result-object p1
    invoke-virtual { p2, p1 }, Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;->setDownloadStore(Lcom/liulishuo/okdownload/core/breakpoint/DownloadStore;)V
    return-void
.end method

.method public static setSingletonInstance(Lcom/liulishuo/okdownload/OkDownload;)V
  .catchall { :L0 .. :L3 } :L2
  .registers 3
  .line 108
    sget-object v0, Lcom/liulishuo/okdownload/OkDownload;->singleton:Lcom/liulishuo/okdownload/OkDownload;
    if-nez v0, :L4
  .line 112
    const-class v0, Lcom/liulishuo/okdownload/OkDownload;
    monitor-enter v0
  :L0
  .line 113
    sget-object v1, Lcom/liulishuo/okdownload/OkDownload;->singleton:Lcom/liulishuo/okdownload/OkDownload;
    if-nez v1, :L1
  .line 116
    sput-object p0, Lcom/liulishuo/okdownload/OkDownload;->singleton:Lcom/liulishuo/okdownload/OkDownload;
  .line 117
    monitor-exit v0
    return-void
  :L1
  .line 114
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v1, "OkDownload must be null."
    invoke-direct { p0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
  :L2
    move-exception p0
  .line 117
    monitor-exit v0
  :L3
    throw p0
  :L4
  .line 109
    new-instance p0, Ljava/lang/IllegalArgumentException;
    const-string v0, "OkDownload must be null."
    invoke-direct { p0, v0 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V
    throw p0
.end method

.method public static with()Lcom/liulishuo/okdownload/OkDownload;
  .catchall { :L0 .. :L4 } :L3
  .registers 3
  .line 94
    sget-object v0, Lcom/liulishuo/okdownload/OkDownload;->singleton:Lcom/liulishuo/okdownload/OkDownload;
    if-nez v0, :L5
  .line 95
    const-class v0, Lcom/liulishuo/okdownload/OkDownload;
    monitor-enter v0
  :L0
  .line 96
    sget-object v1, Lcom/liulishuo/okdownload/OkDownload;->singleton:Lcom/liulishuo/okdownload/OkDownload;
    if-nez v1, :L2
  .line 97
    sget-object v1, Lcom/liulishuo/okdownload/OkDownloadProvider;->context:Landroid/content/Context;
    if-eqz v1, :L1
  .line 100
    new-instance v1, Lcom/liulishuo/okdownload/OkDownload$Builder;
    sget-object v2, Lcom/liulishuo/okdownload/OkDownloadProvider;->context:Landroid/content/Context;
    invoke-direct { v1, v2 }, Lcom/liulishuo/okdownload/OkDownload$Builder;-><init>(Landroid/content/Context;)V
    invoke-virtual { v1 }, Lcom/liulishuo/okdownload/OkDownload$Builder;->build()Lcom/liulishuo/okdownload/OkDownload;
    move-result-object v1
    sput-object v1, Lcom/liulishuo/okdownload/OkDownload;->singleton:Lcom/liulishuo/okdownload/OkDownload;
    goto :L2
  :L1
  .line 98
    new-instance v1, Ljava/lang/IllegalStateException;
    const-string v2, "context == null"
    invoke-direct { v1, v2 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v1
  :L2
  .line 102
    monitor-exit v0
    goto :L5
  :L3
    move-exception v1
    monitor-exit v0
  :L4
    throw v1
  :L5
  .line 104
    sget-object v0, Lcom/liulishuo/okdownload/OkDownload;->singleton:Lcom/liulishuo/okdownload/OkDownload;
    return-object v0
.end method

.method public breakpointStore()Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;
  .registers 2
  .line 73
    iget-object v0, p0, Lcom/liulishuo/okdownload/OkDownload;->breakpointStore:Lcom/liulishuo/okdownload/core/breakpoint/BreakpointStore;
    return-object v0
.end method

.method public callbackDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
  .registers 2
  .line 71
    iget-object v0, p0, Lcom/liulishuo/okdownload/OkDownload;->callbackDispatcher:Lcom/liulishuo/okdownload/core/dispatcher/CallbackDispatcher;
    return-object v0
.end method

.method public connectionFactory()Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;
  .registers 2
  .line 75
    iget-object v0, p0, Lcom/liulishuo/okdownload/OkDownload;->connectionFactory:Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;
    return-object v0
.end method

.method public context()Landroid/content/Context;
  .registers 2
  .line 83
    iget-object v0, p0, Lcom/liulishuo/okdownload/OkDownload;->context:Landroid/content/Context;
    return-object v0
.end method

.method public downloadDispatcher()Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;
  .registers 2
  .line 69
    iget-object v0, p0, Lcom/liulishuo/okdownload/OkDownload;->downloadDispatcher:Lcom/liulishuo/okdownload/core/dispatcher/DownloadDispatcher;
    return-object v0
.end method

.method public downloadStrategy()Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
  .registers 2
  .line 81
    iget-object v0, p0, Lcom/liulishuo/okdownload/OkDownload;->downloadStrategy:Lcom/liulishuo/okdownload/core/download/DownloadStrategy;
    return-object v0
.end method

.method public getMonitor()Lcom/liulishuo/okdownload/DownloadMonitor;
  .registers 2
  .line 90
    iget-object v0, p0, Lcom/liulishuo/okdownload/OkDownload;->monitor:Lcom/liulishuo/okdownload/DownloadMonitor;
    return-object v0
.end method

.method public outputStreamFactory()Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;
  .registers 2
  .line 77
    iget-object v0, p0, Lcom/liulishuo/okdownload/OkDownload;->outputStreamFactory:Lcom/liulishuo/okdownload/core/file/DownloadOutputStream$Factory;
    return-object v0
.end method

.method public processFileStrategy()Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
  .registers 2
  .line 79
    iget-object v0, p0, Lcom/liulishuo/okdownload/OkDownload;->processFileStrategy:Lcom/liulishuo/okdownload/core/file/ProcessFileStrategy;
    return-object v0
.end method

.method public setMonitor(Lcom/liulishuo/okdownload/DownloadMonitor;)V
  .registers 2
  .line 86
    iput-object p1, p0, Lcom/liulishuo/okdownload/OkDownload;->monitor:Lcom/liulishuo/okdownload/DownloadMonitor;
    return-void
.end method
