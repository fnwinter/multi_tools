package com.baidubce.services.bos.model;

public class AppendObjectResponse extends PutObjectResponse {
  private String contentMd5;
  
  private Long nextAppendOffset;
  
  public String getContentMd5() {
    return this.contentMd5;
  }
  
  public Long getNextAppendOffset() {
    return this.nextAppendOffset;
  }
  
  public void setContentMd5(String paramString) {
    this.contentMd5 = paramString;
  }
  
  public void setNextAppendOffset(Long paramLong) {
    this.nextAppendOffset = paramLong;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\AppendObjectResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */