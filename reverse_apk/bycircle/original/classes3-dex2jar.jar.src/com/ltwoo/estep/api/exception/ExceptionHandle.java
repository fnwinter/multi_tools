package com.ltwoo.estep.api.exception;

import android.content.Context;
import com.ltwoo.estep.R;
import com.orhanobut.logger.Logger;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\000\f\n\002\030\002\n\002\020\000\n\002\b\004\030\000 \0042\0020\001:\001\004B\007¢\006\004\b\002\020\003¨\006\005"}, d2 = {"Lcom/ltwoo/estep/api/exception/ExceptionHandle;", "", "<init>", "()V", "Companion", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class ExceptionHandle {
  public static final Companion Companion = new Companion(null);
  
  @Metadata(d1 = {"\000\036\n\002\030\002\n\002\020\000\n\002\b\003\n\002\020\016\n\000\n\002\030\002\n\000\n\002\020\003\n\000\b\003\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003J\026\020\004\032\0020\0052\006\020\006\032\0020\0072\006\020\b\032\0020\t¨\006\n"}, d2 = {"Lcom/ltwoo/estep/api/exception/ExceptionHandle$Companion;", "", "<init>", "()V", "handleException", "", "context", "Landroid/content/Context;", "e", "", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
    
    public final String handleException(Context param1Context, Throwable param1Throwable) {
      String str1;
      String str2;
      Intrinsics.checkNotNullParameter(param1Context, "context");
      Intrinsics.checkNotNullParameter(param1Throwable, "e");
      int i = ErrorStatus.UNKNOWN_ERROR;
      param1Throwable.printStackTrace();
      if (param1Throwable instanceof java.net.SocketTimeoutException) {
        str2 = param1Throwable.getMessage();
        Logger.e("TAG", new Object[] { "Network error: " + str2 });
        str1 = param1Context.getString(R.string.net_error_text1);
        i = ErrorStatus.NETWORK_ERROR;
      } else if (str2 instanceof java.net.ConnectException) {
        str2 = str2.getMessage();
        Logger.e("TAG", new Object[] { "Network error: " + str2 });
        str1 = str1.getString(R.string.net_error_text2);
        i = ErrorStatus.NETWORK_ERROR;
      } else {
        if (str2 instanceof com.google.gson.JsonParseException || str2 instanceof org.json.JSONException || str2 instanceof java.text.ParseException) {
          str2 = str2.getMessage();
          Logger.e("TAG", new Object[] { "Data parse error: " + str2 });
          str1 = str1.getString(R.string.net_error_text3);
          i = ErrorStatus.SERVER_ERROR;
          return str1;
        } 
        if (str2 instanceof ApiException) {
          str1 = String.valueOf(str2.getMessage());
          i = ErrorStatus.SERVER_ERROR;
        } else if (str2 instanceof java.net.UnknownHostException) {
          str2 = str2.getMessage();
          Logger.e("TAG", new Object[] { "Network error: " + str2 });
          str1 = str1.getString(R.string.net_error_text1);
          i = ErrorStatus.NETWORK_ERROR;
        } else if (str2 instanceof IllegalArgumentException) {
          str1 = str1.getString(R.string.net_error_text4);
          i = ErrorStatus.SERVER_ERROR;
        } else {
          try {
            String str = str2.getMessage();
            StringBuilder stringBuilder = new StringBuilder();
            stringBuilder.append("Error: ");
            Logger.e("TAG", new Object[] { stringBuilder.append(str).toString() });
          } catch (Exception exception) {
            Logger.e("TAG", new Object[] { "Unknown error (debug) " });
          } 
          str1 = str1.getString(R.string.net_error_text);
          i = ErrorStatus.UNKNOWN_ERROR;
        } 
      } 
      return str1;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\api\exception\ExceptionHandle.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */