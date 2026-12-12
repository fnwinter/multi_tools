.class public Lcom/ltwoo/estep/api/LogInterceptor;
.super Ljava/lang/Object;
.implements Lokhttp3/Interceptor;
.source "LogInterceptor.java"

.field public static TAG:Ljava/lang/String; = "LogInterceptor"

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static bodyToString(Lokhttp3/RequestBody;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "request"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L2 } :L3
  .registers 2
  :L0
  .line 95
    new-instance v0, Lokio/Buffer;
    invoke-direct { v0 }, Lokio/Buffer;-><init>()V
    if-eqz p0, :L1
  .line 97
    invoke-virtual { p0, v0 }, Lokhttp3/RequestBody;->writeTo(Lokio/BufferedSink;)V
  .line 100
    invoke-virtual { v0 }, Lokio/Buffer;->readUtf8()Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
  .line 99
    const-string p0, ""
  :L2
    return-object p0
  :L3
  .line 102
    const-string p0, "did not work"
    return-object p0
.end method

.method public intercept(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "chain"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 10
  .line 28
    invoke-interface { p1 }, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;
    move-result-object v0
  .line 30
    invoke-virtual { v0 }, Lokhttp3/Request;->method()Ljava/lang/String;
    move-result-object v1
  .line 32
    const-string v2, "POST"
    invoke-virtual { v2, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    const-string v2, "1"
    const-string v3, "channel"
    const-string/jumbo v4, "token"
    if-eqz v1, :L7
  .line 33
    invoke-virtual { v0 }, Lokhttp3/Request;->body()Lokhttp3/RequestBody;
    move-result-object v1
  .line 34
    instance-of v5, v1, Lokhttp3/FormBody;
    const-string v6, ""
    if-eqz v5, :L3
  .line 35
    new-instance v1, Lokhttp3/FormBody$Builder;
    invoke-direct { v1 }, Lokhttp3/FormBody$Builder;-><init>()V
  .line 36
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v5
  .line 37
    invoke-virtual { v5, v4 }, Lcom/tencent/mmkv/MMKV;->containsKey(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :L0
  .line 38
    invoke-virtual { v5, v4 }, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    invoke-virtual { v1, v4, v7 }, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;
  :L0
  .line 40
    invoke-virtual { v1, v3, v2 }, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;
  .line 41
    const-string v2, "login_code"
    invoke-virtual { v5, v2 }, Lcom/tencent/mmkv/MMKV;->containsKey(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L1
  .line 42
    const-string v3, "loginCode"
    invoke-virtual { v5, v2 }, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v3, v2 }, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;
  :L1
  .line 46
    invoke-virtual { v0 }, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;
    move-result-object v2
  .line 47
    invoke-virtual { v1 }, Lokhttp3/FormBody$Builder;->build()Lokhttp3/FormBody;
    move-result-object v1
  .line 48
    invoke-virtual { v0 }, Lokhttp3/Request;->body()Lokhttp3/RequestBody;
    move-result-object v0
    invoke-static { v0 }, Lcom/ltwoo/estep/api/LogInterceptor;->bodyToString(Lokhttp3/RequestBody;)Ljava/lang/String;
    move-result-object v0
  .line 49
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-lez v0, :L2
    const-string v6, "&"
  :L2
    invoke-virtual { v3, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-static { v1 }, Lcom/ltwoo/estep/api/LogInterceptor;->bodyToString(Lokhttp3/RequestBody;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 50
    const-string v1, "application/x-www-form-urlencoded;charset=UTF-8"
    invoke-static { v1 }, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;
    move-result-object v1
    invoke-static { v1, v0 }, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;
    move-result-object v0
    invoke-virtual { v2, v0 }, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;
    goto/16 :L9
  :L3
  .line 51
    instance-of v2, v1, Lokhttp3/MultipartBody;
    if-eqz v2, :L6
  .line 52
    check-cast v1, Lokhttp3/MultipartBody;
  .line 53
    invoke-virtual { v1 }, Lokhttp3/MultipartBody;->parts()Ljava/util/List;
    move-result-object v1
  .line 54
    new-instance v2, Lokhttp3/MultipartBody$Builder;
    invoke-direct { v2 }, Lokhttp3/MultipartBody$Builder;-><init>()V
  .line 55
    sget-object v3, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;
    invoke-virtual { v2, v3 }, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;
  .line 56
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L4
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L5
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lokhttp3/MultipartBody$Part;
  .line 57
    invoke-virtual { v2, v3 }, Lokhttp3/MultipartBody$Builder;->addPart(Lokhttp3/MultipartBody$Part;)Lokhttp3/MultipartBody$Builder;
  .line 58
    new-instance v4, Ljava/lang/StringBuilder;
    invoke-direct { v4 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v4, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v4
    invoke-virtual { v3 }, Lokhttp3/MultipartBody$Part;->body()Lokhttp3/RequestBody;
    move-result-object v3
    invoke-static { v3 }, Lcom/ltwoo/estep/api/LogInterceptor;->bodyToString(Lokhttp3/RequestBody;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v4, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    const-string v4, "\n"
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    goto :L4
  :L5
  .line 60
    invoke-virtual { v0 }, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;
    move-result-object v0
  .line 61
    invoke-virtual { v2 }, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;
    move-object v2, v0
    goto :L9
  :L6
  .line 63
    invoke-virtual { v0 }, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;
    move-result-object v2
    goto :L9
  :L7
  .line 68
    invoke-virtual { v0 }, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;
    move-result-object v1
  .line 69
    invoke-virtual { v1 }, Lokhttp3/HttpUrl;->newBuilder()Lokhttp3/HttpUrl$Builder;
    move-result-object v1
  .line 70
    invoke-virtual { v0 }, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;
    move-result-object v5
    invoke-virtual { v5 }, Lokhttp3/HttpUrl;->scheme()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v5 }, Lokhttp3/HttpUrl$Builder;->scheme(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    move-result-object v1
  .line 71
    invoke-virtual { v0 }, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;
    move-result-object v5
    invoke-virtual { v5 }, Lokhttp3/HttpUrl;->host()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v5 }, Lokhttp3/HttpUrl$Builder;->host(Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
    move-result-object v1
  .line 72
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v5
  .line 73
    invoke-virtual { v5, v4 }, Lcom/tencent/mmkv/MMKV;->containsKey(Ljava/lang/String;)Z
    move-result v6
    if-eqz v6, :L8
  .line 74
    invoke-virtual { v5, v4 }, Lcom/tencent/mmkv/MMKV;->decodeString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v1, v4, v5 }, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
  .line 75
    invoke-virtual { v1, v3, v2 }, Lokhttp3/HttpUrl$Builder;->addQueryParameter(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/HttpUrl$Builder;
  :L8
  .line 77
    invoke-virtual { v0 }, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;
    move-result-object v2
  .line 78
    invoke-virtual { v0 }, Lokhttp3/Request;->method()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0 }, Lokhttp3/Request;->body()Lokhttp3/RequestBody;
    move-result-object v0
    invoke-virtual { v2, v3, v0 }, Lokhttp3/Request$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;
    move-result-object v0
  .line 79
    invoke-virtual { v1 }, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lokhttp3/Request$Builder;->url(Lokhttp3/HttpUrl;)Lokhttp3/Request$Builder;
    move-result-object v2
  :L9
  .line 82
    invoke-virtual { v2 }, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;
    move-result-object v0
  .line 84
    invoke-interface { p1, v0 }, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;
    move-result-object p1
  .line 85
    invoke-virtual { p1 }, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;
    move-result-object v0
    invoke-virtual { v0 }, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;
    move-result-object v0
  .line 86
    invoke-virtual { p1 }, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;
    move-result-object v1
    invoke-virtual { v1 }, Lokhttp3/ResponseBody;->string()Ljava/lang/String;
    move-result-object v1
  .line 87
    invoke-virtual { p1 }, Lokhttp3/Response;->newBuilder()Lokhttp3/Response$Builder;
    move-result-object p1
  .line 88
    invoke-static { v0, v1 }, Lokhttp3/ResponseBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/ResponseBody;
    move-result-object v0
    invoke-virtual { p1, v0 }, Lokhttp3/Response$Builder;->body(Lokhttp3/ResponseBody;)Lokhttp3/Response$Builder;
    move-result-object p1
  .line 89
    invoke-virtual { p1 }, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;
    move-result-object p1
    return-object p1
.end method
