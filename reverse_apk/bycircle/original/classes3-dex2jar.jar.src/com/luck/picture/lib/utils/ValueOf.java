package com.luck.picture.lib.utils;

public class ValueOf {
  public static <T> T to(Object paramObject, T paramT) {
    return (T)((paramObject == null) ? (Object)paramT : paramObject);
  }
  
  public static boolean toBoolean(Object paramObject) {
    return toBoolean(paramObject, false);
  }
  
  public static boolean toBoolean(Object paramObject, boolean paramBoolean) {
    int i;
    if (paramObject == null)
      return false; 
    try {
      boolean bool = "false".equals(paramObject.toString().trim().trim());
      i = bool ^ true;
    } catch (Exception exception) {}
    return i;
  }
  
  public static double toDouble(Object paramObject) {
    return toDouble(paramObject, 0);
  }
  
  public static double toDouble(Object paramObject, int paramInt) {
    double d;
    if (paramObject == null)
      return paramInt; 
    try {
      d = Double.parseDouble(paramObject.toString().trim());
    } catch (Exception exception) {
      d = paramInt;
    } 
    return d;
  }
  
  public static float toFloat(Object paramObject) {
    return toFloat(paramObject, 0L);
  }
  
  public static float toFloat(Object paramObject, long paramLong) {
    float f;
    if (paramObject == null)
      return (float)paramLong; 
    try {
      f = Float.parseFloat(paramObject.toString().trim());
    } catch (Exception exception) {
      f = (float)paramLong;
    } 
    return f;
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
  
  public static long toLong(Object paramObject) {
    return toLong(paramObject, 0L);
  }
  
  public static long toLong(Object paramObject, long paramLong) {
    if (paramObject == null)
      return paramLong; 
    try {
      paramObject = paramObject.toString().trim();
      if (paramObject.contains(".")) {
        long l = Long.parseLong(paramObject.substring(0, paramObject.lastIndexOf(".")));
        paramLong = l;
      } else {
        long l = Long.parseLong((String)paramObject);
        paramLong = l;
      } 
    } catch (Exception exception) {}
    return paramLong;
  }
  
  public static String toString(Object paramObject) {
    String str;
    try {
      paramObject = paramObject.toString();
    } catch (Exception exception) {
      str = "";
    } 
    return str;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\ValueOf.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */