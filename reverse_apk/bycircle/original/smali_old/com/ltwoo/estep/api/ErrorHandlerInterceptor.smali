.class public Lcom/ltwoo/estep/api/ErrorHandlerInterceptor;
.super Ljava/lang/Object;
.implements Lokhttp3/Interceptor;
.source "ErrorHandlerInterceptor.java"

.field private final static UTF8:Ljava/nio/charset/Charset;

.method static constructor <clinit>()V
  .registers 1
  .line 36
    const-string v0, "UTF-8"
    invoke-static { v0 }, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/api/ErrorHandlerInterceptor;->UTF8:Ljava/nio/charset/Charset;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 35
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private bodyEncoded(Lokhttp3/Headers;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "headers"
    }
  .end annotation
  .registers 3
  .line 123
    const-string v0, "Content-Encoding"
    invoke-virtual { p1, v0 }, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    if-eqz p1, :L0
  .line 124
    const-string v0, "identity"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result p1
    if-nez p1, :L0
    const/4 p1, 1
    goto :L1
  :L0
    const/4 p1, 0
  :L1
    return p1
.end method

.method static isPlaintext(Lokio/Buffer;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "buffer"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/EOFException;
    }
  .end annotation
  .catch Ljava/io/EOFException; { :L0 .. :L5 } :L8
  .registers 9
    const/4 v0, 0
  :L0
  .line 104
    new-instance v7, Lokio/Buffer;
    invoke-direct { v7 }, Lokio/Buffer;-><init>()V
  .line 105
    invoke-virtual { p0 }, Lokio/Buffer;->size()J
    move-result-wide v1
    const-wide/16 v3, 64
    cmp-long v1, v1, v3
    if-gez v1, :L1
    invoke-virtual { p0 }, Lokio/Buffer;->size()J
    move-result-wide v1
    move-wide v5, v1
    goto :L2
  :L1
    move-wide v5, v3
  :L2
    const-wide/16 v3, 0
    move-object v1, p0
    move-object v2, v7
  .line 106
    invoke-virtual/range { v1 .. v6 }, Lokio/Buffer;->copyTo(Lokio/Buffer;JJ)Lokio/Buffer;
    move p0, v0
  :L3
    const/16 v1, 16
    if-ge p0, v1, :L7
  .line 108
    invoke-virtual { v7 }, Lokio/Buffer;->exhausted()Z
    move-result v1
    if-eqz v1, :L4
    goto :L7
  :L4
  .line 111
    invoke-virtual { v7 }, Lokio/Buffer;->readUtf8CodePoint()I
    move-result v1
  .line 112
    invoke-static { v1 }, Ljava/lang/Character;->isISOControl(I)Z
    move-result v2
    if-eqz v2, :L6
    invoke-static { v1 }, Ljava/lang/Character;->isWhitespace(I)Z
    move-result v1
  :L5
    if-nez v1, :L6
    return v0
  :L6
    add-int/lit8 p0, p0, 1
    goto :L3
  :L7
    const/4 p0, 1
    return p0
  :L8
    return v0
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
  .catch Ljava/nio/charset/UnsupportedCharsetException; { :L0 .. :L1 } :L2
  .catch Lorg/json/JSONException; { :L5 .. :L9 } :L10
  .registers 9
  .line 40
    invoke-interface { p1 }, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;
    move-result-object v0
  .line 41
    invoke-interface { p1, v0 }, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;
    move-result-object p1
  .line 43
    invoke-virtual { p1 }, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;
    move-result-object v0
  .line 44
    invoke-virtual { v0 }, Lokhttp3/ResponseBody;->contentLength()J
    move-result-wide v1
  .line 47
    invoke-virtual { v0 }, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;
    move-result-object v3
    const-wide v4, 9223372036854775807L
  .line 48
    invoke-interface { v3, v4, v5 }, Lokio/BufferedSource;->request(J)Z
  .line 49
    invoke-interface { v3 }, Lokio/BufferedSource;->buffer()Lokio/Buffer;
    move-result-object v3
  .line 51
    sget-object v4, Lcom/ltwoo/estep/api/ErrorHandlerInterceptor;->UTF8:Ljava/nio/charset/Charset;
  .line 52
    invoke-virtual { v0 }, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;
    move-result-object v0
    if-eqz v0, :L3
  :L0
  .line 55
    invoke-virtual { v0, v4 }, Lokhttp3/MediaType;->charset(Ljava/nio/charset/Charset;)Ljava/nio/charset/Charset;
    move-result-object v4
  :L1
    goto :L3
  :L2
    return-object p1
  :L3
  .line 62
    invoke-static { v3 }, Lcom/ltwoo/estep/api/ErrorHandlerInterceptor;->isPlaintext(Lokio/Buffer;)Z
    move-result v0
    if-nez v0, :L4
    return-object p1
  :L4
    const-wide/16 v5, 0
    cmp-long v0, v1, v5
    if-eqz v0, :L11
  .line 67
    invoke-virtual { v3 }, Lokio/Buffer;->clone()Lokio/Buffer;
    move-result-object v0
    invoke-virtual { v0, v4 }, Lokio/Buffer;->readString(Ljava/nio/charset/Charset;)Ljava/lang/String;
    move-result-object v0
  .line 69
    const-string v1, "charset"
    invoke-static { v1, v0 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  :L5
  .line 73
    new-instance v1, Lorg/json/JSONObject;
    invoke-direct { v1, v0 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  .line 74
    const-string v0, "code"
    invoke-virtual { v1, v0 }, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I
    move-result v0
    const/16 v2, 301
    if-eq v0, v2, :L8
    const/16 v2, 306
    if-eq v0, v2, :L7
    const/16 v2, 307
    if-eq v0, v2, :L6
    goto :L11
  :L6
  .line 86
    const-string v0, "msg"
    invoke-virtual { v1, v0 }, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/blankj/utilcode/util/ToastUtils;->showShort(Ljava/lang/CharSequence;)V
  .line 87
    invoke-static { }, Lcom/tencent/mmkv/MMKV;->defaultMMKV()Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/tencent/mmkv/MMKV;->clearAll()V
  .line 88
    invoke-static { }, Lcom/blankj/utilcode/util/ActivityUtils;->finishAllActivities()V
  .line 89
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getContext()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Landroid/content/Intent;
    sget-object v2, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getContext()Landroid/content/Context;
    move-result-object v2
    const-class v3, Lcom/ltwoo/estep/module/login/PhoneLoginActivity;
    invoke-direct { v1, v2, v3 }, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V
    const/high16 v2, 4096
  .line 90
    invoke-virtual { v1, v2 }, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;
    move-result-object v1
  .line 89
    invoke-virtual { v0, v1 }, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    goto :L11
  :L7
  .line 82
    invoke-static { }, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;
    move-result-object v0
    new-instance v1, Lcom/ltwoo/estep/module/main/AppUpdateEvent;
    invoke-direct { v1 }, Lcom/ltwoo/estep/module/main/AppUpdateEvent;-><init>()V
    invoke-virtual { v0, v1 }, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V
    goto :L11
  :L8
  .line 78
    invoke-static { }, Lcom/ltwoo/estep/app/MyApplication;->getDefault()Lcom/ltwoo/estep/app/MyApplication;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication;->getSysTime()V
  :L9
    goto :L11
  :L10
    move-exception v0
  .line 94
    invoke-virtual { v0 }, Lorg/json/JSONException;->printStackTrace()V
  :L11
    return-object p1
.end method
