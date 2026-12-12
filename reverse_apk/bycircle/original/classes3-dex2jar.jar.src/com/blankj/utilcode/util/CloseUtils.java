package com.blankj.utilcode.util;

import java.io.Closeable;
import java.io.IOException;

public final class CloseUtils {
  private CloseUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void closeIO(Closeable... paramVarArgs) {
    if (paramVarArgs == null)
      return; 
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++) {
      Closeable closeable = paramVarArgs[b];
      if (closeable != null)
        try {
          closeable.close();
        } catch (IOException iOException) {
          iOException.printStackTrace();
        }  
    } 
  }
  
  public static void closeIOQuietly(Closeable... paramVarArgs) {
    if (paramVarArgs == null)
      return; 
    int i = paramVarArgs.length;
    byte b = 0;
    while (true) {
      if (b < i) {
        Closeable closeable = paramVarArgs[b];
        if (closeable != null)
          try {
            closeable.close();
          } catch (IOException iOException) {} 
        b++;
        continue;
      } 
      return;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\CloseUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */