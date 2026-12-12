.class public Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;
.super Lcom/baidubce/model/AbstractBceRequest;
.source "GeneratePresignedUrlRequest.java"

.field private bucketName:Ljava/lang/String;

.field private contentMd5:Ljava/lang/String;

.field private contentType:Ljava/lang/String;

.field private expirationInSeconds:I

.field private key:Ljava/lang/String;

.field private method:Lcom/baidubce/http/HttpMethodName;

.field private requestHeaders:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private requestParameters:Ljava/util/Map;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.field private responseHeaders:Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 94
    sget-object v0, Lcom/baidubce/http/HttpMethodName;->GET:Lcom/baidubce/http/HttpMethodName;
    invoke-direct { p0, p1, p2, v0 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/baidubce/http/HttpMethodName;)V
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/baidubce/http/HttpMethodName;)V
  .registers 5
  .line 111
    invoke-direct { p0 }, Lcom/baidubce/model/AbstractBceRequest;-><init>()V
    const/4 v0, -1
  .line 64
    iput v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->expirationInSeconds:I
  .line 72
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->requestParameters:Ljava/util/Map;
  .line 77
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
    iput-object v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->requestHeaders:Ljava/util/Map;
  .line 112
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->bucketName:Ljava/lang/String;
  .line 113
    iput-object p2, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->key:Ljava/lang/String;
  .line 114
    iput-object p3, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->method:Lcom/baidubce/http/HttpMethodName;
    return-void
.end method

.method public addRequestHeaders(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 319
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->requestHeaders:Ljava/util/Map;
    invoke-interface { v0, p1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public addRequestParameter(Ljava/lang/String;Ljava/lang/String;)V
  .registers 4
  .line 268
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->requestParameters:Ljava/util/Map;
    invoke-interface { v0, p1, p2 }, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public getBucketName()Ljava/lang/String;
  .registers 2
  .line 164
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->bucketName:Ljava/lang/String;
    return-object v0
.end method

.method public getContentMd5()Ljava/lang/String;
  .registers 2
  .line 373
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->contentMd5:Ljava/lang/String;
    return-object v0
.end method

.method public getContentType()Ljava/lang/String;
  .registers 2
  .line 340
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->contentType:Ljava/lang/String;
    return-object v0
.end method

.method public getExpiration()I
  .registers 2
  .line 226
    iget v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->expirationInSeconds:I
    return v0
.end method

.method public getKey()Ljava/lang/String;
  .registers 2
  .line 194
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->key:Ljava/lang/String;
    return-object v0
.end method

.method public getMethod()Lcom/baidubce/http/HttpMethodName;
  .registers 2
  .line 126
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->method:Lcom/baidubce/http/HttpMethodName;
    return-object v0
.end method

.method public getRequestHeaders()Ljava/util/Map;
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
  .line 330
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->requestHeaders:Ljava/util/Map;
    return-object v0
.end method

.method public getRequestParameters()Ljava/util/Map;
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
  .line 279
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->requestParameters:Ljava/util/Map;
    return-object v0
.end method

.method public getResponseHeaders()Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;
  .registers 2
  .line 288
    iget-object v0, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->responseHeaders:Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;
    return-object v0
.end method

.method public setBucketName(Ljava/lang/String;)V
  .registers 2
  .line 173
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->bucketName:Ljava/lang/String;
    return-void
.end method

.method public setContentMd5(Ljava/lang/String;)V
  .registers 2
  .line 384
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->contentMd5:Ljava/lang/String;
    return-void
.end method

.method public setContentType(Ljava/lang/String;)V
  .registers 2
  .line 350
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->contentType:Ljava/lang/String;
    return-void
.end method

.method public setExpiration(I)V
  .registers 2
  .line 237
    iput p1, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->expirationInSeconds:I
    return-void
.end method

.method public setKey(Ljava/lang/String;)V
  .registers 2
  .line 203
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->key:Ljava/lang/String;
    return-void
.end method

.method public setMethod(Lcom/baidubce/http/HttpMethodName;)V
  .registers 2
  .line 137
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->method:Lcom/baidubce/http/HttpMethodName;
    return-void
.end method

.method public setResponseHeaders(Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;)V
  .registers 2
  .line 297
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->responseHeaders:Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;
    return-void
.end method

.method public withBucketName(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;
  .registers 2
  .line 184
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->setBucketName(Ljava/lang/String;)V
    return-object p0
.end method

.method public withContentMd5(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;
  .registers 2
  .line 395
    iput-object p1, p0, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->contentMd5:Ljava/lang/String;
    return-object p0
.end method

.method public withContentType(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;
  .registers 2
  .line 361
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->setContentType(Ljava/lang/String;)V
    return-object p0
.end method

.method public withExpiration(I)Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;
  .registers 2
  .line 254
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->setExpiration(I)V
    return-object p0
.end method

.method public withKey(Ljava/lang/String;)Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;
  .registers 2
  .line 214
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->setKey(Ljava/lang/String;)V
    return-object p0
.end method

.method public withMethod(Lcom/baidubce/http/HttpMethodName;)Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;
  .registers 2
  .line 154
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->setMethod(Lcom/baidubce/http/HttpMethodName;)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 32
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;
  .registers 2
  .line 401
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method

.method public withResponseHeaders(Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;)Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;
  .registers 2
  .line 308
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/GeneratePresignedUrlRequest;->setResponseHeaders(Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;)V
    return-object p0
.end method
