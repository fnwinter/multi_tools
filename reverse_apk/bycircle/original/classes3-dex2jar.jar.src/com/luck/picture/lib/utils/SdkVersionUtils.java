package com.luck.picture.lib.utils;

import android.os.Build;

public class SdkVersionUtils {
  public static boolean isMaxN() {
    return true;
  }
  
  public static boolean isMinM() {
    return false;
  }
  
  public static boolean isN() {
    return false;
  }
  
  public static boolean isO() {
    return true;
  }
  
  public static boolean isP() {
    boolean bool;
    if (Build.VERSION.SDK_INT >= 28) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isQ() {
    boolean bool;
    if (Build.VERSION.SDK_INT >= 29) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isR() {
    boolean bool;
    if (Build.VERSION.SDK_INT >= 30) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isTIRAMISU() {
    boolean bool;
    if (Build.VERSION.SDK_INT >= 33) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static boolean isUPSIDE_DOWN_CAKE() {
    boolean bool;
    if (Build.VERSION.SDK_INT >= 34) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\SdkVersionUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */