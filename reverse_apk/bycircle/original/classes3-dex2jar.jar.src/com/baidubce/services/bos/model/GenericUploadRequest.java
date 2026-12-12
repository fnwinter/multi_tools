package com.baidubce.services.bos.model;

import com.baidubce.util.CheckUtils;

public abstract class GenericUploadRequest extends GenericObjectRequest {
  private String uploadId;
  
  public GenericUploadRequest() {}
  
  public GenericUploadRequest(String paramString1, String paramString2, String paramString3) {
    super(paramString1, paramString2);
    setUploadId(paramString3);
  }
  
  public String getUploadId() {
    return this.uploadId;
  }
  
  public void setUploadId(String paramString) {
    CheckUtils.isNotNull(paramString, "uploadId should not be null.");
    this.uploadId = paramString;
  }
  
  public abstract GenericUploadRequest withUploadId(String paramString);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\GenericUploadRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */