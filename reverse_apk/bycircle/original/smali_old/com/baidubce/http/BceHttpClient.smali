.class public Lcom/baidubce/http/BceHttpClient;
.super Ljava/lang/Object;
.source "BceHttpClient.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;
  }
.end annotation

.field private final static httpClientFactory:Lcom/baidubce/http/HttpClientFactory;

.field private final config:Lcom/baidubce/BceClientConfiguration;

.field private final httpClient:Lokhttp3/OkHttpClient;

.field private final signer:Lcom/baidubce/auth/Signer;

.method static constructor <clinit>()V
  .registers 1
  .line 52
    new-instance v0, Lcom/baidubce/http/HttpClientFactory;
    invoke-direct { v0 }, Lcom/baidubce/http/HttpClientFactory;-><init>()V
    sput-object v0, Lcom/baidubce/http/BceHttpClient;->httpClientFactory:Lcom/baidubce/http/HttpClientFactory;
    return-void
.end method

.method public constructor <init>(Lcom/baidubce/BceClientConfiguration;Lcom/baidubce/auth/Signer;)V
  .registers 4
  .line 66
    sget-object v0, Lcom/baidubce/http/BceHttpClient;->httpClientFactory:Lcom/baidubce/http/HttpClientFactory;
    invoke-virtual { v0, p1 }, Lcom/baidubce/http/HttpClientFactory;->createHttpClient(Lcom/baidubce/BceClientConfiguration;)Lokhttp3/OkHttpClient;
    move-result-object v0
    invoke-direct { p0, p1, v0, p2 }, Lcom/baidubce/http/BceHttpClient;-><init>(Lcom/baidubce/BceClientConfiguration;Lokhttp3/OkHttpClient;Lcom/baidubce/auth/Signer;)V
    return-void
.end method

.method public constructor <init>(Lcom/baidubce/BceClientConfiguration;Lokhttp3/OkHttpClient;Lcom/baidubce/auth/Signer;)V
  .registers 5
  .line 69
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 70
    const-string v0, "config should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 71
    const-string v0, "signer should not be null."
    invoke-static { p3, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 73
    iput-object p1, p0, Lcom/baidubce/http/BceHttpClient;->config:Lcom/baidubce/BceClientConfiguration;
  .line 74
    iput-object p2, p0, Lcom/baidubce/http/BceHttpClient;->httpClient:Lokhttp3/OkHttpClient;
  .line 75
    iput-object p3, p0, Lcom/baidubce/http/BceHttpClient;->signer:Lcom/baidubce/auth/Signer;
    return-void
.end method

.method static synthetic access$000(Lcom/baidubce/http/BceHttpClient;)Lcom/baidubce/BceClientConfiguration;
  .registers 1
  .line 48
    iget-object p0, p0, Lcom/baidubce/http/BceHttpClient;->config:Lcom/baidubce/BceClientConfiguration;
    return-object p0
.end method

.method protected createHttpRequest(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/callback/BceProgressCallback;)Lokhttp3/Request;
  .registers 8
  .line 215
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getUri()Ljava/net/URI;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/net/URI;->toASCIIString()Ljava/lang/String;
    move-result-object v0
  .line 216
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getParameters()Ljava/util/Map;
    move-result-object v1
    const/4 v2, 0
    invoke-static { v1, v2 }, Lcom/baidubce/util/HttpUtils;->getCanonicalQueryString(Ljava/util/Map;Z)Ljava/lang/String;
    move-result-object v1
  .line 217
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v3
    if-lez v3, :L0
  .line 218
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, "?"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L0
  .line 221
    new-instance v1, Lokhttp3/Request$Builder;
    invoke-direct { v1 }, Lokhttp3/Request$Builder;-><init>()V
    invoke-virtual { v1, v0 }, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;
    move-result-object v0
  .line 223
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHttpMethod()Lcom/baidubce/http/HttpMethodName;
    move-result-object v1
    sget-object v3, Lcom/baidubce/http/HttpMethodName;->GET:Lcom/baidubce/http/HttpMethodName;
    if-ne v1, v3, :L1
  .line 224
    invoke-virtual { v0 }, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;
    goto :L7
  :L1
  .line 225
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHttpMethod()Lcom/baidubce/http/HttpMethodName;
    move-result-object v1
    sget-object v3, Lcom/baidubce/http/HttpMethodName;->PUT:Lcom/baidubce/http/HttpMethodName;
    const/4 v4, 0
    if-ne v1, v3, :L3
  .line 226
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getContent()Lcom/baidubce/internal/RestartableInputStream;
    move-result-object v1
    if-eqz v1, :L2
  .line 227
    new-instance v1, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;
    invoke-direct { v1, p0, p1, p2 }, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;-><init>(Lcom/baidubce/http/BceHttpClient;Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/callback/BceProgressCallback;)V
  .line 229
    invoke-virtual { v0, v1 }, Lokhttp3/Request$Builder;->put(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;
    goto :L7
  :L2
  .line 231
    new-array p2, v2, [B
    invoke-static { v4, p2 }, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;[B)Lokhttp3/RequestBody;
    move-result-object p2
    invoke-virtual { v0, p2 }, Lokhttp3/Request$Builder;->put(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;
    goto :L7
  :L3
  .line 234
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHttpMethod()Lcom/baidubce/http/HttpMethodName;
    move-result-object v1
    sget-object v3, Lcom/baidubce/http/HttpMethodName;->POST:Lcom/baidubce/http/HttpMethodName;
    if-ne v1, v3, :L5
  .line 235
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getContent()Lcom/baidubce/internal/RestartableInputStream;
    move-result-object v1
    if-eqz v1, :L4
  .line 236
    new-instance v1, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;
    invoke-direct { v1, p0, p1, p2 }, Lcom/baidubce/http/BceHttpClient$BceServiceRequestBody;-><init>(Lcom/baidubce/http/BceHttpClient;Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/callback/BceProgressCallback;)V
  .line 238
    invoke-virtual { v0, v1 }, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;
    goto :L7
  :L4
  .line 240
    new-array p2, v2, [B
    invoke-static { v4, p2 }, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;[B)Lokhttp3/RequestBody;
    move-result-object p2
    invoke-virtual { v0, p2 }, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;
    goto :L7
  :L5
  .line 243
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHttpMethod()Lcom/baidubce/http/HttpMethodName;
    move-result-object p2
    sget-object v1, Lcom/baidubce/http/HttpMethodName;->DELETE:Lcom/baidubce/http/HttpMethodName;
    if-ne p2, v1, :L6
  .line 244
    invoke-virtual { v0 }, Lokhttp3/Request$Builder;->delete()Lokhttp3/Request$Builder;
    goto :L7
  :L6
  .line 245
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHttpMethod()Lcom/baidubce/http/HttpMethodName;
    move-result-object p2
    sget-object v1, Lcom/baidubce/http/HttpMethodName;->HEAD:Lcom/baidubce/http/HttpMethodName;
    if-ne p2, v1, :L11
  .line 246
    invoke-virtual { v0 }, Lokhttp3/Request$Builder;->head()Lokhttp3/Request$Builder;
  :L7
  .line 251
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHeaders()Ljava/util/Map;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L8
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result p2
    if-eqz p2, :L10
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/util/Map$Entry;
  .line 252
    invoke-interface { p2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    const-string v2, "Content-Length"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :L8
  .line 253
    invoke-interface { p2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    const-string v2, "Host"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L9
    goto :L8
  :L9
  .line 256
    invoke-interface { p2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    invoke-interface { p2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object p2
    check-cast p2, Ljava/lang/String;
    invoke-virtual { v0, v1, p2 }, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;
    goto :L8
  :L10
  .line 259
    invoke-virtual { v0 }, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;
    move-result-object p1
    return-object p1
  :L11
  .line 248
    new-instance p2, Lcom/baidubce/BceClientException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Unknown HTTP method name: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHttpMethod()Lcom/baidubce/http/HttpMethodName;
    move-result-object p1
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-direct { p2, p1 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;)V
    throw p2
.end method

.method public execute(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;[Lcom/baidubce/http/handler/HttpResponseHandler;)Lcom/baidubce/model/AbstractBceResponse;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Lcom/baidubce/model/AbstractBceResponse;",
      ">(",
      "Lcom/baidubce/internal/InternalRequest;",
      "Ljava/lang/Class<",
      "TT;>;[",
      "Lcom/baidubce/http/handler/HttpResponseHandler;",
      ")TT;"
    }
  .end annotation
  .registers 5
    const/4 v0, 0
  .line 91
    invoke-virtual { p0, p1, p2, p3, v0 }, Lcom/baidubce/http/BceHttpClient;->execute(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;[Lcom/baidubce/http/handler/HttpResponseHandler;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object p1
    return-object p1
.end method

.method public execute(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;[Lcom/baidubce/http/handler/HttpResponseHandler;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/model/AbstractBceResponse;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Lcom/baidubce/model/AbstractBceResponse;",
      ">(",
      "Lcom/baidubce/internal/InternalRequest;",
      "Ljava/lang/Class<",
      "TT;>;[",
      "Lcom/baidubce/http/handler/HttpResponseHandler;",
      "Lcom/baidubce/callback/BceProgressCallback;",
      ")TT;"
    }
  .end annotation
  .catch Ljava/net/SocketTimeoutException; { :L2 .. :L4 } :L8
  .catch Lcom/baidubce/BceServiceException; { :L2 .. :L4 } :L7
  .catch Lcom/baidubce/BceClientException; { :L2 .. :L4 } :L6
  .catch Ljava/lang/Exception; { :L2 .. :L4 } :L5
  .catch Ljava/net/SocketTimeoutException; { :L10 .. :L12 } :L21
  .catch Lcom/baidubce/BceServiceException; { :L10 .. :L12 } :L19
  .catch Lcom/baidubce/BceClientException; { :L10 .. :L12 } :L17
  .catch Ljava/lang/Exception; { :L10 .. :L12 } :L15
  .catch Ljava/lang/InterruptedException; { :L24 .. :L25 } :L27
  .registers 22
    move-object/from16 v1, p0
    move-object/from16 v2, p1
    move-object/from16 v3, p3
  .line 98
    iget-object v0, v1, Lcom/baidubce/http/BceHttpClient;->config:Lcom/baidubce/BceClientConfiguration;
    invoke-virtual { v0 }, Lcom/baidubce/BceClientConfiguration;->getUserAgent()Ljava/lang/String;
    move-result-object v0
    const-string v4, "User-Agent"
    invoke-virtual { v2, v4, v0 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 99
    iget-object v0, v1, Lcom/baidubce/http/BceHttpClient;->config:Lcom/baidubce/BceClientConfiguration;
    invoke-virtual { v0 }, Lcom/baidubce/BceClientConfiguration;->getAcceptEncoding()Ljava/lang/String;
    move-result-object v0
    const-string v4, "Accept-Encoding"
    invoke-virtual { v2, v4, v0 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 100
    iget-object v0, v1, Lcom/baidubce/http/BceHttpClient;->config:Lcom/baidubce/BceClientConfiguration;
    invoke-virtual { v0 }, Lcom/baidubce/BceClientConfiguration;->getCredentials()Lcom/baidubce/auth/BceCredentials;
    move-result-object v0
  .line 102
    invoke-virtual/range { p1 .. p1 }, Lcom/baidubce/internal/InternalRequest;->getCredentials()Lcom/baidubce/auth/BceCredentials;
    move-result-object v4
    if-eqz v4, :L0
  .line 103
    invoke-virtual/range { p1 .. p1 }, Lcom/baidubce/internal/InternalRequest;->getCredentials()Lcom/baidubce/auth/BceCredentials;
    move-result-object v0
  :L0
    move-object v4, v0
    const/4 v5, 0
    const/4 v6, 1
    const/4 v0, 0
    move-object v7, v0
    move v8, v5
    move v9, v6
  :L1
  .line 114
    const-string v0, "Date"
    const-string v10, "Unable to execute HTTP request"
    if-eqz v8, :L3
    if-eqz v7, :L3
  :L2
  .line 115
    invoke-virtual { v2, v0, v7 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
    move v8, v5
  :L3
    if-eqz v4, :L9
  .line 121
    iget-object v11, v1, Lcom/baidubce/http/BceHttpClient;->signer:Lcom/baidubce/auth/Signer;
    invoke-interface { v11, v2, v4 }, Lcom/baidubce/auth/Signer;->sign(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/auth/BceCredentials;)V
  :L4
    goto :L9
  :L5
    move-exception v0
    move-object/from16 v11, p4
    goto :L16
  :L6
    move-exception v0
    move-object/from16 v11, p4
    goto :L18
  :L7
    move-exception v0
    move-object/from16 v11, p4
    goto :L20
  :L8
    move-exception v0
    move-object/from16 v11, p4
    goto :L22
  :L9
    move-object/from16 v11, p4
  :L10
  .line 127
    invoke-virtual { v1, v2, v11 }, Lcom/baidubce/http/BceHttpClient;->createHttpRequest(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/callback/BceProgressCallback;)Lokhttp3/Request;
    move-result-object v12
  .line 128
    iget-object v13, v1, Lcom/baidubce/http/BceHttpClient;->httpClient:Lokhttp3/OkHttpClient;
    invoke-virtual { v13, v12 }, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;
    move-result-object v12
    invoke-interface { v12 }, Lokhttp3/Call;->execute()Lokhttp3/Response;
    move-result-object v12
  .line 130
    new-instance v13, Lcom/baidubce/http/BceHttpResponse;
    invoke-direct { v13, v12 }, Lcom/baidubce/http/BceHttpResponse;-><init>(Lokhttp3/Response;)V
  .line 132
    invoke-virtual { v13, v0 }, Lcom/baidubce/http/BceHttpResponse;->getHeader(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
  .line 134
    invoke-virtual/range { p2 .. p2 }, Ljava/lang/Class;->newInstance()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidubce/model/AbstractBceResponse;
  .line 136
    array-length v12, v3
    move v14, v5
  :L11
    if-ge v14, v12, :L14
    aget-object v15, v3, v14
  .line 137
    invoke-interface { v15, v13, v0 }, Lcom/baidubce/http/handler/HttpResponseHandler;->handle(Lcom/baidubce/http/BceHttpResponse;Lcom/baidubce/model/AbstractBceResponse;)Z
    move-result v15
  :L12
    if-eqz v15, :L13
    goto :L14
  :L13
    add-int/lit8 v14, v14, 1
    goto :L11
  :L14
    return-object v0
  :L15
    move-exception v0
  :L16
  .line 154
    new-instance v12, Lcom/baidubce/BceClientException;
    invoke-direct { v12, v10, v0 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    goto :L23
  :L17
    move-exception v0
  :L18
    move-object v12, v0
    goto :L23
  :L19
    move-exception v0
  :L20
    move-object v12, v0
  .line 147
    sget-object v0, Lcom/baidubce/ErrorCode;->REQUEST_TIME_TOO_SKEWED:Lcom/baidubce/ErrorCode;
    invoke-virtual { v12 }, Lcom/baidubce/BceServiceException;->getErrorCode()Ljava/lang/String;
    move-result-object v13
    invoke-virtual { v0, v13 }, Lcom/baidubce/ErrorCode;->equals(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L23
    move v8, v6
    goto :L23
  :L21
    move-exception v0
  :L22
  .line 143
    iget-object v12, v1, Lcom/baidubce/http/BceHttpClient;->httpClient:Lokhttp3/OkHttpClient;
    invoke-virtual { v12 }, Lokhttp3/OkHttpClient;->dispatcher()Lokhttp3/Dispatcher;
    move-result-object v12
    invoke-virtual { v12 }, Lokhttp3/Dispatcher;->cancelAll()V
  .line 144
    iget-object v12, v1, Lcom/baidubce/http/BceHttpClient;->httpClient:Lokhttp3/OkHttpClient;
    invoke-virtual { v12 }, Lokhttp3/OkHttpClient;->connectionPool()Lokhttp3/ConnectionPool;
    move-result-object v12
    invoke-virtual { v12 }, Lokhttp3/ConnectionPool;->evictAll()V
  .line 145
    new-instance v12, Lcom/baidubce/BceClientException;
    invoke-direct { v12, v10, v0 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
  :L23
  .line 157
    invoke-static { v10 }, Lcom/baidubce/util/BLog;->warn(Ljava/lang/String;)V
  .line 159
    iget-object v0, v1, Lcom/baidubce/http/BceHttpClient;->config:Lcom/baidubce/BceClientConfiguration;
  .line 161
    invoke-virtual { v0 }, Lcom/baidubce/BceClientConfiguration;->getRetryPolicy()Lcom/baidubce/http/RetryPolicy;
    move-result-object v0
  .line 160
    invoke-virtual { v1, v2, v12, v9, v0 }, Lcom/baidubce/http/BceHttpClient;->getDelayBeforeNextRetryInMillis(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/BceClientException;ILcom/baidubce/http/RetryPolicy;)J
    move-result-wide v13
    const-wide/16 v15, 0
    cmp-long v0, v13, v15
    if-ltz v0, :L28
  .line 167
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v10, "Retriable error detected, will retry in "
    invoke-direct { v0, v10 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v13, v14 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v10, " ms, attempt number: "
    invoke-virtual { v0, v10 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v9 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/baidubce/util/BLog;->warn(Ljava/lang/String;)V
  :L24
  .line 170
    invoke-static { v13, v14 }, Ljava/lang/Thread;->sleep(J)V
  :L25
  .line 174
    invoke-virtual/range { p1 .. p1 }, Lcom/baidubce/internal/InternalRequest;->getContent()Lcom/baidubce/internal/RestartableInputStream;
    move-result-object v0
    if-eqz v0, :L26
  .line 175
    invoke-virtual/range { p1 .. p1 }, Lcom/baidubce/internal/InternalRequest;->getContent()Lcom/baidubce/internal/RestartableInputStream;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/baidubce/internal/RestartableInputStream;->restart()V
  :L26
    add-int/lit8 v9, v9, 1
    goto/16 :L1
  :L27
    move-exception v0
    move-object v2, v0
  .line 172
    new-instance v0, Lcom/baidubce/BceClientException;
    const-string v3, "Delay interrupted"
    invoke-direct { v0, v3, v2 }, Lcom/baidubce/BceClientException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v0
  :L28
  .line 164
    throw v12
.end method

.method protected getDelayBeforeNextRetryInMillis(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/BceClientException;ILcom/baidubce/http/RetryPolicy;)J
  .registers 7
    add-int/lit8 p3, p3, -1
  .line 195
    invoke-interface { p4 }, Lcom/baidubce/http/RetryPolicy;->getMaxErrorRetry()I
    move-result p1
    if-lt p3, p1, :L0
    const-wide/16 p1, -1
    return-wide p1
  :L0
  .line 202
    invoke-interface { p4 }, Lcom/baidubce/http/RetryPolicy;->getMaxDelayInMillis()J
    move-result-wide v0
  .line 203
    invoke-interface { p4, p2, p3 }, Lcom/baidubce/http/RetryPolicy;->getDelayBeforeNextRetryInMillis(Lcom/baidubce/BceClientException;I)J
    move-result-wide p1
  .line 202
    invoke-static { v0, v1, p1, p2 }, Ljava/lang/Math;->min(JJ)J
    move-result-wide p1
    return-wide p1
.end method
