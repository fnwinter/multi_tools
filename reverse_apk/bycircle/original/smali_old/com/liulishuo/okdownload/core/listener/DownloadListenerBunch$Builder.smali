.class public Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;
.super Ljava/lang/Object;
.source "DownloadListenerBunch.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Builder"
.end annotation

.field private listenerList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/liulishuo/okdownload/DownloadListener;",
      ">;"
    }
  .end annotation
.end field

.method public constructor <init>()V
  .registers 2
  .line 143
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 145
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->listenerList:Ljava/util/List;
    return-void
.end method

.method public append(Lcom/liulishuo/okdownload/DownloadListener;)Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;
  .registers 3
    if-eqz p1, :L0
  .line 160
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->listenerList:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 161
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->listenerList:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L0
    return-object p0
.end method

.method public build()Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch;
  .registers 4
  .line 148
    new-instance v0, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch;
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->listenerList:Ljava/util/List;
  .line 149
    invoke-interface { v1 }, Ljava/util/List;->size()I
    move-result v2
    new-array v2, v2, [Lcom/liulishuo/okdownload/DownloadListener;
    invoke-interface { v1, v2 }, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    move-result-object v1
    check-cast v1, [Lcom/liulishuo/okdownload/DownloadListener;
    invoke-direct { v0, v1 }, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch;-><init>([Lcom/liulishuo/okdownload/DownloadListener;)V
    return-object v0
.end method

.method public remove(Lcom/liulishuo/okdownload/DownloadListener;)Z
  .registers 3
  .line 168
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/listener/DownloadListenerBunch$Builder;->listenerList:Ljava/util/List;
    invoke-interface { v0, p1 }, Ljava/util/List;->remove(Ljava/lang/Object;)Z
    move-result p1
    return p1
.end method
