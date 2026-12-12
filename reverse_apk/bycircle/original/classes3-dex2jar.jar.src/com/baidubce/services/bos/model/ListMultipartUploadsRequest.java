package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;

public class ListMultipartUploadsRequest extends GenericBucketRequest {
  private String delimiter;
  
  private String keyMarker;
  
  private int maxUploads = -1;
  
  private String prefix;
  
  public ListMultipartUploadsRequest(String paramString) {
    this(paramString, (String)null);
  }
  
  public ListMultipartUploadsRequest(String paramString1, String paramString2) {
    super(paramString1);
    this.prefix = paramString2;
  }
  
  public String getDelimiter() {
    return this.delimiter;
  }
  
  public String getKeyMarker() {
    return this.keyMarker;
  }
  
  public int getMaxUploads() {
    return this.maxUploads;
  }
  
  public String getPrefix() {
    return this.prefix;
  }
  
  public void setDelimiter(String paramString) {
    this.delimiter = paramString;
  }
  
  public void setKeyMarker(String paramString) {
    this.keyMarker = paramString;
  }
  
  public void setMaxUploads(int paramInt) {
    this.maxUploads = paramInt;
  }
  
  public void setPrefix(String paramString) {
    this.prefix = paramString;
  }
  
  public ListMultipartUploadsRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public ListMultipartUploadsRequest withDelimiter(String paramString) {
    setDelimiter(paramString);
    return this;
  }
  
  public ListMultipartUploadsRequest withKeyMarker(String paramString) {
    this.keyMarker = paramString;
    return this;
  }
  
  public ListMultipartUploadsRequest withMaxUploads(int paramInt) {
    this.maxUploads = paramInt;
    return this;
  }
  
  public ListMultipartUploadsRequest withPrefix(String paramString) {
    setPrefix(paramString);
    return this;
  }
  
  public ListMultipartUploadsRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\ListMultipartUploadsRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */