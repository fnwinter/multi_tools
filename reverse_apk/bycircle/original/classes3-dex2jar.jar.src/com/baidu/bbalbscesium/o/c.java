package com.baidu.bbalbscesium.o;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Process;
import android.text.TextUtils;
import java.io.Closeable;
import java.io.File;
import java.io.IOException;

public final class c {
  private static final boolean a = false;
  
  private static final String b = "Util";
  
  public static String a(File paramFile) {
    // Byte code:
    //   0: aconst_null
    //   1: astore_3
    //   2: new java/io/FileReader
    //   5: astore_2
    //   6: aload_2
    //   7: aload_0
    //   8: invokespecial <init> : (Ljava/io/File;)V
    //   11: aload_2
    //   12: astore_0
    //   13: sipush #8192
    //   16: newarray char
    //   18: astore_3
    //   19: aload_2
    //   20: astore_0
    //   21: new java/io/CharArrayWriter
    //   24: astore #4
    //   26: aload_2
    //   27: astore_0
    //   28: aload #4
    //   30: invokespecial <init> : ()V
    //   33: aload_2
    //   34: astore_0
    //   35: aload_2
    //   36: aload_3
    //   37: invokevirtual read : ([C)I
    //   40: istore_1
    //   41: iload_1
    //   42: ifle -> 58
    //   45: aload_2
    //   46: astore_0
    //   47: aload #4
    //   49: aload_3
    //   50: iconst_0
    //   51: iload_1
    //   52: invokevirtual write : ([CII)V
    //   55: goto -> 33
    //   58: aload_2
    //   59: astore_0
    //   60: aload #4
    //   62: invokevirtual toString : ()Ljava/lang/String;
    //   65: astore_3
    //   66: aload_2
    //   67: invokevirtual close : ()V
    //   70: goto -> 78
    //   73: astore_0
    //   74: aload_0
    //   75: invokestatic a : (Ljava/lang/Throwable;)V
    //   78: aload_3
    //   79: areturn
    //   80: astore_3
    //   81: goto -> 93
    //   84: astore_0
    //   85: aload_3
    //   86: astore_2
    //   87: goto -> 122
    //   90: astore_3
    //   91: aconst_null
    //   92: astore_2
    //   93: aload_2
    //   94: astore_0
    //   95: aload_3
    //   96: invokestatic a : (Ljava/lang/Throwable;)V
    //   99: aload_2
    //   100: ifnull -> 115
    //   103: aload_2
    //   104: invokevirtual close : ()V
    //   107: goto -> 115
    //   110: astore_0
    //   111: aload_0
    //   112: invokestatic a : (Ljava/lang/Throwable;)V
    //   115: aconst_null
    //   116: areturn
    //   117: astore_3
    //   118: aload_0
    //   119: astore_2
    //   120: aload_3
    //   121: astore_0
    //   122: aload_2
    //   123: ifnull -> 138
    //   126: aload_2
    //   127: invokevirtual close : ()V
    //   130: goto -> 138
    //   133: astore_2
    //   134: aload_2
    //   135: invokestatic a : (Ljava/lang/Throwable;)V
    //   138: aload_0
    //   139: athrow
    // Exception table:
    //   from	to	target	type
    //   2	11	90	java/lang/Exception
    //   2	11	84	finally
    //   13	19	80	java/lang/Exception
    //   13	19	117	finally
    //   21	26	80	java/lang/Exception
    //   21	26	117	finally
    //   28	33	80	java/lang/Exception
    //   28	33	117	finally
    //   35	41	80	java/lang/Exception
    //   35	41	117	finally
    //   47	55	80	java/lang/Exception
    //   47	55	117	finally
    //   60	66	80	java/lang/Exception
    //   60	66	117	finally
    //   66	70	73	java/lang/Exception
    //   95	99	117	finally
    //   103	107	110	java/lang/Exception
    //   126	130	133	java/lang/Exception
  }
  
  public static String a(byte[] paramArrayOfbyte, String paramString, boolean paramBoolean) {
    return com.baidu.bbalbscesium.m.c.a(paramArrayOfbyte, paramString, paramBoolean);
  }
  
  public static String a(byte[] paramArrayOfbyte, boolean paramBoolean) {
    return com.baidu.bbalbscesium.m.c.a(paramArrayOfbyte, paramBoolean);
  }
  
  public static void a(Closeable paramCloseable) {
    if (paramCloseable != null)
      try {
        paramCloseable.close();
      } catch (IOException iOException) {
        a(iOException);
      }  
  }
  
  public static void a(Throwable paramThrowable) {}
  
  public static boolean a(Context paramContext, String paramString) {
    for (ActivityManager.RunningServiceInfo runningServiceInfo : ((ActivityManager)paramContext.getApplicationContext().getSystemService("activity")).getRunningServices(100)) {
      if (runningServiceInfo.pid == Process.myPid() && !TextUtils.equals(runningServiceInfo.service.getClassName(), paramString))
        return true; 
    } 
    return false;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\bbalbscesium\o\c.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */