package com.baidubce.internal;

import com.baidubce.auth.BceCredentials;
import com.baidubce.auth.SignOptions;
import com.baidubce.http.HttpMethodName;
import java.net.URI;
import java.util.HashMap;
import java.util.Map;

public class InternalRequest {
  private RestartableInputStream content;
  
  private BceCredentials credentials;
  
  private boolean expectContinueEnabled;
  
  private Map<String, String> headers = new HashMap<>();
  
  private HttpMethodName httpMethod;
  
  private Map<String, String> parameters = new HashMap<>();
  
  private SignOptions signOptions;
  
  private URI uri;
  
  public InternalRequest(HttpMethodName paramHttpMethodName, URI paramURI) {
    this.httpMethod = paramHttpMethodName;
    this.uri = paramURI;
  }
  
  public void addHeader(String paramString1, String paramString2) {
    this.headers.put(paramString1, paramString2);
  }
  
  public void addParameter(String paramString1, String paramString2) {
    this.parameters.put(paramString1, paramString2);
  }
  
  public RestartableInputStream getContent() {
    return this.content;
  }
  
  public BceCredentials getCredentials() {
    return this.credentials;
  }
  
  public Map<String, String> getHeaders() {
    return this.headers;
  }
  
  public HttpMethodName getHttpMethod() {
    return this.httpMethod;
  }
  
  public Map<String, String> getParameters() {
    return this.parameters;
  }
  
  public SignOptions getSignOptions() {
    return this.signOptions;
  }
  
  public URI getUri() {
    return this.uri;
  }
  
  public boolean isExpectContinueEnabled() {
    return this.expectContinueEnabled;
  }
  
  public void setContent(RestartableInputStream paramRestartableInputStream) {
    this.content = paramRestartableInputStream;
  }
  
  public void setCredentials(BceCredentials paramBceCredentials) {
    this.credentials = paramBceCredentials;
  }
  
  public void setExpectContinueEnabled(boolean paramBoolean) {
    this.expectContinueEnabled = paramBoolean;
  }
  
  public void setHeaders(Map<String, String> paramMap) {
    this.headers.clear();
    this.headers.putAll(paramMap);
  }
  
  public void setParameters(Map<String, String> paramMap) {
    this.parameters.clear();
    this.parameters.putAll(paramMap);
  }
  
  public void setSignOptions(SignOptions paramSignOptions) {
    this.signOptions = paramSignOptions;
  }
  
  public String toString() {
    return "InternalRequest [httpMethod=" + this.httpMethod + ", uri=" + this.uri + ", expectContinueEnabled=" + this.expectContinueEnabled + ", parameters=" + this.parameters + ", headers=" + this.headers + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\internal\InternalRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */