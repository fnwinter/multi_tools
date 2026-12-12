.class public Lcom/baidubce/services/sts/StsClient;
.super Lcom/baidubce/AbstractBceClient;
.source "StsClient.java"

.field private final static GET_SESSION_TOKEN_PATH:Ljava/lang/String; = "sessionToken"

.field private static stsHandlers:[Lcom/baidubce/http/handler/HttpResponseHandler;

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 3
  .line 36
    new-array v0, v0, [Lcom/baidubce/http/handler/HttpResponseHandler;
    new-instance v1, Lcom/baidubce/http/handler/BceMetadataResponseHandler;
    invoke-direct { v1 }, Lcom/baidubce/http/handler/BceMetadataResponseHandler;-><init>()V
    const/4 v2, 0
    aput-object v1, v0, v2
    new-instance v1, Lcom/baidubce/http/handler/BceErrorResponseHandler;
    invoke-direct { v1 }, Lcom/baidubce/http/handler/BceErrorResponseHandler;-><init>()V
    const/4 v2, 1
    aput-object v1, v0, v2
    new-instance v1, Lcom/baidubce/services/sts/BceStsJsonResponseHandler;
    invoke-direct { v1 }, Lcom/baidubce/services/sts/BceStsJsonResponseHandler;-><init>()V
    const/4 v2, 2
    aput-object v1, v0, v2
    sput-object v0, Lcom/baidubce/services/sts/StsClient;->stsHandlers:[Lcom/baidubce/http/handler/HttpResponseHandler;
    return-void
.end method

.method public constructor <init>()V
  .registers 2
  .line 46
    new-instance v0, Lcom/baidubce/BceClientConfiguration;
    invoke-direct { v0 }, Lcom/baidubce/BceClientConfiguration;-><init>()V
    invoke-direct { p0, v0 }, Lcom/baidubce/services/sts/StsClient;-><init>(Lcom/baidubce/BceClientConfiguration;)V
    return-void
.end method

.method public constructor <init>(Lcom/baidubce/BceClientConfiguration;)V
  .registers 3
  .line 56
    sget-object v0, Lcom/baidubce/services/sts/StsClient;->stsHandlers:[Lcom/baidubce/http/handler/HttpResponseHandler;
    invoke-direct { p0, p1, v0 }, Lcom/baidubce/AbstractBceClient;-><init>(Lcom/baidubce/BceClientConfiguration;[Lcom/baidubce/http/handler/HttpResponseHandler;)V
    return-void
.end method

.method public getSessionToken()Lcom/baidubce/services/sts/model/GetSessionTokenResponse;
  .registers 2
  .line 63
    new-instance v0, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;
    invoke-direct { v0 }, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;-><init>()V
    invoke-virtual { p0, v0 }, Lcom/baidubce/services/sts/StsClient;->getSessionToken(Lcom/baidubce/services/sts/model/GetSessionTokenRequest;)Lcom/baidubce/services/sts/model/GetSessionTokenResponse;
    move-result-object v0
    return-object v0
.end method

.method public getSessionToken(Lcom/baidubce/services/sts/model/GetSessionTokenRequest;)Lcom/baidubce/services/sts/model/GetSessionTokenResponse;
  .registers 9
  .line 74
    const-string v0, "The parameter request should NOT be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
  .line 75
    invoke-virtual { p1 }, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->getDurationSeconds()Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
    const/4 v1, 1
    const/4 v2, 0
    if-lez v0, :L0
    move v0, v1
    goto :L1
  :L0
    move v0, v2
  :L1
    const-string/jumbo v3, "the durationSeconds parameter should be greater than zero"
    invoke-static { v0, v3 }, Lcom/baidubce/util/CheckUtils;->checkArgument(ZLjava/lang/Object;)V
  .line 77
    new-instance v0, Lcom/baidubce/internal/InternalRequest;
    sget-object v3, Lcom/baidubce/http/HttpMethodName;->POST:Lcom/baidubce/http/HttpMethodName;
  .line 78
    invoke-virtual { p0 }, Lcom/baidubce/services/sts/StsClient;->getEndpoint()Ljava/net/URI;
    move-result-object v4
    const/4 v5, 2
    new-array v5, v5, [Ljava/lang/String;
    const-string/jumbo v6, "v1"
    aput-object v6, v5, v2
    const-string v6, "sessionToken"
    aput-object v6, v5, v1
    invoke-static { v4, v5 }, Lcom/baidubce/util/HttpUtils;->appendUri(Ljava/net/URI;[Ljava/lang/String;)Ljava/net/URI;
    move-result-object v1
    invoke-direct { v0, v3, v1 }, Lcom/baidubce/internal/InternalRequest;-><init>(Lcom/baidubce/http/HttpMethodName;Ljava/net/URI;)V
  .line 79
    invoke-virtual { p1 }, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->getDurationSeconds()Ljava/lang/Integer;
    move-result-object v1
    if-eqz v1, :L2
  .line 80
    invoke-virtual { p1 }, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->getDurationSeconds()Ljava/lang/Integer;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v1
    const-string v3, "durationSeconds"
    invoke-virtual { v0, v3, v1 }, Lcom/baidubce/internal/InternalRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V
  :L2
  .line 82
    invoke-virtual { p1 }, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->getRequestCredentials()Lcom/baidubce/auth/BceCredentials;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/baidubce/internal/InternalRequest;->setCredentials(Lcom/baidubce/auth/BceCredentials;)V
  .line 84
    invoke-virtual { p1 }, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->getAcl()Ljava/lang/String;
    move-result-object v1
    if-nez v1, :L3
    goto :L4
  :L3
    invoke-virtual { p1 }, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->getAcl()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v2
  :L4
    invoke-static { v2 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
  .line 83
    const-string v2, "Content-Length"
    invoke-virtual { v0, v2, v1 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 85
    const-string v1, "Content-Type"
    const-string v2, "application/json"
    invoke-virtual { v0, v1, v2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 86
    invoke-virtual { p1 }, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->getAcl()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L5
  .line 87
    invoke-virtual { p1 }, Lcom/baidubce/services/sts/model/GetSessionTokenRequest;->getAcl()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/String;->getBytes()[B
    move-result-object p1
    invoke-static { p1 }, Lcom/baidubce/internal/RestartableInputStream;->wrap([B)Lcom/baidubce/internal/RestartableInputStream;
    move-result-object p1
    invoke-virtual { v0, p1 }, Lcom/baidubce/internal/InternalRequest;->setContent(Lcom/baidubce/internal/RestartableInputStream;)V
  :L5
  .line 89
    const-class p1, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;
    invoke-virtual { p0, v0, p1 }, Lcom/baidubce/services/sts/StsClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object p1
    check-cast p1, Lcom/baidubce/services/sts/model/GetSessionTokenResponse;
    return-object p1
.end method
