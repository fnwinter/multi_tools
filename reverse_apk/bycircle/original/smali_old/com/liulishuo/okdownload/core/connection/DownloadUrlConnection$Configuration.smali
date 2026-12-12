.class public Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
.super Ljava/lang/Object;
.source "DownloadUrlConnection.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "Configuration"
.end annotation

.field private connectTimeout:Ljava/lang/Integer;

.field private proxy:Ljava/net/Proxy;

.field private readTimeout:Ljava/lang/Integer;

.method public constructor <init>()V
  .registers 1
  .line 198
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method static synthetic access$000(Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)Ljava/net/Proxy;
  .registers 1
  .line 198
    iget-object p0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;->proxy:Ljava/net/Proxy;
    return-object p0
.end method

.method static synthetic access$100(Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)Ljava/lang/Integer;
  .registers 1
  .line 198
    iget-object p0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;->readTimeout:Ljava/lang/Integer;
    return-object p0
.end method

.method static synthetic access$200(Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)Ljava/lang/Integer;
  .registers 1
  .line 198
    iget-object p0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;->connectTimeout:Ljava/lang/Integer;
    return-object p0
.end method

.method public connectTimeout(I)Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
  .registers 2
  .line 247
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;->connectTimeout:Ljava/lang/Integer;
    return-object p0
.end method

.method public proxy(Ljava/net/Proxy;)Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
  .registers 2
  .line 211
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;->proxy:Ljava/net/Proxy;
    return-object p0
.end method

.method public readTimeout(I)Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
  .registers 2
  .line 230
    invoke-static { p1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;->readTimeout:Ljava/lang/Integer;
    return-object p0
.end method
