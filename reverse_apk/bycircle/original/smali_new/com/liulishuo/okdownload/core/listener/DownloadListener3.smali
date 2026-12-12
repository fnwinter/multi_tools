.class public abstract Lcom/liulishuo/okdownload/core/listener/DownloadListener3;
.super Lcom/liulishuo/okdownload/core/listener/DownloadListener1;
.source "DownloadListener3.java"

.method public constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Lcom/liulishuo/okdownload/core/listener/DownloadListener1;-><init>()V
    return-void
.end method

.method protected abstract canceled(Lcom/liulishuo/okdownload/DownloadTask;)V
.end method

.method protected abstract completed(Lcom/liulishuo/okdownload/DownloadTask;)V
.end method

.method protected abstract error(Lcom/liulishuo/okdownload/DownloadTask;Ljava/lang/Exception;)V
.end method

.method protected abstract started(Lcom/liulishuo/okdownload/DownloadTask;)V
.end method

.method public taskEnd(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/cause/EndCause;Ljava/lang/Exception;Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;)V
  .registers 6
  .line 40
    sget-object p4, Lcom/liulishuo/okdownload/core/listener/DownloadListener3$1;->$SwitchMap$com$liulishuo$okdownload$core$cause$EndCause:[I
    invoke-virtual { p2 }, Lcom/liulishuo/okdownload/core/cause/EndCause;->ordinal()I
    move-result v0
    aget p4, p4, v0
    packed-switch p4, :L4
  .line 56
    new-instance p1, Ljava/lang/StringBuilder;
    const-string p3, "Don't support "
    invoke-direct { p1, p3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    const-string p2, "DownloadListener3"
    invoke-static { p2, p1 }, Lcom/liulishuo/okdownload/core/Util;->w(Ljava/lang/String;Ljava/lang/String;)V
    return-void
  :L0
  .line 53
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/listener/DownloadListener3;->warn(Lcom/liulishuo/okdownload/DownloadTask;)V
    return-void
  :L1
  .line 49
    invoke-virtual { p0, p1, p3 }, Lcom/liulishuo/okdownload/core/listener/DownloadListener3;->error(Lcom/liulishuo/okdownload/DownloadTask;Ljava/lang/Exception;)V
    return-void
  :L2
  .line 45
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/listener/DownloadListener3;->canceled(Lcom/liulishuo/okdownload/DownloadTask;)V
    return-void
  :L3
  .line 42
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/listener/DownloadListener3;->completed(Lcom/liulishuo/okdownload/DownloadTask;)V
    return-void
  :L4
  .packed-switch 1
    :L3
    :L2
    :L1
    :L1
    :L0
    :L0
  .end packed-switch
.end method

.method public final taskStart(Lcom/liulishuo/okdownload/DownloadTask;Lcom/liulishuo/okdownload/core/listener/assist/Listener1Assist$Listener1Model;)V
  .registers 3
  .line 34
    invoke-virtual { p0, p1 }, Lcom/liulishuo/okdownload/core/listener/DownloadListener3;->started(Lcom/liulishuo/okdownload/DownloadTask;)V
    return-void
.end method

.method protected abstract warn(Lcom/liulishuo/okdownload/DownloadTask;)V
.end method
