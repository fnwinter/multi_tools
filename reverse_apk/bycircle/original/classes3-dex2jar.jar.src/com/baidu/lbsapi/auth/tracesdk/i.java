package com.baidu.lbsapi.auth.tracesdk;

import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLSession;

class i implements HostnameVerifier {
  final h a;
  
  i(h paramh) {}
  
  public boolean verify(String paramString, SSLSession paramSSLSession) {
    return "api.map.baidu.com".equals(paramString) ? true : HttpsURLConnection.getDefaultHostnameVerifier().verify(paramString, paramSSLSession);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\i.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */