package com.baidu.trace;

import com.baidu.trace.api.bos.BosPutObjectResponse;
import com.baidu.trace.api.bos.OnBosListener;

final class n implements Runnable {
  private OnBosListener a;
  
  private BosPutObjectResponse b;
  
  n(OnBosListener paramOnBosListener, BosPutObjectResponse paramBosPutObjectResponse) {}
  
  public final void run() {
    this.a.onPutObjectCallback(this.b);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\n.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */