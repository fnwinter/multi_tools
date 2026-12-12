package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;

public class ResponseHeaderOverrides extends AbstractBceRequest {
  private static final String[] PARAMETER_ORDER = new String[] { "responseCacheControl", "responseContentDisposition", "responseContentEncoding", "responseContentLanguage", "responseContentType", "responseExpires" };
  
  public static final String RESPONSE_HEADER_CACHE_CONTROL = "responseCacheControl";
  
  public static final String RESPONSE_HEADER_CONTENT_DISPOSITION = "responseContentDisposition";
  
  public static final String RESPONSE_HEADER_CONTENT_ENCODING = "responseContentEncoding";
  
  public static final String RESPONSE_HEADER_CONTENT_LANGUAGE = "responseContentLanguage";
  
  public static final String RESPONSE_HEADER_CONTENT_TYPE = "responseContentType";
  
  public static final String RESPONSE_HEADER_EXPIRES = "responseExpires";
  
  private String cacheControl;
  
  private String contentDisposition;
  
  private String contentEncoding;
  
  private String contentLanguage;
  
  private String contentType;
  
  private String expires;
  
  public String getCacheControl() {
    return this.cacheControl;
  }
  
  public String getContentDisposition() {
    return this.contentDisposition;
  }
  
  public String getContentEncoding() {
    return this.contentEncoding;
  }
  
  public String getContentLanguage() {
    return this.contentLanguage;
  }
  
  public String getContentType() {
    return this.contentType;
  }
  
  public String getExpires() {
    return this.expires;
  }
  
  public void setCacheControl(String paramString) {
    this.cacheControl = paramString;
  }
  
  public void setContentDisposition(String paramString) {
    this.contentDisposition = paramString;
  }
  
  public void setContentEncoding(String paramString) {
    this.contentEncoding = paramString;
  }
  
  public void setContentLanguage(String paramString) {
    this.contentLanguage = paramString;
  }
  
  public void setContentType(String paramString) {
    this.contentType = paramString;
  }
  
  public void setExpires(String paramString) {
    this.expires = paramString;
  }
  
  public ResponseHeaderOverrides withCacheControl(String paramString) {
    setCacheControl(paramString);
    return this;
  }
  
  public ResponseHeaderOverrides withContentDisposition(String paramString) {
    setContentDisposition(paramString);
    return this;
  }
  
  public ResponseHeaderOverrides withContentEncoding(String paramString) {
    setContentEncoding(paramString);
    return this;
  }
  
  public ResponseHeaderOverrides withContentLanguage(String paramString) {
    setContentLanguage(paramString);
    return this;
  }
  
  public ResponseHeaderOverrides withContentType(String paramString) {
    setContentType(paramString);
    return this;
  }
  
  public ResponseHeaderOverrides withExpires(String paramString) {
    setExpires(paramString);
    return this;
  }
  
  public ResponseHeaderOverrides withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\ResponseHeaderOverrides.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */