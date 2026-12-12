package com.baidubce;

import com.baidubce.auth.BceV1Signer;
import com.baidubce.auth.Signer;
import com.baidubce.callback.BceProgressCallback;
import com.baidubce.http.BceHttpClient;
import com.baidubce.http.handler.HttpResponseHandler;
import com.baidubce.internal.InternalRequest;
import com.baidubce.util.DateUtils;
import java.net.URI;
import java.net.URISyntaxException;

public abstract class AbstractBceClient {
  public static final String DEFAULT_CONTENT_TYPE = "application/json; charset=utf-8";
  
  public static final String DEFAULT_SERVICE_DOMAIN = "baidubce.com";
  
  public static final String URL_PREFIX = "v1";
  
  public BceHttpClient client;
  
  protected BceClientConfiguration config;
  
  private URI endpoint;
  
  private HttpResponseHandler[] responseHandlers;
  
  private String serviceId = computeServiceId();
  
  public AbstractBceClient(BceClientConfiguration paramBceClientConfiguration, HttpResponseHandler[] paramArrayOfHttpResponseHandler) {
    this.config = paramBceClientConfiguration;
    this.endpoint = computeEndpoint();
    this.client = new BceHttpClient(paramBceClientConfiguration, (Signer)new BceV1Signer());
    this.responseHandlers = paramArrayOfHttpResponseHandler;
  }
  
  private URI computeEndpoint() {
    String str2 = this.config.getEndpoint();
    String str1 = str2;
    if (str2 == null) {
      String str = str2;
      try {
        boolean bool = isRegionSupported();
        if (bool) {
          str = str2;
          str1 = String.format("%s://%s.%s.%s", new Object[] { this.config.getProtocol(), this.serviceId, this.config.getRegion(), "baidubce.com" });
        } else {
          str = str2;
          str1 = String.format("%s://%s.%s", new Object[] { this.config.getProtocol(), this.serviceId, "baidubce.com" });
        } 
        str = str1;
        return new URI(str1);
      } catch (URISyntaxException uRISyntaxException1) {
        throw new IllegalArgumentException("Invalid endpoint." + str, uRISyntaxException1);
      } 
    } 
    URISyntaxException uRISyntaxException2 = uRISyntaxException1;
    return new URI((String)uRISyntaxException1);
  }
  
  private String computeServiceId() {
    String str2 = getClass().getPackage().getName();
    String str1 = AbstractBceClient.class.getPackage().getName() + ".services.";
    if (str2.startsWith(str1)) {
      String str = str2.substring(str1.length());
      if (str.indexOf('.') == -1) {
        str1 = getClass().getName();
        str2 = str2 + '.' + Character.toUpperCase(str.charAt(0)) + str.substring(1) + "Client";
        if (str1.equals(str2))
          return str; 
        throw new IllegalStateException("Invalid class name " + str1 + ", " + str2 + " expected");
      } 
      throw new IllegalStateException("The client class should be put in package like " + str1 + "XXX");
    } 
    throw new IllegalStateException("Unrecognized prefix for the client package : " + str2 + ", '" + str1 + "' expected");
  }
  
  public BceHttpClient getClient() {
    return this.client;
  }
  
  public URI getEndpoint() {
    return this.endpoint;
  }
  
  public String getServiceId() {
    return this.serviceId;
  }
  
  protected <T extends com.baidubce.model.AbstractBceResponse> T invokeHttpClient(InternalRequest paramInternalRequest, Class<T> paramClass) {
    return invokeHttpClient(paramInternalRequest, paramClass, null);
  }
  
  protected <T extends com.baidubce.model.AbstractBceResponse> T invokeHttpClient(InternalRequest paramInternalRequest, Class<T> paramClass, BceProgressCallback paramBceProgressCallback) {
    if (!paramInternalRequest.getHeaders().containsKey("Content-Type"))
      paramInternalRequest.addHeader("Content-Type", "application/json; charset=utf-8"); 
    if (!paramInternalRequest.getHeaders().containsKey("Date"))
      paramInternalRequest.addHeader("Date", DateUtils.rfc822DateFormat()); 
    return (T)this.client.execute(paramInternalRequest, paramClass, this.responseHandlers, paramBceProgressCallback);
  }
  
  public boolean isRegionSupported() {
    return true;
  }
  
  public void setClient(BceHttpClient paramBceHttpClient) {
    this.client = paramBceHttpClient;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\AbstractBceClient.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */