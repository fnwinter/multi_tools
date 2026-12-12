.class public Lcom/baidubce/http/HttpClientFactory;
.super Ljava/lang/Object;
.source "HttpClientFactory.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 26
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public createHttpClient(Lcom/baidubce/BceClientConfiguration;)Lokhttp3/OkHttpClient;
  .registers 10
  .line 29
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 30
    sget-object v1, Lokhttp3/Protocol;->HTTP_1_1:Lokhttp3/Protocol;
    invoke-virtual { v0, v1 }, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
  .line 31
    new-instance v1, Lokhttp3/OkHttpClient$Builder;
    invoke-direct { v1 }, Lokhttp3/OkHttpClient$Builder;-><init>()V
  .line 32
    invoke-virtual { v1, v0 }, Lokhttp3/OkHttpClient$Builder;->protocols(Ljava/util/List;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v1
    new-instance v2, Lcom/baidubce/http/HttpClientFactory$1;
    invoke-direct { v2, p0 }, Lcom/baidubce/http/HttpClientFactory$1;-><init>(Lcom/baidubce/http/HttpClientFactory;)V
  .line 33
    invoke-virtual { v1, v2 }, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v1
    const/4 v2, 0
  .line 38
    invoke-virtual { v1, v2 }, Lokhttp3/OkHttpClient$Builder;->retryOnConnectionFailure(Z)Lokhttp3/OkHttpClient$Builder;
    move-result-object v1
    const/4 v3, 0
  .line 39
    invoke-virtual { v1, v3 }, Lokhttp3/OkHttpClient$Builder;->cache(Lokhttp3/Cache;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v1
  .line 40
    invoke-virtual { v1, v2 }, Lokhttp3/OkHttpClient$Builder;->followRedirects(Z)Lokhttp3/OkHttpClient$Builder;
    move-result-object v1
  .line 41
    invoke-virtual { v1, v2 }, Lokhttp3/OkHttpClient$Builder;->followSslRedirects(Z)Lokhttp3/OkHttpClient$Builder;
    move-result-object v1
    if-eqz p1, :L0
  .line 43
    new-instance v2, Lokhttp3/Dispatcher;
    invoke-direct { v2 }, Lokhttp3/Dispatcher;-><init>()V
  .line 44
    invoke-virtual { p1 }, Lcom/baidubce/BceClientConfiguration;->getMaxConnections()I
    move-result v3
    invoke-virtual { v2, v3 }, Lokhttp3/Dispatcher;->setMaxRequests(I)V
  .line 45
    new-instance v3, Lokhttp3/ConnectionPool;
  .line 46
    invoke-virtual { p1 }, Lcom/baidubce/BceClientConfiguration;->getMaxConnections()I
    move-result v4
    invoke-virtual { p1 }, Lcom/baidubce/BceClientConfiguration;->getKeepAliveDuration()J
    move-result-wide v5
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-direct { v3, v4, v5, v6, v7 }, Lokhttp3/ConnectionPool;-><init>(IJLjava/util/concurrent/TimeUnit;)V
  .line 48
    invoke-virtual { v1, v0 }, Lokhttp3/OkHttpClient$Builder;->protocols(Ljava/util/List;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v0
  .line 49
    invoke-virtual { p1 }, Lcom/baidubce/BceClientConfiguration;->getConnectionTimeoutInMillis()I
    move-result v4
    int-to-long v4, v4
    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual { v0, v4, v5, v6 }, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v0
  .line 50
    invoke-virtual { p1 }, Lcom/baidubce/BceClientConfiguration;->getSocketTimeoutInMillis()I
    move-result v4
    int-to-long v4, v4
    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual { v0, v4, v5, v6 }, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v0
  .line 51
    invoke-virtual { p1 }, Lcom/baidubce/BceClientConfiguration;->getSocketTimeoutInMillis()I
    move-result v4
    int-to-long v4, v4
    sget-object v6, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual { v0, v4, v5, v6 }, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v0
  .line 52
    invoke-virtual { v0, v2 }, Lokhttp3/OkHttpClient$Builder;->dispatcher(Lokhttp3/Dispatcher;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v0
  .line 53
    invoke-virtual { v0, v3 }, Lokhttp3/OkHttpClient$Builder;->connectionPool(Lokhttp3/ConnectionPool;)Lokhttp3/OkHttpClient$Builder;
  .line 55
    invoke-virtual { p1 }, Lcom/baidubce/BceClientConfiguration;->getProxyHost()Ljava/lang/String;
    move-result-object v0
  .line 56
    invoke-virtual { p1 }, Lcom/baidubce/BceClientConfiguration;->getProxyPort()I
    move-result v2
    if-eqz v0, :L0
    if-lez v2, :L0
  .line 58
    new-instance v3, Ljava/net/Proxy;
    sget-object v4, Ljava/net/Proxy$Type;->HTTP:Ljava/net/Proxy$Type;
    new-instance v5, Ljava/net/InetSocketAddress;
    invoke-direct { v5, v0, v2 }, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V
    invoke-direct { v3, v4, v5 }, Ljava/net/Proxy;-><init>(Ljava/net/Proxy$Type;Ljava/net/SocketAddress;)V
    invoke-virtual { v1, v3 }, Lokhttp3/OkHttpClient$Builder;->proxy(Ljava/net/Proxy;)Lokhttp3/OkHttpClient$Builder;
  .line 59
    invoke-virtual { p1 }, Lcom/baidubce/BceClientConfiguration;->getProxyUsername()Ljava/lang/String;
    move-result-object v0
  .line 60
    invoke-virtual { p1 }, Lcom/baidubce/BceClientConfiguration;->getProxyPassword()Ljava/lang/String;
    move-result-object v2
  .line 61
    invoke-virtual { p1 }, Lcom/baidubce/BceClientConfiguration;->getProxyDomain()Ljava/lang/String;
    move-result-object v3
  .line 62
    invoke-virtual { p1 }, Lcom/baidubce/BceClientConfiguration;->getProxyWorkstation()Ljava/lang/String;
    move-result-object p1
    if-eqz v0, :L0
    if-eqz v2, :L0
  .line 64
    new-instance v4, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;
    invoke-direct { v4, v0, v2, v3, p1 }, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual { v1, v4 }, Lokhttp3/OkHttpClient$Builder;->proxyAuthenticator(Lokhttp3/Authenticator;)Lokhttp3/OkHttpClient$Builder;
  :L0
  .line 69
    invoke-virtual { v1 }, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;
    move-result-object p1
    return-object p1
.end method
