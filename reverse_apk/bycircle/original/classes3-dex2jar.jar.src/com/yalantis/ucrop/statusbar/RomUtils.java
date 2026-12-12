package com.yalantis.ucrop.statusbar;

import android.os.Build;
import android.text.TextUtils;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.regex.Pattern;

public class RomUtils {
  private static final String[] ROM_SAMSUNG = new String[] { "samsung" };
  
  private static final String UNKNOWN = "unknown";
  
  private static Integer romType;
  
  private static String getBrand() {
    try {
      String str = Build.BRAND;
      if (!TextUtils.isEmpty(str))
        return str.toLowerCase(); 
    } finally {
      Exception exception;
    } 
    return "unknown";
  }
  
  public static int getFlymeVersion() {
    String str = Build.DISPLAY;
    return (!TextUtils.isEmpty(str) && str.contains("Flyme")) ? stringToInt(str.replaceAll("Flyme", "").replaceAll("OS", "").replaceAll(" ", "").substring(0, 1)) : 0;
  }
  
  public static int getLightStatausBarAvailableRomType() {
    Integer integer = romType;
    if (integer != null)
      return integer.intValue(); 
    if (isMIUIV6OrAbove()) {
      integer = Integer.valueOf(1);
      romType = integer;
      return integer.intValue();
    } 
    if (isFlymeV4OrAbove()) {
      integer = Integer.valueOf(2);
      romType = integer;
      return integer.intValue();
    } 
    if (isAndroid5OrAbove()) {
      integer = Integer.valueOf(3);
      romType = integer;
      return integer.intValue();
    } 
    integer = Integer.valueOf(4);
    romType = integer;
    return integer.intValue();
  }
  
  public static int getMIUIVersionCode() {
    String str = getSystemProperty();
    if (!TextUtils.isEmpty(str))
      try {
        return toInt(str);
      } catch (Exception exception) {
        exception.printStackTrace();
      }  
    return 0;
  }
  
  private static String getManufacturer() {
    try {
      String str = Build.MANUFACTURER;
      if (!TextUtils.isEmpty(str))
        return str.toLowerCase(); 
    } finally {
      Exception exception;
    } 
    return "unknown";
  }
  
  private static String getSystemProperty() {
    try {
      Process process = Runtime.getRuntime().exec("getprop ro.miui.ui.version.code");
      BufferedReader bufferedReader = new BufferedReader();
      InputStreamReader inputStreamReader = new InputStreamReader();
      this(process.getInputStream());
      this(inputStreamReader, 1024);
      try {
        return str;
      } catch (IOException iOException1) {
      
      } finally {
        process = null;
      } 
      throw process;
    } catch (IOException null) {
    
    } finally {
      Exception exception = null;
      BufferedReader bufferedReader = null;
    } 
    if (iOException != null)
      try {
        iOException.close();
      } catch (IOException iOException1) {
        iOException1.printStackTrace();
      }  
    return null;
  }
  
  private static boolean isAndroid5OrAbove() {
    return true;
  }
  
  private static boolean isFlymeV4OrAbove() {
    boolean bool;
    if (getFlymeVersion() >= 4) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  private static boolean isMIUIV6OrAbove() {
    String str = getSystemProperty();
    if (!TextUtils.isEmpty(str))
      try {
        int i = toInt(str);
        if (i >= 4)
          return true; 
      } catch (Exception exception) {
        exception.printStackTrace();
      }  
    return false;
  }
  
  private static boolean isRightRom(String paramString1, String paramString2, String... paramVarArgs) {
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++) {
      String str = paramVarArgs[b];
      if (paramString1.contains(str) || paramString2.contains(str))
        return true; 
    } 
    return false;
  }
  
  public static boolean isSamsung() {
    return isRightRom(getBrand(), getManufacturer(), ROM_SAMSUNG);
  }
  
  public static int stringToInt(String paramString) {
    boolean bool;
    if (Pattern.compile("^[-\\+]?[\\d]+$").matcher(paramString).matches()) {
      bool = toInt(paramString);
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static int toInt(Object paramObject) {
    return toInt(paramObject, 0);
  }
  
  public static int toInt(Object paramObject, int paramInt) {
    if (paramObject == null)
      return paramInt; 
    try {
      paramObject = paramObject.toString().trim();
      if (paramObject.contains(".")) {
        int i = Integer.parseInt(paramObject.substring(0, paramObject.lastIndexOf(".")));
        paramInt = i;
      } else {
        int i = Integer.parseInt((String)paramObject);
        paramInt = i;
      } 
    } catch (Exception exception) {}
    return paramInt;
  }
  
  public static class AvailableRomType {
    public static final int ANDROID_NATIVE = 3;
    
    public static final int FLYME = 2;
    
    public static final int MIUI = 1;
    
    public static final int NA = 4;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\yalanti\\ucrop\statusbar\RomUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */