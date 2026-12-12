.class public final Lcom/ltwoo/estep/api/RetrofitManager;
.super Ljava/lang/Object;
.source "RetrofitManager.kt"

.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\n\u001a\u00020\u000bH\u0002J\u0008\u0010\u000c\u001a\u00020\u000bH\u0002J\u0008\u0010\r\u001a\u00020\u000bH\u0002J\u0008\u0010\u000e\u001a\u00020\u000fH\u0002J\u0008\u0010\u0010\u001a\u00020\u0011H\u0002J\u0008\u0010\u0012\u001a\u00020\u0013H\u0002R\u001b\u0010\u0004\u001a\u00020\u00058FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0008\u0010\t\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0014"
  }
  d2 = {
    "Lcom/ltwoo/estep/api/RetrofitManager;",
    "",
    "<init>",
    "()V",
    "service",
    "Lcom/ltwoo/estep/api/ApiService;",
    "getService",
    "()Lcom/ltwoo/estep/api/ApiService;",
    "service$delegate",
    "Lkotlin/Lazy;",
    "addQueryParameterInterceptor",
    "Lokhttp3/Interceptor;",
    "addHeaderInterceptor",
    "addCacheInterceptor",
    "getRetrofit",
    "Lretrofit2/Retrofit;",
    "getOkHttpClient",
    "Lokhttp3/OkHttpClient;",
    "getUserAgent",
    "",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;

.field private final static service$delegate:Lkotlin/Lazy;

.method public static synthetic $r8$lambda$4fXov9Krjyd8CWaOQeRAl8dR5Lc(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/api/RetrofitManager;->addHeaderInterceptor$lambda$0(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$AbuPPA3bIgAbNDp0HX4LlPVxpJo(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/api/RetrofitManager;->addCacheInterceptor$lambda$0(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$QfEnqmSySY0bJhUMWwMz98NGjm0(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
  .registers 1
    invoke-static { p0 }, Lcom/ltwoo/estep/api/RetrofitManager;->addQueryParameterInterceptor$lambda$0(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
    move-result-object p0
    return-object p0
.end method

.method public static synthetic $r8$lambda$YLnsPRddespmvJ5X9Z5Z\u002dwe5rDA()Lcom/ltwoo/estep/api/ApiService;
  .registers 1
    invoke-static { }, Lcom/ltwoo/estep/api/RetrofitManager;->service_delegate$lambda$0()Lcom/ltwoo/estep/api/ApiService;
    move-result-object v0
    return-object v0
.end method

.method static constructor <clinit>()V
  .registers 2
    new-instance v0, Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-direct { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
  .line 32
    sget-object v0, Lkotlin/LazyThreadSafetyMode;->SYNCHRONIZED:Lkotlin/LazyThreadSafetyMode;
    new-instance v1, Lcom/ltwoo/estep/api/RetrofitManager$$ExternalSyntheticLambda1;
    invoke-direct { v1 }, Lcom/ltwoo/estep/api/RetrofitManager$$ExternalSyntheticLambda1;-><init>()V
    invoke-static { v0, v1 }, Lkotlin/LazyKt;->lazy(Lkotlin/LazyThreadSafetyMode;Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->service$delegate:Lkotlin/Lazy;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 30
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private final addCacheInterceptor()Lokhttp3/Interceptor;
  .registers 2
  .line 99
    new-instance v0, Lcom/ltwoo/estep/api/RetrofitManager$$ExternalSyntheticLambda3;
    invoke-direct { v0 }, Lcom/ltwoo/estep/api/RetrofitManager$$ExternalSyntheticLambda3;-><init>()V
    return-object v0
.end method

.method private final static addCacheInterceptor$lambda$0(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
  .registers 4
    const-string v0, "chain"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 100
    invoke-interface { p0 }, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;
    move-result-object v0
  .line 101
    invoke-static { }, Lcom/blankj/utilcode/util/NetworkUtils;->isConnected()Z
    move-result v1
    if-nez v1, :L0
  .line 102
    invoke-virtual { v0 }, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;
    move-result-object v0
  .line 103
    sget-object v1, Lokhttp3/CacheControl;->FORCE_CACHE:Lokhttp3/CacheControl;
    invoke-virtual { v0, v1 }, Lokhttp3/Request$Builder;->cacheControl(Lokhttp3/CacheControl;)Lokhttp3/Request$Builder;
    move-result-object v0
  .line 104
    invoke-virtual { v0 }, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;
    move-result-object v0
  :L0
  .line 106
    invoke-interface { p0, v0 }, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;
    move-result-object p0
  .line 107
    invoke-static { }, Lcom/blankj/utilcode/util/NetworkUtils;->isConnected()Z
    move-result v0
    const-string v1, "Cache-Control"
    if-eqz v0, :L1
  .line 110
    invoke-virtual { p0 }, Lokhttp3/Response;->newBuilder()Lokhttp3/Response$Builder;
    move-result-object v0
  .line 111
    const-string v2, "public, max-age=0"
    invoke-virtual { v0, v1, v2 }, Lokhttp3/Response$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response$Builder;
    move-result-object v0
  .line 112
    const-string v1, "Retrofit"
    invoke-virtual { v0, v1 }, Lokhttp3/Response$Builder;->removeHeader(Ljava/lang/String;)Lokhttp3/Response$Builder;
    move-result-object v0
  .line 113
    invoke-virtual { v0 }, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;
    return-object p0
  :L1
  .line 117
    invoke-virtual { p0 }, Lokhttp3/Response;->newBuilder()Lokhttp3/Response$Builder;
    move-result-object v0
  .line 118
    const-string v2, "public, only-if-cached, max-stale=2419200"
    invoke-virtual { v0, v1, v2 }, Lokhttp3/Response$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Response$Builder;
    move-result-object v0
  .line 119
    const-string v1, "nyn"
    invoke-virtual { v0, v1 }, Lokhttp3/Response$Builder;->removeHeader(Ljava/lang/String;)Lokhttp3/Response$Builder;
    move-result-object v0
  .line 120
    invoke-virtual { v0 }, Lokhttp3/Response$Builder;->build()Lokhttp3/Response;
    return-object p0
.end method

.method private final addHeaderInterceptor()Lokhttp3/Interceptor;
  .registers 2
  .line 55
    new-instance v0, Lcom/ltwoo/estep/api/RetrofitManager$$ExternalSyntheticLambda0;
    invoke-direct { v0 }, Lcom/ltwoo/estep/api/RetrofitManager$$ExternalSyntheticLambda0;-><init>()V
    return-object v0
.end method

.method private final static addHeaderInterceptor$lambda$0(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
  .registers 8
    const-string v0, "chain"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 56
    invoke-interface { p0 }, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;
    move-result-object v0
  .line 57
    sget-object v1, Lcom/ltwoo/estep/AppConfig;->INSTANCE:Lcom/ltwoo/estep/AppConfig;
    invoke-virtual { v1 }, Lcom/ltwoo/estep/AppConfig;->getSysTime()J
    move-result-wide v1
    const v3, 60000
    int-to-long v3, v3
    add-long/2addr v1, v3
  .line 59
    invoke-static { v1, v2 }, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v1
    invoke-static { v1 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->getSecondTimestamp(Ljava/lang/Long;)I
    move-result v1
  .line 60
    const-string v2, "language"
    invoke-static { v2 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v3
  .line 61
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getSystemLanguage()Ljava/util/Locale;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v4
    const-string v5, "SP_LANGUAGE"
    invoke-virtual { v3, v5, v4 }, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
  .line 62
    invoke-static { v2 }, Lcom/tencent/mmkv/MMKV;->mmkvWithID(Ljava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v2
  .line 63
    invoke-static { }, Lcom/hjq/language/MultiLanguages;->getSystemLanguage()Ljava/util/Locale;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object v4
    const-string v5, "SP_COUNTRY"
    invoke-virtual { v2, v5, v4 }, Lcom/tencent/mmkv/MMKV;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  .line 64
    const-string v4, "EN"
    if-eqz v3, :L6
    invoke-virtual { v3 }, Ljava/lang/String;->hashCode()I
    move-result v5
    const/16 v6, 3246
    if-eq v5, v6, :L4
    const/16 v6, 3428
    if-eq v5, v6, :L2
    const/16 v6, 3886
    if-eq v5, v6, :L0
    goto :L6
  :L0
    const-string/jumbo v5, "zh"
    invoke-virtual { v3, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-nez v3, :L1
    goto :L6
  :L1
  .line 66
    const-string v3, "CN"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L6
    move-object v4, v3
    goto :L6
  :L2
  .line 64
    const-string v2, "ko"
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L3
    goto :L6
  :L3
  .line 76
    const-string v4, "KR"
    goto :L6
  :L4
  .line 64
    const-string v2, "es"
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v2
    if-nez v2, :L5
    goto :L6
  :L5
  .line 73
    const-string v4, "ES"
  :L6
  .line 82
    invoke-virtual { v0 }, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;
    move-result-object v2
  .line 84
    const-string v3, "appVersion"
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getApp_version()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v2, v3, v5 }, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;
    move-result-object v2
  .line 85
    sget-object v3, Lcom/ltwoo/estep/AppConfig;->INSTANCE:Lcom/ltwoo/estep/AppConfig;
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v3, v5 }, Lcom/ltwoo/estep/AppConfig;->createSign(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    const-string v5, "sign"
    invoke-virtual { v2, v5, v3 }, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;
    move-result-object v2
  .line 86
    const-string/jumbo v3, "timeStamp"
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v3, v1 }, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;
    move-result-object v1
  .line 87
    const-string v2, "lang"
    invoke-virtual { v1, v2, v4 }, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;
    move-result-object v1
  .line 88
    sget-object v2, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-direct { v2 }, Lcom/ltwoo/estep/api/RetrofitManager;->getUserAgent()Ljava/lang/String;
    move-result-object v2
    const-string v3, "User-Agent"
    invoke-virtual { v1, v3, v2 }, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;
    move-result-object v1
  .line 89
    invoke-virtual { v0 }, Lokhttp3/Request;->method()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v0 }, Lokhttp3/Request;->body()Lokhttp3/RequestBody;
    move-result-object v0
    invoke-virtual { v1, v2, v0 }, Lokhttp3/Request$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;
    move-result-object v0
  .line 90
    invoke-virtual { v0 }, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;
    move-result-object v0
  .line 91
    invoke-interface { p0, v0 }, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;
    move-result-object p0
    return-object p0
.end method

.method private final addQueryParameterInterceptor()Lokhttp3/Interceptor;
  .registers 2
  .line 40
    new-instance v0, Lcom/ltwoo/estep/api/RetrofitManager$$ExternalSyntheticLambda2;
    invoke-direct { v0 }, Lcom/ltwoo/estep/api/RetrofitManager$$ExternalSyntheticLambda2;-><init>()V
    return-object v0
.end method

.method private final static addQueryParameterInterceptor$lambda$0(Lokhttp3/Interceptor$Chain;)Lokhttp3/Response;
  .registers 3
    const-string v0, "chain"
    invoke-static { p0, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 41
    invoke-interface { p0 }, Lokhttp3/Interceptor$Chain;->request()Lokhttp3/Request;
    move-result-object v0
  .line 43
    invoke-virtual { v0 }, Lokhttp3/Request;->url()Lokhttp3/HttpUrl;
    move-result-object v1
    invoke-virtual { v1 }, Lokhttp3/HttpUrl;->newBuilder()Lokhttp3/HttpUrl$Builder;
    move-result-object v1
  .line 44
    invoke-virtual { v0 }, Lokhttp3/Request;->newBuilder()Lokhttp3/Request$Builder;
    move-result-object v0
  .line 45
    invoke-virtual { v1 }, Lokhttp3/HttpUrl$Builder;->build()Lokhttp3/HttpUrl;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lokhttp3/Request$Builder;->url(Lokhttp3/HttpUrl;)Lokhttp3/Request$Builder;
    move-result-object v0
    invoke-virtual { v0 }, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;
    move-result-object v0
  .line 46
    invoke-interface { p0, v0 }, Lokhttp3/Interceptor$Chain;->proceed(Lokhttp3/Request;)Lokhttp3/Response;
    move-result-object p0
    return-object p0
.end method

.method private final getOkHttpClient()Lokhttp3/OkHttpClient;
  .registers 7
  .line 139
    new-instance v0, Lokhttp3/logging/HttpLoggingInterceptor;
    const/4 v1, 0
    const/4 v2, 1
    invoke-direct { v0, v1, v2, v1 }, Lokhttp3/logging/HttpLoggingInterceptor;-><init>(Lokhttp3/logging/HttpLoggingInterceptor$Logger;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
  .line 141
    sget-object v1, Lokhttp3/logging/HttpLoggingInterceptor$Level;->BODY:Lokhttp3/logging/HttpLoggingInterceptor$Level;
    invoke-virtual { v0, v1 }, Lokhttp3/logging/HttpLoggingInterceptor;->level(Lokhttp3/logging/HttpLoggingInterceptor$Level;)V
  .line 144
    new-instance v1, Ljava/io/File;
    sget-object v2, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v2 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/content/Context;->getCacheDir()Ljava/io/File;
    move-result-object v2
    const-string v3, "cache"
    invoke-direct { v1, v2, v3 }, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
  .line 145
    new-instance v2, Lokhttp3/Cache;
    const-wide/32 v3, 52428800
    invoke-direct { v2, v1, v3, v4 }, Lokhttp3/Cache;-><init>(Ljava/io/File;J)V
  .line 147
    new-instance v1, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;
    new-instance v3, Lcom/franmontiel/persistentcookiejar/cache/SetCookieCache;
    invoke-direct { v3 }, Lcom/franmontiel/persistentcookiejar/cache/SetCookieCache;-><init>()V
    check-cast v3, Lcom/franmontiel/persistentcookiejar/cache/CookieCache;
    new-instance v4, Lcom/franmontiel/persistentcookiejar/persistence/SharedPrefsCookiePersistor;
    sget-object v5, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v5 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getContext()Landroid/content/Context;
    move-result-object v5
    invoke-direct { v4, v5 }, Lcom/franmontiel/persistentcookiejar/persistence/SharedPrefsCookiePersistor;-><init>(Landroid/content/Context;)V
    check-cast v4, Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;
    invoke-direct { v1, v3, v4 }, Lcom/franmontiel/persistentcookiejar/PersistentCookieJar;-><init>(Lcom/franmontiel/persistentcookiejar/cache/CookieCache;Lcom/franmontiel/persistentcookiejar/persistence/CookiePersistor;)V
    check-cast v1, Lcom/franmontiel/persistentcookiejar/ClearableCookieJar;
  .line 148
    new-instance v3, Lokhttp3/OkHttpClient$Builder;
    invoke-direct { v3 }, Lokhttp3/OkHttpClient$Builder;-><init>()V
  .line 149
    check-cast v1, Lokhttp3/CookieJar;
    invoke-virtual { v3, v1 }, Lokhttp3/OkHttpClient$Builder;->cookieJar(Lokhttp3/CookieJar;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v1
  .line 151
    invoke-direct { p0 }, Lcom/ltwoo/estep/api/RetrofitManager;->addHeaderInterceptor()Lokhttp3/Interceptor;
    move-result-object v3
    invoke-virtual { v1, v3 }, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v1
  .line 152
    check-cast v0, Lokhttp3/Interceptor;
    invoke-virtual { v1, v0 }, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v0
  .line 153
    new-instance v1, Lcom/ltwoo/estep/api/LogInterceptor;
    invoke-direct { v1 }, Lcom/ltwoo/estep/api/LogInterceptor;-><init>()V
    check-cast v1, Lokhttp3/Interceptor;
    invoke-virtual { v0, v1 }, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v0
  .line 154
    new-instance v1, Lcom/ltwoo/estep/api/ErrorHandlerInterceptor;
    invoke-direct { v1 }, Lcom/ltwoo/estep/api/ErrorHandlerInterceptor;-><init>()V
    check-cast v1, Lokhttp3/Interceptor;
    invoke-virtual { v0, v1 }, Lokhttp3/OkHttpClient$Builder;->addInterceptor(Lokhttp3/Interceptor;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v0
  .line 155
    invoke-virtual { v0, v2 }, Lokhttp3/OkHttpClient$Builder;->cache(Lokhttp3/Cache;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v0
  .line 156
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    const-wide/16 v2, 30
    invoke-virtual { v0, v2, v3, v1 }, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v0
  .line 157
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual { v0, v2, v3, v1 }, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v0
  .line 158
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;
    invoke-virtual { v0, v2, v3, v1 }, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;
    move-result-object v0
  .line 159
    invoke-virtual { v0 }, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;
    move-result-object v0
    return-object v0
.end method

.method private final getRetrofit()Lretrofit2/Retrofit;
  .registers 3
  .line 128
    new-instance v0, Lretrofit2/Retrofit$Builder;
    invoke-direct { v0 }, Lretrofit2/Retrofit$Builder;-><init>()V
  .line 129
    invoke-static { }, Lcom/ltwoo/estep/AppConfig;->getBASE_URL()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lretrofit2/Retrofit$Builder;->baseUrl(Ljava/lang/String;)Lretrofit2/Retrofit$Builder;
    move-result-object v0
  .line 130
    invoke-direct { p0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getOkHttpClient()Lokhttp3/OkHttpClient;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lretrofit2/Retrofit$Builder;->client(Lokhttp3/OkHttpClient;)Lretrofit2/Retrofit$Builder;
    move-result-object v0
  .line 131
    invoke-static { }, Lretrofit2/adapter/rxjava3/RxJava3CallAdapterFactory;->create()Lretrofit2/adapter/rxjava3/RxJava3CallAdapterFactory;
    move-result-object v1
    check-cast v1, Lretrofit2/CallAdapter$Factory;
    invoke-virtual { v0, v1 }, Lretrofit2/Retrofit$Builder;->addCallAdapterFactory(Lretrofit2/CallAdapter$Factory;)Lretrofit2/Retrofit$Builder;
    move-result-object v0
  .line 132
    invoke-static { }, Lretrofit2/converter/gson/GsonConverterFactory;->create()Lretrofit2/converter/gson/GsonConverterFactory;
    move-result-object v1
    check-cast v1, Lretrofit2/Converter$Factory;
    invoke-virtual { v0, v1 }, Lretrofit2/Retrofit$Builder;->addConverterFactory(Lretrofit2/Converter$Factory;)Lretrofit2/Retrofit$Builder;
    move-result-object v0
  .line 133
    invoke-virtual { v0 }, Lretrofit2/Retrofit$Builder;->build()Lretrofit2/Retrofit;
    move-result-object v0
    const-string v1, "build(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object v0
.end method

.method private final getUserAgent()Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 7
  :L0
  .line 166
    sget-object v0, Lcom/ltwoo/estep/app/MyApplication;->Companion:Lcom/ltwoo/estep/app/MyApplication$Companion;
    invoke-virtual { v0 }, Lcom/ltwoo/estep/app/MyApplication$Companion;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-static { v0 }, Landroid/webkit/WebSettings;->getDefaultUserAgent(Landroid/content/Context;)Ljava/lang/String;
    move-result-object v0
  .line 165
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  :L1
    goto :L3
  :L2
  .line 168
    const-string v0, "http.agent"
    invoke-static { v0 }, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  .line 167
    invoke-static { v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
  :L3
  .line 170
    new-instance v1, Ljava/lang/StringBuffer;
    invoke-direct { v1 }, Ljava/lang/StringBuffer;-><init>()V
  .line 172
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v2
    const/4 v3, 0
  :L4
    if-ge v3, v2, :L8
  .line 174
    invoke-virtual { v0, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v4
    const/16 v5, 31
  .line 175
    invoke-static { v4, v5 }, Lkotlin/jvm/internal/Intrinsics;->compare(II)I
    move-result v5
    if-lez v5, :L6
    const/16 v5, 127
    invoke-static { v4, v5 }, Lkotlin/jvm/internal/Intrinsics;->compare(II)I
    move-result v5
    if-ltz v5, :L5
    goto :L6
  :L5
  .line 178
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;
    goto :L7
  :L6
  .line 176
    sget-object v5, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;
    invoke-static { v4 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    filled-new-array { v4 }, [Ljava/lang/Object;
    move-result-object v4
    const/4 v5, 1
    invoke-static { v4, v5 }, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;
    move-result-object v4
    const-string v5, "\\u%04x"
    invoke-static { v5, v4 }, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v4
    const-string v5, "format(...)"
    invoke-static { v4, v5 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
  :L7
    add-int/lit8 v3, v3, 1
    goto :L4
  :L8
  .line 182
    invoke-virtual { v1 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    const-string/jumbo v1, "toString(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    return-object v0
.end method

.method private final static service_delegate$lambda$0()Lcom/ltwoo/estep/api/ApiService;
  .registers 2
  .line 33
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->INSTANCE:Lcom/ltwoo/estep/api/RetrofitManager;
    invoke-direct { v0 }, Lcom/ltwoo/estep/api/RetrofitManager;->getRetrofit()Lretrofit2/Retrofit;
    move-result-object v0
    const-class v1, Lcom/ltwoo/estep/api/ApiService;
    invoke-virtual { v0, v1 }, Lretrofit2/Retrofit;->create(Ljava/lang/Class;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/ltwoo/estep/api/ApiService;
    return-object v0
.end method

.method public final getService()Lcom/ltwoo/estep/api/ApiService;
  .registers 3
  .line 32
    sget-object v0, Lcom/ltwoo/estep/api/RetrofitManager;->service$delegate:Lkotlin/Lazy;
    invoke-interface { v0 }, Lkotlin/Lazy;->getValue()Ljava/lang/Object;
    move-result-object v0
    const-string v1, "getValue(...)"
    invoke-static { v0, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    check-cast v0, Lcom/ltwoo/estep/api/ApiService;
    return-object v0
.end method
