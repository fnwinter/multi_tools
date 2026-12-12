package com.baidu.trace.a;

import android.content.Context;
import android.os.Handler;
import com.baidu.trace.bg;
import java.io.DataInputStream;

public final class h extends Thread {
  private Context a;
  
  private Handler b;
  
  private boolean c = true;
  
  private DataInputStream d = null;
  
  public h(Context paramContext, Handler paramHandler) {
    this.a = paramContext;
    this.b = paramHandler;
  }
  
  public final void a() {
    this.c = false;
  }
  
  public final void run() {
    while (this.c) {
      byte b;
      Handler handler;
      if (d.a(this.a)) {
        try {
          DataInputStream dataInputStream = a.c();
          this.d = dataInputStream;
          if (dataInputStream == null || bg.a(dataInputStream)) {
            this.d = null;
            continue;
          } 
          Exception exception = new Exception();
          this();
          throw exception;
        } catch (Exception exception) {
          if (!this.c)
            return; 
          this.c = false;
          handler = this.b;
          if (handler != null) {
            b = 4;
          } else {
            continue;
          } 
        } 
      } else {
        this.c = false;
        handler = this.b;
        if (handler != null) {
          b = 19;
        } else {
          continue;
        } 
      } 
      handler.obtainMessage(b).sendToTarget();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\a\h.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */