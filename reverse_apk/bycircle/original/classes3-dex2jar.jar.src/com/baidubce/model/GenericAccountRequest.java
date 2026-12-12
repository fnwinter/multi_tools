package com.baidubce.model;

import com.baidubce.auth.BceCredentials;

public class GenericAccountRequest extends AbstractBceRequest {
  public GenericAccountRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\model\GenericAccountRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */