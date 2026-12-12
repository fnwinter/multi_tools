package com.liulishuo.okdownload.core.exception;

import java.io.IOException;

public class NetworkPolicyException extends IOException {
  public NetworkPolicyException() {
    super("Only allows downloading this task on the wifi network type!");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\exception\NetworkPolicyException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */