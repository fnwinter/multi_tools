package com.liulishuo.okdownload.core.connection;

import com.liulishuo.okdownload.IRedirectHandler;
import com.liulishuo.okdownload.RedirectUtil;
import com.liulishuo.okdownload.core.Util;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.ProtocolException;
import java.net.Proxy;
import java.net.URL;
import java.net.URLConnection;
import java.util.List;
import java.util.Map;

public class DownloadUrlConnection implements DownloadConnection, DownloadConnection.Connected {
  private static final String TAG = "DownloadUrlConnection";
  
  private Configuration configuration;
  
  protected URLConnection connection;
  
  private IRedirectHandler redirectHandler;
  
  private URL url;
  
  public DownloadUrlConnection(String paramString) throws IOException {
    this(paramString, (Configuration)null);
  }
  
  public DownloadUrlConnection(String paramString, Configuration paramConfiguration) throws IOException {
    this(new URL(paramString), paramConfiguration);
  }
  
  public DownloadUrlConnection(URL paramURL, Configuration paramConfiguration) throws IOException {
    this(paramURL, paramConfiguration, new RedirectHandler());
  }
  
  public DownloadUrlConnection(URL paramURL, Configuration paramConfiguration, IRedirectHandler paramIRedirectHandler) throws IOException {
    this.configuration = paramConfiguration;
    this.url = paramURL;
    this.redirectHandler = paramIRedirectHandler;
    configUrlConnection();
  }
  
  DownloadUrlConnection(URLConnection paramURLConnection) {
    this(paramURLConnection, new RedirectHandler());
  }
  
  DownloadUrlConnection(URLConnection paramURLConnection, IRedirectHandler paramIRedirectHandler) {
    this.connection = paramURLConnection;
    this.url = paramURLConnection.getURL();
    this.redirectHandler = paramIRedirectHandler;
  }
  
  public void addHeader(String paramString1, String paramString2) {
    this.connection.addRequestProperty(paramString1, paramString2);
  }
  
  void configUrlConnection() throws IOException {
    Util.d("DownloadUrlConnection", "config connection for " + this.url);
    Configuration configuration2 = this.configuration;
    if (configuration2 != null && configuration2.proxy != null) {
      this.connection = this.url.openConnection(this.configuration.proxy);
    } else {
      this.connection = this.url.openConnection();
    } 
    URLConnection uRLConnection = this.connection;
    if (uRLConnection instanceof HttpURLConnection)
      ((HttpURLConnection)uRLConnection).setInstanceFollowRedirects(false); 
    Configuration configuration1 = this.configuration;
    if (configuration1 != null) {
      if (configuration1.readTimeout != null)
        this.connection.setReadTimeout(this.configuration.readTimeout.intValue()); 
      if (this.configuration.connectTimeout != null)
        this.connection.setConnectTimeout(this.configuration.connectTimeout.intValue()); 
    } 
  }
  
  public DownloadConnection.Connected execute() throws IOException {
    Map<String, List<String>> map = getRequestProperties();
    this.connection.connect();
    this.redirectHandler.handleRedirect(this, this, map);
    return this;
  }
  
  public InputStream getInputStream() throws IOException {
    return this.connection.getInputStream();
  }
  
  public String getRedirectLocation() {
    return this.redirectHandler.getRedirectLocation();
  }
  
  public Map<String, List<String>> getRequestProperties() {
    return this.connection.getRequestProperties();
  }
  
  public String getRequestProperty(String paramString) {
    return this.connection.getRequestProperty(paramString);
  }
  
  public int getResponseCode() throws IOException {
    URLConnection uRLConnection = this.connection;
    return (uRLConnection instanceof HttpURLConnection) ? ((HttpURLConnection)uRLConnection).getResponseCode() : 0;
  }
  
  public String getResponseHeaderField(String paramString) {
    return this.connection.getHeaderField(paramString);
  }
  
  public Map<String, List<String>> getResponseHeaderFields() {
    return this.connection.getHeaderFields();
  }
  
  public void release() {
    try {
      InputStream inputStream = this.connection.getInputStream();
      if (inputStream != null)
        inputStream.close(); 
    } catch (IOException iOException) {}
  }
  
  public boolean setRequestMethod(String paramString) throws ProtocolException {
    URLConnection uRLConnection = this.connection;
    if (uRLConnection instanceof HttpURLConnection) {
      ((HttpURLConnection)uRLConnection).setRequestMethod(paramString);
      return true;
    } 
    return false;
  }
  
  public static class Configuration {
    private Integer connectTimeout;
    
    private Proxy proxy;
    
    private Integer readTimeout;
    
    public Configuration connectTimeout(int param1Int) {
      this.connectTimeout = Integer.valueOf(param1Int);
      return this;
    }
    
    public Configuration proxy(Proxy param1Proxy) {
      this.proxy = param1Proxy;
      return this;
    }
    
    public Configuration readTimeout(int param1Int) {
      this.readTimeout = Integer.valueOf(param1Int);
      return this;
    }
  }
  
  public static class Factory implements DownloadConnection.Factory {
    private final DownloadUrlConnection.Configuration configuration;
    
    public Factory() {
      this(null);
    }
    
    public Factory(DownloadUrlConnection.Configuration param1Configuration) {
      this.configuration = param1Configuration;
    }
    
    public DownloadConnection create(String param1String) throws IOException {
      return new DownloadUrlConnection(param1String, this.configuration);
    }
    
    DownloadConnection create(URL param1URL) throws IOException {
      return new DownloadUrlConnection(param1URL, this.configuration);
    }
  }
  
  static final class RedirectHandler implements IRedirectHandler {
    String redirectLocation;
    
    public String getRedirectLocation() {
      return this.redirectLocation;
    }
    
    public void handleRedirect(DownloadConnection param1DownloadConnection, DownloadConnection.Connected param1Connected, Map<String, List<String>> param1Map) throws IOException {
      int i = param1Connected.getResponseCode();
      param1DownloadConnection = param1DownloadConnection;
      byte b = 0;
      while (RedirectUtil.isRedirect(i)) {
        param1DownloadConnection.release();
        if (++b <= 10) {
          this.redirectLocation = RedirectUtil.getRedirectedUrl(param1Connected, i);
          DownloadUrlConnection.access$302((DownloadUrlConnection)param1DownloadConnection, new URL(this.redirectLocation));
          param1DownloadConnection.configUrlConnection();
          Util.addRequestHeaderFields(param1Map, param1DownloadConnection);
          ((DownloadUrlConnection)param1DownloadConnection).connection.connect();
          i = param1DownloadConnection.getResponseCode();
          continue;
        } 
        throw new ProtocolException("Too many redirect requests: " + b);
      } 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\connection\DownloadUrlConnection.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */