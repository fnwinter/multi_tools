package com.baidu.trace;

import android.content.Context;
import android.os.Handler;
import com.baidu.trace.api.fence.MonitoredStatusRequest;
import com.baidu.trace.api.fence.OnFenceListener;

final class aj implements Runnable {
  private Context a;
  
  private Handler b;
  
  private MonitoredStatusRequest c;
  
  private OnFenceListener d;
  
  aj(Context paramContext, Handler paramHandler, MonitoredStatusRequest paramMonitoredStatusRequest, OnFenceListener paramOnFenceListener) {}
  
  public final void run() {
    ae.-$$Nest$smb(this.a, this.b, this.c, this.d);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\aj.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */