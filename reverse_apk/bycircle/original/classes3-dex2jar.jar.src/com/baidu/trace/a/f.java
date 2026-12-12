package com.baidu.trace.a;

import android.content.Context;
import android.os.Handler;

public final class f extends Thread {
  private Context a;
  
  private Handler b;
  
  private boolean c = true;
  
  private int d = 10;
  
  public f(Context paramContext, Handler paramHandler) {
    this.a = paramContext;
    this.b = paramHandler;
  }
  
  public final void a() {
    this.c = false;
  }
  
  public final void b() {
    a.e();
    this.d--;
    try {
      sleep(6000L);
    } catch (InterruptedException interruptedException) {}
  }
  
  public final void run() {
    while (this.c) {
      if (d.a(this.a)) {
        g g = new g(this);
        a.a(a.a.a, g);
        continue;
      } 
      this.c = false;
      Handler handler = this.b;
      if (handler != null)
        handler.obtainMessage(19).sendToTarget(); 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\a\f.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */