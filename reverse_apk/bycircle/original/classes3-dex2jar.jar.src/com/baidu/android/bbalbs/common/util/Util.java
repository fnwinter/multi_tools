package com.baidu.android.bbalbs.common.util;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Process;
import android.text.TextUtils;
import com.baidu.bbalbscesium.m.c;

public final class Util {
  private static final boolean a = false;
  
  private static final String b = "Util";
  
  public static boolean hasOtherServiceRuninMyPid(Context paramContext, String paramString) {
    for (ActivityManager.RunningServiceInfo runningServiceInfo : ((ActivityManager)paramContext.getApplicationContext().getSystemService("activity")).getRunningServices(100)) {
      if (runningServiceInfo.pid == Process.myPid() && !TextUtils.equals(runningServiceInfo.service.getClassName(), paramString))
        return true; 
    } 
    return false;
  }
  
  public static String toHexString(byte[] paramArrayOfbyte, String paramString, boolean paramBoolean) {
    return c.a(paramArrayOfbyte, paramString, paramBoolean);
  }
  
  public static String toMd5(byte[] paramArrayOfbyte, boolean paramBoolean) {
    return c.a(paramArrayOfbyte, paramBoolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\android\bbalbs\commo\\util\Util.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */