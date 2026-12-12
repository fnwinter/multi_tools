package com.baidu.trace;

import com.baidu.trace.b.h;

final class bj extends Thread {
  private h.a a;
  
  bj(h.a parama) {}
  
  public final void run() {
    // Byte code:
    //   0: aload_0
    //   1: monitorenter
    //   2: aload_0
    //   3: ldc2_w 10000
    //   6: invokevirtual wait : (J)V
    //   9: goto -> 16
    //   12: astore_1
    //   13: goto -> 58
    //   16: aload_0
    //   17: monitorexit
    //   18: getstatic com/baidu/trace/b/h$a.a : Lcom/baidu/trace/b/h$a;
    //   21: aload_0
    //   22: getfield a : Lcom/baidu/trace/b/h$a;
    //   25: if_acmpne -> 38
    //   28: getstatic com/baidu/trace/bi.a : I
    //   31: ifle -> 57
    //   34: invokestatic e : ()V
    //   37: return
    //   38: getstatic com/baidu/trace/b/h$a.b : Lcom/baidu/trace/b/h$a;
    //   41: aload_0
    //   42: getfield a : Lcom/baidu/trace/b/h$a;
    //   45: if_acmpne -> 57
    //   48: getstatic com/baidu/trace/bi.b : I
    //   51: ifle -> 57
    //   54: invokestatic e : ()V
    //   57: return
    //   58: aload_0
    //   59: monitorexit
    //   60: aload_1
    //   61: athrow
    //   62: astore_1
    //   63: goto -> 16
    // Exception table:
    //   from	to	target	type
    //   2	9	62	java/lang/InterruptedException
    //   2	9	12	finally
    //   16	18	12	finally
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bj.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */