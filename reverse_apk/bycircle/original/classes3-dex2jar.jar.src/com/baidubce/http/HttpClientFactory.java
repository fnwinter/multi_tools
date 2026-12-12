package com.baidubce.http;

import com.baidubce.BceClientConfiguration;
import com.baidubce.auth.NTLMEngineImpl;
import java.io.IOException;
import java.net.InetSocketAddress;
import java.net.Proxy;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.HttpsURLConnection;
import javax.net.ssl.SSLSession;
import okhttp3.Authenticator;
import okhttp3.ConnectionPool;
import okhttp3.Dispatcher;
import okhttp3.OkHttpClient;
import okhttp3.Protocol;
import okhttp3.Request;
import okhttp3.Response;
import okhttp3.Route;

public class HttpClientFactory {
  public OkHttpClient createHttpClient(BceClientConfiguration paramBceClientConfiguration) {
    ArrayList<Protocol> arrayList = new ArrayList();
    arrayList.add(Protocol.HTTP_1_1);
    OkHttpClient.Builder builder = (new OkHttpClient.Builder()).protocols(arrayList).hostnameVerifier(new HostnameVerifier() {
          final HttpClientFactory this$0;
          
          public boolean verify(String param1String, SSLSession param1SSLSession) {
            return HttpsURLConnection.getDefaultHostnameVerifier().verify(param1String, param1SSLSession);
          }
        }).retryOnConnectionFailure(false).cache(null).followRedirects(false).followSslRedirects(false);
    if (paramBceClientConfiguration != null) {
      Dispatcher dispatcher = new Dispatcher();
      dispatcher.setMaxRequests(paramBceClientConfiguration.getMaxConnections());
      ConnectionPool connectionPool = new ConnectionPool(paramBceClientConfiguration.getMaxConnections(), paramBceClientConfiguration.getKeepAliveDuration(), TimeUnit.SECONDS);
      builder.protocols(arrayList).connectTimeout(paramBceClientConfiguration.getConnectionTimeoutInMillis(), TimeUnit.MILLISECONDS).writeTimeout(paramBceClientConfiguration.getSocketTimeoutInMillis(), TimeUnit.MILLISECONDS).readTimeout(paramBceClientConfiguration.getSocketTimeoutInMillis(), TimeUnit.MILLISECONDS).dispatcher(dispatcher).connectionPool(connectionPool);
      String str = paramBceClientConfiguration.getProxyHost();
      int i = paramBceClientConfiguration.getProxyPort();
      if (str != null && i > 0) {
        builder.proxy(new Proxy(Proxy.Type.HTTP, new InetSocketAddress(str, i)));
        str = paramBceClientConfiguration.getProxyUsername();
        String str3 = paramBceClientConfiguration.getProxyPassword();
        String str2 = paramBceClientConfiguration.getProxyDomain();
        String str1 = paramBceClientConfiguration.getProxyWorkstation();
        if (str != null && str3 != null)
          builder.proxyAuthenticator(new NTLMAuthenticator(str, str3, str2, str1)); 
      } 
    } 
    return builder.build();
  }
  
  public static class NTLMAuthenticator implements Authenticator {
    private final String domain;
    
    final NTLMEngineImpl engine;
    
    private final String ntlmMsg1;
    
    private final String password;
    
    private final String username;
    
    private final String workstation;
    
    public NTLMAuthenticator(String param1String1, String param1String2, String param1String3, String param1String4) {
      NTLMEngineImpl nTLMEngineImpl = new NTLMEngineImpl();
      this.engine = nTLMEngineImpl;
      this.domain = param1String4;
      this.username = param1String1;
      this.password = param1String2;
      this.workstation = param1String3;
      param1String1 = null;
      try {
        param1String2 = nTLMEngineImpl.generateType1Msg(null, null);
        param1String1 = param1String2;
      } catch (Exception exception) {
        exception.printStackTrace();
      } 
      this.ntlmMsg1 = param1String1;
    }
    
    public Request authenticate(Route param1Route, Response param1Response) throws IOException {
      List<String> list = param1Response.headers().values("WWW-Authenticate");
      if (list.contains("NTLM"))
        return param1Response.request().newBuilder().header("Authorization", "NTLM " + this.ntlmMsg1).build(); 
      try {
        String str = this.engine.generateType3Msg(this.username, this.password, this.domain, this.workstation, ((String)list.get(0)).substring(5));
      } catch (Exception exception) {
        exception.printStackTrace();
        exception = null;
      } 
      return param1Response.request().newBuilder().header("Authorization", "NTLM " + exception).build();
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\http\HttpClientFactory.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */