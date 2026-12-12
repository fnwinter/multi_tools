.class public Lcom/baidubce/services/bos/BosClientConfiguration;
.super Lcom/baidubce/BceClientConfiguration;
.source "BosClientConfiguration.java"

.field public final static DEFAULT_STREAM_BUFFER_SIZE:I = 5242880

.field private streamBufferSize:I

.method public constructor <init>()V
  .registers 2
  .line 24
    invoke-direct { p0 }, Lcom/baidubce/BceClientConfiguration;-><init>()V
    const/high16 v0, 80
  .line 26
    iput v0, p0, Lcom/baidubce/services/bos/BosClientConfiguration;->streamBufferSize:I
    return-void
.end method

.method public getStreamBufferSize()I
  .registers 2
  .line 29
    iget v0, p0, Lcom/baidubce/services/bos/BosClientConfiguration;->streamBufferSize:I
    return v0
.end method

.method public setStreamBufferSize(I)V
  .registers 4
    if-lez p1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
  .line 33
    const-string v1, "streamBufferSize should be positive."
    invoke-static { v0, v1 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 34
    iput p1, p0, Lcom/baidubce/services/bos/BosClientConfiguration;->streamBufferSize:I
    return-void
.end method

.method public bridge synthetic withConnectionTimeoutInMillis(I)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withConnectionTimeoutInMillis(I)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withConnectionTimeoutInMillis(I)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 116
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setConnectionTimeoutInMillis(I)V
    return-object p0
.end method

.method public bridge synthetic withCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 147
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method

.method public bridge synthetic withEndpoint(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withEndpoint(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withEndpoint(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 135
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setEndpoint(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withLocalAddress(Ljava/net/InetAddress;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withLocalAddress(Ljava/net/InetAddress;)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withLocalAddress(Ljava/net/InetAddress;)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 62
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setLocalAddress(Ljava/net/InetAddress;)V
    return-object p0
.end method

.method public bridge synthetic withMaxConnections(I)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withMaxConnections(I)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withMaxConnections(I)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 50
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setMaxConnections(I)V
    return-object p0
.end method

.method public bridge synthetic withProtocol(Lcom/baidubce/Protocol;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withProtocol(Lcom/baidubce/Protocol;)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withProtocol(Lcom/baidubce/Protocol;)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 44
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setProtocol(Lcom/baidubce/Protocol;)V
    return-object p0
.end method

.method public bridge synthetic withProxyDomain(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withProxyDomain(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withProxyDomain(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 92
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setProxyDomain(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withProxyHost(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withProxyHost(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withProxyHost(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 68
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setProxyHost(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withProxyPassword(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withProxyPassword(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withProxyPassword(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 86
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setProxyPassword(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withProxyPort(I)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withProxyPort(I)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withProxyPort(I)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 74
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setProxyPort(I)V
    return-object p0
.end method

.method public withProxyPreemptiveAuthenticationEnabled(Z)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 129
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setProxyPreemptiveAuthenticationEnabled(Z)V
    return-object p0
.end method

.method public bridge synthetic withProxyUsername(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withProxyUsername(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withProxyUsername(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 80
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setProxyUsername(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withProxyWorkstation(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withProxyWorkstation(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withProxyWorkstation(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 98
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setProxyWorkstation(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withRegion(Lcom/baidubce/Region;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withRegion(Lcom/baidubce/Region;)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withRegion(Lcom/baidubce/Region;)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 141
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setRegion(Lcom/baidubce/Region;)V
    return-object p0
.end method

.method public bridge synthetic withRetryPolicy(Lcom/baidubce/http/RetryPolicy;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withRetryPolicy(Lcom/baidubce/http/RetryPolicy;)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withRetryPolicy(Lcom/baidubce/http/RetryPolicy;)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 104
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setRetryPolicy(Lcom/baidubce/http/RetryPolicy;)V
    return-object p0
.end method

.method public bridge synthetic withSocketBufferSizeInBytes(I)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withSocketBufferSizeInBytes(I)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withSocketBufferSizeInBytes(I)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 122
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setSocketBufferSizeInBytes(I)V
    return-object p0
.end method

.method public bridge synthetic withSocketTimeoutInMillis(I)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withSocketTimeoutInMillis(I)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withSocketTimeoutInMillis(I)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 110
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setSocketTimeoutInMillis(I)V
    return-object p0
.end method

.method public withStreamBufferSize(I)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 38
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setStreamBufferSize(I)V
    return-object p0
.end method

.method public bridge synthetic withUserAgent(Ljava/lang/String;)Lcom/baidubce/BceClientConfiguration;
  .registers 2
  .line 24
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->withUserAgent(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
    move-result-object p1
    return-object p1
.end method

.method public withUserAgent(Ljava/lang/String;)Lcom/baidubce/services/bos/BosClientConfiguration;
  .registers 2
  .line 56
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/BosClientConfiguration;->setUserAgent(Ljava/lang/String;)V
    return-object p0
.end method
