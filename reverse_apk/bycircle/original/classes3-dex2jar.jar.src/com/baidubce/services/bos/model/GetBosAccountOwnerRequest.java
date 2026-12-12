package com.baidubce.services.bos.model;

import com.baidubce.auth.BceCredentials;
import com.baidubce.model.AbstractBceRequest;

public class GetBosAccountOwnerRequest extends AbstractBceRequest {
  public GetBosAccountOwnerRequest withRequestCredentials(BceCredentials paramBceCredentials) {
    setRequestCredentials(paramBceCredentials);
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\GetBosAccountOwnerRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */