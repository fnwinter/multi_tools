package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;

public class AbortMultipartUploadRequest extends GenericUploadRequest {
  public AbortMultipartUploadRequest(String paramString1, String paramString2, String paramString3) {
    super(paramString1, paramString2, paramString3);
  }
  
  public AbortMultipartUploadRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public AbortMultipartUploadRequest withKey(String paramString) {
    setKey(paramString);
    return this;
  }
  
  public AbortMultipartUploadRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
  
  public AbortMultipartUploadRequest withUploadId(String paramString) {
    setUploadId(paramString);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\AbortMultipartUploadRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */