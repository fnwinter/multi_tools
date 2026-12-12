.class public Lcom/baidubce/auth/BceV1Signer;
.super Ljava/lang/Object;
.implements Lcom/baidubce/auth/Signer;
.source "BceV1Signer.java"

.field private final static defaultHeadersToSign:Ljava/util/Set;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
.end field

.method static constructor <clinit>()V
  .registers 2
  .line 45
    new-instance v0, Ljava/util/HashSet;
    invoke-direct { v0 }, Ljava/util/HashSet;-><init>()V
    sput-object v0, Lcom/baidubce/auth/BceV1Signer;->defaultHeadersToSign:Ljava/util/Set;
  .line 48
    const-string v1, "Host"
    invoke-virtual { v1 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  .line 49
    const-string v1, "Content-Length"
    invoke-virtual { v1 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  .line 50
    const-string v1, "Content-Type"
    invoke-virtual { v1 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
  .line 51
    const-string v1, "Content-MD5"
    invoke-virtual { v1 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v1
    invoke-interface { v0, v1 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 42
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private getCanonicalHeaders(Ljava/util/SortedMap;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/SortedMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/lang/String;"
    }
  .end annotation
  .registers 7
  .line 150
    invoke-interface { p1 }, Ljava/util/SortedMap;->isEmpty()Z
    move-result v0
    const-string v1, ""
    if-eqz v0, :L0
    return-object v1
  :L0
  .line 154
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 155
    invoke-interface { p1 }, Ljava/util/SortedMap;->entrySet()Ljava/util/Set;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L1
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L4
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/util/Map$Entry;
  .line 156
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    if-nez v3, :L2
    goto :L1
  :L2
  .line 160
    invoke-interface { v2 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
    if-nez v2, :L3
    move-object v2, v1
  :L3
  .line 164
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v3
    invoke-static { v3 }, Lcom/baidubce/util/HttpUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const/16 v4, 58
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v2 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    invoke-static { v2 }, Lcom/baidubce/util/HttpUtils;->normalize(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v3, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v0, v2 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L1
  :L4
  .line 166
    invoke-static { v0 }, Ljava/util/Collections;->sort(Ljava/util/List;)V
  .line 167
    const-string p1, "\n"
    invoke-static { p1, v0 }, Lcom/baidubce/util/JoinerUtils;->on(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private getCanonicalURIPath(Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 140
    const-string v0, "/"
    if-nez p1, :L0
    return-object v0
  :L0
  .line 142
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L1
  .line 143
    invoke-static { p1 }, Lcom/baidubce/util/HttpUtils;->normalizePath(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    return-object p1
  :L1
  .line 145
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { p1 }, Lcom/baidubce/util/HttpUtils;->normalizePath(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { v1, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    return-object p1
.end method

.method private getHeadersToSign(Ljava/util/Map;Ljava/util/Set;)Ljava/util/SortedMap;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/Map<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;",
      "Ljava/util/Set<",
      "Ljava/lang/String;",
      ">;)",
      "Ljava/util/SortedMap<",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 7
  .line 171
    new-instance v0, Ljava/util/TreeMap;
    invoke-direct { v0 }, Ljava/util/TreeMap;-><init>()V
    if-eqz p2, :L2
  .line 173
    new-instance v1, Ljava/util/HashSet;
    invoke-direct { v1 }, Ljava/util/HashSet;-><init>()V
  .line 174
    invoke-interface { p2 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L0
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L1
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 175
    invoke-virtual { v2 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v2
    invoke-interface { v1, v2 }, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    goto :L0
  :L1
    move-object p2, v1
  :L2
  .line 179
    invoke-interface { p1 }, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object p1
    invoke-interface { p1 }, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object p1
  :L3
    invoke-interface { p1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L6
    invoke-interface { p1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/util/Map$Entry;
  .line 180
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/lang/String;
  .line 181
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    if-eqz v3, :L3
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :L3
    if-nez p2, :L4
  .line 182
    invoke-direct { p0, v2 }, Lcom/baidubce/auth/BceV1Signer;->isDefaultHeaderToSign(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :L5
  :L4
    if-eqz p2, :L3
  .line 183
    invoke-virtual { v2 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v3
    invoke-interface { p2, v3 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :L3
    const-string v3, "Authorization"
  .line 184
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v3
    if-nez v3, :L3
  :L5
  .line 185
    invoke-interface { v1 }, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v1
    invoke-interface { v0, v2, v1 }, Ljava/util/SortedMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :L3
  :L6
    return-object v0
.end method

.method private isDefaultHeaderToSign(Ljava/lang/String;)Z
  .registers 3
  .line 193
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p1
  .line 194
    const-string/jumbo v0, "x-bce-"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :L1
    sget-object v0, Lcom/baidubce/auth/BceV1Signer;->defaultHeadersToSign:Ljava/util/Set;
    invoke-interface { v0, p1 }, Ljava/util/Set;->contains(Ljava/lang/Object;)Z
    move-result p1
    if-eqz p1, :L0
    goto :L1
  :L0
    const/4 p1, 0
    goto :L2
  :L1
    const/4 p1, 1
  :L2
    return p1
.end method

.method public sign(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/auth/BceCredentials;)V
  .registers 4
    const/4 v0, 0
  .line 59
    invoke-virtual { p0, p1, p2, v0 }, Lcom/baidubce/auth/BceV1Signer;->sign(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/auth/BceCredentials;Lcom/baidubce/auth/SignOptions;)V
    return-void
.end method

.method public sign(Lcom/baidubce/internal/InternalRequest;Lcom/baidubce/auth/BceCredentials;Lcom/baidubce/auth/SignOptions;)V
  .registers 10
  .line 71
    const-string v0, "request should not be null."
    invoke-static { p1, v0 }, Lcom/baidubce/util/CheckUtils;->isNotNull(Ljava/lang/Object;Ljava/lang/String;)V
    if-nez p2, :L0
    return-void
  :L0
    if-nez p3, :L2
  .line 78
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getSignOptions()Lcom/baidubce/auth/SignOptions;
    move-result-object p3
    if-eqz p3, :L1
  .line 79
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getSignOptions()Lcom/baidubce/auth/SignOptions;
    move-result-object p3
    goto :L2
  :L1
  .line 81
    sget-object p3, Lcom/baidubce/auth/SignOptions;->DEFAULT:Lcom/baidubce/auth/SignOptions;
  :L2
  .line 85
    invoke-interface { p2 }, Lcom/baidubce/auth/BceCredentials;->getAccessKeyId()Ljava/lang/String;
    move-result-object v0
  .line 86
    invoke-interface { p2 }, Lcom/baidubce/auth/BceCredentials;->getSecretKey()Ljava/lang/String;
    move-result-object v1
  .line 88
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getUri()Ljava/net/URI;
    move-result-object v2
    invoke-static { v2 }, Lcom/baidubce/util/HttpUtils;->generateHostHeader(Ljava/net/URI;)Ljava/lang/String;
    move-result-object v2
    const-string v3, "Host"
    invoke-virtual { p1, v3, v2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  .line 90
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHttpMethod()Lcom/baidubce/http/HttpMethodName;
    move-result-object v2
    invoke-virtual { v2 }, Lcom/baidubce/http/HttpMethodName;->name()Ljava/lang/String;
    move-result-object v2
  .line 91
    invoke-static { v2 }, Lokhttp3/internal/http/HttpMethod;->requiresRequestBody(Ljava/lang/String;)Z
    move-result v3
    const/4 v4, 1
    if-nez v3, :L4
  .line 92
    invoke-static { v2 }, Lokhttp3/internal/http/HttpMethod;->permitsRequestBody(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :L3
    goto :L4
  :L3
    const/4 v2, 0
    goto :L5
  :L4
    move v2, v4
  :L5
  .line 94
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHeaders()Ljava/util/Map;
    move-result-object v3
    const-string v5, "Content-Length"
    invoke-interface { v3, v5 }, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    if-nez v3, :L6
  .line 95
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getContent()Lcom/baidubce/internal/RestartableInputStream;
    move-result-object v3
    if-nez v3, :L6
    if-eqz v2, :L6
  .line 96
    const-string v2, "0"
    invoke-virtual { p1, v5, v2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L6
  .line 99
    instance-of v2, p2, Lcom/baidubce/auth/BceSessionCredentials;
    if-eqz v2, :L7
  .line 100
    check-cast p2, Lcom/baidubce/auth/BceSessionCredentials;
    invoke-interface { p2 }, Lcom/baidubce/auth/BceSessionCredentials;->getSessionToken()Ljava/lang/String;
    move-result-object p2
    const-string/jumbo v2, "x-bce-security-token"
    invoke-virtual { p1, v2, p2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
  :L7
  .line 103
    invoke-virtual { p3 }, Lcom/baidubce/auth/SignOptions;->getTimestamp()Ljava/util/Date;
    move-result-object p2
    if-nez p2, :L8
  .line 105
    new-instance p2, Ljava/util/Date;
    invoke-direct { p2 }, Ljava/util/Date;-><init>()V
  :L8
  .line 110
    invoke-static { p2 }, Lcom/baidubce/util/DateUtils;->alternateIso8601DateFormat(Ljava/util/Date;)Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p3 }, Lcom/baidubce/auth/SignOptions;->getExpirationInSeconds()I
    move-result v2
    invoke-static { v2 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v2
    const-string v3, "bce-auth-v1"
    filled-new-array { v3, v0, p2, v2 }, [Ljava/lang/Object;
    move-result-object p2
  .line 109
    const-string v0, "/"
    invoke-static { v0, p2 }, Lcom/baidubce/util/JoinerUtils;->on(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p2
  .line 112
    invoke-static { v1, p2 }, Lcom/baidubce/util/HashUtils;->sha256Hex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 114
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getUri()Ljava/net/URI;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/net/URI;->getPath()Ljava/lang/String;
    move-result-object v2
    invoke-direct { p0, v2 }, Lcom/baidubce/auth/BceV1Signer;->getCanonicalURIPath(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  .line 116
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getParameters()Ljava/util/Map;
    move-result-object v3
    invoke-static { v3, v4 }, Lcom/baidubce/util/HttpUtils;->getCanonicalQueryString(Ljava/util/Map;Z)Ljava/lang/String;
    move-result-object v3
  .line 119
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHeaders()Ljava/util/Map;
    move-result-object v4
    invoke-virtual { p3 }, Lcom/baidubce/auth/SignOptions;->getHeadersToSign()Ljava/util/Set;
    move-result-object v5
    invoke-direct { p0, v4, v5 }, Lcom/baidubce/auth/BceV1Signer;->getHeadersToSign(Ljava/util/Map;Ljava/util/Set;)Ljava/util/SortedMap;
    move-result-object v4
  .line 121
    invoke-direct { p0, v4 }, Lcom/baidubce/auth/BceV1Signer;->getCanonicalHeaders(Ljava/util/SortedMap;)Ljava/lang/String;
    move-result-object v5
  .line 123
    invoke-virtual { p3 }, Lcom/baidubce/auth/SignOptions;->getHeadersToSign()Ljava/util/Set;
    move-result-object p3
    if-eqz p3, :L9
  .line 124
    invoke-interface { v4 }, Ljava/util/SortedMap;->keySet()Ljava/util/Set;
    move-result-object p3
    filled-new-array { p3 }, [Ljava/lang/Object;
    move-result-object p3
    const-string v4, ";"
    invoke-static { v4, p3 }, Lcom/baidubce/util/JoinerUtils;->on(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p3
  .line 125
    invoke-virtual { p3 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object p3
    invoke-virtual { p3 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object p3
    goto :L10
  :L9
  .line 123
    const-string p3, ""
  :L10
  .line 128
    invoke-virtual { p1 }, Lcom/baidubce/internal/InternalRequest;->getHttpMethod()Lcom/baidubce/http/HttpMethodName;
    move-result-object v4
    filled-new-array { v4, v2, v3, v5 }, [Ljava/lang/Object;
    move-result-object v2
    const-string v3, "\n"
    invoke-static { v3, v2 }, Lcom/baidubce/util/JoinerUtils;->on(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v2
  .line 130
    invoke-static { v1, v2 }, Lcom/baidubce/util/HashUtils;->sha256Hex(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 131
    filled-new-array { p2, p3, v1 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-static { v0, p2 }, Lcom/baidubce/util/JoinerUtils;->on(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p2
  .line 133
    const-string p3, "[\\n]"
    invoke-virtual { v2, v3, p3 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p3
    const-string v0, "CanonicalRequest:{}\tAuthorization:{}"
    invoke-static { v0, p3, p2 }, Lcom/baidubce/util/BLog;->debug(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
  .line 135
    const-string p3, "Authorization"
    invoke-virtual { p1, p3, p2 }, Lcom/baidubce/internal/InternalRequest;->addHeader(Ljava/lang/String;Ljava/lang/String;)V
    return-void
.end method
