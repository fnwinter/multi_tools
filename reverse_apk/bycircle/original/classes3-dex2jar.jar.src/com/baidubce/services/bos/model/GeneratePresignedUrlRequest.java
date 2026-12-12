package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.http.HttpMethodName;
import com.baidubce.model.AbstractBceRequest;
import java.util.HashMap;
import java.util.Map;

public class GeneratePresignedUrlRequest extends AbstractBceRequest {
  private String bucketName;
  
  private String contentMd5;
  
  private String contentType;
  
  private int expirationInSeconds = -1;
  
  private String key;
  
  private HttpMethodName method;
  
  private Map<String, String> requestHeaders = new HashMap<>();
  
  private Map<String, String> requestParameters = new HashMap<>();
  
  private ResponseHeaderOverrides responseHeaders;
  
  public GeneratePresignedUrlRequest(String paramString1, String paramString2) {
    this(paramString1, paramString2, HttpMethodName.GET);
  }
  
  public GeneratePresignedUrlRequest(String paramString1, String paramString2, HttpMethodName paramHttpMethodName) {
    this.bucketName = paramString1;
    this.key = paramString2;
    this.method = paramHttpMethodName;
  }
  
  public void addRequestHeaders(String paramString1, String paramString2) {
    this.requestHeaders.put(paramString1, paramString2);
  }
  
  public void addRequestParameter(String paramString1, String paramString2) {
    this.requestParameters.put(paramString1, paramString2);
  }
  
  public String getBucketName() {
    return this.bucketName;
  }
  
  public String getContentMd5() {
    return this.contentMd5;
  }
  
  public String getContentType() {
    return this.contentType;
  }
  
  public int getExpiration() {
    return this.expirationInSeconds;
  }
  
  public String getKey() {
    return this.key;
  }
  
  public HttpMethodName getMethod() {
    return this.method;
  }
  
  public Map<String, String> getRequestHeaders() {
    return this.requestHeaders;
  }
  
  public Map<String, String> getRequestParameters() {
    return this.requestParameters;
  }
  
  public ResponseHeaderOverrides getResponseHeaders() {
    return this.responseHeaders;
  }
  
  public void setBucketName(String paramString) {
    this.bucketName = paramString;
  }
  
  public void setContentMd5(String paramString) {
    this.contentMd5 = paramString;
  }
  
  public void setContentType(String paramString) {
    this.contentType = paramString;
  }
  
  public void setExpiration(int paramInt) {
    this.expirationInSeconds = paramInt;
  }
  
  public void setKey(String paramString) {
    this.key = paramString;
  }
  
  public void setMethod(HttpMethodName paramHttpMethodName) {
    this.method = paramHttpMethodName;
  }
  
  public void setResponseHeaders(ResponseHeaderOverrides paramResponseHeaderOverrides) {
    this.responseHeaders = paramResponseHeaderOverrides;
  }
  
  public GeneratePresignedUrlRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public GeneratePresignedUrlRequest withContentMd5(String paramString) {
    this.contentMd5 = paramString;
    return this;
  }
  
  public GeneratePresignedUrlRequest withContentType(String paramString) {
    setContentType(paramString);
    return this;
  }
  
  public GeneratePresignedUrlRequest withExpiration(int paramInt) {
    setExpiration(paramInt);
    return this;
  }
  
  public GeneratePresignedUrlRequest withKey(String paramString) {
    setKey(paramString);
    return this;
  }
  
  public GeneratePresignedUrlRequest withMethod(HttpMethodName paramHttpMethodName) {
    setMethod(paramHttpMethodName);
    return this;
  }
  
  public GeneratePresignedUrlRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
  
  public GeneratePresignedUrlRequest withResponseHeaders(ResponseHeaderOverrides paramResponseHeaderOverrides) {
    setResponseHeaders(paramResponseHeaderOverrides);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\GeneratePresignedUrlRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */