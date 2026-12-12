.class public Lcom/baidubce/BceClientConfiguration;
.super Ljava/lang/Object;
.source "BceClientConfiguration.java"

.field public static DEFAULT_ACCPET_ENCODING:Ljava/lang/String;

.field public final static DEFAULT_CONNECTION_TIMEOUT_IN_MILLIS:I = 30000

.field public static DEFAULT_KEEPALIVE_DURATION:J = 0L

.field public final static DEFAULT_MAX_CONNECTIONS:I = 5

.field public static DEFAULT_PROTOCOL:Lcom/baidubce/Protocol;

.field public static DEFAULT_REGION:Lcom/baidubce/Region;

.field public final static DEFAULT_SOCKET_TIMEOUT_IN_MILLIS:I = 30000

.field public final static DEFAULT_USER_AGENT:Ljava/lang/String;

.field private acceptEncoding:Ljava/lang/String;

.field private connectionTimeoutInMillis:I

.field private credentials:Lcom/baidubce/auth/BceCredentials;

.field private endpoint:Ljava/lang/String;

.field private keepAliveDuration:J

.field private localAddress:Ljava/net/InetAddress;

.field private maxConnections:I

.field private protocol:Lcom/baidubce/Protocol;

.field private proxyDomain:Ljava/lang/String;

.field private proxyHost:Ljava/lang/String;

.field private proxyPassword:Ljava/lang/String;

.field private proxyPort:I

.field private proxyPreemptiveAuthenticationEnabled:Z

.field private proxyUsername:Ljava/lang/String;

.field private proxyWorkstation:Ljava/lang/String;

.field private region:Lcom/baidubce/Region;

.field private retryPolicy:Lcom/baidubce/http/RetryPolicy;

.field private socketBufferSizeInBytes:I

.field private socketTimeoutInMillis:I

.field private token:Ljava/lang/String;

.field private uploadSegmentPart:J

.field private userAgent:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 11
  .line 46
    sget-object v0, Lcom/baidubce/Region;->CN_N1:Lcom/baidubce/Region;
    sput-object v0, Lcom/baidubce/BceClientConfiguration;->DEFAULT_REGION:Lcom/baidubce/Region;
  .line 50
    const-string v0, "identity"
    sput-object v0, Lcom/baidubce/BceClientConfiguration;->DEFAULT_ACCPET_ENCODING:Ljava/lang/String;
  .line 54
    sget-object v0, Lcom/baidubce/Protocol;->HTTP:Lcom/baidubce/Protocol;
    sput-object v0, Lcom/baidubce/BceClientConfiguration;->DEFAULT_PROTOCOL:Lcom/baidubce/Protocol;
    const-wide/16 v0, 30
  .line 58
    sput-wide v0, Lcom/baidubce/BceClientConfiguration;->DEFAULT_KEEPALIVE_DURATION:J
  .line 86
    const-string/jumbo v0, "user.language"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 87
    const-string v1, ""
    if-nez v0, :L0
    move-object v9, v1
    goto :L1
  :L0
    move-object v9, v0
  :L1
  .line 90
    const-string/jumbo v0, "user.region"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L2
    move-object v10, v1
    goto :L3
  :L2
    move-object v10, v0
  :L3
  .line 94
    const-string v0, "os.name"
  .line 95
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    const-string v0, "os.version"
  .line 96
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    const-string v0, "java.vm.name"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const-string v0, "java.vm.version"
  .line 97
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    const-string v0, "java.version"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const-string v2, "bce-sdk-android"
    const-string v3, "1.0.3"
    filled-new-array/range { v2 .. v10 }, [Ljava/lang/Object;
    move-result-object v0
  .line 95
    const-string v1, "/"
    invoke-static { v1, v0 }, Lcom/baidubce/util/JoinerUtils;->on(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    const/16 v1, 32
    const/16 v2, 95
  .line 98
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->replace(CC)Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/baidubce/BceClientConfiguration;->DEFAULT_USER_AGENT:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 4
  .line 104
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 60
    sget-object v0, Lcom/baidubce/BceClientConfiguration;->DEFAULT_USER_AGENT:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->userAgent:Ljava/lang/String;
  .line 61
    sget-object v0, Lcom/baidubce/http/RetryPolicy;->DEFAULT_RETRY_POLICY:Lcom/baidubce/http/DefaultRetryPolicy;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->retryPolicy:Lcom/baidubce/http/RetryPolicy;
    const/4 v0, 0
  .line 62
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->localAddress:Ljava/net/InetAddress;
  .line 63
    sget-object v1, Lcom/baidubce/Protocol;->HTTP:Lcom/baidubce/Protocol;
    iput-object v1, p0, Lcom/baidubce/BceClientConfiguration;->protocol:Lcom/baidubce/Protocol;
  .line 64
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyHost:Ljava/lang/String;
    const/4 v1, -1
  .line 65
    iput v1, p0, Lcom/baidubce/BceClientConfiguration;->proxyPort:I
  .line 66
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyUsername:Ljava/lang/String;
  .line 67
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyPassword:Ljava/lang/String;
  .line 68
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyDomain:Ljava/lang/String;
  .line 69
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyWorkstation:Ljava/lang/String;
    const/4 v1, 5
  .line 71
    iput v1, p0, Lcom/baidubce/BceClientConfiguration;->maxConnections:I
    const/16 v1, 30000
  .line 72
    iput v1, p0, Lcom/baidubce/BceClientConfiguration;->socketTimeoutInMillis:I
  .line 73
    iput v1, p0, Lcom/baidubce/BceClientConfiguration;->connectionTimeoutInMillis:I
    const/4 v1, 0
  .line 74
    iput v1, p0, Lcom/baidubce/BceClientConfiguration;->socketBufferSizeInBytes:I
  .line 75
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->endpoint:Ljava/lang/String;
  .line 76
    sget-object v1, Lcom/baidubce/BceClientConfiguration;->DEFAULT_REGION:Lcom/baidubce/Region;
    iput-object v1, p0, Lcom/baidubce/BceClientConfiguration;->region:Lcom/baidubce/Region;
  .line 77
    sget-object v1, Lcom/baidubce/BceClientConfiguration;->DEFAULT_ACCPET_ENCODING:Ljava/lang/String;
    iput-object v1, p0, Lcom/baidubce/BceClientConfiguration;->acceptEncoding:Ljava/lang/String;
  .line 78
    sget-wide v1, Lcom/baidubce/BceClientConfiguration;->DEFAULT_KEEPALIVE_DURATION:J
    iput-wide v1, p0, Lcom/baidubce/BceClientConfiguration;->keepAliveDuration:J
  .line 79
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->token:Ljava/lang/String;
  .line 80
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->credentials:Lcom/baidubce/auth/BceCredentials;
    const-wide/16 v0, 2048
  .line 82
    iput-wide v0, p0, Lcom/baidubce/BceClientConfiguration;->uploadSegmentPart:J
    return-void
.end method

.method public constructor <init>(Lcom/baidubce/BceClientConfiguration;)V
  .registers 5
  .line 112
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 60
    sget-object v0, Lcom/baidubce/BceClientConfiguration;->DEFAULT_USER_AGENT:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->userAgent:Ljava/lang/String;
  .line 61
    sget-object v0, Lcom/baidubce/http/RetryPolicy;->DEFAULT_RETRY_POLICY:Lcom/baidubce/http/DefaultRetryPolicy;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->retryPolicy:Lcom/baidubce/http/RetryPolicy;
    const/4 v0, 0
  .line 62
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->localAddress:Ljava/net/InetAddress;
  .line 63
    sget-object v1, Lcom/baidubce/Protocol;->HTTP:Lcom/baidubce/Protocol;
    iput-object v1, p0, Lcom/baidubce/BceClientConfiguration;->protocol:Lcom/baidubce/Protocol;
  .line 64
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyHost:Ljava/lang/String;
    const/4 v1, -1
  .line 65
    iput v1, p0, Lcom/baidubce/BceClientConfiguration;->proxyPort:I
  .line 66
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyUsername:Ljava/lang/String;
  .line 67
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyPassword:Ljava/lang/String;
  .line 68
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyDomain:Ljava/lang/String;
  .line 69
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyWorkstation:Ljava/lang/String;
    const/4 v1, 5
  .line 71
    iput v1, p0, Lcom/baidubce/BceClientConfiguration;->maxConnections:I
    const/16 v1, 30000
  .line 72
    iput v1, p0, Lcom/baidubce/BceClientConfiguration;->socketTimeoutInMillis:I
  .line 73
    iput v1, p0, Lcom/baidubce/BceClientConfiguration;->connectionTimeoutInMillis:I
    const/4 v1, 0
  .line 74
    iput v1, p0, Lcom/baidubce/BceClientConfiguration;->socketBufferSizeInBytes:I
  .line 75
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->endpoint:Ljava/lang/String;
  .line 76
    sget-object v1, Lcom/baidubce/BceClientConfiguration;->DEFAULT_REGION:Lcom/baidubce/Region;
    iput-object v1, p0, Lcom/baidubce/BceClientConfiguration;->region:Lcom/baidubce/Region;
  .line 77
    sget-object v1, Lcom/baidubce/BceClientConfiguration;->DEFAULT_ACCPET_ENCODING:Ljava/lang/String;
    iput-object v1, p0, Lcom/baidubce/BceClientConfiguration;->acceptEncoding:Ljava/lang/String;
  .line 78
    sget-wide v1, Lcom/baidubce/BceClientConfiguration;->DEFAULT_KEEPALIVE_DURATION:J
    iput-wide v1, p0, Lcom/baidubce/BceClientConfiguration;->keepAliveDuration:J
  .line 79
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->token:Ljava/lang/String;
  .line 80
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->credentials:Lcom/baidubce/auth/BceCredentials;
    const-wide/16 v0, 2048
  .line 82
    iput-wide v0, p0, Lcom/baidubce/BceClientConfiguration;->uploadSegmentPart:J
  .line 113
    iget v0, p1, Lcom/baidubce/BceClientConfiguration;->connectionTimeoutInMillis:I
    iput v0, p0, Lcom/baidubce/BceClientConfiguration;->connectionTimeoutInMillis:I
  .line 114
    iget v0, p1, Lcom/baidubce/BceClientConfiguration;->maxConnections:I
    iput v0, p0, Lcom/baidubce/BceClientConfiguration;->maxConnections:I
  .line 115
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->retryPolicy:Lcom/baidubce/http/RetryPolicy;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->retryPolicy:Lcom/baidubce/http/RetryPolicy;
  .line 116
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->localAddress:Ljava/net/InetAddress;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->localAddress:Ljava/net/InetAddress;
  .line 117
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->protocol:Lcom/baidubce/Protocol;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->protocol:Lcom/baidubce/Protocol;
  .line 118
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->proxyDomain:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyDomain:Ljava/lang/String;
  .line 119
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->proxyHost:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyHost:Ljava/lang/String;
  .line 120
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->proxyPassword:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyPassword:Ljava/lang/String;
  .line 121
    iget v0, p1, Lcom/baidubce/BceClientConfiguration;->proxyPort:I
    iput v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyPort:I
  .line 122
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->proxyUsername:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyUsername:Ljava/lang/String;
  .line 123
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->proxyWorkstation:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyWorkstation:Ljava/lang/String;
  .line 124
    iget-boolean v0, p1, Lcom/baidubce/BceClientConfiguration;->proxyPreemptiveAuthenticationEnabled:Z
    iput-boolean v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyPreemptiveAuthenticationEnabled:Z
  .line 125
    iget v0, p1, Lcom/baidubce/BceClientConfiguration;->socketTimeoutInMillis:I
    iput v0, p0, Lcom/baidubce/BceClientConfiguration;->socketTimeoutInMillis:I
  .line 126
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->userAgent:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->userAgent:Ljava/lang/String;
  .line 127
    iget v0, p1, Lcom/baidubce/BceClientConfiguration;->socketBufferSizeInBytes:I
    iput v0, p0, Lcom/baidubce/BceClientConfiguration;->socketBufferSizeInBytes:I
  .line 128
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->endpoint:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->endpoint:Ljava/lang/String;
  .line 129
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->region:Lcom/baidubce/Region;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->region:Lcom/baidubce/Region;
  .line 130
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->credentials:Lcom/baidubce/auth/BceCredentials;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->credentials:Lcom/baidubce/auth/BceCredentials;
  .line 131
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->token:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->token:Ljava/lang/String;
  .line 132
    iget-wide v0, p1, Lcom/baidubce/BceClientConfiguration;->uploadSegmentPart:J
    iput-wide v0, p0, Lcom/baidubce/BceClientConfiguration;->uploadSegmentPart:J
  .line 133
    iget-object v0, p1, Lcom/baidubce/BceClientConfiguration;->acceptEncoding:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidubce/BceClientConfiguration;->acceptEncoding:Ljava/lang/String;
  .line 134
    iget-wide v0, p1, Lcom/baidubce/BceClientConfiguration;->keepAliveDuration:J
    iput-wide v0, p0, Lcom/baidubce/BceClientConfiguration;->keepAliveDuration:J
    return-void
.end method

.method public getAcceptEncoding()Ljava/lang/String;
  .registers 2
  .line 804
    iget-object v0, p0, Lcom/baidubce/BceClientConfiguration;->acceptEncoding:Ljava/lang/String;
    return-object v0
.end method

.method public getConnectionTimeoutInMillis()I
  .registers 2
  .line 587
    iget v0, p0, Lcom/baidubce/BceClientConfiguration;->connectionTimeoutInMillis:I
    return v0
.end method

.method public getCredentials()Lcom/baidubce/auth/BceCredentials;
  .registers 2
  .line 740
    iget-object v0, p0, Lcom/baidubce/BceClientConfiguration;->credentials:Lcom/baidubce/auth/BceCredentials;
    return-object v0
.end method

.method public getEndpoint()Ljava/lang/String;
  .registers 4
  .line 657
    iget-object v0, p0, Lcom/baidubce/BceClientConfiguration;->endpoint:Ljava/lang/String;
    if-eqz v0, :L0
  .line 659
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v1
    if-lez v1, :L0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->endpoint:Ljava/lang/String;
  .line 660
    const-string v2, "://"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v1
    if-gez v1, :L0
  .line 661
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->protocol:Lcom/baidubce/Protocol;
    invoke-virtual { v1 }, Lcom/baidubce/Protocol;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->endpoint:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L0
    return-object v0
.end method

.method public getKeepAliveDuration()J
  .registers 3
  .line 820
    iget-wide v0, p0, Lcom/baidubce/BceClientConfiguration;->keepAliveDuration:J
    return-wide v0
.end method

.method public getLocalAddress()Ljava/net/InetAddress;
  .registers 2
  .line 254
    iget-object v0, p0, Lcom/baidubce/BceClientConfiguration;->localAddress:Ljava/net/InetAddress;
    return-object v0
.end method

.method public getMaxConnections()I
  .registers 2
  .line 174
    iget v0, p0, Lcom/baidubce/BceClientConfiguration;->maxConnections:I
    return v0
.end method

.method public getProtocol()Lcom/baidubce/Protocol;
  .registers 2
  .line 143
    iget-object v0, p0, Lcom/baidubce/BceClientConfiguration;->protocol:Lcom/baidubce/Protocol;
    return-object v0
.end method

.method public getProxyDomain()Ljava/lang/String;
  .registers 2
  .line 419
    iget-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyDomain:Ljava/lang/String;
    return-object v0
.end method

.method public getProxyHost()Ljava/lang/String;
  .registers 2
  .line 285
    iget-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyHost:Ljava/lang/String;
    return-object v0
.end method

.method public getProxyPassword()Ljava/lang/String;
  .registers 2
  .line 388
    iget-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyPassword:Ljava/lang/String;
    return-object v0
.end method

.method public getProxyPort()I
  .registers 2
  .line 321
    iget v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyPort:I
    return v0
.end method

.method public getProxyUsername()Ljava/lang/String;
  .registers 2
  .line 357
    iget-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyUsername:Ljava/lang/String;
    return-object v0
.end method

.method public getProxyWorkstation()Ljava/lang/String;
  .registers 2
  .line 450
    iget-object v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyWorkstation:Ljava/lang/String;
    return-object v0
.end method

.method public getRegion()Lcom/baidubce/Region;
  .registers 2
  .line 702
    iget-object v0, p0, Lcom/baidubce/BceClientConfiguration;->region:Lcom/baidubce/Region;
    return-object v0
.end method

.method public getRetryPolicy()Lcom/baidubce/http/RetryPolicy;
  .registers 2
  .line 518
    iget-object v0, p0, Lcom/baidubce/BceClientConfiguration;->retryPolicy:Lcom/baidubce/http/RetryPolicy;
    return-object v0
.end method

.method public getSocketBufferSizeInBytes()I
  .registers 2
  .line 624
    iget v0, p0, Lcom/baidubce/BceClientConfiguration;->socketBufferSizeInBytes:I
    return v0
.end method

.method public getSocketTimeoutInMillis()I
  .registers 2
  .line 549
    iget v0, p0, Lcom/baidubce/BceClientConfiguration;->socketTimeoutInMillis:I
    return v0
.end method

.method public getUploadSegmentPart()J
  .registers 3
  .line 774
    iget-wide v0, p0, Lcom/baidubce/BceClientConfiguration;->uploadSegmentPart:J
    return-wide v0
.end method

.method public getUserAgent()Ljava/lang/String;
  .registers 2
  .line 209
    iget-object v0, p0, Lcom/baidubce/BceClientConfiguration;->userAgent:Ljava/lang/String;
    return-object v0
.end method

.method public isProxyPreemptiveAuthenticationEnabled()Z
  .registers 2
  .line 483
    iget-boolean v0, p0, Lcom/baidubce/BceClientConfiguration;->proxyPreemptiveAuthenticationEnabled:Z
    return v0
.end method

.method public setAcceptEncoding(Ljava/lang/String;)V
  .registers 2
  .line 813
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->acceptEncoding:Ljava/lang/String;
    return-void
.end method

.method public setConnectionTimeoutInMillis(I)V
  .registers 4
    if-ltz p1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 598
    const-string v1, "connectionTimeoutInMillis should not be negative."
    invoke-static { v0, v1 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 599
    iput p1, p0, Lcom/baidubce/BceClientConfiguration;->connectionTimeoutInMillis:I
    return-void
.end method

.method public setCredentials(Lcom/baidubce/auth/BceCredentials;)V
  .registers 3
  .line 751
    const-string v0, "credentials should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 752
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->credentials:Lcom/baidubce/auth/BceCredentials;
    return-void
.end method

.method public setEndpoint(Ljava/lang/String;)V
  .registers 3
  .line 675
    const-string v0, "endpoint should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 677
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->endpoint:Ljava/lang/String;
    return-void
.end method

.method public setKeepAliveDuration(J)V
  .registers 3
  .line 829
    iput-wide p1, p0, Lcom/baidubce/BceClientConfiguration;->keepAliveDuration:J
    return-void
.end method

.method public setLocalAddress(Ljava/net/InetAddress;)V
  .registers 2
  .line 263
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->localAddress:Ljava/net/InetAddress;
    return-void
.end method

.method public setMaxConnections(I)V
  .registers 4
    if-ltz p1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 185
    const-string v1, "maxConnections should not be negative."
    invoke-static { v0, v1 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 186
    iput p1, p0, Lcom/baidubce/BceClientConfiguration;->maxConnections:I
    return-void
.end method

.method public setProtocol(Lcom/baidubce/Protocol;)V
  .registers 2
    if-nez p1, :L0
  .line 152
    sget-object p1, Lcom/baidubce/BceClientConfiguration;->DEFAULT_PROTOCOL:Lcom/baidubce/Protocol;
  :L0
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->protocol:Lcom/baidubce/Protocol;
    return-void
.end method

.method public setProxyDomain(Ljava/lang/String;)V
  .registers 2
  .line 428
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->proxyDomain:Ljava/lang/String;
    return-void
.end method

.method public setProxyHost(Ljava/lang/String;)V
  .registers 2
  .line 297
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->proxyHost:Ljava/lang/String;
    return-void
.end method

.method public setProxyPassword(Ljava/lang/String;)V
  .registers 2
  .line 397
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->proxyPassword:Ljava/lang/String;
    return-void
.end method

.method public setProxyPort(I)V
  .registers 2
  .line 333
    iput p1, p0, Lcom/baidubce/BceClientConfiguration;->proxyPort:I
    return-void
.end method

.method public setProxyPreemptiveAuthenticationEnabled(Z)V
  .registers 2
  .line 494
    iput-boolean p1, p0, Lcom/baidubce/BceClientConfiguration;->proxyPreemptiveAuthenticationEnabled:Z
    return-void
.end method

.method public setProxyUsername(Ljava/lang/String;)V
  .registers 2
  .line 366
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->proxyUsername:Ljava/lang/String;
    return-void
.end method

.method public setProxyWorkstation(Ljava/lang/String;)V
  .registers 2
  .line 459
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->proxyWorkstation:Ljava/lang/String;
    return-void
.end method

.method public setRegion(Lcom/baidubce/Region;)V
  .registers 2
    if-nez p1, :L0
  .line 715
    sget-object p1, Lcom/baidubce/BceClientConfiguration;->DEFAULT_REGION:Lcom/baidubce/Region;
  :L0
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->region:Lcom/baidubce/Region;
    return-void
.end method

.method public setRetryPolicy(Lcom/baidubce/http/RetryPolicy;)V
  .registers 2
    if-nez p1, :L0
  .line 527
    sget-object p1, Lcom/baidubce/http/RetryPolicy;->DEFAULT_RETRY_POLICY:Lcom/baidubce/http/DefaultRetryPolicy;
  :L0
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->retryPolicy:Lcom/baidubce/http/RetryPolicy;
    return-void
.end method

.method public setSocketBufferSizeInBytes(I)V
  .registers 2
  .line 634
    iput p1, p0, Lcom/baidubce/BceClientConfiguration;->socketBufferSizeInBytes:I
    return-void
.end method

.method public setSocketTimeoutInMillis(I)V
  .registers 4
    if-ltz p1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 561
    const-string v1, "socketTimeoutInMillis should not be negative."
    invoke-static { v0, v1 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 562
    iput p1, p0, Lcom/baidubce/BceClientConfiguration;->socketTimeoutInMillis:I
    return-void
.end method

.method public setUploadSegmentPart(J)V
  .registers 3
  .line 783
    iput-wide p1, p0, Lcom/baidubce/BceClientConfiguration;->uploadSegmentPart:J
    return-void
.end method

.method public setUserAgent(Ljava/lang/String;)V
  .registers 4
    if-nez p1, :L0
  .line 223
    sget-object p1, Lcom/baidubce/BceClientConfiguration;->DEFAULT_USER_AGENT:Ljava/lang/String;
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->userAgent:Ljava/lang/String;
    return-void
  :L0
  .line 224
    sget-object v0, Lcom/baidubce/BceClientConfiguration;->DEFAULT_USER_AGENT:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L1
  .line 225
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->userAgent:Ljava/lang/String;
    return-void
  :L1
  .line 227
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    const-string v1, ", "
    invoke-virtual { p1, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/baidubce/BceClientConfiguration;->userAgent:Ljava/lang/String;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 4
  .line 834
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "BceClientConfiguration [ \n  userAgent="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->userAgent:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  retryPolicy="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->retryPolicy:Lcom/baidubce/http/RetryPolicy;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  localAddress="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->localAddress:Ljava/net/InetAddress;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  protocol="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->protocol:Lcom/baidubce/Protocol;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  proxyHost="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->proxyHost:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  proxyPort="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/baidubce/BceClientConfiguration;->proxyPort:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  proxyUsername="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->proxyUsername:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  proxyPassword="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->proxyPassword:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  proxyDomain="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->proxyDomain:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  proxyWorkstation="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->proxyWorkstation:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  proxyPreemptiveAuthenticationEnabled="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/baidubce/BceClientConfiguration;->proxyPreemptiveAuthenticationEnabled:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  maxConnections="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/baidubce/BceClientConfiguration;->maxConnections:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  socketTimeoutInMillis="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/baidubce/BceClientConfiguration;->socketTimeoutInMillis:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  connectionTimeoutInMillis="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/baidubce/BceClientConfiguration;->connectionTimeoutInMillis:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  socketBufferSizeInBytes="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget v1, p0, Lcom/baidubce/BceClientConfiguration;->socketBufferSizeInBytes:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  endpoint="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->endpoint:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  region="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->region:Lcom/baidubce/Region;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  credentials="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->credentials:Lcom/baidubce/auth/BceCredentials;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  uploadSegmentPart="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v1, p0, Lcom/baidubce/BceClientConfiguration;->uploadSegmentPart:J
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  acceptEncoding="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/BceClientConfiguration;->acceptEncoding:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", \n  keepAliveDuration="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-wide v1, p0, Lcom/baidubce/BceClientConfiguration;->keepAliveDuration:J
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]\n"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public withConnectionTimeoutInMillis(I)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 613
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setConnectionTimeoutInMillis(I)V
    return-object p0
.end method

.method public withCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 766
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method

.method public withEndpoint(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 691
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setEndpoint(Ljava/lang/String;)V
    return-object p0
.end method

.method public withLocalAddress(Ljava/net/InetAddress;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 275
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setLocalAddress(Ljava/net/InetAddress;)V
    return-object p0
.end method

.method public withMaxConnections(I)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 199
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setMaxConnections(I)V
    return-object p0
.end method

.method public withProtocol(Lcom/baidubce/Protocol;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 164
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setProtocol(Lcom/baidubce/Protocol;)V
    return-object p0
.end method

.method public withProxyDomain(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 440
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setProxyDomain(Ljava/lang/String;)V
    return-object p0
.end method

.method public withProxyHost(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 311
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setProxyHost(Ljava/lang/String;)V
    return-object p0
.end method

.method public withProxyPassword(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 409
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setProxyPassword(Ljava/lang/String;)V
    return-object p0
.end method

.method public withProxyPort(I)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 347
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setProxyPort(I)V
    return-object p0
.end method

.method public withProxyPreemptiveAuthenticationEnabled(Z)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 508
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setProxyPreemptiveAuthenticationEnabled(Z)V
    return-object p0
.end method

.method public withProxyUsername(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 378
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setProxyUsername(Ljava/lang/String;)V
    return-object p0
.end method

.method public withProxyWorkstation(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 471
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setProxyWorkstation(Ljava/lang/String;)V
    return-object p0
.end method

.method public withRegion(Lcom/baidubce/Region;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 730
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setRegion(Lcom/baidubce/Region;)V
    return-object p0
.end method

.method public withRetryPolicy(Lcom/baidubce/http/RetryPolicy;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 538
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setRetryPolicy(Lcom/baidubce/http/RetryPolicy;)V
    return-object p0
.end method

.method public withSocketBufferSizeInBytes(I)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 647
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setSocketBufferSizeInBytes(I)V
    return-object p0
.end method

.method public withSocketTimeoutInMillis(I)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 577
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setSocketTimeoutInMillis(I)V
    return-object p0
.end method

.method public withUploadSegmentPart(Ljava/lang/Long;)Lcom/baidubce/BceClientConfiguration;
  .registers 4
  .line 796
    invoke-virtual { p1 }, Ljava/lang/Long;->longValue()J
    move-result-wide v0
    invoke-virtual { p0, v0, v1 }, Lcom/baidubce/BceClientConfiguration;->setUploadSegmentPart(J)V
    return-object p0
.end method

.method public withUserAgent(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 244
    invoke-virtual { p0, p1 }, Lcom/baidubce/BceClientConfiguration;->setUserAgent(Ljava/lang/String;)V
    return-object p0
.end method
