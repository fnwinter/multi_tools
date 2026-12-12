package com.baidubce.services.sts;

import com.baidubce.AbstractBceClient;
import com.baidubce.BceClientConfiguration;
import com.baidubce.http.HttpMethodName;
import com.baidubce.http.handler.BceErrorResponseHandler;
import com.baidubce.http.handler.BceMetadataResponseHandler;
import com.baidubce.http.handler.HttpResponseHandler;
import com.baidubce.internal.InternalRequest;
import com.baidubce.internal.RestartableInputStream;
import com.baidubce.services.sts.model.GetSessionTokenRequest;
import com.baidubce.services.sts.model.GetSessionTokenResponse;
import com.baidubce.util.CheckUtils;
import com.baidubce.util.HttpUtils;

public class StsClient extends AbstractBceClient {
  private static final String GET_SESSION_TOKEN_PATH = "sessionToken";
  
  private static HttpResponseHandler[] stsHandlers = new HttpResponseHandler[] { (HttpResponseHandler)new BceMetadataResponseHandler(), (HttpResponseHandler)new BceErrorResponseHandler(), (HttpResponseHandler)new BceStsJsonResponseHandler() };
  
  public StsClient() {
    this(new BceClientConfiguration());
  }
  
  public StsClient(BceClientConfiguration paramBceClientConfiguration) {
    super(paramBceClientConfiguration, stsHandlers);
  }
  
  public GetSessionTokenResponse getSessionToken() {
    return getSessionToken(new GetSessionTokenRequest());
  }
  
  public GetSessionTokenResponse getSessionToken(GetSessionTokenRequest paramGetSessionTokenRequest) {
    boolean bool;
    CheckUtils.isNotNull(paramGetSessionTokenRequest, "The parameter request should NOT be null.");
    int j = paramGetSessionTokenRequest.getDurationSeconds().intValue();
    int i = 0;
    if (j > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    CheckUtils.checkArgument(bool, "the durationSeconds parameter should be greater than zero");
    InternalRequest internalRequest = new InternalRequest(HttpMethodName.POST, HttpUtils.appendUri(getEndpoint(), new String[] { "v1", "sessionToken" }));
    if (paramGetSessionTokenRequest.getDurationSeconds() != null)
      internalRequest.addParameter("durationSeconds", String.valueOf(paramGetSessionTokenRequest.getDurationSeconds())); 
    internalRequest.setCredentials(paramGetSessionTokenRequest.getRequestCredentials());
    if (paramGetSessionTokenRequest.getAcl() != null)
      i = paramGetSessionTokenRequest.getAcl().length(); 
    internalRequest.addHeader("Content-Length", String.valueOf(i));
    internalRequest.addHeader("Content-Type", "application/json");
    if (paramGetSessionTokenRequest.getAcl() != null)
      internalRequest.setContent(RestartableInputStream.wrap(paramGetSessionTokenRequest.getAcl().getBytes())); 
    return (GetSessionTokenResponse)invokeHttpClient(internalRequest, GetSessionTokenResponse.class);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\sts\StsClient.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */