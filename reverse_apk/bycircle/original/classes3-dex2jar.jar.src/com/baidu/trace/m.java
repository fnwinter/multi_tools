package com.baidu.trace;

import com.baidu.trace.api.bos.BosGetObjectResponse;
import com.baidu.trace.api.bos.BosObjectResponse;
import com.baidu.trace.api.bos.BosPutObjectResponse;
import com.baidu.trace.api.bos.OnBosListener;

final class m implements Runnable {
  private int a;
  
  private OnBosListener b;
  
  private BosObjectResponse c;
  
  m(int paramInt, OnBosListener paramOnBosListener, BosObjectResponse paramBosObjectResponse) {}
  
  public final void run() {
    int i = this.a;
    if (i != 1) {
      if (i == 2)
        this.b.onGetObjectCallback((BosGetObjectResponse)this.c); 
      return;
    } 
    this.b.onPutObjectCallback((BosPutObjectResponse)this.c);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\m.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */