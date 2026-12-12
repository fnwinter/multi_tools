package com.baidubce.util;

public class CheckUtils {
  public static void checkArgument(boolean paramBoolean, Object paramObject) {
    if (paramBoolean)
      return; 
    throw new IllegalArgumentException(String.valueOf(paramObject));
  }
  
  public static void checkArgument(boolean paramBoolean, String paramString, Object... paramVarArgs) {
    if (paramBoolean)
      return; 
    throw new IllegalArgumentException(format(paramString, paramVarArgs));
  }
  
  static String format(String paramString, Object... paramVarArgs) {
    String str = String.valueOf(paramString);
    StringBuilder stringBuilder = new StringBuilder(str.length() + paramVarArgs.length * 16);
    int i = 0;
    int j = 0;
    while (i < paramVarArgs.length) {
      int k = str.indexOf("%s", j);
      if (k == -1)
        break; 
      stringBuilder.append(str.substring(j, k));
      stringBuilder.append(paramVarArgs[i]);
      j = k + 2;
      i++;
    } 
    stringBuilder.append(str.substring(j));
    if (i < paramVarArgs.length) {
      stringBuilder.append(" [");
      j = i + 1;
      stringBuilder.append(paramVarArgs[i]);
      for (i = j; i < paramVarArgs.length; i++) {
        stringBuilder.append(", ");
        stringBuilder.append(paramVarArgs[i]);
      } 
      stringBuilder.append(']');
    } 
    return stringBuilder.toString();
  }
  
  public static <T> T isNotNull(T paramT, String paramString, Object... paramVarArgs) {
    if (paramT != null)
      return paramT; 
    throw new NullPointerException(format(paramString, paramVarArgs));
  }
  
  public static <T> void isNotNull(T paramT, String paramString) {
    if (paramT != null)
      return; 
    throw new NullPointerException(String.valueOf(paramString));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubc\\util\CheckUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */