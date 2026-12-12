package com.baidu.trace;

import android.content.Context;
import android.os.Handler;
import android.text.TextUtils;
import com.baidu.trace.api.fence.OnFenceListener;
import com.baidu.trace.api.fence.UpdateFenceRequest;

final class ag implements Runnable {
  private Context a;
  
  private Handler b;
  
  private UpdateFenceRequest c;
  
  private OnFenceListener d;
  
  private IService e;
  
  ag(Context paramContext, Handler paramHandler, UpdateFenceRequest paramUpdateFenceRequest, OnFenceListener paramOnFenceListener, IService paramIService) {}
  
  public final void run() {
    String str = ae.-$$Nest$sma(this.a, this.b, this.c, this.d);
    if (!TextUtils.isEmpty(str)) {
      IService iService = this.e;
      if (iService != null)
        try {
          iService.handleLocalFence(1, this.c.getFence().getFenceId(), str);
        } catch (Exception exception) {} 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\ag.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */