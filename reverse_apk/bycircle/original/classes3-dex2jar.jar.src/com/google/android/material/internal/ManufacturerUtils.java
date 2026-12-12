package com.google.android.material.internal;

import android.os.Build;
import java.util.Locale;

public class ManufacturerUtils {
  private static final String LGE = "lge";
  
  private static final String MEIZU = "meizu";
  
  private static final String SAMSUNG = "samsung";
  
  private static String getManufacturer() {
    String str = Build.MANUFACTURER;
    return (str != null) ? str.toLowerCase(Locale.ENGLISH) : "";
  }
  
  public static boolean isDateInputKeyboardMissingSeparatorCharacters() {
    return (isLGEDevice() || isSamsungDevice());
  }
  
  public static boolean isLGEDevice() {
    return getManufacturer().equals("lge");
  }
  
  public static boolean isMeizuDevice() {
    return getManufacturer().equals("meizu");
  }
  
  public static boolean isSamsungDevice() {
    return getManufacturer().equals("samsung");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\ManufacturerUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */