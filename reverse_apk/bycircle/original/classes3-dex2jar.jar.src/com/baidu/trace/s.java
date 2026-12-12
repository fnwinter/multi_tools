package com.baidu.trace;

import android.content.Context;
import android.os.Build;
import com.baidu.lbsapi.auth.tracesdk.LBSAuthManager;
import com.baidu.trace.b.g;

public final class s {
  protected static String a;
  
  protected static String b;
  
  protected static String c;
  
  protected static String d;
  
  private static boolean e = false;
  
  protected static void a(Context paramContext, LBSAuthManager paramLBSAuthManager) {
    if (e)
      return; 
    String str = Build.VERSION.RELEASE;
    a = "android" + str;
    b = "3.2.2";
    c = paramLBSAuthManager.getCUID();
    d = g.b(paramContext);
    paramLBSAuthManager.getKey();
    paramLBSAuthManager.getMCode();
    e = true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\s.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */