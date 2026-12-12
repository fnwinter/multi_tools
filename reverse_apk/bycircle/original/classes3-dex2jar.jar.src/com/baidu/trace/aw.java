package com.baidu.trace;

import android.content.ComponentName;
import android.content.ServiceConnection;
import android.os.IBinder;
import java.io.PrintWriter;
import java.io.StringWriter;

final class aw implements ServiceConnection {
  private LBSTraceClient a;
  
  aw(LBSTraceClient paramLBSTraceClient) {}
  
  public final void onServiceConnected(ComponentName paramComponentName, IBinder paramIBinder) {
    LBSTraceClient.-$$Nest$fputd(this.a, IService.Stub.asInterface(paramIBinder));
    boolean bool2 = false;
    boolean bool1 = bool2;
    try {
      LBSTraceClient.ClientListener clientListener = LBSTraceClient.-$$Nest$fgete(this.a);
      if (clientListener == null) {
        if (LBSTraceClient.-$$Nest$fgeth(this.a) != null)
          LBSTraceClient.-$$Nest$fgeth(this.a).onBindServiceCallback(0, "成功"); 
        return;
      } 
      bool1 = bool2;
      LBSTraceClient.-$$Nest$fgetd(this.a).registerListener(LBSTraceClient.-$$Nest$fgete(this.a));
      if (LBSTraceClient.-$$Nest$fgeth(this.a) != null) {
        LBSTraceClient.-$$Nest$fgeth(this.a).onBindServiceCallback(0, "成功");
        return;
      } 
    } catch (Exception exception) {
      bool1 = bool2;
      StringWriter stringWriter = new StringWriter();
      bool1 = bool2;
      this();
      bool1 = bool2;
      PrintWriter printWriter = new PrintWriter();
      bool1 = bool2;
      this(stringWriter);
      bool1 = bool2;
      exception.printStackTrace(printWriter);
      bool1 = bool2;
      String str = stringWriter.toString();
      bool1 = bool2;
      StringBuilder stringBuilder = new StringBuilder();
      bool1 = bool2;
      this("register client listener failed, Exception : ");
      bool1 = bool2;
      g.a("BaiduTraceSDK", stringBuilder.append(str).toString());
      bool1 = true;
      if (LBSTraceClient.-$$Nest$fgeth(this.a) != null)
        LBSTraceClient.-$$Nest$fgeth(this.a).onBindServiceCallback(1, "失败"); 
    } finally {}
  }
  
  public final void onServiceDisconnected(ComponentName paramComponentName) {
    LBSTraceClient.-$$Nest$fputd(this.a, null);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\aw.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */