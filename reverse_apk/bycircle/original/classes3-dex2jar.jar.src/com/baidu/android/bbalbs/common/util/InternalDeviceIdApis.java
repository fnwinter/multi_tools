package com.baidu.android.bbalbs.common.util;

import android.content.Context;
import com.baidu.bbalbscesium.h;

public class InternalDeviceIdApis {
  private static h a(Context paramContext) {
    DeviceId.getCUID(paramContext);
    return DeviceId.a(paramContext).b();
  }
  
  public static String getSelfC270Ids(Context paramContext) {
    h.a a = a(paramContext).b();
    return (a != null) ? a.d() : null;
  }
  
  public static TargetPackageCuidV270Info getTargetPackageCuid270Info(Context paramContext, String paramString) {
    h h = a(paramContext);
    TargetPackageCuidV270Info targetPackageCuidV270Info = new TargetPackageCuidV270Info();
    h.a a2 = h.a(paramString, "upc");
    if (a2 != null)
      targetPackageCuidV270Info.upcChannelCuid = a2.d(); 
    h.a a1 = h.a(paramString, "isc");
    if (a1 != null)
      targetPackageCuidV270Info.iscChannelCuid = a1.d(); 
    return targetPackageCuidV270Info;
  }
  
  public static class TargetPackageCuidV270Info {
    public String iscChannelCuid;
    
    public String upcChannelCuid;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\android\bbalbs\commo\\util\InternalDeviceIdApis.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */