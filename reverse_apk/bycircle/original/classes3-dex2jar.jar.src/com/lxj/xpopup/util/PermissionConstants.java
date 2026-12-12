package com.lxj.xpopup.util;

import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;

public final class PermissionConstants {
  private static final String[] GROUP_STORAGE = new String[] { "android.permission.READ_EXTERNAL_STORAGE", "android.permission.WRITE_EXTERNAL_STORAGE" };
  
  public static final String STORAGE = "STORAGE";
  
  public static String[] getPermissions(String paramString) {
    if (paramString == null)
      return new String[0]; 
    paramString.hashCode();
    return !paramString.equals("STORAGE") ? new String[] { paramString } : GROUP_STORAGE;
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface PermissionGroup {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopu\\util\PermissionConstants.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */