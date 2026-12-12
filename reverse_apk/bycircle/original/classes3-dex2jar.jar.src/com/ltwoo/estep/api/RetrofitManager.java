package com.ltwoo.estep.api;

import android.webkit.WebSettings;
import com.blankj.utilcode.util.NetworkUtils;
import com.franmontiel.persistentcookiejar.ClearableCookieJar;
import com.franmontiel.persistentcookiejar.PersistentCookieJar;
import com.franmontiel.persistentcookiejar.cache.CookieCache;
import com.franmontiel.persistentcookiejar.cache.SetCookieCache;
import com.franmontiel.persistentcookiejar.persistence.CookiePersistor;
import com.franmontiel.persistentcookiejar.persistence.SharedPrefsCookiePersistor;
import com.hjq.language.MultiLanguages;
import com.ltwoo.estep.AppConfig;
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.utils.ExtensionsKt;
import com.tencent.mmkv.MMKV;
import java.io.File;
import java.util.Arrays;
import java.util.concurrent.TimeUnit;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.LazyThreadSafetyMode;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.StringCompanionObject;
import okhttp3.Cache;
import okhttp3.CacheControl;
import okhttp3.CookieJar;
import okhttp3.HttpUrl;
import okhttp3.Interceptor;
import okhttp3.OkHttpClient;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.logging.HttpLoggingInterceptor;
import retrofit2.CallAdapter;
import retrofit2.Converter;
import retrofit2.Retrofit;
import retrofit2.adapter.rxjava3.RxJava3CallAdapterFactory;
import retrofit2.converter.gson.GsonConverterFactory;

@Metadata(d1 = {"\000.\n\002\030\002\n\002\020\000\n\002\b\003\n\002\030\002\n\002\b\005\n\002\030\002\n\002\b\003\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\016\n\000\bÆ\002\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003J\b\020\n\032\0020\013H\002J\b\020\f\032\0020\013H\002J\b\020\r\032\0020\013H\002J\b\020\016\032\0020\017H\002J\b\020\020\032\0020\021H\002J\b\020\022\032\0020\023H\002R\033\020\004\032\0020\0058FX\002¢\006\f\n\004\b\b\020\t\032\004\b\006\020\007¨\006\024"}, d2 = {"Lcom/ltwoo/estep/api/RetrofitManager;", "", "<init>", "()V", "service", "Lcom/ltwoo/estep/api/ApiService;", "getService", "()Lcom/ltwoo/estep/api/ApiService;", "service$delegate", "Lkotlin/Lazy;", "addQueryParameterInterceptor", "Lokhttp3/Interceptor;", "addHeaderInterceptor", "addCacheInterceptor", "getRetrofit", "Lretrofit2/Retrofit;", "getOkHttpClient", "Lokhttp3/OkHttpClient;", "getUserAgent", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class RetrofitManager {
  public static final RetrofitManager INSTANCE = new RetrofitManager();
  
  private static final Lazy service$delegate = LazyKt.lazy(LazyThreadSafetyMode.SYNCHRONIZED, new RetrofitManager$$ExternalSyntheticLambda1());
  
  private final Interceptor addCacheInterceptor() {
    return new RetrofitManager$$ExternalSyntheticLambda3();
  }
  
  private static final Response addCacheInterceptor$lambda$3(Interceptor.Chain paramChain) {
    Intrinsics.checkNotNullParameter(paramChain, "chain");
    Request request2 = paramChain.request();
    Request request1 = request2;
    if (!NetworkUtils.isConnected())
      request1 = request2.newBuilder().cacheControl(CacheControl.FORCE_CACHE).build(); 
    Response response = paramChain.proceed(request1);
    if (NetworkUtils.isConnected()) {
      response.newBuilder().header("Cache-Control", "public, max-age=0").removeHeader("Retrofit").build();
    } else {
      response.newBuilder().header("Cache-Control", "public, only-if-cached, max-stale=2419200").removeHeader("nyn").build();
    } 
    return response;
  }
  
  private final Interceptor addHeaderInterceptor() {
    return new RetrofitManager$$ExternalSyntheticLambda0();
  }
  
  private static final Response addHeaderInterceptor$lambda$2(Interceptor.Chain paramChain) {
    Intrinsics.checkNotNullParameter(paramChain, "chain");
    Request request = paramChain.request();
    int i = ExtensionsKt.getSecondTimestamp(Long.valueOf(AppConfig.INSTANCE.getSysTime() + 60000L));
    String str4 = MMKV.mmkvWithID("language").getString("SP_LANGUAGE", MultiLanguages.getSystemLanguage().getLanguage());
    String str3 = MMKV.mmkvWithID("language").getString("SP_COUNTRY", MultiLanguages.getSystemLanguage().getCountry());
    String str2 = "EN";
    String str1 = str2;
    if (str4 != null) {
      int j = str4.hashCode();
      if (j != 3246) {
        if (j != 3428) {
          if (j != 3886) {
            str1 = str2;
          } else if (!str4.equals("zh")) {
            str1 = str2;
          } else {
            str1 = str2;
            if (Intrinsics.areEqual(str3, "CN"))
              str1 = "CN"; 
          } 
        } else if (!str4.equals("ko")) {
          str1 = str2;
        } else {
          str1 = "KR";
        } 
      } else if (!str4.equals("es")) {
        str1 = str2;
      } else {
        str1 = "ES";
      } 
    } 
    return paramChain.proceed(request.newBuilder().addHeader("appVersion", AppConfig.getApp_version()).addHeader("sign", AppConfig.INSTANCE.createSign(String.valueOf(i))).addHeader("timeStamp", String.valueOf(i)).addHeader("lang", str1).addHeader("User-Agent", INSTANCE.getUserAgent()).method(request.method(), request.body()).build());
  }
  
  private final Interceptor addQueryParameterInterceptor() {
    return new RetrofitManager$$ExternalSyntheticLambda2();
  }
  
  private static final Response addQueryParameterInterceptor$lambda$1(Interceptor.Chain paramChain) {
    Intrinsics.checkNotNullParameter(paramChain, "chain");
    Request request = paramChain.request();
    HttpUrl.Builder builder = request.url().newBuilder();
    return paramChain.proceed(request.newBuilder().url(builder.build()).build());
  }
  
  private final OkHttpClient getOkHttpClient() {
    HttpLoggingInterceptor httpLoggingInterceptor = new HttpLoggingInterceptor(null, 1, null);
    httpLoggingInterceptor.level(HttpLoggingInterceptor.Level.BODY);
    Cache cache = new Cache(new File(MyApplication.Companion.getContext().getCacheDir(), "cache"), 52428800L);
    ClearableCookieJar clearableCookieJar = (ClearableCookieJar)new PersistentCookieJar((CookieCache)new SetCookieCache(), (CookiePersistor)new SharedPrefsCookiePersistor(MyApplication.Companion.getContext()));
    return (new OkHttpClient.Builder()).cookieJar((CookieJar)clearableCookieJar).addInterceptor(addHeaderInterceptor()).addInterceptor((Interceptor)httpLoggingInterceptor).addInterceptor(new LogInterceptor()).addInterceptor(new ErrorHandlerInterceptor()).cache(cache).connectTimeout(30L, TimeUnit.SECONDS).readTimeout(30L, TimeUnit.SECONDS).writeTimeout(30L, TimeUnit.SECONDS).build();
  }
  
  private final Retrofit getRetrofit() {
    Retrofit retrofit = (new Retrofit.Builder()).baseUrl(AppConfig.getBASE_URL()).client(getOkHttpClient()).addCallAdapterFactory((CallAdapter.Factory)RxJava3CallAdapterFactory.create()).addConverterFactory((Converter.Factory)GsonConverterFactory.create()).build();
    Intrinsics.checkNotNullExpressionValue(retrofit, "build(...)");
    return retrofit;
  }
  
  private final String getUserAgent() {
    try {
      str = WebSettings.getDefaultUserAgent(MyApplication.Companion.getContext());
    } catch (Exception exception) {
      str = System.getProperty("http.agent");
    } 
    StringBuffer stringBuffer = new StringBuffer();
    int i = str.length();
    for (byte b = 0; b < i; b++) {
      char c = str.charAt(b);
      if (Intrinsics.compare(c, 31) <= 0 || Intrinsics.compare(c, 127) >= 0) {
        StringCompanionObject stringCompanionObject = StringCompanionObject.INSTANCE;
        String str1 = String.format("\\u%04x", Arrays.copyOf(new Object[] { Integer.valueOf(c) }, 1));
        Intrinsics.checkNotNullExpressionValue(str1, "format(...)");
        stringBuffer.append(str1);
      } else {
        stringBuffer.append(c);
      } 
    } 
    String str = stringBuffer.toString();
    Intrinsics.checkNotNullExpressionValue(str, "toString(...)");
    return str;
  }
  
  private static final ApiService service_delegate$lambda$0() {
    return (ApiService)INSTANCE.getRetrofit().create(ApiService.class);
  }
  
  public final ApiService getService() {
    Object object = service$delegate.getValue();
    Intrinsics.checkNotNullExpressionValue(object, "getValue(...)");
    return (ApiService)object;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\api\RetrofitManager.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */