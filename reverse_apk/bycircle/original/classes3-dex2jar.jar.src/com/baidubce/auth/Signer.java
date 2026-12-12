package com.baidubce.auth;

import com.baidubce.internal.InternalRequest;

public interface Signer {
  void sign(InternalRequest paramInternalRequest, BceCredentials paramBceCredentials);
  
  void sign(InternalRequest paramInternalRequest, BceCredentials paramBceCredentials, SignOptions paramSignOptions);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\auth\Signer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */