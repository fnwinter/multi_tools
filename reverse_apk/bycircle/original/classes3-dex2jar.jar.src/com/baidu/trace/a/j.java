package com.baidu.trace.a;

import android.content.Context;
import android.os.Handler;
import com.baidu.trace.b.g;
import com.baidu.trace.b.h;
import com.baidu.trace.bi;

public final class j extends Thread {
  private Context a;
  
  private Handler b;
  
  private byte[] c;
  
  private h.a d;
  
  public j(Context paramContext, Handler paramHandler, byte[] paramArrayOfbyte, h.a parama) {
    this.a = paramContext;
    this.b = paramHandler;
    this.c = paramArrayOfbyte;
    this.d = parama;
  }
  
  public final void run() {
    if (d.a(this.a)) {
      byte[] arrayOfByte = this.c;
      if (arrayOfByte != null && arrayOfByte.length > 0) {
        if (this.d != null) {
          if (h.a.a == this.d) {
            bi.a = g.a();
          } else if (h.a.b == this.d) {
            bi.b = g.a();
          } 
          bi.a(this.d);
        } 
        a.a(this.c, this.b);
      } 
      this.c = null;
      return;
    } 
    Handler handler = this.b;
    if (handler != null)
      handler.obtainMessage(19).sendToTarget(); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\a\j.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */