package com.baidu.trace;

import android.content.Context;
import com.baidu.trace.b.g;

final class bc implements Runnable {
  private Context a;
  
  private az b;
  
  bc(az paramaz, Context paramContext) {}
  
  public final void run() {
    if (az.-$$Nest$fgetj(this.b) == null)
      az.-$$Nest$fputj(this.b, new ap(this.a)); 
    if (g.d(this.a) && az.-$$Nest$fgetj(this.b).a(2000)) {
      this.b.e();
      return;
    } 
    g.a("BaiduTraceSDK", "Need ACCESS_FINE_LOCATION permission to get gps information");
    this.b.d();
    if (3 != ap.a)
      az.-$$Nest$fgetj(this.b).a(3, "未授予GPS定位所需权限"); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\bc.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */