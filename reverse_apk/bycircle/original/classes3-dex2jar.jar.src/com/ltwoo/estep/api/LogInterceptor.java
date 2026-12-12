package com.ltwoo.estep.api;

import com.tencent.mmkv.MMKV;
import java.io.IOException;
import java.util.List;
import okhttp3.FormBody;
import okhttp3.HttpUrl;
import okhttp3.Interceptor;
import okhttp3.MediaType;
import okhttp3.MultipartBody;
import okhttp3.Request;
import okhttp3.RequestBody;
import okhttp3.Response;
import okhttp3.ResponseBody;
import okio.Buffer;
import okio.BufferedSink;

public class LogInterceptor implements Interceptor {
  public static String TAG = "LogInterceptor";
  
  private static String bodyToString(RequestBody paramRequestBody) {
    try {
      Buffer buffer = new Buffer();
      this();
      if (paramRequestBody != null) {
        paramRequestBody.writeTo((BufferedSink)buffer);
        return buffer.readUtf8();
      } 
      return "";
    } catch (IOException iOException) {
      return "did not work";
    } 
  }
  
  public Response intercept(Interceptor.Chain paramChain) throws IOException {
    Request.Builder builder;
    StringBuilder stringBuilder;
    Request request = paramChain.request();
    if ("POST".equals(request.method())) {
      Request.Builder builder1;
      RequestBody requestBody = request.body();
      boolean bool = requestBody instanceof FormBody;
      String str1 = "";
      if (bool) {
        FormBody.Builder builder2 = new FormBody.Builder();
        MMKV mMKV = MMKV.defaultMMKV();
        if (mMKV.containsKey("token"))
          builder2.add("token", mMKV.decodeString("token")); 
        builder2.add("channel", "1");
        if (mMKV.containsKey("login_code"))
          builder2.add("loginCode", mMKV.decodeString("login_code")); 
        builder1 = request.newBuilder();
        FormBody formBody = builder2.build();
        String str2 = bodyToString(request.body());
        stringBuilder = (new StringBuilder()).append(str2);
        if (str2.length() > 0)
          str1 = "&"; 
        str1 = stringBuilder.append(str1).append(bodyToString((RequestBody)formBody)).toString();
        builder1.post(RequestBody.create(MediaType.parse("application/x-www-form-urlencoded;charset=UTF-8"), str1));
        builder = builder1;
      } else if (builder1 instanceof MultipartBody) {
        List list = ((MultipartBody)builder1).parts();
        MultipartBody.Builder builder2 = new MultipartBody.Builder();
        builder2.setType(MultipartBody.FORM);
        for (MultipartBody.Part part : list) {
          builder2.addPart(part);
          String str2 = builder + bodyToString(part.body()) + "\n";
        } 
        builder = stringBuilder.newBuilder();
        builder.post((RequestBody)builder2.build());
      } else {
        builder = stringBuilder.newBuilder();
      } 
    } else {
      HttpUrl.Builder builder1 = stringBuilder.url().newBuilder().scheme(stringBuilder.url().scheme()).host(stringBuilder.url().host());
      MMKV mMKV = MMKV.defaultMMKV();
      if (mMKV.containsKey("token")) {
        builder1.addQueryParameter("token", mMKV.decodeString("token"));
        builder1.addQueryParameter("channel", "1");
      } 
      builder = stringBuilder.newBuilder().method(stringBuilder.method(), stringBuilder.body()).url(builder1.build());
    } 
    Response response = paramChain.proceed(builder.build());
    MediaType mediaType = response.body().contentType();
    String str = response.body().string();
    return response.newBuilder().body(ResponseBody.create(mediaType, str)).build();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\api\LogInterceptor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */