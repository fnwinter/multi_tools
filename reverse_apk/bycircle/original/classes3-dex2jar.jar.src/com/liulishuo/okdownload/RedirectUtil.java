package com.liulishuo.okdownload;

import com.liulishuo.okdownload.core.connection.DownloadConnection;
import java.io.IOException;
import java.net.ProtocolException;

public class RedirectUtil {
  static final int HTTP_PERMANENT_REDIRECT = 308;
  
  static final int HTTP_TEMPORARY_REDIRECT = 307;
  
  public static final int MAX_REDIRECT_TIMES = 10;
  
  public static String getRedirectedUrl(DownloadConnection.Connected paramConnected, int paramInt) throws IOException {
    String str = paramConnected.getResponseHeaderField("Location");
    if (str != null)
      return str; 
    throw new ProtocolException("Response code is " + paramInt + " but can't find Location field");
  }
  
  public static boolean isRedirect(int paramInt) {
    return (paramInt == 301 || paramInt == 302 || paramInt == 303 || paramInt == 300 || paramInt == 307 || paramInt == 308);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\RedirectUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */