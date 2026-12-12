package com.baidubce.model;

import com.baidubce.auth.BceCredentials;

public abstract class AbstractBceRequest {
  private BceCredentials credentials;
  
  public BceCredentials getRequestCredentials() {
    return this.credentials;
  }
  
  public void setRequestCredentials(BceCredentials paramBceCredentials) {
    this.credentials = paramBceCredentials;
  }
  
  public abstract AbstractBceRequest withRequestCredentials(BceCredentials paramBceCredentials);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\model\AbstractBceRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */