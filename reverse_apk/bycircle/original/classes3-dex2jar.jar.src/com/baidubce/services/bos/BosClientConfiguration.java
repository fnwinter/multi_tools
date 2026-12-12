package com.baidubce.services.bos;

import com.baidubce.BceClientConfiguration;
import com.baidubce.Protocol;
import com.baidubce.Region;
import com.baidubce.auth.BceCredentials;
import com.baidubce.http.RetryPolicy;
import com.baidubce.util.CheckUtils;
import java.net.InetAddress;

public class BosClientConfiguration extends BceClientConfiguration {
  public static final int DEFAULT_STREAM_BUFFER_SIZE = 5242880;
  
  private int streamBufferSize = 5242880;
  
  public int getStreamBufferSize() {
    return this.streamBufferSize;
  }
  
  public void setStreamBufferSize(int paramInt) {
    boolean bool;
    if (paramInt > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    CheckUtils.checkArgument(bool, "streamBufferSize should be positive.");
    this.streamBufferSize = paramInt;
  }
  
  public BosClientConfiguration withConnectionTimeoutInMillis(int paramInt) {
    setConnectionTimeoutInMillis(paramInt);
    return this;
  }
  
  public BosClientConfiguration withCredentials(BceCredentials paramBceCredentials) {
    setCredentials(paramBceCredentials);
    return this;
  }
  
  public BosClientConfiguration withEndpoint(String paramString) {
    setEndpoint(paramString);
    return this;
  }
  
  public BosClientConfiguration withLocalAddress(InetAddress paramInetAddress) {
    setLocalAddress(paramInetAddress);
    return this;
  }
  
  public BosClientConfiguration withMaxConnections(int paramInt) {
    setMaxConnections(paramInt);
    return this;
  }
  
  public BosClientConfiguration withProtocol(Protocol paramProtocol) {
    setProtocol(paramProtocol);
    return this;
  }
  
  public BosClientConfiguration withProxyDomain(String paramString) {
    setProxyDomain(paramString);
    return this;
  }
  
  public BosClientConfiguration withProxyHost(String paramString) {
    setProxyHost(paramString);
    return this;
  }
  
  public BosClientConfiguration withProxyPassword(String paramString) {
    setProxyPassword(paramString);
    return this;
  }
  
  public BosClientConfiguration withProxyPort(int paramInt) {
    setProxyPort(paramInt);
    return this;
  }
  
  public BceClientConfiguration withProxyPreemptiveAuthenticationEnabled(boolean paramBoolean) {
    setProxyPreemptiveAuthenticationEnabled(paramBoolean);
    return this;
  }
  
  public BosClientConfiguration withProxyUsername(String paramString) {
    setProxyUsername(paramString);
    return this;
  }
  
  public BosClientConfiguration withProxyWorkstation(String paramString) {
    setProxyWorkstation(paramString);
    return this;
  }
  
  public BosClientConfiguration withRegion(Region paramRegion) {
    setRegion(paramRegion);
    return this;
  }
  
  public BosClientConfiguration withRetryPolicy(RetryPolicy paramRetryPolicy) {
    setRetryPolicy(paramRetryPolicy);
    return this;
  }
  
  public BosClientConfiguration withSocketBufferSizeInBytes(int paramInt) {
    setSocketBufferSizeInBytes(paramInt);
    return this;
  }
  
  public BosClientConfiguration withSocketTimeoutInMillis(int paramInt) {
    setSocketTimeoutInMillis(paramInt);
    return this;
  }
  
  public BosClientConfiguration withStreamBufferSize(int paramInt) {
    setStreamBufferSize(paramInt);
    return this;
  }
  
  public BosClientConfiguration withUserAgent(String paramString) {
    setUserAgent(paramString);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\BosClientConfiguration.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */