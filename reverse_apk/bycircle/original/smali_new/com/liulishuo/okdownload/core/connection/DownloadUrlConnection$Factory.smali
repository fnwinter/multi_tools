.class public Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Factory;
.super Ljava/lang/Object;
.implements Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Factory;
.source "DownloadUrlConnection.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Factory"
.end annotation

.field private final configuration:Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;

.method public constructor <init>()V
  .registers 2
    const/4 v0, 0
  .line 177
    invoke-direct { p0, v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Factory;-><init>(Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)V
    return-void
.end method

.method public constructor <init>(Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)V
  .registers 2
  .line 180
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 181
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Factory;->configuration:Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
    return-void
.end method

.method public create(Ljava/lang/String;)Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 190
    new-instance v0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Factory;->configuration:Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
    invoke-direct { v0, p1, v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;-><init>(Ljava/lang/String;Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)V
    return-object v0
.end method

.method create(Ljava/net/URL;)Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 185
    new-instance v0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Factory;->configuration:Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
    invoke-direct { v0, p1, v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;-><init>(Ljava/net/URL;Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)V
    return-object v0
.end method
