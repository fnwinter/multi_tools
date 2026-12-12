.class public Lcom/baidubce/internal/InternalRequest;
.super Ljava/lang/Object;
.source "InternalRequest.java"

.field private content:Lcom/baidubce/internal/RestartableInputStream;

.field private credentials:Lcom/baidubce/auth/BceCredentials;

.field private expectContinueEnabled:Z

.field private headers:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private httpMethod:Lcom/baidubce/http/HttpMethodName;

.field private parameters:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private signOptions:Lcom/baidubce/auth/SignOptions;

.field private uri:Ljava/net/URI;

.method public constructor <init>(Lcom/baidubce/http/HttpMethodName;Ljava/net/URI;)V
  .registers 4
  .line 60
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 32
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/baidubce/internal/InternalRequest;->parameters:Ljava/util/Map;
  .line 37
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/baidubce/internal/InternalRequest;->headers:Ljava/util/Map;
  .line 61
    iput-object p1, p0, Lcom/baidubce/internal/InternalRequest;->httpMethod:Lcom/baidubce/http/HttpMethodName;
  .line 62
    iput-object p2, p0, Lcom/baidubce/internal/InternalRequest;->uri:Ljava/net/URI;
    return-void
.end method

.method public addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 66
    iget-object v0, p0, Lcom/baidubce/internal/InternalRequest;->headers:Ljava/util/Map;
    invoke-interface { v0, p1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public addParameter(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 74
    iget-object v0, p0, Lcom/baidubce/internal/InternalRequest;->parameters:Ljava/util/Map;
    invoke-interface { v0, p1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public getContent()Lcom/baidubce/internal/RestartableInputStream;
  .registers 2
  .line 90
    iget-object v0, p0, Lcom/baidubce/internal/InternalRequest;->content:Lcom/baidubce/internal/RestartableInputStream;
    return-object v0
.end method

.method public getCredentials()Lcom/baidubce/auth/BceCredentials;
  .registers 2
  .line 108
    iget-object v0, p0, Lcom/baidubce/internal/InternalRequest;->credentials:Lcom/baidubce/auth/BceCredentials;
    return-object v0
.end method

.method public getHeaders()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 70
    iget-object v0, p0, Lcom/baidubce/internal/InternalRequest;->headers:Ljava/util/Map;
    return-object v0
.end method

.method public getHttpMethod()Lcom/baidubce/http/HttpMethodName;
  .registers 2
  .line 82
    iget-object v0, p0, Lcom/baidubce/internal/InternalRequest;->httpMethod:Lcom/baidubce/http/HttpMethodName;
    return-object v0
.end method

.method public getParameters()Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 78
    iget-object v0, p0, Lcom/baidubce/internal/InternalRequest;->parameters:Ljava/util/Map;
    return-object v0
.end method

.method public getSignOptions()Lcom/baidubce/auth/SignOptions;
  .registers 2
  .line 118
    iget-object v0, p0, Lcom/baidubce/internal/InternalRequest;->signOptions:Lcom/baidubce/auth/SignOptions;
    return-object v0
.end method

.method public getUri()Ljava/net/URI;
  .registers 2
  .line 86
    iget-object v0, p0, Lcom/baidubce/internal/InternalRequest;->uri:Ljava/net/URI;
    return-object v0
.end method

.method public isExpectContinueEnabled()Z
  .registers 2
  .line 126
    iget-boolean v0, p0, Lcom/baidubce/internal/InternalRequest;->expectContinueEnabled:Z
    return v0
.end method

.method public setContent(Lcom/baidubce/internal/RestartableInputStream;)V
  .registers 2
  .line 94
    iput-object p1, p0, Lcom/baidubce/internal/InternalRequest;->content:Lcom/baidubce/internal/RestartableInputStream;
    return-void
.end method

.method public setCredentials(Lcom/baidubce/auth/BceCredentials;)V
  .registers 2
  .line 113
    iput-object p1, p0, Lcom/baidubce/internal/InternalRequest;->credentials:Lcom/baidubce/auth/BceCredentials;
    return-void
.end method

.method public setExpectContinueEnabled(Z)V
  .registers 2
  .line 130
    iput-boolean p1, p0, Lcom/baidubce/internal/InternalRequest;->expectContinueEnabled:Z
    return-void
.end method

.method public setHeaders(Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 98
    iget-object v0, p0, Lcom/baidubce/internal/InternalRequest;->headers:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->clear()V
  .line 99
    iget-object v0, p0, Lcom/baidubce/internal/InternalRequest;->headers:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->putAll(Ljava/util/Map;)V
    return-void
.end method

.method public setParameters(Ljava/util/Map;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)V"
    }
  .end annotation
  .registers 3
  .line 103
    iget-object v0, p0, Lcom/baidubce/internal/InternalRequest;->parameters:Ljava/util/Map;
    invoke-interface { v0 }, Ljava/util/Map;->clear()V
  .line 104
    iget-object v0, p0, Lcom/baidubce/internal/InternalRequest;->parameters:Ljava/util/Map;
    invoke-interface { v0, p1 }, Ljava/util/Map;->putAll(Ljava/util/Map;)V
    return-void
.end method

.method public setSignOptions(Lcom/baidubce/auth/SignOptions;)V
  .registers 2
  .line 122
    iput-object p1, p0, Lcom/baidubce/internal/InternalRequest;->signOptions:Lcom/baidubce/auth/SignOptions;
    return-void
.end method

.method public toString()Ljava/lang/String;
  .registers 3
  .line 135
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "InternalRequest [httpMethod="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v1, p0, Lcom/baidubce/internal/InternalRequest;->httpMethod:Lcom/baidubce/http/HttpMethodName;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", uri="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/internal/InternalRequest;->uri:Ljava/net/URI;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", expectContinueEnabled="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-boolean v1, p0, Lcom/baidubce/internal/InternalRequest;->expectContinueEnabled:Z
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", parameters="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/internal/InternalRequest;->parameters:Ljava/util/Map;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ", headers="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/baidubce/internal/InternalRequest;->headers:Ljava/util/Map;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "]"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
