.class public Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;
.super Ljava/lang/Object;
.implements Lokhttp3/Authenticator;
.source "HttpClientFactory.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/baidubce/http/HttpClientFactory;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 9
  name = "NTLMAuthenticator"
.end annotation

.field private final domain:Ljava/lang/String;

.field final engine:Lcom/baidubce/auth/NTLMEngineImpl;

.field private final ntlmMsg1:Ljava/lang/String;

.field private final password:Ljava/lang/String;

.field private final username:Ljava/lang/String;

.field private final workstation:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 6
  .line 80
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 73
    new-instance v0, Lcom/baidubce/auth/NTLMEngineImpl;
    invoke-direct { v0 }, Lcom/baidubce/auth/NTLMEngineImpl;-><init>()V
    iput-object v0, p0, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;->engine:Lcom/baidubce/auth/NTLMEngineImpl;
  .line 81
    iput-object p4, p0, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;->domain:Ljava/lang/String;
  .line 82
    iput-object p1, p0, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;->username:Ljava/lang/String;
  .line 83
    iput-object p2, p0, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;->password:Ljava/lang/String;
  .line 84
    iput-object p3, p0, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;->workstation:Ljava/lang/String;
    const/4 p1, 0
  :L0
  .line 87
    invoke-virtual { v0, p1, p1 }, Lcom/baidubce/auth/NTLMEngineImpl;->generateType1Msg(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  :L1
    goto :L3
  :L2
    move-exception p2
  .line 89
    invoke-virtual { p2 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
  .line 91
    iput-object p1, p0, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;->ntlmMsg1:Ljava/lang/String;
    return-void
.end method

.method public authenticate(Lokhttp3/Route;Lokhttp3/Response;)Lokhttp3/Request;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 12
  .line 96
    invoke-virtual { p2 }, Lokhttp3/Response;->headers()Lokhttp3/Headers;
    move-result-object p1
    const-string v0, "WWW-Authenticate"
    invoke-virtual { p1, v0 }, Lokhttp3/Headers;->values(Ljava/lang/String;)Ljava/util/List;
    move-result-object p1
  .line 97
    const-string v0, "NTLM"
    invoke-interface { p1, v0 }, Ljava/util/List;->contains(Ljava/lang/Object;)Z
    move-result v0
    const-string v1, "NTLM "
    const-string v2, "Authorization"
    if-eqz v0, :L0
  .line 98
    invoke-virtual { p2 }, Lokhttp3/Response;->request()Lokhttp3/Request;
    move-result-object p1
    invoke-virtual { p1 }, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;
    move-result-object p1
    new-instance p2, Ljava/lang/StringBuilder;
    invoke-direct { p2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;->ntlmMsg1:Ljava/lang/String;
    invoke-virtual { p2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p1, v2, p2 }, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;
    move-result-object p1
    invoke-virtual { p1 }, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;
    move-result-object p1
    return-object p1
  :L0
  .line 102
    iget-object v3, p0, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;->engine:Lcom/baidubce/auth/NTLMEngineImpl;
    iget-object v4, p0, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;->username:Ljava/lang/String;
    iget-object v5, p0, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;->password:Ljava/lang/String;
    iget-object v6, p0, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;->domain:Ljava/lang/String;
    iget-object v7, p0, Lcom/baidubce/http/HttpClientFactory$NTLMAuthenticator;->workstation:Ljava/lang/String;
    const/4 v0, 0
  .line 103
    invoke-interface { p1, v0 }, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/String;
    const/4 v0, 5
    invoke-virtual { p1, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v8
  .line 102
    invoke-virtual/range { v3 .. v8 }, Lcom/baidubce/auth/NTLMEngineImpl;->generateType3Msg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
  :L1
    goto :L3
  :L2
    move-exception v0
    move-object p1, v0
  .line 105
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
    const/4 p1, 0
  :L3
  .line 107
    invoke-virtual { p2 }, Lokhttp3/Response;->request()Lokhttp3/Request;
    move-result-object p2
    invoke-virtual { p2 }, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;
    move-result-object p2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p2, v2, p1 }, Lokhttp3/Request$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;
    move-result-object p1
    invoke-virtual { p1 }, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;
    move-result-object p1
    return-object p1
.end method
