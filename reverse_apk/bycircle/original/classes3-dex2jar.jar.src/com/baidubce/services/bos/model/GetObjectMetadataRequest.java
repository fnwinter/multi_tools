package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;

public class GetObjectMetadataRequest extends GenericObjectRequest {
  public GetObjectMetadataRequest(String paramString1, String paramString2) {
    super(paramString1, paramString2);
  }
  
  public GetObjectMetadataRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public GetObjectMetadataRequest withKey(String paramString) {
    setKey(paramString);
    return this;
  }
  
  public GetObjectMetadataRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\GetObjectMetadataRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */