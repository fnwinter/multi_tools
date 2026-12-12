.class public Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;
.super Ljava/lang/Object;
.implements Lcom/liulishuo/okdownload/core/connection/DownloadConnection;
.implements Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;
.source "DownloadUrlConnection.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$RedirectHandler;,
    Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;,
    Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Factory;
  }
.end annotation

.field private final static TAG:Ljava/lang/String; = "DownloadUrlConnection"

.field private configuration:Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;

.field protected connection:Ljava/net/URLConnection;

.field private redirectHandler:Lcom/liulishuo/okdownload/IRedirectHandler;

.field private url:Ljava/net/URL;

.method public constructor <init>(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
    const/4 v0, 0
  .line 74
    invoke-direct { p0, p1, v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;-><init>(Ljava/lang/String;Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 56
    new-instance v0, Ljava/net/URL;
    invoke-direct { v0, p1 }, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-direct { p0, v0, p2 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;-><init>(Ljava/net/URL;Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)V
    return-void
.end method

.method public constructor <init>(Ljava/net/URL;Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 60
    new-instance v0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$RedirectHandler;
    invoke-direct { v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$RedirectHandler;-><init>()V
    invoke-direct { p0, p1, p2, v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;-><init>(Ljava/net/URL;Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;Lcom/liulishuo/okdownload/IRedirectHandler;)V
    return-void
.end method

.method public constructor <init>(Ljava/net/URL;Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;Lcom/liulishuo/okdownload/IRedirectHandler;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 4
  .line 66
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 67
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->configuration:Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
  .line 68
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->url:Ljava/net/URL;
  .line 69
    iput-object p3, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->redirectHandler:Lcom/liulishuo/okdownload/IRedirectHandler;
  .line 70
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->configUrlConnection()V
    return-void
.end method

.method constructor <init>(Ljava/net/URLConnection;)V
  .registers 3
  .line 46
    new-instance v0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$RedirectHandler;
    invoke-direct { v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$RedirectHandler;-><init>()V
    invoke-direct { p0, p1, v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;-><init>(Ljava/net/URLConnection;Lcom/liulishuo/okdownload/IRedirectHandler;)V
    return-void
.end method

.method constructor <init>(Ljava/net/URLConnection;Lcom/liulishuo/okdownload/IRedirectHandler;)V
  .registers 3
  .line 49
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 50
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
  .line 51
    invoke-virtual { p1 }, Ljava/net/URLConnection;->getURL()Ljava/net/URL;
    move-result-object p1
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->url:Ljava/net/URL;
  .line 52
    iput-object p2, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->redirectHandler:Lcom/liulishuo/okdownload/IRedirectHandler;
    return-void
.end method

.method static synthetic access$302(Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;Ljava/net/URL;)Ljava/net/URL;
  .registers 2
  .line 36
    iput-object p1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->url:Ljava/net/URL;
    return-object p1
.end method

.method public addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 101
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    invoke-virtual { v0, p1, p2 }, Ljava/net/URLConnection;->addRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method

.method configUrlConnection()V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 78
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "config connection for "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->url:Ljava/net/URL;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    const-string v1, "DownloadUrlConnection"
    invoke-static { v1, v0 }, Lcom/liulishuo/okdownload/core/Util;->d(Ljava/lang/String;Ljava/lang/String;)V
  .line 79
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->configuration:Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
    if-eqz v0, :L0
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;->access$000(Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)Ljava/net/Proxy;
    move-result-object v0
    if-eqz v0, :L0
  .line 80
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->url:Ljava/net/URL;
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->configuration:Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
    invoke-static { v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;->access$000(Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)Ljava/net/Proxy;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/net/URL;->openConnection(Ljava/net/Proxy;)Ljava/net/URLConnection;
    move-result-object v0
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    goto :L1
  :L0
  .line 82
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->url:Ljava/net/URL;
    invoke-virtual { v0 }, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v0
    iput-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
  :L1
  .line 84
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    instance-of v1, v0, Ljava/net/HttpURLConnection;
    if-eqz v1, :L2
  .line 85
    check-cast v0, Ljava/net/HttpURLConnection;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V
  :L2
  .line 88
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->configuration:Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
    if-eqz v0, :L4
  .line 89
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;->access$100(Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)Ljava/lang/Integer;
    move-result-object v0
    if-eqz v0, :L3
  .line 90
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->configuration:Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
    invoke-static { v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;->access$100(Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/net/URLConnection;->setReadTimeout(I)V
  :L3
  .line 93
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->configuration:Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
    invoke-static { v0 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;->access$200(Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)Ljava/lang/Integer;
    move-result-object v0
    if-eqz v0, :L4
  .line 94
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->configuration:Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;
    invoke-static { v1 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;->access$200(Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection$Configuration;)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    invoke-virtual { v0, v1 }, Ljava/net/URLConnection;->setConnectTimeout(I)V
  :L4
    return-void
.end method

.method public execute()Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 106
    invoke-virtual { p0 }, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->getRequestProperties()Ljava/util/Map;
    move-result-object v0
  .line 107
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    invoke-virtual { v1 }, Ljava/net/URLConnection;->connect()V
  .line 108
    iget-object v1, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->redirectHandler:Lcom/liulishuo/okdownload/IRedirectHandler;
    invoke-interface { v1, p0, p0, v0 }, Lcom/liulishuo/okdownload/IRedirectHandler;->handleRedirect(Lcom/liulishuo/okdownload/core/connection/DownloadConnection;Lcom/liulishuo/okdownload/core/connection/DownloadConnection$Connected;Ljava/util/Map;)V
    return-object p0
.end method

.method public getInputStream()Ljava/io/InputStream;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 2
  .line 123
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    invoke-virtual { v0 }, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v0
    return-object v0
.end method

.method public getRedirectLocation()Ljava/lang/String;
  .registers 2
  .line 148
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->redirectHandler:Lcom/liulishuo/okdownload/IRedirectHandler;
    invoke-interface { v0 }, Lcom/liulishuo/okdownload/IRedirectHandler;->getRedirectLocation()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getRequestProperties()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;"
    }
  .end annotation
  .registers 2
  .line 164
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    invoke-virtual { v0 }, Ljava/net/URLConnection;->getRequestProperties()Ljava/util/Map;
    move-result-object v0
    return-object v0
.end method

.method public getRequestProperty(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 169
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    invoke-virtual { v0, p1 }, Ljava/net/URLConnection;->getRequestProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getResponseCode()I
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 3
  .line 114
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    instance-of v1, v0, Ljava/net/HttpURLConnection;
    if-eqz v1, :L0
  .line 115
    check-cast v0, Ljava/net/HttpURLConnection;
    invoke-virtual { v0 }, Ljava/net/HttpURLConnection;->getResponseCode()I
    move-result v0
    return v0
  :L0
    const/4 v0, 0
    return v0
.end method

.method public getResponseHeaderField(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 143
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    invoke-virtual { v0, p1 }, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method public getResponseHeaderFields()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;>;"
    }
  .end annotation
  .registers 2
  .line 138
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    invoke-virtual { v0 }, Ljava/net/URLConnection;->getHeaderFields()Ljava/util/Map;
    move-result-object v0
    return-object v0
.end method

.method public release()V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L1
  .registers 2
  :L0
  .line 156
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    invoke-virtual { v0 }, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v0
    if-eqz v0, :L1
  .line 157
    invoke-virtual { v0 }, Ljava/io/InputStream;->close()V
  :L1
    return-void
.end method

.method public setRequestMethod(Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/net/ProtocolException;
    }
  .end annotation
  .registers 4
  .line 128
    iget-object v0, p0, Lcom/liulishuo/okdownload/core/connection/DownloadUrlConnection;->connection:Ljava/net/URLConnection;
    instance-of v1, v0, Ljava/net/HttpURLConnection;
    if-eqz v1, :L0
  .line 129
    check-cast v0, Ljava/net/HttpURLConnection;
    invoke-virtual { v0, p1 }, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
    const/4 p1, 1
    return p1
  :L0
    const/4 p1, 0
    return p1
.end method
