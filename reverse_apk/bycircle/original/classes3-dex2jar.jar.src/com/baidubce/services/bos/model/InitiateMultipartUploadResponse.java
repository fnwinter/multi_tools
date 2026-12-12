package com.baidubce.services.bos.model;

public class InitiateMultipartUploadResponse extends BosResponse {
  private String bucketName;
  
  private String key;
  
  private String uploadId;
  
  public String getBucketName() {
    return this.bucketName;
  }
  
  public String getKey() {
    return this.key;
  }
  
  public String getUploadId() {
    return this.uploadId;
  }
  
  public void setBucketName(String paramString) {
    this.bucketName = paramString;
  }
  
  public void setKey(String paramString) {
    this.key = paramString;
  }
  
  public void setUploadId(String paramString) {
    this.uploadId = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\InitiateMultipartUploadResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */