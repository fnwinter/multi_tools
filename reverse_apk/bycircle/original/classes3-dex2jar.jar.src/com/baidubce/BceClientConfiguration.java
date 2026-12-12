package com.baidubce;

import com.baidubce.auth.BceCredentials;
import com.baidubce.http.DefaultRetryPolicy;
import com.baidubce.http.RetryPolicy;
import com.baidubce.util.CheckUtils;
import com.baidubce.util.JoinerUtils;
import java.net.InetAddress;

public class BceClientConfiguration {
  public static String DEFAULT_ACCPET_ENCODING;
  
  public static final int DEFAULT_CONNECTION_TIMEOUT_IN_MILLIS = 30000;
  
  public static long DEFAULT_KEEPALIVE_DURATION = 0L;
  
  public static final int DEFAULT_MAX_CONNECTIONS = 5;
  
  public static Protocol DEFAULT_PROTOCOL;
  
  public static Region DEFAULT_REGION = Region.CN_N1;
  
  public static final int DEFAULT_SOCKET_TIMEOUT_IN_MILLIS = 30000;
  
  public static final String DEFAULT_USER_AGENT;
  
  private String acceptEncoding = DEFAULT_ACCPET_ENCODING;
  
  private int connectionTimeoutInMillis = 30000;
  
  private BceCredentials credentials = null;
  
  private String endpoint = null;
  
  private long keepAliveDuration = DEFAULT_KEEPALIVE_DURATION;
  
  private InetAddress localAddress = null;
  
  private int maxConnections = 5;
  
  private Protocol protocol = Protocol.HTTP;
  
  private String proxyDomain = null;
  
  private String proxyHost = null;
  
  private String proxyPassword = null;
  
  private int proxyPort = -1;
  
  private boolean proxyPreemptiveAuthenticationEnabled;
  
  private String proxyUsername = null;
  
  private String proxyWorkstation = null;
  
  private Region region = DEFAULT_REGION;
  
  private RetryPolicy retryPolicy = (RetryPolicy)RetryPolicy.DEFAULT_RETRY_POLICY;
  
  private int socketBufferSizeInBytes = 0;
  
  private int socketTimeoutInMillis = 30000;
  
  private String token = null;
  
  private long uploadSegmentPart = 2048L;
  
  private String userAgent = DEFAULT_USER_AGENT;
  
  static {
    DEFAULT_ACCPET_ENCODING = "identity";
    DEFAULT_PROTOCOL = Protocol.HTTP;
    DEFAULT_KEEPALIVE_DURATION = 30L;
    String str1 = System.getProperty("user.language");
    if (str1 == null)
      str1 = ""; 
    String str2 = System.getProperty("user.region");
    if (str2 == null)
      str2 = ""; 
    DEFAULT_USER_AGENT = JoinerUtils.on("/", new Object[] { "bce-sdk-android", "1.0.3", System.getProperty("os.name"), System.getProperty("os.version"), System.getProperty("java.vm.name"), System.getProperty("java.vm.version"), System.getProperty("java.version"), str1, str2 }).replace(' ', '_');
  }
  
  public BceClientConfiguration() {}
  
  public BceClientConfiguration(BceClientConfiguration paramBceClientConfiguration) {
    this.connectionTimeoutInMillis = paramBceClientConfiguration.connectionTimeoutInMillis;
    this.maxConnections = paramBceClientConfiguration.maxConnections;
    this.retryPolicy = paramBceClientConfiguration.retryPolicy;
    this.localAddress = paramBceClientConfiguration.localAddress;
    this.protocol = paramBceClientConfiguration.protocol;
    this.proxyDomain = paramBceClientConfiguration.proxyDomain;
    this.proxyHost = paramBceClientConfiguration.proxyHost;
    this.proxyPassword = paramBceClientConfiguration.proxyPassword;
    this.proxyPort = paramBceClientConfiguration.proxyPort;
    this.proxyUsername = paramBceClientConfiguration.proxyUsername;
    this.proxyWorkstation = paramBceClientConfiguration.proxyWorkstation;
    this.proxyPreemptiveAuthenticationEnabled = paramBceClientConfiguration.proxyPreemptiveAuthenticationEnabled;
    this.socketTimeoutInMillis = paramBceClientConfiguration.socketTimeoutInMillis;
    this.userAgent = paramBceClientConfiguration.userAgent;
    this.socketBufferSizeInBytes = paramBceClientConfiguration.socketBufferSizeInBytes;
    this.endpoint = paramBceClientConfiguration.endpoint;
    this.region = paramBceClientConfiguration.region;
    this.credentials = paramBceClientConfiguration.credentials;
    this.token = paramBceClientConfiguration.token;
    this.uploadSegmentPart = paramBceClientConfiguration.uploadSegmentPart;
    this.acceptEncoding = paramBceClientConfiguration.acceptEncoding;
    this.keepAliveDuration = paramBceClientConfiguration.keepAliveDuration;
  }
  
  public String getAcceptEncoding() {
    return this.acceptEncoding;
  }
  
  public int getConnectionTimeoutInMillis() {
    return this.connectionTimeoutInMillis;
  }
  
  public BceCredentials getCredentials() {
    return this.credentials;
  }
  
  public String getEndpoint() {
    String str2 = this.endpoint;
    String str1 = str2;
    if (str2 != null) {
      str1 = str2;
      if (str2.length() > 0) {
        str1 = str2;
        if (this.endpoint.indexOf("://") < 0)
          str1 = this.protocol.toString().toLowerCase() + "://" + this.endpoint; 
      } 
    } 
    return str1;
  }
  
  public long getKeepAliveDuration() {
    return this.keepAliveDuration;
  }
  
  public InetAddress getLocalAddress() {
    return this.localAddress;
  }
  
  public int getMaxConnections() {
    return this.maxConnections;
  }
  
  public Protocol getProtocol() {
    return this.protocol;
  }
  
  public String getProxyDomain() {
    return this.proxyDomain;
  }
  
  public String getProxyHost() {
    return this.proxyHost;
  }
  
  public String getProxyPassword() {
    return this.proxyPassword;
  }
  
  public int getProxyPort() {
    return this.proxyPort;
  }
  
  public String getProxyUsername() {
    return this.proxyUsername;
  }
  
  public String getProxyWorkstation() {
    return this.proxyWorkstation;
  }
  
  public Region getRegion() {
    return this.region;
  }
  
  public RetryPolicy getRetryPolicy() {
    return this.retryPolicy;
  }
  
  public int getSocketBufferSizeInBytes() {
    return this.socketBufferSizeInBytes;
  }
  
  public int getSocketTimeoutInMillis() {
    return this.socketTimeoutInMillis;
  }
  
  public long getUploadSegmentPart() {
    return this.uploadSegmentPart;
  }
  
  public String getUserAgent() {
    return this.userAgent;
  }
  
  public boolean isProxyPreemptiveAuthenticationEnabled() {
    return this.proxyPreemptiveAuthenticationEnabled;
  }
  
  public void setAcceptEncoding(String paramString) {
    this.acceptEncoding = paramString;
  }
  
  public void setConnectionTimeoutInMillis(int paramInt) {
    boolean bool;
    if (paramInt >= 0) {
      bool = true;
    } else {
      bool = false;
    } 
    CheckUtils.checkArgument(bool, "connectionTimeoutInMillis should not be negative.");
    this.connectionTimeoutInMillis = paramInt;
  }
  
  public void setCredentials(BceCredentials paramBceCredentials) {
    CheckUtils.isNotNull(paramBceCredentials, "credentials should not be null.");
    this.credentials = paramBceCredentials;
  }
  
  public void setEndpoint(String paramString) {
    CheckUtils.isNotNull(paramString, "endpoint should not be null.");
    this.endpoint = paramString;
  }
  
  public void setKeepAliveDuration(long paramLong) {
    this.keepAliveDuration = paramLong;
  }
  
  public void setLocalAddress(InetAddress paramInetAddress) {
    this.localAddress = paramInetAddress;
  }
  
  public void setMaxConnections(int paramInt) {
    boolean bool;
    if (paramInt >= 0) {
      bool = true;
    } else {
      bool = false;
    } 
    CheckUtils.checkArgument(bool, "maxConnections should not be negative.");
    this.maxConnections = paramInt;
  }
  
  public void setProtocol(Protocol paramProtocol) {
    Protocol protocol = paramProtocol;
    if (paramProtocol == null)
      protocol = DEFAULT_PROTOCOL; 
    this.protocol = protocol;
  }
  
  public void setProxyDomain(String paramString) {
    this.proxyDomain = paramString;
  }
  
  public void setProxyHost(String paramString) {
    this.proxyHost = paramString;
  }
  
  public void setProxyPassword(String paramString) {
    this.proxyPassword = paramString;
  }
  
  public void setProxyPort(int paramInt) {
    this.proxyPort = paramInt;
  }
  
  public void setProxyPreemptiveAuthenticationEnabled(boolean paramBoolean) {
    this.proxyPreemptiveAuthenticationEnabled = paramBoolean;
  }
  
  public void setProxyUsername(String paramString) {
    this.proxyUsername = paramString;
  }
  
  public void setProxyWorkstation(String paramString) {
    this.proxyWorkstation = paramString;
  }
  
  public void setRegion(Region paramRegion) {
    Region region = paramRegion;
    if (paramRegion == null)
      region = DEFAULT_REGION; 
    this.region = region;
  }
  
  public void setRetryPolicy(RetryPolicy paramRetryPolicy) {
    DefaultRetryPolicy defaultRetryPolicy;
    RetryPolicy retryPolicy = paramRetryPolicy;
    if (paramRetryPolicy == null)
      defaultRetryPolicy = RetryPolicy.DEFAULT_RETRY_POLICY; 
    this.retryPolicy = (RetryPolicy)defaultRetryPolicy;
  }
  
  public void setSocketBufferSizeInBytes(int paramInt) {
    this.socketBufferSizeInBytes = paramInt;
  }
  
  public void setSocketTimeoutInMillis(int paramInt) {
    boolean bool;
    if (paramInt >= 0) {
      bool = true;
    } else {
      bool = false;
    } 
    CheckUtils.checkArgument(bool, "socketTimeoutInMillis should not be negative.");
    this.socketTimeoutInMillis = paramInt;
  }
  
  public void setUploadSegmentPart(long paramLong) {
    this.uploadSegmentPart = paramLong;
  }
  
  public void setUserAgent(String paramString) {
    if (paramString == null) {
      this.userAgent = DEFAULT_USER_AGENT;
    } else {
      String str = DEFAULT_USER_AGENT;
      if (paramString.endsWith(str)) {
        this.userAgent = paramString;
      } else {
        this.userAgent = paramString + ", " + str;
      } 
    } 
  }
  
  public String toString() {
    return "BceClientConfiguration [ \n  userAgent=" + this.userAgent + ", \n  retryPolicy=" + this.retryPolicy + ", \n  localAddress=" + this.localAddress + ", \n  protocol=" + this.protocol + ", \n  proxyHost=" + this.proxyHost + ", \n  proxyPort=" + this.proxyPort + ", \n  proxyUsername=" + this.proxyUsername + ", \n  proxyPassword=" + this.proxyPassword + ", \n  proxyDomain=" + this.proxyDomain + ", \n  proxyWorkstation=" + this.proxyWorkstation + ", \n  proxyPreemptiveAuthenticationEnabled=" + this.proxyPreemptiveAuthenticationEnabled + ", \n  maxConnections=" + this.maxConnections + ", \n  socketTimeoutInMillis=" + this.socketTimeoutInMillis + ", \n  connectionTimeoutInMillis=" + this.connectionTimeoutInMillis + ", \n  socketBufferSizeInBytes=" + this.socketBufferSizeInBytes + ", \n  endpoint=" + this.endpoint + ", \n  region=" + this.region + ", \n  credentials=" + this.credentials + ", \n  uploadSegmentPart=" + this.uploadSegmentPart + ", \n  acceptEncoding=" + this.acceptEncoding + ", \n  keepAliveDuration=" + this.keepAliveDuration + "]\n";
  }
  
  public BceClientConfiguration withConnectionTimeoutInMillis(int paramInt) {
    setConnectionTimeoutInMillis(paramInt);
    return this;
  }
  
  public BceClientConfiguration withCredentials(BceCredentials paramBceCredentials) {
    setCredentials(paramBceCredentials);
    return this;
  }
  
  public BceClientConfiguration withEndpoint(String paramString) {
    setEndpoint(paramString);
    return this;
  }
  
  public BceClientConfiguration withLocalAddress(InetAddress paramInetAddress) {
    setLocalAddress(paramInetAddress);
    return this;
  }
  
  public BceClientConfiguration withMaxConnections(int paramInt) {
    setMaxConnections(paramInt);
    return this;
  }
  
  public BceClientConfiguration withProtocol(Protocol paramProtocol) {
    setProtocol(paramProtocol);
    return this;
  }
  
  public BceClientConfiguration withProxyDomain(String paramString) {
    setProxyDomain(paramString);
    return this;
  }
  
  public BceClientConfiguration withProxyHost(String paramString) {
    setProxyHost(paramString);
    return this;
  }
  
  public BceClientConfiguration withProxyPassword(String paramString) {
    setProxyPassword(paramString);
    return this;
  }
  
  public BceClientConfiguration withProxyPort(int paramInt) {
    setProxyPort(paramInt);
    return this;
  }
  
  public BceClientConfiguration withProxyPreemptiveAuthenticationEnabled(boolean paramBoolean) {
    setProxyPreemptiveAuthenticationEnabled(paramBoolean);
    return this;
  }
  
  public BceClientConfiguration withProxyUsername(String paramString) {
    setProxyUsername(paramString);
    return this;
  }
  
  public BceClientConfiguration withProxyWorkstation(String paramString) {
    setProxyWorkstation(paramString);
    return this;
  }
  
  public BceClientConfiguration withRegion(Region paramRegion) {
    setRegion(paramRegion);
    return this;
  }
  
  public BceClientConfiguration withRetryPolicy(RetryPolicy paramRetryPolicy) {
    setRetryPolicy(paramRetryPolicy);
    return this;
  }
  
  public BceClientConfiguration withSocketBufferSizeInBytes(int paramInt) {
    setSocketBufferSizeInBytes(paramInt);
    return this;
  }
  
  public BceClientConfiguration withSocketTimeoutInMillis(int paramInt) {
    setSocketTimeoutInMillis(paramInt);
    return this;
  }
  
  public BceClientConfiguration withUploadSegmentPart(Long paramLong) {
    setUploadSegmentPart(paramLong.longValue());
    return this;
  }
  
  public BceClientConfiguration withUserAgent(String paramString) {
    setUserAgent(paramString);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\BceClientConfiguration.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */