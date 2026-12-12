package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;

public class InitiateMultipartUploadRequest extends GenericObjectRequest {
  private ObjectMetadata objectMetadata = new ObjectMetadata();
  
  private String storageClass;
  
  public InitiateMultipartUploadRequest(String paramString1, String paramString2) {
    super(paramString1, paramString2);
  }
  
  public ObjectMetadata getObjectMetadata() {
    return this.objectMetadata;
  }
  
  public String getStorageClass() {
    return this.storageClass;
  }
  
  public void setObjectMetadata(ObjectMetadata paramObjectMetadata) {
    this.objectMetadata = paramObjectMetadata;
  }
  
  public void setStorageClass(String paramString) {
    this.storageClass = paramString;
  }
  
  public InitiateMultipartUploadRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public InitiateMultipartUploadRequest withKey(String paramString) {
    setKey(paramString);
    return this;
  }
  
  public InitiateMultipartUploadRequest withMetadata(ObjectMetadata paramObjectMetadata) {
    setObjectMetadata(paramObjectMetadata);
    return this;
  }
  
  public InitiateMultipartUploadRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
  
  public InitiateMultipartUploadRequest withStorageClass(String paramString) {
    setStorageClass(paramString);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\InitiateMultipartUploadRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */