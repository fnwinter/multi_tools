package com.baidubce.model;

import com.baidubce.BceResponseMetadata;

public class AbstractBceResponse {
  protected BceResponseMetadata metadata = new BceResponseMetadata();
  
  public BceResponseMetadata getMetadata() {
    return this.metadata;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\model\AbstractBceResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */