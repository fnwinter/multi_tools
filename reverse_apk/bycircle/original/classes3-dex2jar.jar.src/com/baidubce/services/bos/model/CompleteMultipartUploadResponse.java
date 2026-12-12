package com.baidubce.services.bos.model;

public class CompleteMultipartUploadResponse extends BosResponse {
  private String bucketName;
  
  private String eTag;
  
  private String key;
  
  private String location;
  
  public String getBucketName() {
    return this.bucketName;
  }
  
  public String getETag() {
    return this.eTag;
  }
  
  public String getKey() {
    return this.key;
  }
  
  public String getLocation() {
    return this.location;
  }
  
  public void setBucketName(String paramString) {
    this.bucketName = paramString;
  }
  
  public void setETag(String paramString) {
    this.eTag = paramString;
  }
  
  public void setKey(String paramString) {
    this.key = paramString;
  }
  
  public void setLocation(String paramString) {
    this.location = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\CompleteMultipartUploadResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */