package com.baidu.trace;

import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import com.baidu.trace.b.f;
import com.baidu.trace.b.g;

public final class bm {
  private static final bm b = new bm();
  
  private Handler a;
  
  protected static bm a() {
    return b;
  }
  
  protected static void a(av paramav) {
    g.d = g.a();
    bf.a(paramav.a, paramav.b);
  }
  
  protected final void a(int paramInt) {
    Handler handler = this.a;
    if (handler == null)
      return; 
    Message message = handler.obtainMessage(32);
    message.arg1 = paramInt;
    message.sendToTarget();
  }
  
  protected final void a(Handler paramHandler) {
    this.a = paramHandler;
  }
  
  protected final void a(a parama) {
    g.d = g.a();
    b.a = parama.a;
    Handler handler = this.a;
    if (handler != null) {
      Message message = handler.obtainMessage(141);
      message.arg1 = 141;
      message.sendToTarget();
    } 
  }
  
  protected final void a(ae paramae) {
    Message message;
    ab.n = paramae.a;
    ab.o = paramae.i;
    ab.w = paramae.j;
    ab.q = paramae.c;
    ab.x = paramae.k;
    aa.a = paramae.k;
    if (Trace.a == 5 && ab.w > az.c)
      az.b = ab.w * 1000; 
    if (Trace.b == 30 && ab.q * 1000 >= az.b)
      bn.i = ab.q * 1000; 
    if (paramae.b >= 5)
      ab.p = paramae.b; 
    ab.r = paramae.d;
    ab.s = paramae.e;
    ab.t = paramae.f;
    ab.u = paramae.g;
    ab.v = paramae.h;
    g.d = g.a();
    if (1 == ab.n) {
      Handler handler = this.a;
      if (handler != null) {
        message = handler.obtainMessage(29);
      } else {
        return;
      } 
    } else if (2 == ab.n) {
      Handler handler = this.a;
      if (handler != null) {
        message = handler.obtainMessage(30);
        message.arg1 = 1242;
      } else {
        return;
      } 
    } else {
      Handler handler = this.a;
      if (handler != null) {
        message = handler.obtainMessage(30);
        message.arg1 = 1241;
        message.sendToTarget();
      } 
      return;
    } 
    message.sendToTarget();
  }
  
  protected final void a(bl parambl, long paramLong) {
    byte b3;
    g.d = g.a();
    byte[] arrayOfByte = f.a(parambl.a);
    byte b2 = 0;
    byte b1 = 0;
    while (true) {
      b3 = b1;
      if (b2 < bh.c.length) {
        b3 = b1;
        if (b2 < arrayOfByte.length) {
          bh.c[b2] = arrayOfByte[b2];
          b1++;
          b2++;
          continue;
        } 
      } 
      break;
    } 
    while (b3 < bh.c.length) {
      bh.c[b3] = 0;
      b3++;
    } 
    bh.d = parambl.c;
    bh.e = parambl.d;
    bh.b = parambl.b;
    bh.a = 1;
    if (bh.d == 1) {
      t.a(bh.e);
      bh.e = null;
    } 
    Handler handler = this.a;
    if (handler != null) {
      Message message = handler.obtainMessage(161);
      Bundle bundle = new Bundle();
      bundle.putByteArray("ak", bh.c);
      bundle.putInt("pushId", bh.b);
      bundle.putLong("timeStamp", paramLong);
      bundle.putByte("infoType", bh.d);
      bundle.putString("infoContent", bh.e);
      message.setData(bundle);
      message.sendToTarget();
    } 
  }
  
  protected final void a(t paramt) {
    g.d = g.a();
    if (this.a != null) {
      Message message;
      if (1 == paramt.a) {
        message = this.a.obtainMessage(28);
      } else if (2 == ((t)message).a) {
        message = this.a.obtainMessage(30);
        message.arg1 = 1242;
      } else {
        message = this.a.obtainMessage(30);
        message.arg1 = 1241;
        message.sendToTarget();
        return;
      } 
      message.sendToTarget();
      return;
    } 
  }
  
  protected final boolean b() {
    if (this.a == null)
      return false; 
    h.b();
    this.a.obtainMessage(31).sendToTarget();
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bm.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */