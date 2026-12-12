package com.baidu.trace;

import android.content.Context;
import android.os.Handler;
import android.text.TextUtils;
import com.baidu.trace.api.fence.CreateFenceRequest;
import com.baidu.trace.api.fence.OnFenceListener;

final class af implements Runnable {
  private Context a;
  
  private Handler b;
  
  private CreateFenceRequest c;
  
  private OnFenceListener d;
  
  private IService e;
  
  af(Context paramContext, Handler paramHandler, CreateFenceRequest paramCreateFenceRequest, OnFenceListener paramOnFenceListener, IService paramIService) {}
  
  public final void run() {
    String str = ae.-$$Nest$sma(this.a, this.b, this.c.getTag(), this.c.getFence(), this.d);
    if (!TextUtils.isEmpty(str)) {
      IService iService = this.e;
      if (iService != null)
        try {
          iService.handleLocalFence(0, this.c.getFence().getFenceId(), str);
        } catch (Exception exception) {} 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\af.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */