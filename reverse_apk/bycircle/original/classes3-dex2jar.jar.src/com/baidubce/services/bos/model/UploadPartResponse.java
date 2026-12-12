package com.baidubce.services.bos.model;

public class UploadPartResponse {
  private String eTag;
  
  private int partNumber;
  
  public String getETag() {
    return this.eTag;
  }
  
  public PartETag getPartETag() {
    return new PartETag(this.partNumber, this.eTag);
  }
  
  public int getPartNumber() {
    return this.partNumber;
  }
  
  public void setETag(String paramString) {
    this.eTag = paramString;
  }
  
  public void setPartNumber(int paramInt) {
    this.partNumber = paramInt;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\UploadPartResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */