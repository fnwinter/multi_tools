package com.baidu.trace.a;

import android.os.Handler;

public final class i extends Thread {
  private Handler a;
  
  private boolean b = true;
  
  public i(Handler paramHandler) {
    this.a = paramHandler;
  }
  
  public final void a() {
    this.b = false;
  }
  
  public final void run() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: ldc2_w 15000
    //   6: invokevirtual wait : (J)V
    //   9: goto -> 16
    //   12: astore_1
    //   13: goto -> 44
    //   16: aload_0
    //   17: monitorexit
    //   18: aload_0
    //   19: getfield a : Landroid/os/Handler;
    //   22: astore_1
    //   23: aload_1
    //   24: ifnull -> 43
    //   27: aload_0
    //   28: getfield b : Z
    //   31: ifeq -> 43
    //   34: aload_1
    //   35: bipush #24
    //   37: invokevirtual obtainMessage : (I)Landroid/os/Message;
    //   40: invokevirtual sendToTarget : ()V
    //   43: return
    //   44: aload_0
    //   45: monitorexit
    //   46: aload_1
    //   47: athrow
    //   48: astore_1
    //   49: goto -> 16
    // Exception table:
    //   from	to	target	type
    //   2	9	48	java/lang/InterruptedException
    //   2	9	12	finally
    //   16	18	12	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\a\i.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */