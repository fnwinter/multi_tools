package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;

public class ListObjectsRequest extends GenericBucketRequest {
  private String delimiter;
  
  private String marker;
  
  private int maxKeys = -1;
  
  private String prefix;
  
  public ListObjectsRequest(String paramString) {
    this(paramString, (String)null);
  }
  
  public ListObjectsRequest(String paramString1, String paramString2) {
    super(paramString1);
    this.prefix = paramString2;
  }
  
  public String getDelimiter() {
    return this.delimiter;
  }
  
  public String getMarker() {
    return this.marker;
  }
  
  public int getMaxKeys() {
    return this.maxKeys;
  }
  
  public String getPrefix() {
    return this.prefix;
  }
  
  public void setDelimiter(String paramString) {
    this.delimiter = paramString;
  }
  
  public void setMarker(String paramString) {
    this.marker = paramString;
  }
  
  public void setMaxKeys(int paramInt) {
    this.maxKeys = paramInt;
  }
  
  public void setPrefix(String paramString) {
    this.prefix = paramString;
  }
  
  public ListObjectsRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public ListObjectsRequest withDelimiter(String paramString) {
    setDelimiter(paramString);
    return this;
  }
  
  public ListObjectsRequest withMarker(String paramString) {
    setMarker(paramString);
    return this;
  }
  
  public ListObjectsRequest withMaxKeys(int paramInt) {
    setMaxKeys(paramInt);
    return this;
  }
  
  public ListObjectsRequest withPrefix(String paramString) {
    setPrefix(paramString);
    return this;
  }
  
  public ListObjectsRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\ListObjectsRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */