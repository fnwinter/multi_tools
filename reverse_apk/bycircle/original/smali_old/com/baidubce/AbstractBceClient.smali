.class public abstract Lcom/baidubce/AbstractBceClient;
.super Ljava/lang/Object;
.source "AbstractBceClient.java"

.field public final static DEFAULT_CONTENT_TYPE:Ljava/lang/String; = "application/json; charset=utf-8"

.field public final static DEFAULT_SERVICE_DOMAIN:Ljava/lang/String; = "baidubce.com"

.field public final static URL_PREFIX:Ljava/lang/String; = "v1"

.field public client:Lcom/baidubce/http/BceHttpClient;

.field protected config:Lcom/baidubce/BceClientConfiguration;

.field private endpoint:Ljava/net/URI;

.field private responseHandlers:[Lcom/baidubce/http/handler/HttpResponseHandler;

.field private serviceId:Ljava/lang/String;

.method public constructor <init>(Lcom/baidubce/BceClientConfiguration;[Lcom/baidubce/http/handler/HttpResponseHandler;)V
  .registers 5
  .line 97
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 98
    invoke-direct { p0 }, Lcom/baidubce/AbstractBceClient;->computeServiceId()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/AbstractBceClient;->serviceId:Ljava/lang/String;
  .line 99
    iput-object p1, p0, Lcom/baidubce/AbstractBceClient;->config:Lcom/baidubce/BceClientConfiguration;
  .line 100
    invoke-direct { p0 }, Lcom/baidubce/AbstractBceClient;->computeEndpoint()Ljava/net/URI;
    move-result-object v0
    iput-object v0, p0, Lcom/baidubce/AbstractBceClient;->endpoint:Ljava/net/URI;
  .line 101
    new-instance v0, Lcom/baidubce/http/BceHttpClient;
    new-instance v1, Lcom/baidubce/auth/BceV1Signer;
    invoke-direct { v1 }, Lcom/baidubce/auth/BceV1Signer;-><init>()V
    invoke-direct { v0, p1, v1 }, Lcom/baidubce/http/BceHttpClient;-><init>(Lcom/baidubce/BceClientConfiguration;Lcom/baidubce/auth/Signer;)V
    iput-object v0, p0, Lcom/baidubce/AbstractBceClient;->client:Lcom/baidubce/http/BceHttpClient;
  .line 102
    iput-object p2, p0, Lcom/baidubce/AbstractBceClient;->responseHandlers:[Lcom/baidubce/http/handler/HttpResponseHandler;
    return-void
.end method

.method private computeEndpoint()Ljava/net/URI;
  .catch Ljava/net/URISyntaxException; { :L0 .. :L1 } :L6
  .catch Ljava/net/URISyntaxException; { :L2 .. :L5 } :L6
  .registers 7
  .line 218
    iget-object v0, p0, Lcom/baidubce/AbstractBceClient;->config:Lcom/baidubce/BceClientConfiguration;
    invoke-virtual { v0 }, Lcom/baidubce/BceClientConfiguration;->getEndpoint()Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L4
  :L0
  .line 221
    invoke-virtual { p0 }, Lcom/baidubce/AbstractBceClient;->isRegionSupported()Z
    move-result v1
  :L1
    const-string v2, "baidubce.com"
    if-eqz v1, :L3
  :L2
  .line 222
    const-string v1, "%s://%s.%s.%s"
    iget-object v3, p0, Lcom/baidubce/AbstractBceClient;->config:Lcom/baidubce/BceClientConfiguration;
  .line 223
    invoke-virtual { v3 }, Lcom/baidubce/BceClientConfiguration;->getProtocol()Lcom/baidubce/Protocol;
    move-result-object v3
    iget-object v4, p0, Lcom/baidubce/AbstractBceClient;->serviceId:Ljava/lang/String;
    iget-object v5, p0, Lcom/baidubce/AbstractBceClient;->config:Lcom/baidubce/BceClientConfiguration;
  .line 224
    invoke-virtual { v5 }, Lcom/baidubce/BceClientConfiguration;->getRegion()Lcom/baidubce/Region;
    move-result-object v5
    filled-new-array { v3, v4, v5, v2 }, [Ljava/lang/Object;
    move-result-object v2
  .line 223
    invoke-static { v1, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    goto :L4
  :L3
  .line 226
    const-string v1, "%s://%s.%s"
    iget-object v3, p0, Lcom/baidubce/AbstractBceClient;->config:Lcom/baidubce/BceClientConfiguration;
  .line 227
    invoke-virtual { v3 }, Lcom/baidubce/BceClientConfiguration;->getProtocol()Lcom/baidubce/Protocol;
    move-result-object v3
    iget-object v4, p0, Lcom/baidubce/AbstractBceClient;->serviceId:Ljava/lang/String;
    filled-new-array { v3, v4, v2 }, [Ljava/lang/Object;
    move-result-object v2
    invoke-static { v1, v2 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
  :L4
  .line 231
    new-instance v1, Ljava/net/URI;
    invoke-direct { v1, v0 }, Ljava/net/URI;-><init>(Ljava/lang/String;)V
  :L5
    return-object v1
  :L6
    move-exception v1
  .line 234
    new-instance v2, Ljava/lang/IllegalArgumentException;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Invalid endpoint."
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v2, v0, v1 }, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V
    throw v2
.end method

.method private computeServiceId()Ljava/lang/String;
  .registers 7
  .line 183
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Class;->getPackage()Ljava/lang/Package;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Package;->getName()Ljava/lang/String;
    move-result-object v0
  .line 184
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-class v2, Lcom/baidubce/AbstractBceClient;
    invoke-virtual { v2 }, Ljava/lang/Class;->getPackage()Ljava/lang/Package;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/Package;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ".services."
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 185
    invoke-virtual { v0, v1 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L2
  .line 189
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v2
    invoke-virtual { v0, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v2
    const/16 v3, 46
  .line 190
    invoke-virtual { v2, v3 }, Ljava/lang/String;->indexOf(I)I
    move-result v4
    const/4 v5, -1
    if-ne v4, v5, :L1
  .line 193
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getName()Ljava/lang/String;
    move-result-object v1
  .line 194
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    const/4 v3, 0
  .line 195
    invoke-virtual { v2, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    invoke-static { v3 }, Ljava/lang/Character;->toUpperCase(C)C
    move-result v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    const/4 v3, 1
    invoke-virtual { v2, v3 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, "Client"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 201
    invoke-virtual { v1, v0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L0
    return-object v2
  :L0
  .line 202
    new-instance v2, Ljava/lang/IllegalStateException;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Invalid class name "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v3, ", "
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, " expected"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v2, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v2
  :L1
  .line 191
    new-instance v0, Ljava/lang/IllegalStateException;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "The client class should be put in package like "
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, "XXX"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-direct { v0, v1 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v0
  :L2
  .line 186
    new-instance v2, Ljava/lang/IllegalStateException;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Unrecognized prefix for the client package : "
    invoke-direct { v3, v4 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v3, ", '"
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "' expected"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { v2, v0 }, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V
    throw v2
.end method

.method public getClient()Lcom/baidubce/http/BceHttpClient;
  .registers 2
  .line 136
    iget-object v0, p0, Lcom/baidubce/AbstractBceClient;->client:Lcom/baidubce/http/BceHttpClient;
    return-object v0
.end method

.method public getEndpoint()Ljava/net/URI;
  .registers 2
  .line 123
    iget-object v0, p0, Lcom/baidubce/AbstractBceClient;->endpoint:Ljava/net/URI;
    return-object v0
.end method

.method public getServiceId()Ljava/lang/String;
  .registers 2
  .line 132
    iget-object v0, p0, Lcom/baidubce/AbstractBceClient;->serviceId:Ljava/lang/String;
    return-object v0
.end method

.method protected invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;)Lcom/baidubce/model/AbstractBceResponse;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Lcom/baidubce/model/AbstractBceResponse;",
      ">(",
      "Lcom/baidubce/internal/InternalRequest;",
      "Ljava/lang/Class<",
      "TT;>;)TT;"
    }
  .end annotation
  .registers 4
    const/4 v0, 0
  .line 155
    invoke-virtual { p0, p1, p2, v0 }, Lcom/baidubce/AbstractBceClient;->invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object p1
    return-object p1
.end method

.method protected invokeHttpClient(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/model/AbstractBceResponse;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "<T:",
      "Lcom/baidubce/model/AbstractBceResponse;",
      ">(",
      "Lcom/baidubce/internal/InternalRequest;",
      "Ljava/lang/Class<",
      "TT;>;",
      "Lcom/baidubce/callback/BceProgressCallback;",
      ")TT;"
    }
  .end annotation
  .registers 6
  .line 160
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHeaders()Ljava/util/Map;
    move-result-object v0
    const-string v1, "Content-Type"
    invoke-interface { v0, v1 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
  .line 161
    const-string v0, "application/json; charset=utf-8"
    invoke-virtual { p1, v1, v0 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L0
  .line 164
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHeaders()Ljava/util/Map;
    move-result-object v0
    const-string v1, "Date"
    invoke-interface { v0, v1 }, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L1
  .line 165
    invoke-static { }, Lcom/baidubce/util/DateUtils;->rfc822DateFormat()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v1, v0 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L1
  .line 168
    iget-object v0, p0, Lcom/baidubce/AbstractBceClient;->client:Lcom/baidubce/http/BceHttpClient;
    iget-object v1, p0, Lcom/baidubce/AbstractBceClient;->responseHandlers:[Lcom/baidubce/http/handler/HttpResponseHandler;
    invoke-virtual { v0, p1, p2, v1, p3 }, Lcom/baidubce/http/BceHttpClient;->execute(Lcom/baidubce/internal/InternalRequest;Ljava/lang/Class;[Lcom/baidubce/http/handler/HttpResponseHandler;Lcom/baidubce/callback/BceProgressCallback;)Lcom/baidubce/model/AbstractBceResponse;
    move-result-object p1
    return-object p1
.end method

.method public isRegionSupported()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public setClient(Lcom/baidubce/http/BceHttpClient;)V
  .registers 2
  .line 140
    iput-object p1, p0, Lcom/baidubce/AbstractBceClient;->client:Lcom/baidubce/http/BceHttpClient;
    return-void
.end method
