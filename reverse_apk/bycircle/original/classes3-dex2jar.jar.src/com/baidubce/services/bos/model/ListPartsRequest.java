package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;

public class ListPartsRequest extends GenericUploadRequest {
  private int maxParts = -1;
  
  private int partNumberMarker;
  
  public ListPartsRequest(String paramString1, String paramString2, String paramString3) {
    super(paramString1, paramString2, paramString3);
  }
  
  public int getMaxParts() {
    return this.maxParts;
  }
  
  public int getPartNumberMarker() {
    return this.partNumberMarker;
  }
  
  public void setMaxParts(int paramInt) {
    this.maxParts = paramInt;
  }
  
  public void setPartNumberMarker(int paramInt) {
    this.partNumberMarker = paramInt;
  }
  
  public ListPartsRequest withBucketName(String paramString) {
    setBucketName(paramString);
    return this;
  }
  
  public ListPartsRequest withKey(String paramString) {
    setKey(paramString);
    return this;
  }
  
  public ListPartsRequest withMaxParts(int paramInt) {
    this.maxParts = paramInt;
    return this;
  }
  
  public ListPartsRequest withPartNumberMarker(int paramInt) {
    setPartNumberMarker(paramInt);
    return this;
  }
  
  public ListPartsRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
  
  public ListPartsRequest withUploadId(String paramString) {
    setUploadId(paramString);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\ListPartsRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */