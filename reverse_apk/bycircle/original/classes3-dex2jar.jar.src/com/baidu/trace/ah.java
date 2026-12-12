package com.baidu.trace;

import android.content.Context;
import android.os.Handler;
import android.text.TextUtils;
import com.baidu.trace.api.fence.DeleteFenceRequest;
import com.baidu.trace.api.fence.OnFenceListener;

final class ah implements Runnable {
  private Context a;
  
  private Handler b;
  
  private DeleteFenceRequest c;
  
  private OnFenceListener d;
  
  private IService e;
  
  ah(Context paramContext, Handler paramHandler, DeleteFenceRequest paramDeleteFenceRequest, OnFenceListener paramOnFenceListener, IService paramIService) {}
  
  public final void run() {
    StringBuffer stringBuffer = new StringBuffer();
    boolean bool = ae.-$$Nest$sma(this.a, this.b, this.c, stringBuffer, this.d);
    if (this.e != null && (this.c.getFenceIds() == null || !TextUtils.isEmpty(stringBuffer.toString())))
      try {
        if (this.c.getFenceIds() != null) {
          this.e.handleLocalFence(2, 0L, stringBuffer.substring(0, stringBuffer.length() - 1));
        } else if (bool) {
          this.e.handleLocalFence(3, 0L, null);
        } 
      } catch (Exception exception) {} 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\ah.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */