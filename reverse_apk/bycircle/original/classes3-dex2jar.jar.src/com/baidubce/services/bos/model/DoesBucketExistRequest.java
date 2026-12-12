package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;

public class DoesBucketExistRequest extends GenericBucketRequest {
  public DoesBucketExistRequest(String paramString) {
    super(paramString);
  }
  
  public DoesBucketExistRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public DoesBucketExistRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\DoesBucketExistRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */