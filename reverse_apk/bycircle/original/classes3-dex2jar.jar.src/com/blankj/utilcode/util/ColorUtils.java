package com.blankj.utilcode.util;

import android.content.Context;
import android.graphics.Color;
import androidx.core.content.ContextCompat;

public final class ColorUtils {
  private ColorUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static int getColor(int paramInt) {
    return ContextCompat.getColor((Context)Utils.getApp(), paramInt);
  }
  
  public static int getRandomColor() {
    return getRandomColor(true);
  }
  
  public static int getRandomColor(boolean paramBoolean) {
    int i;
    if (paramBoolean) {
      i = (int)(Math.random() * 256.0D) << 24;
    } else {
      i = -16777216;
    } 
    return i | (int)(Math.random() * 1.6777216E7D);
  }
  
  public static String int2ArgbString(int paramInt) {
    String str2;
    String str1 = Integer.toHexString(paramInt);
    while (true) {
      str2 = str1;
      if (str1.length() < 6) {
        str1 = "0" + str1;
        continue;
      } 
      break;
    } 
    while (str2.length() < 8)
      str2 = "f" + str2; 
    return "#" + str2;
  }
  
  public static String int2RgbString(int paramInt) {
    String str;
    for (str = Integer.toHexString(paramInt & 0xFFFFFF); str.length() < 6; str = "0" + str);
    return "#" + str;
  }
  
  public static boolean isLightColor(int paramInt) {
    boolean bool;
    if (Color.red(paramInt) * 0.299D + Color.green(paramInt) * 0.587D + Color.blue(paramInt) * 0.114D >= 127.5D) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static int setAlphaComponent(int paramInt, float paramFloat) {
    return paramInt & 0xFFFFFF | (int)(paramFloat * 255.0F + 0.5F) << 24;
  }
  
  public static int setAlphaComponent(int paramInt1, int paramInt2) {
    return paramInt1 & 0xFFFFFF | paramInt2 << 24;
  }
  
  public static int setBlueComponent(int paramInt, float paramFloat) {
    return paramInt & 0xFFFFFF00 | (int)(paramFloat * 255.0F + 0.5F);
  }
  
  public static int setBlueComponent(int paramInt1, int paramInt2) {
    return paramInt1 & 0xFFFFFF00 | paramInt2;
  }
  
  public static int setGreenComponent(int paramInt, float paramFloat) {
    return paramInt & 0xFFFF00FF | (int)(paramFloat * 255.0F + 0.5F) << 8;
  }
  
  public static int setGreenComponent(int paramInt1, int paramInt2) {
    return paramInt1 & 0xFFFF00FF | paramInt2 << 8;
  }
  
  public static int setRedComponent(int paramInt, float paramFloat) {
    return paramInt & 0xFF00FFFF | (int)(paramFloat * 255.0F + 0.5F) << 16;
  }
  
  public static int setRedComponent(int paramInt1, int paramInt2) {
    return paramInt1 & 0xFF00FFFF | paramInt2 << 16;
  }
  
  public static int string2Int(String paramString) {
    return Color.parseColor(paramString);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ColorUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */