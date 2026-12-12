package com.baidu.trace;

import com.baidu.trace.api.bos.BosGetObjectResponse;
import com.baidu.trace.api.bos.OnBosListener;

final class l implements Runnable {
  private OnBosListener a;
  
  private BosGetObjectResponse b;
  
  l(OnBosListener paramOnBosListener, BosGetObjectResponse paramBosGetObjectResponse) {}
  
  public final void run() {
    this.a.onGetObjectCallback(this.b);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\l.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */