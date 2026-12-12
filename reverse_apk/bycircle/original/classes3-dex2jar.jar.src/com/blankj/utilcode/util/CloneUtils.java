package com.blankj.utilcode.util;

import java.lang.reflect.Type;

public final class CloneUtils {
  private CloneUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static <T> T deepClone(T paramT, Type paramType) {
    try {
      return UtilsBridge.fromJson(UtilsBridge.toJson(paramT), paramType);
    } catch (Exception exception) {
      exception.printStackTrace();
      return null;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\CloneUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */