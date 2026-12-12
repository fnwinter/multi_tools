.class public Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;
.super Lcom/baidubce/model/AbstractBceRequest;
.source "ResponseHeaderOverrides.java"

.field private final static PARAMETER_ORDER:[Ljava/lang/String;

.field public final static RESPONSE_HEADER_CACHE_CONTROL:Ljava/lang/String; = "responseCacheControl"

.field public final static RESPONSE_HEADER_CONTENT_DISPOSITION:Ljava/lang/String; = "responseContentDisposition"

.field public final static RESPONSE_HEADER_CONTENT_ENCODING:Ljava/lang/String; = "responseContentEncoding"

.field public final static RESPONSE_HEADER_CONTENT_LANGUAGE:Ljava/lang/String; = "responseContentLanguage"

.field public final static RESPONSE_HEADER_CONTENT_TYPE:Ljava/lang/String; = "responseContentType"

.field public final static RESPONSE_HEADER_EXPIRES:Ljava/lang/String; = "responseExpires"

.field private cacheControl:Ljava/lang/String;

.field private contentDisposition:Ljava/lang/String;

.field private contentEncoding:Ljava/lang/String;

.field private contentLanguage:Ljava/lang/String;

.field private contentType:Ljava/lang/String;

.field private expires:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 3
    const/4 v0, 6
  .line 57
    new-array v0, v0, [Ljava/lang/String;
    const/4 v1, 0
    const-string v2, "responseCacheControl"
    aput-object v2, v0, v1
    const/4 v1, 1
    const-string v2, "responseContentDisposition"
    aput-object v2, v0, v1
    const/4 v1, 2
    const-string v2, "responseContentEncoding"
    aput-object v2, v0, v1
    const/4 v1, 3
    const-string v2, "responseContentLanguage"
    aput-object v2, v0, v1
    const/4 v1, 4
    const-string v2, "responseContentType"
    aput-object v2, v0, v1
    const/4 v1, 5
    const-string v2, "responseExpires"
    aput-object v2, v0, v1
    sput-object v0, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->PARAMETER_ORDER:[Ljava/lang/String;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 37
    invoke-direct { p0 }, Lcom/baidubce/model/AbstractBceRequest;-><init>()V
    return-void
.end method

.method public getCacheControl()Ljava/lang/String;
  .registers 2
  .line 164
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->cacheControl:Ljava/lang/String;
    return-object v0
.end method

.method public getContentDisposition()Ljava/lang/String;
  .registers 2
  .line 194
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->contentDisposition:Ljava/lang/String;
    return-object v0
.end method

.method public getContentEncoding()Ljava/lang/String;
  .registers 2
  .line 224
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->contentEncoding:Ljava/lang/String;
    return-object v0
.end method

.method public getContentLanguage()Ljava/lang/String;
  .registers 2
  .line 104
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->contentLanguage:Ljava/lang/String;
    return-object v0
.end method

.method public getContentType()Ljava/lang/String;
  .registers 2
  .line 74
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->contentType:Ljava/lang/String;
    return-object v0
.end method

.method public getExpires()Ljava/lang/String;
  .registers 2
  .line 134
    iget-object v0, p0, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->expires:Ljava/lang/String;
    return-object v0
.end method

.method public setCacheControl(Ljava/lang/String;)V
  .registers 2
  .line 173
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->cacheControl:Ljava/lang/String;
    return-void
.end method

.method public setContentDisposition(Ljava/lang/String;)V
  .registers 2
  .line 203
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->contentDisposition:Ljava/lang/String;
    return-void
.end method

.method public setContentEncoding(Ljava/lang/String;)V
  .registers 2
  .line 233
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->contentEncoding:Ljava/lang/String;
    return-void
.end method

.method public setContentLanguage(Ljava/lang/String;)V
  .registers 2
  .line 113
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->contentLanguage:Ljava/lang/String;
    return-void
.end method

.method public setContentType(Ljava/lang/String;)V
  .registers 2
  .line 83
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->contentType:Ljava/lang/String;
    return-void
.end method

.method public setExpires(Ljava/lang/String;)V
  .registers 2
  .line 143
    iput-object p1, p0, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->expires:Ljava/lang/String;
    return-void
.end method

.method public withCacheControl(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;
  .registers 2
  .line 183
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->setCacheControl(Ljava/lang/String;)V
    return-object p0
.end method

.method public withContentDisposition(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;
  .registers 2
  .line 213
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->setContentDisposition(Ljava/lang/String;)V
    return-object p0
.end method

.method public withContentEncoding(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;
  .registers 2
  .line 243
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->setContentEncoding(Ljava/lang/String;)V
    return-object p0
.end method

.method public withContentLanguage(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;
  .registers 2
  .line 123
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->setContentLanguage(Ljava/lang/String;)V
    return-object p0
.end method

.method public withContentType(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;
  .registers 2
  .line 93
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->setContentType(Ljava/lang/String;)V
    return-object p0
.end method

.method public withExpires(Ljava/lang/String;)Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;
  .registers 2
  .line 153
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->setExpires(Ljava/lang/String;)V
    return-object p0
.end method

.method public bridge synthetic withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/model/AbstractBceRequest;
  .registers 2
  .line 37
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;
    move-result-object p1
    return-object p1
.end method

.method public withRequestCredentials(Lcom/baidubce/auth/BceCredentials;)Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;
  .registers 2
  .line 63
    invoke-virtual { p0, p1 }, Lcom/baidubce/services/bos/model/ResponseHeaderOverrides;->setRequestCredentials(Lcom/baidubce/auth/BceCredentials;)V
    return-object p0
.end method
