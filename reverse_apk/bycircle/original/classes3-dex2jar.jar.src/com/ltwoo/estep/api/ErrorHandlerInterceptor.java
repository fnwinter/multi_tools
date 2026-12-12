package com.ltwoo.estep.api;

import android.content.Context;
import android.content.Intent;
import android.util.Log;
import com.blankj.utilcode.util.ActivityUtils;
import com.blankj.utilcode.util.ToastUtils;
import com.ltwoo.estep.app.MyApplication;
import com.ltwoo.estep.module.login.PhoneLoginActivity;
import com.ltwoo.estep.module.main.AppUpdateEvent;
import com.tencent.mmkv.MMKV;
import java.io.EOFException;
import java.io.IOException;
import java.nio.charset.Charset;
import java.nio.charset.UnsupportedCharsetException;
import okhttp3.Headers;
import okhttp3.Interceptor;
import okhttp3.MediaType;
import okhttp3.Response;
import okhttp3.ResponseBody;
import okio.Buffer;
import okio.BufferedSource;
import org.greenrobot.eventbus.EventBus;
import org.json.JSONException;
import org.json.JSONObject;

public class ErrorHandlerInterceptor implements Interceptor {
  private static final Charset UTF8 = Charset.forName("UTF-8");
  
  private boolean bodyEncoded(Headers paramHeaders) {
    boolean bool;
    String str = paramHeaders.get("Content-Encoding");
    if (str != null && !str.equalsIgnoreCase("identity")) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  static boolean isPlaintext(Buffer paramBuffer) throws EOFException {
    try {
      long l;
      Buffer buffer = new Buffer();
      this();
      if (paramBuffer.size() < 64L) {
        l = paramBuffer.size();
      } else {
        l = 64L;
      } 
      paramBuffer.copyTo(buffer, 0L, l);
      for (byte b = 0; b < 16 && !buffer.exhausted(); b++) {
        int i = buffer.readUtf8CodePoint();
        if (Character.isISOControl(i)) {
          boolean bool = Character.isWhitespace(i);
          if (!bool)
            return false; 
        } 
      } 
      return true;
    } catch (EOFException eOFException) {
      return false;
    } 
  }
  
  public Response intercept(Interceptor.Chain paramChain) throws IOException {
    Response response = paramChain.proceed(paramChain.request());
    ResponseBody responseBody = response.body();
    long l = responseBody.contentLength();
    BufferedSource bufferedSource = responseBody.source();
    bufferedSource.request(Long.MAX_VALUE);
    Buffer buffer = bufferedSource.buffer();
    Charset charset2 = UTF8;
    MediaType mediaType = responseBody.contentType();
    Charset charset1 = charset2;
    if (mediaType != null)
      try {
        charset1 = mediaType.charset(charset2);
      } catch (UnsupportedCharsetException unsupportedCharsetException) {
        return response;
      }  
    if (!isPlaintext(buffer))
      return response; 
    if (l != 0L) {
      String str = buffer.clone().readString((Charset)unsupportedCharsetException);
      Log.e("charset", str);
      try {
        JSONObject jSONObject = new JSONObject();
        this(str);
        int i = jSONObject.getInt("code");
        if (i != 301) {
          if (i != 306) {
            if (i == 307) {
              ToastUtils.showShort(jSONObject.getString("msg"));
              MMKV.defaultMMKV().clearAll();
              ActivityUtils.finishAllActivities();
              Context context = MyApplication.Companion.getContext();
              Intent intent = new Intent();
              this(MyApplication.Companion.getContext(), PhoneLoginActivity.class);
              context.startActivity(intent.setFlags(268435456));
            } 
          } else {
            EventBus eventBus = EventBus.getDefault();
            AppUpdateEvent appUpdateEvent = new AppUpdateEvent();
            this();
            eventBus.post(appUpdateEvent);
          } 
        } else {
          MyApplication.getDefault().getSysTime();
        } 
      } catch (JSONException jSONException) {
        jSONException.printStackTrace();
      } 
    } 
    return response;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\api\ErrorHandlerInterceptor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */