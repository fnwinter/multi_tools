package com.baidubce.services.bos.model;

import com.baidubce.BceResponseMetadata;

public class BosResponseMetadata extends BceResponseMetadata {
  private String debugId;
  
  private Long nextAppendOffset;
  
  public String getBosDebugId() {
    return this.debugId;
  }
  
  public Long getNextAppendOffset() {
    return this.nextAppendOffset;
  }
  
  public void setBosDebugId(String paramString) {
    this.debugId = paramString;
  }
  
  public void setNextAppendOffset(Long paramLong) {
    this.nextAppendOffset = paramLong;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\BosResponseMetadata.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */