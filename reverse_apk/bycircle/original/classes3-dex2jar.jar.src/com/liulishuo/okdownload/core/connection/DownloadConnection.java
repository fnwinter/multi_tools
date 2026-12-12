package com.liulishuo.okdownload.core.connection;

import java.io.IOException;
import java.io.InputStream;
import java.net.ProtocolException;
import java.util.List;
import java.util.Map;

public interface DownloadConnection {
  public static final int NO_RESPONSE_CODE = 0;
  
  void addHeader(String paramString1, String paramString2);
  
  Connected execute() throws IOException;
  
  Map<String, List<String>> getRequestProperties();
  
  String getRequestProperty(String paramString);
  
  void release();
  
  boolean setRequestMethod(String paramString) throws ProtocolException;
  
  public static interface Connected {
    InputStream getInputStream() throws IOException;
    
    String getRedirectLocation();
    
    int getResponseCode() throws IOException;
    
    String getResponseHeaderField(String param1String);
    
    Map<String, List<String>> getResponseHeaderFields();
  }
  
  public static interface Factory {
    DownloadConnection create(String param1String) throws IOException;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\connection\DownloadConnection.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */