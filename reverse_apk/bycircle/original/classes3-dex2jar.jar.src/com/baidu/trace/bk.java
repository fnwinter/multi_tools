package com.baidu.trace;

import android.os.Handler;

final class bk extends Thread {
  private Handler a;
  
  bk(Handler paramHandler) {}
  
  public final void run() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: ldc2_w 10000
    //   6: invokevirtual wait : (J)V
    //   9: goto -> 16
    //   12: astore_1
    //   13: goto -> 57
    //   16: aload_0
    //   17: monitorexit
    //   18: getstatic com/baidu/trace/bn.f : I
    //   21: ifle -> 52
    //   24: aload_0
    //   25: getfield a : Landroid/os/Handler;
    //   28: astore_1
    //   29: aload_1
    //   30: ifnull -> 52
    //   33: aload_1
    //   34: sipush #141
    //   37: invokevirtual obtainMessage : (I)Landroid/os/Message;
    //   40: astore_1
    //   41: aload_1
    //   42: sipush #141
    //   45: putfield arg1 : I
    //   48: aload_1
    //   49: invokevirtual sendToTarget : ()V
    //   52: iconst_0
    //   53: putstatic com/baidu/trace/bn.f : I
    //   56: return
    //   57: aload_0
    //   58: monitorexit
    //   59: aload_1
    //   60: athrow
    //   61: astore_1
    //   62: goto -> 16
    // Exception table:
    //   from	to	target	type
    //   2	9	61	java/lang/InterruptedException
    //   2	9	12	finally
    //   16	18	12	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bk.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */