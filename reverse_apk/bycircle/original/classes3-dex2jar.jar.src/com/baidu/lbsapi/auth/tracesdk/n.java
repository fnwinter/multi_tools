package com.baidu.lbsapi.auth.tracesdk;

import android.os.Handler;
import android.os.Looper;

class n extends Thread {
  Handler a = null;
  
  private Object b = new Object();
  
  private boolean c = false;
  
  n() {}
  
  n(String paramString) {
    super(paramString);
  }
  
  public void a() {
    if (a.a)
      a.a("Looper thread quit()"); 
    this.a.getLooper().quit();
  }
  
  public void b() {
    Object object = this.b;
    /* monitor enter ClassFileLocalVariableReferenceExpression{type=ObjectType{java/lang/Object}, name=null} */
    try {
      if (!this.c)
        this.b.wait(); 
    } catch (InterruptedException interruptedException) {
      interruptedException.printStackTrace();
    } finally {
      Exception exception;
    } 
    /* monitor exit ClassFileLocalVariableReferenceExpression{type=ObjectType{java/lang/Object}, name=null} */
  }
  
  public void c() {
    synchronized (this.b) {
      this.c = true;
      this.b.notifyAll();
      return;
    } 
  }
  
  public void run() {
    Looper.prepare();
    this.a = new Handler();
    if (a.a)
      a.a("new Handler() finish!!"); 
    Looper.loop();
    if (a.a)
      a.a("LooperThread run() thread id:" + String.valueOf(Thread.currentThread().getId())); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\n.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */